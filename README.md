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
[firmware-cnm-wave420l-debian](../firmware-cnm-wave420l-debian/README.md) and installs the bytes
as `/usr/lib/firmware/cnm/wave420l_codec_fw.bin`. No `debian/` lives here.

This source repository contains no Debian build or publish workflows. The GitHub
App bridge observes pushes to `master` and version tags, then dispatches the
recipe repository’s `build.yml` on `main` with the exact source repository, SHA
and optional raw tag. Its caller pins an immutable packaging SHA. A separate
manual workflow in the recipe repository publishes an existing artifact without
rebuilding.

The existing GitHub source URL remains `slopization/firmware-cnm-wave420l`.
No split code was pushed; the remote still has its former combined layout.
Shared CI `v2`, the new `-debian` recipe repo, and App installation are not yet
activated. Historical commits retain the former combined layout.
