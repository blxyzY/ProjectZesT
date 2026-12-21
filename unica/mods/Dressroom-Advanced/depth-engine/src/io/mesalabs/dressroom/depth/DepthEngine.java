// Copyright (c) 2026 Rezoss
// SPDX-License-Identifier: GPL-3.0-or-later
package io.mesalabs.dressroom.depth;

import ai.onnxruntime.OnnxTensor;
import ai.onnxruntime.OnnxValue;
import ai.onnxruntime.OrtEnvironment;
import ai.onnxruntime.OrtSession;
import android.content.Context;
import android.util.Log;
import java.io.File;
import java.io.IOException;
import java.nio.FloatBuffer;
import java.util.Collections;
import java.util.Optional;

/**
 * Depth Anything V2 Small (INT8 ONNX) via ONNX Runtime Android.
 * Runs cleanly on ALL ARM64 SoCs (SM6225, SM6375, SM8550, etc.) with zero SNPE/DLC version lock-in.
 * Downsamples 518x518 NHWC RGB -> 336x336 NCHW (14*24 ViT patches) for fast ~1s mobile inference,
 * then bilinearly upscales back to 518x518 for DepthMap.prepare().
 */
final class DepthEngine {
    static final int SIZE = 518;
    private static final int INFER_SIZE = 280; // 14 * 20 (fast, low-RAM ViT-S multiple verified on A23)
    private static final float MEAN_R = 0.485f, MEAN_G = 0.456f, MEAN_B = 0.406f;
    private static final float STD_R = 0.229f, STD_G = 0.224f, STD_B = 0.225f;

    static final String TAG = "DressroomDepth";
    static final File MODEL = new File("/system/etc/dressroom-depth/da2s_518_q4f16.onnx");
    private static DepthEngine instance;

    private final OrtEnvironment env;
    private final OrtSession session;
    private final String inputName;
    final String info;

    private DepthEngine(OrtEnvironment env, OrtSession session, String inputName, String info) {
        this.env = env;
        this.session = session;
        this.inputName = inputName;
        this.info = info;
    }

    static synchronized DepthEngine get(Context context) throws IOException {
        if (instance != null) return instance;
        File modelFile = model(context);
        if (modelFile == null) {
            throw new IOException("Depth model missing: " + MODEL);
        }
        try {
            OrtEnvironment env = OrtEnvironment.getEnvironment();
            OrtSession.SessionOptions opts = new OrtSession.SessionOptions();
            int threads = 2;
            opts.setIntraOpNumThreads(threads);
            opts.setInterOpNumThreads(1);
            opts.setOptimizationLevel(OrtSession.SessionOptions.OptLevel.BASIC_OPT);
            OrtSession session = env.createSession(modelFile.getAbsolutePath(), opts);
            String inName = session.getInputNames().iterator().next();
            String info = "ONNXRuntime-Q4F16(" + INFER_SIZE + "x" + INFER_SIZE + ",t=" + threads + ")";
            Log.i(TAG, "engine: " + info + " input=" + inName + " model=" + modelFile.getName());
            instance = new DepthEngine(env, session, inName, info);
            return instance;
        } catch (Throwable t) {
            throw new IOException("ONNX init failed: " + t.getMessage(), t);
        }
    }

    /** ROM location first; a private copy allows testing the engine as an updated/user app. */
    static File model(Context context) {
        if (MODEL.isFile()) return MODEL;
        File local = new File(context.getFilesDir(), MODEL.getName());
        return local.isFile() ? local : null;
    }

    /** rgb: SIZE*SIZE*3 floats (RGB 0..1, NHWC). Returns SIZE*SIZE raw relative inverse depth. */
    synchronized float[] infer(float[] rgb) throws IOException {
        if (rgb == null || rgb.length < SIZE * SIZE * 3) {
            throw new IOException("Invalid RGB buffer");
        }
        final int n = INFER_SIZE;
        final int plane = n * n;
        final float[] nchw = new float[3 * plane];
        final float scale = (float) (SIZE - 1) / (float) (n - 1);

        // Bilinear downsample 518x518 NHWC -> 336x336 NCHW with ImageNet normalization
        for (int y = 0; y < n; y++) {
            float fy = y * scale;
            int y0 = (int) fy;
            int y1 = Math.min(y0 + 1, SIZE - 1);
            float wy = fy - y0;
            float wy0 = 1f - wy;
            int row0 = y0 * SIZE;
            int row1 = y1 * SIZE;
            int outRow = y * n;

            for (int x = 0; x < n; x++) {
                float fx = x * scale;
                int x0 = (int) fx;
                int x1 = Math.min(x0 + 1, SIZE - 1);
                float wx = fx - x0;
                float wx0 = 1f - wx;

                int i00 = (row0 + x0) * 3;
                int i01 = (row0 + x1) * 3;
                int i10 = (row1 + x0) * 3;
                int i11 = (row1 + x1) * 3;

                float w00 = wy0 * wx0;
                float w01 = wy0 * wx;
                float w10 = wy * wx0;
                float w11 = wy * wx;

                float r = rgb[i00] * w00 + rgb[i01] * w01 + rgb[i10] * w10 + rgb[i11] * w11;
                float g = rgb[i00 + 1] * w00 + rgb[i01 + 1] * w01 + rgb[i10 + 1] * w10 + rgb[i11 + 1] * w11;
                float b = rgb[i00 + 2] * w00 + rgb[i01 + 2] * w01 + rgb[i10 + 2] * w10 + rgb[i11 + 2] * w11;

                int idx = outRow + x;
                nchw[idx] = (r - MEAN_R) / STD_R;
                nchw[plane + idx] = (g - MEAN_G) / STD_G;
                nchw[2 * plane + idx] = (b - MEAN_B) / STD_B;
            }
        }

        long[] shape = new long[]{1L, 3L, (long) n, (long) n};
        try (OnnxTensor inputTensor = OnnxTensor.createTensor(env, FloatBuffer.wrap(nchw), shape);
             OrtSession.Result res = session.run(Collections.singletonMap(inputName, inputTensor))) {
            Optional<OnnxValue> opt = res.get("predicted_depth");
            OnnxValue val = opt.isPresent() ? opt.get() : res.get(0);
            if (!(val instanceof OnnxTensor)) {
                throw new IOException("Unexpected ONNX output type: " + val);
            }
            OnnxTensor outTensor = (OnnxTensor) val;
            long[] outShape = outTensor.getInfo().getShape();
            int outH = n;
            int outW = n;
            if (outShape != null && outShape.length >= 2) {
                outH = (int) outShape[outShape.length - 2];
                outW = (int) outShape[outShape.length - 1];
            }
            FloatBuffer fb = outTensor.getFloatBuffer();
            float[] small = new float[outH * outW];
            fb.rewind();
            fb.get(small, 0, Math.min(small.length, fb.remaining()));

            if (outH == SIZE && outW == SIZE) {
                return small;
            }
            // Bilinear upscale output depth map to SIZE x SIZE (518x518)
            float[] out = new float[SIZE * SIZE];
            float sy = (float) (outH - 1) / (float) (SIZE - 1);
            float sx = (float) (outW - 1) / (float) (SIZE - 1);
            for (int y = 0; y < SIZE; y++) {
                float fy = y * sy;
                int y0 = (int) fy;
                int y1 = Math.min(y0 + 1, outH - 1);
                float wy = fy - y0;
                float wy0 = 1f - wy;
                int r0 = y0 * outW;
                int r1 = y1 * outW;
                int dstRow = y * SIZE;
                for (int x = 0; x < SIZE; x++) {
                    float fx = x * sx;
                    int x0 = (int) fx;
                    int x1 = Math.min(x0 + 1, outW - 1);
                    float wx = fx - x0;
                    float wx0 = 1f - wx;
                    out[dstRow + x] = small[r0 + x0] * (wy0 * wx0)
                            + small[r0 + x1] * (wy0 * wx)
                            + small[r1 + x0] * (wy * wx0)
                            + small[r1 + x1] * (wy * wx);
                }
            }
            return out;
        } catch (IOException e) {
            throw e;
        } catch (Throwable t) {
            throw new IOException("ONNX inference failed: " + t.getMessage(), t);
        }
    }
}
