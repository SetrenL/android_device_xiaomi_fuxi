#
# Copyright (C) 2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit common AOSP configurations
$(call inherit-product, build/make/target/product/full_base_telephony.mk)
$(call inherit-product, build/make/target/product/core_64_bit_only.mk)

# Inherit device-specific configurations
$(call inherit-product, device/xiaomi/fuxi/device.mk)

# AviumUI build and device information
AVIUM_VERSION_APPEND_TIME_OF_DAY := false
AVIUM_MAINTAINER := Setren_L
AVIUM_SETTINGS_SOC_MODEL_NAME := Snapdragon 8 Gen 2
AVIUM_SETTINGS_DEVICE_CODENAME := fuxi

# Vanilla build with Google IME replacing LatinIME
WITH_GMS := false
TARGET_INCLUDE_GOOGLEIME := false
TARGET_GOOGLEIME_OVERRIDE_IME := false

AVIUM_FORCE_SET_FAKE_PROP := true
TARGET_FORCE_ENABLE_BLUR := false

# Inherit AviumUI configurations
$(call inherit-product, vendor/avium/config/common_full_phone.mk)

PRODUCT_DEVICE := fuxi
PRODUCT_NAME := AviumUI_fuxi
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := 2211133C
PRODUCT_MANUFACTURER := Xiaomi

BUILD_FINGERPRINT := Xiaomi/fuxi/fuxi:16/BP2A.250605.031.A3/OS3.0.307.0.WMCCNXM:user/release-keys
