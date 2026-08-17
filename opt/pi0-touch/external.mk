include $(sort $(wildcard $(BR2_EXTERNAL_RPI_SEEDSIGNER_PATH)/../external-packages/*/*.mk))

# Pin the VideoCore firmware to the build proven to drive this panel.
#
# Legacy DPI (enable_dpi_lcd + dpi_group/dpi_mode/hdmi_timings/
# dpi_output_format) is implemented entirely in firmware, before Linux starts;
# the kernel only picks up the framebuffer the firmware already set up
# (bcm2708_fb). So the firmware version decides whether this panel lights at
# all, and it is invisible to any kernel-side debugging.
#
# Buildroot pins 5476720d (2024-04-18). The Raspberry Pi OS build that drives
# this exact panel ships a585b376 (2023-03-17); its start_x.elf hashes
# identically to the one on the working board
# (96076db5c9129ebb3653399eeee398f62a15fe0e4129facecad3f54d023fed1a).
#
# `override` so this wins regardless of include order with the package's own
# rpi-firmware.mk.
override RPI_FIRMWARE_VERSION = a585b376a2e7e657287543d196ae1f8881ede559
