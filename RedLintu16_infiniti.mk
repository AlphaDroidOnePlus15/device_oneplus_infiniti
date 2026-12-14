# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from infiniti device
$(call inherit-product, device/oneplus/infiniti/device.mk)

# Google Applications: the bare minimum from vendor/gms. BirdHouse shows the Google feed, so the
# Pixel Launcher is left out there. Set to false for a build without Google Applications.
REDLINTU16_GMS := true
SETUP_WIZARD := true
# RedWhite themes for recovery and the boot animation: light (white) or dark (black).
REDLINTU16_RECOVERY_THEME := light
REDLINTU16_BOOTANIMATION_THEME := light

# No sounds of any kind.
# Complete silence. Pure bliss.
$(call inheirt-product, vendor/RedLintu16/config/RedLintu16_Complete_Silence.mk)
TARGET_COMPLETE_SILENCE := true

# Inherit the RedLintu16 config for a phone.
PHONE := true
$(call inherit-product, vendor/RedLintu16/config/RedLintu16.mk)

PRODUCT_NAME := RedLintu1_infiniti
PRODUCT_DEVICE := infiniti
PRODUCT_MANUFACTURER := OnePlus
PRODUCT_BRAND := OnePlus
PRODUCT_MODEL := CPH2745

PRODUCT_GMS_CLIENTID_BASE := android-oneplus

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="qssi_64-user 16 BP2A.250605.015 1782911146828 release-keys" \
    BuildFingerprint=OnePlus/CPH2745IN/OP611FL1:16/BP2A.250605.015/B.R4T3.16cae21_dc209e_dc22f5:user/release-keys \
    DeviceName=OP611FL1 \
    DeviceProduct=CPH2745 \
    SystemDevice=OP611FL1 \
    SystemName=CPH2745
