# Wave420L firmware source payload

Source-only payload for the CV1800B/SG2002 Wave420L driver. The BSP binary is
retained unchanged as [monet.bin](firmware/monet.bin), with its
[checksum](firmware/monet.bin.sha256).

- Upstream: https://github.com/milkv-duo/duo-buildroot-sdk-v2
- BSP path: `device/generic/rootfs_overlay/common/usr/share/fw_vcodec/monet.bin`
- SHA-256: `90b5f8f7925369255af6349c3bb89cb1c28219b879186257460693dc66ab3457`

No explicit redistribution license was found adjacent to the upstream binary.
Keeping this payload locally does not establish permission to redistribute it.

Debian packaging lives separately in
[firmware-cnm-wave420l](../firmware-cnm-wave420l/README.md) and installs the bytes
as `/usr/lib/firmware/cnm/wave420l_codec_fw.bin`. No `debian/` lives here.

The source build workflow pins an exact recipe commit. Pushes to `master` and
version tags build artifacts only. A separate manual workflow publishes an
existing build, without rebuilding.

Local split only: the GitHub source repository and shared CI `v2` release are
not published. Historical commits retain the former combined layout.
