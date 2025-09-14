LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := initramfs
LOCAL_DESCRIPTION := Create initramfs at root
LOCAL_CATEGORY_PATH := system
ROOT_PATH := $(LOCAL_PATH)

.PHONY: initramfs
initramfs:
	@exec $(ROOT_PATH)/create_initramfs $(ROOT_PATH) $(TARGET_OUT_STAGING) $(TARGET_OUT_FINAL)

include $(BUILD_CUSTOM)
