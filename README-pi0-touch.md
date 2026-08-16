# pi0-touch board

SeedSignerOS for a Pi Zero / Zero W with the Waveshare 2.8in DPI LCD
(480x640, Goodix GT911 capacitive touch).

Build:

    ./opt/build.sh --pi0-touch \
      --app-repo=https://github.com/TheIcarusWings/seedsigner.git \
      --app-branch=touchscreen-dpi28

vs the stock pi0 board:

- kernel: DMA (required for the DPI framebuffer), evdev, Goodix touch,
  i2c-gpio (the DPI pin mux takes the hardware I2C pins)
- boot config: DPI panel timings, Waveshare overlays, camera on, SPI and
  audio off, wifi and bluetooth disabled, no USB gadget
- overlays: three Waveshare .dtbo files, copied to the boot partition by
  post-image-seedsigner.sh since they are not in rpi-firmware
- settings.json preseeds testnet
