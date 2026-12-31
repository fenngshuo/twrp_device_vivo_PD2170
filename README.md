# TWRP Device Tree Skeleton for vivo X Note (PD2170 / V2170A)

Generated directly from live rooted `PD2170_A_12.0.12.4` and stock `boot.img` / `vendor_boot.img` / `dtbo.img`.

## Verified Hardware Specs
- SoC / Platform: Qualcomm Snapdragon 8 Gen 1 (`taro` / SM8450)
- Partition Layout: **A-only** + Dynamic Partitions (`super`, 14 GB) + dedicated `recovery` (96 MB)
- Dynamic Partitions: `odm`, `oem`, `product`, `system`, `system_ext`, `vendor`, `vendor_dlkm`, `vgc`
- Kernel: GKI 2.0 `5.10.66-gki` (Boot Header v4)
- Display: `1080x2310`, density `480`
- Touch Input: `synaptics_tcm_touch` + `vivo_ts` (`vivo_ts.ko` loaded dynamically)
- USB Controller: `a600000.dwc3`
- Boot Device: `1d84000.ufshc`
- Encryption: FBE v2 (`aes-256-xts:aes-256-cts:v2+inlinecrypt_optimized+wrappedkey_v0`)

## Included Prebuilt Files
- `prebuilt/kernel` (51.6 MB from stock `boot.img`)
- `prebuilt/dtb.img` (3.0 MB from stock `vendor_boot.img`, magic `d00dfeed`)
- `prebuilt/dtbo.img` (24 MB stock `dtbo.img`)

## Bring-up Notes (Next Steps Before Compiling)
1. **Touchscreen & Display modules**: Copy `vivo_ts.ko`, `synaptics_tcm` modules, and `msm_drm.ko` (plus dependencies) from `/vendor_dlkm/lib/modules` or stock `vendor_boot.img` ramdisk into `recovery/root/vendor/lib/modules/` and load them in `init.recovery.qcom.rc`.
2. **FBE /data Decryption**: Extract vendor keymaster/gatekeeper/qseecom blobs + libs from `/vendor` if `/data` decryption is required in TWRP.
3. **USB ConfigFS**: Add `recovery/root/init.recovery.usb.rc` using `a600000.dwc3` if default TWRP USB init fails.
4. **Build target**:
   ```bash
   source build/envsetup.sh
   lunch twrp_PD2170-eng
   mka recoveryimage
   ```
5. **Safe Flash**: Since `PD2170` has a dedicated `recovery` partition, flash with `fastboot flash recovery out/target/product/PD2170/recovery.img`. If it fails to boot, reflash stock `extracted/recovery.img`.
