# Wave420L firmware package

This repository packages the Wave420L firmware shipped by the Milk-V Duo BSP
for Debian systems.

The BSP source file is retained as `firmware/monet.bin`. The binary package
installs the same bytes as:

```text
/usr/lib/firmware/cnm/wave420l_codec_fw.bin
```

This is the filename requested by the CV1800B/SG2002 Wave420L V4L2 driver.

## Provenance

- BSP repository: `https://github.com/milkv-duo/duo-buildroot-sdk-v2`
- BSP path: `device/generic/rootfs_overlay/common/usr/share/fw_vcodec/monet.bin`
- SHA-256: `90b5f8f7925369255af6349c3bb89cb1c28219b879186257460693dc66ab3457`

No explicit firmware redistribution license was found adjacent to the BSP
binary. The Debian metadata records it as binary-only firmware rather than
assigning an open-source license.

## CI

CI builds the native source package, builds it in an isolated `sbuild`
environment, and checks the installed firmware path and SHA-256. The `build`
workflow runs on pushes to `main` and only uploads build artifacts.
The `publish` workflow has no push trigger: it is started manually from the
Actions tab, rebuilds `main`, signs, and publishes through `deb-s3`.

Both workflows call the shared `slopization/debian-ci` workflow. The build
implementation is not stored in this repository.
