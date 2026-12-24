#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),ruyi)

# system_dlkm carries Google signed GKI modules, so the stock directory layout
# is installed as is, without stripping or running depmod again. Every file has
# to be a target of its own to end up in the image file list.
RUYI_SYSTEM_DLKM_SRC := $(LOCAL_PATH)/modules/system
RUYI_SYSTEM_DLKM_FILES := \
    $(foreach f,$(shell cd $(RUYI_SYSTEM_DLKM_SRC) && find 6.1.* -type f), \
        $(RUYI_SYSTEM_DLKM_SRC)/$(f):$(TARGET_OUT_SYSTEM_DLKM)/lib/modules/$(f)) \
    $(foreach f,$(shell cd $(RUYI_SYSTEM_DLKM_SRC)/flatten && find * -type f), \
        $(RUYI_SYSTEM_DLKM_SRC)/flatten/$(f):$(TARGET_OUT_SYSTEM_DLKM)/flatten/lib/modules/$(f))

ALL_DEFAULT_INSTALLED_MODULES += $(call copy-many-files,$(RUYI_SYSTEM_DLKM_FILES))

endif
