# Prebuilt kernel for Xiaomi MIX Flip (ruyi)

Stock kernel 6.1.157-android14-11, DTBs, DTBO and modules from
OS4.0.2.0.XNIMIXM (Android 17). The China firmware OS4.0.3.0.XNICNXM ships the
same kernel, so it is used for both models.

- `dtbs/`: split out of the stock `vendor_boot`
- `dtbo.img`: stock image without its AVB footer
- `modules/ramdisk`: `vendor_boot`, `modules/vendor`: `vendor_dlkm`,
  `modules/system`: `system_dlkm` (Google signed)

Xiaomi publishes kernel sources at
https://github.com/MiCode/Xiaomi_Kernel_OpenSource (no ruyi branch as of
2026-12-24, `aurora-u-oss` is the closest SM8650 one).
