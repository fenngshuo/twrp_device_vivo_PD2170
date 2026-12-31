$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, device/vivo/PD2170/device.mk)
$(call inherit-product, vendor/twrp/config/common.mk)

PRODUCT_NAME := twrp_PD2170
PRODUCT_DEVICE := PD2170
PRODUCT_BRAND := vivo
PRODUCT_MODEL := V2170A
PRODUCT_MANUFACTURER := vivo

PRODUCT_GMS_CLIENTID_BASE := android-vivo
PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="PD2170-user 12 SP1A.210812.003 compiler05102338 release-keys"

BUILD_FINGERPRINT := vivo/PD2170/PD2170:12/SP1A.210812.003/compiler05102338:user/release-keys
