# deknox (SOURCE SDK >= 36) keeps the KnoxGuard client installed and only
# disables the service in services.jar. The client (com.samsung.android.kgclient)
# can still show the "Device locked / Error code" screen when it cannot read
# the KG state (vendor kg30 HAL is not reachable on A23). Remove it, the same
# way deknox's legacy path does.
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxGuard"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.kgclient.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/signature-permissions-com.samsung.android.kgclient.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/sysconfig/preinstalled-packages-com.samsung.android.kgclient.xml"

