LOCAL_PATH := device/vivo/PD2170

# Dynamic partitions (A-only super)
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Fastbootd
PRODUCT_PACKAGES += \
    fastbootd \
    android.hardware.fastboot@1.1-impl-mock

# QCOM FBE v2 Decryption
PRODUCT_PACKAGES += \
    qcom_decrypt \
    qcom_decrypt_fbe

# Vendor / recovery fstab, USB ConfigFS, decrypt blobs & kernel modules
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery.fstab:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/recovery.fstab \
    $(LOCAL_PATH)/recovery/root/system/etc/twrp.flags:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/twrp.flags \
    $(LOCAL_PATH)/recovery/root/system/etc/vintf/manifest.xml:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/vintf/manifest.xml \
    $(LOCAL_PATH)/recovery/root/init.recovery.qcom.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.qcom.rc \
    $(LOCAL_PATH)/recovery/root/init.recovery.usb.rc:$(TARGET_COPY_OUT_RECOVERY)/root/init.recovery.usb.rc \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/recovery/root/system/bin,$(TARGET_COPY_OUT_RECOVERY)/root/system/bin) \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/recovery/root/system/lib64,$(TARGET_COPY_OUT_RECOVERY)/root/system/lib64) \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/recovery/root/vendor,$(TARGET_COPY_OUT_RECOVERY)/root/vendor)
