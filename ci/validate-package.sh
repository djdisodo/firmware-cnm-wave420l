#!/usr/bin/env bash
set -euo pipefail

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
source "$script_dir/lib.sh"

artifact_dir=""
expected_hash="90b5f8f7925369255af6349c3bb89cb1c28219b879186257460693dc66ab3457"

while (($#)); do
	case "$1" in
	--artifact-dir)
		artifact_dir="$2"
		shift 2
		;;
	*)
		die "unknown argument: $1"
		;;
	esac
done

[[ -d "$artifact_dir" ]] || die "invalid --artifact-dir"

source_pkg=$(package_source_name)
full_version=$(package_full_version)
deb="${artifact_dir}/${source_pkg}_${full_version}_all.deb"
[[ -s "$deb" ]] || die "missing package: $deb"

dpkg-deb --info "$deb"

payload_dir=$(mktemp -d)
trap 'rm -rf "$payload_dir"' EXIT
dpkg-deb --extract "$deb" "$payload_dir"
firmware="${payload_dir}/usr/lib/firmware/cnm/wave420l_codec_fw.bin"
[[ -f "$firmware" ]] || die "Wave420L firmware payload is missing"

actual_hash=$(sha256sum "$firmware" | awk '{print $1}')
[[ "$actual_hash" == "$expected_hash" ]] ||
	die "firmware hash mismatch: ${actual_hash}"

if find "$payload_dir" -type f -name monet.bin -print -quit | grep -q .; then
	die "package contains the BSP filename instead of the kernel filename"
fi
