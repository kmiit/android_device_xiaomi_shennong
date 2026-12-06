#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# AAPT
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxxhdpi

# Boot animation
TARGET_SCREEN_HEIGHT := 3200
TARGET_SCREEN_WIDTH := 1440

# Camera
PRODUCT_PACKAGES += \
    android.hardware.camera.provider-V1-external-service-lazy \
    android.hardware.camera.concurrent.prebuilt.xml \
    android.hardware.camera.flash-autofocus.prebuilt.xml \
    android.hardware.camera.front.prebuilt.xml \
    android.hardware.camera.full.prebuilt.xml \
    android.hardware.camera.raw.prebuilt.xml

# Fingerprint
PRODUCT_PACKAGES += \
    android.hardware.biometrics.fingerprint-service.shennong \
    android.hardware.fingerprint.prebuilt.xml

PRODUCT_VENDOR_PROPERTIES += \
    persist.vendor.fingerprint.type=udfps \
    persist.vendor.fingerprint.sensor_location=720:2532:128 \
    persist.vendor.fingerprint.udfps.display_touch=false \
    ro.hardware.fingerprint=goodix_fod \
    ro.hardware.fp.fod=true

# Sensors
PRODUCT_PACKAGES += sensors.xiaomi.v2
PRODUCT_VENDOR_PROPERTIES += \
    ro.vendor.sensors.xiaomi.double_tap=true \
    ro.vendor.sensors.xiaomi.udfps=true
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/sensors/hals.conf:$(TARGET_COPY_OUT_VENDOR)/etc/sensors/hals.conf

# Overlays
PRODUCT_PACKAGES += \
    FrameworksResShennong \
    SystemUIResShennong

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH) \
    hardware/xiaomi/interfaces/aidl/sm8650

# Inherit from the common OEM chipset makefile.
$(call inherit-product, device/xiaomi/sm8650-common/common.mk)
$(call inherit-product-if-exists, vendor/xiaomi/shennong/shennong-vendor.mk)

# Touchscreen
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.jazzhand.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml
