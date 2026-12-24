#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Stock kernel, DTBs and modules. Included by BoardConfigCommon.mk through
# TARGET_PREBUILT_KERNEL_DIR.
KERNEL_PATH := $(TARGET_PREBUILT_KERNEL_DIR)

# Kernel image, installed by the PRODUCT_COPY_FILES in kernel.mk
TARGET_NO_KERNEL_OVERRIDE := true

# Only used for the UAPI headers
TARGET_KERNEL_SOURCE := $(KERNEL_PATH)/kernel-headers

# DTB / DTBO
BOARD_PREBUILT_DTBIMAGE_DIR := $(KERNEL_PATH)/dtbs
BOARD_PREBUILT_DTBOIMAGE := $(KERNEL_PATH)/dtbo.img

# The stock modules are already stripped, keep them untouched
BOARD_DO_NOT_STRIP_VENDOR_MODULES := true
BOARD_DO_NOT_STRIP_VENDOR_RAMDISK_MODULES := true

# vendor_dlkm
DLKM_MODULES_PATH := $(KERNEL_PATH)/modules/vendor
BOARD_VENDOR_KERNEL_MODULES := $(wildcard $(DLKM_MODULES_PATH)/*.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(addprefix $(DLKM_MODULES_PATH)/,$(shell cat $(DLKM_MODULES_PATH)/modules.load))
BOARD_VENDOR_KERNEL_MODULES_BLOCKLIST_FILE := $(DLKM_MODULES_PATH)/modules.blocklist

# vendor_boot
RAMDISK_MODULES_PATH := $(KERNEL_PATH)/modules/ramdisk
BOARD_VENDOR_RAMDISK_KERNEL_MODULES := $(wildcard $(RAMDISK_MODULES_PATH)/*.ko)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(addprefix $(RAMDISK_MODULES_PATH)/,$(shell cat $(RAMDISK_MODULES_PATH)/modules.load))
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(addprefix $(RAMDISK_MODULES_PATH)/,$(shell cat $(RAMDISK_MODULES_PATH)/modules.load.recovery))
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_BLOCKLIST_FILE := $(RAMDISK_MODULES_PATH)/modules.blocklist
