# Copyright (c) 2026 Salvo Giangreco
# SPDX-License-Identifier: GPL-3.0-or-later

# Debloat list for Galaxy A23 (a23)
# - Add entries inside the specific partition containing that file (<PARTITION>_DEBLOAT+="")
# - DO NOT add the partition name at the start of any entry (eg. "/system/dpolicy_system")
# - DO NOT add a slash at the start of any entry (eg. "/dpolicy_system")

# Overlays
SYSTEM_DEBLOAT+="
system/app/WifiRROverlayAppLls
"

# HDCP
SYSTEM_DEBLOAT+="
system/bin/dhkprov
system/bin/qchdcpkprov
system/etc/init/dhkprov.rc
system/lib64/vendor.samsung.hardware.security.hdcp.keyprovisioning@1.0.so
"

# GameDriver
SYSTEM_DEBLOAT+="
system/priv-app/GameDriver-SM8550
system/priv-app/GpuWatchApp
system/priv-app/AppUpdaterCenter
system/priv-app/EyeDropper
"

# Bixby Debload
SYSTEM_DEBLOAT+="
system/app/BixbyWakeup
system/priv-app/Bixby
system/priv-app/BixbyVisionFramework3.5
"

# LinkToWindows Debload
SYSTEM_DEBLOAT+="
system/priv-app/YourPhone_Stub
system/priv-app/LinkToWindowsService
"

# Esim Debload
SYSTEM_DEBLOAT+="
system/priv-app/EsimClient
system/priv-app/EsimKeyString
system/priv-app/EuiccService
system/priv-app/EuiccGoogle
system/etc/permissions/privapp-permissions-com.samsung.euicc.xml
system/etc/permissions/privapp-permissions-com.samsung.android.app.esimkeystring.xml
system/etc/permissions/privapp-permissions-com.samsung.android.app.telephonyui.esimclient.xml
system/etc/privapp-permissions-com.samsung.android.app.telephonyui.esimclient.xml
system/etc/sysconfig/preinstalled-packages-com.samsung.euicc.xml
system/etc/sysconfig/preinstalled-packages-com.samsung.android.app.esimkeystring.xml
system/etc/autoinstalls/autoinstalls-com.google.android.euicc
system/etc/default-permissions/default-permissions-com.google.android.euicc.xml
"
SYSTEM_EXT_DEBLOAT+="
app/QCC
bin/qccsyshal_aidl-service
etc/init/vendor.qti.qccsyshal_aidl-service.rc
etc/permissions/com.qti.qcc.vendor_qcc.xml
etc/vintf/manifest/vendor.qti.qccsyshal_aidl-service.xml
lib64/libqcc.so
lib64/libqcc_file_agent_sys.so
lib64/libqccdme.so
lib64/libqccfileservice.so
lib64/vendor.qti.hardware.qccsyshal@1.0.so
lib64/vendor.qti.hardware.qccsyshal@1.1.so
lib64/vendor.qti.hardware.qccsyshal@1.2.so
lib64/vendor.qti.hardware.qccvndhal@1.0.so
lib64/vendor.qti.qccsyshal_aidl-V1-ndk.so
lib64/vendor.qti.qccsyshal_aidl-halimpl.so
lib64/vendor.qti.qccvndhal_aidl-V1-ndk.so
lib64/vendor.qti.qccvndhal_aidl-V2-ndk.so
"

# Qualcomm NTN satellite service (vendor.qti.data.ntnsatapp, persistent ".dataservices"): the SM7325 modem has no
# NTN and telephony never binds it ("Unable to bind to the satellite service because the package is undefined").
# android.telephony.satellite (SatelliteClient.jar) is an AOSP shared library apps link against: kept.
SYSTEM_EXT_DEBLOAT+="
app/NtnSatApp
framework/vendor.qti.data.ntn-V1-java.jar
framework/vendor.qti.data.ntn-V1-java.jar.fsv_meta
lib64/libNtnJni.so
lib64/libQmsNtnProto.so
lib64/libqms_ntnsatellite_sdk.so
"

# Knox KPP / NGK audit: run as vendor_ker, an OEM AID the A52s vendor/etc/passwd doesn't define, so init
# rejects the service and the chown fails. Not on stock A52s.
SYSTEM_DEBLOAT+="
system/bin/ngk_security_audit
system/etc/init/kpp.init.rc
system/etc/init/ngk_security_audit_common.rc
system/lib64/libngkms.so
"

# Wi-Fi RTT: stock A52s doesn't declare it; SystemServer only starts RttService when the feature is present
SYSTEM_DEBLOAT+="
system/etc/permissions/android.hardware.wifi.rtt.xml
"

# UWB test app + RRO (no UWB on A52s). The com.android.uwb apex (also on stock), com.samsung.android.uwb_extras.jar
# (BOOTCLASSPATH) and semuwb-service.jar (SYSTEMSERVERCLASSPATH) MUST stay.
SYSTEM_DEBLOAT+="
system/app/UwbTest
system/etc/permissions/privapp-permissions-com.sec.android.app.uwbtest.xml
system/etc/init/digitalkey_init_uwb_tss2.rc
"

PRODUCT_DEBLOAT+="
overlay/UwbRROverlay.apk
"

# Debload GalaxyAI
SYSTEM_DEBLOAT+="
system/app/AppSearchAiSealConfig
system/app/SketchBook
system/app/MoaiApc
system/priv-app/AIOSKernelService
system/priv-app/AirCommand
system/priv-app/AirReadingGlass
system/priv-app/Moments
system/priv-app/SamsungSmartSuggestions
system/priv-app/SmartEye
"
