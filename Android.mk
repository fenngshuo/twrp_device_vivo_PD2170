LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),PD2170)
include $(call all-makefiles-under,$(LOCAL_PATH))
endif
