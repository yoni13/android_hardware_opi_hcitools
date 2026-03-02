LOCAL_PATH := $(call my-dir)

# Common settings
hcitools_common_cflags := \
    -Wno-unused-parameter \
    -Wno-unused-variable \
    -Wno-unused-function \
    -Wno-missing-field-initializers \
    -Wno-pointer-arith \
    -Wno-strict-aliasing \
    -Wno-error=format \
    -DVERSION=\"5.10\"

hcitools_common_includes := \
    $(LOCAL_PATH) \
    $(LOCAL_PATH)/lib \
    $(LOCAL_PATH)/lib/bluetooth

hcitools_lib_srcs := \
    lib/bluetooth.c \
    lib/hci.c \
    lib/sdp.c

# hciattach_opi
include $(CLEAR_VARS)
LOCAL_SRC_FILES := \
    $(hcitools_lib_srcs) \
    hciattach.c \
    hciattach_ath3k.c \
    hciattach_bcm43xx.c \
    hciattach_intel.c \
    hciattach_qualcomm.c \
    hciattach_rtk.c \
    hciattach_sprd.c \
    hciattach_st.c \
    hciattach_ti.c \
    hciattach_tialt.c \
    hciattach_xr.c

LOCAL_C_INCLUDES := $(hcitools_common_includes)
LOCAL_SHARED_LIBRARIES := libcutils liblog
LOCAL_CFLAGS := $(hcitools_common_cflags)
LOCAL_MODULE := hciattach_opi
LOCAL_MODULE_TAGS := optional
LOCAL_PROPRIETARY_MODULE := true
include $(BUILD_EXECUTABLE)

# hciconfig
include $(CLEAR_VARS)
LOCAL_SRC_FILES := \
    $(hcitools_lib_srcs) \
    hciconfig.c \
    csr.c

LOCAL_C_INCLUDES := $(hcitools_common_includes)
LOCAL_SHARED_LIBRARIES := libcutils liblog
LOCAL_CFLAGS := $(hcitools_common_cflags)
LOCAL_MODULE := hciconfig_opi
LOCAL_MODULE_TAGS := optional
LOCAL_PROPRIETARY_MODULE := true
include $(BUILD_EXECUTABLE)

# hcitool
include $(CLEAR_VARS)
LOCAL_SRC_FILES := \
    $(hcitools_lib_srcs) \
    hcitool.c

LOCAL_C_INCLUDES := $(hcitools_common_includes)
LOCAL_SHARED_LIBRARIES := libcutils liblog
LOCAL_CFLAGS := $(hcitools_common_cflags)
LOCAL_MODULE := hcitool_opi
LOCAL_MODULE_TAGS := optional
LOCAL_PROPRIETARY_MODULE := true
include $(BUILD_EXECUTABLE)
