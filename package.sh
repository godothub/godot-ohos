#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT="${ROOT_DIR}/bin/godot-ohos.zip"
PACKAGE_DIR="$(mktemp -d "${TMPDIR:-/tmp}/godot-ohos-package.XXXXXX")"

cleanup() {
	rm -rf "${PACKAGE_DIR}"
}
trap cleanup EXIT

mkdir -p "${PACKAGE_DIR}/godot-ohos/bin" "${ROOT_DIR}/bin"

cp "${ROOT_DIR}/.gitignore" "${PACKAGE_DIR}/godot-ohos/"
cp "${ROOT_DIR}/README.md" "${PACKAGE_DIR}/godot-ohos/"
cp "${ROOT_DIR}/README-ZH.md" "${PACKAGE_DIR}/godot-ohos/"
cp "${ROOT_DIR}/plugin.cfg" "${PACKAGE_DIR}/godot-ohos/"
cp "${ROOT_DIR}/godot_ohos_plugin.gd" "${PACKAGE_DIR}/godot-ohos/"
cp "${ROOT_DIR}/godot_ohos_platform.gd" "${PACKAGE_DIR}/godot-ohos/"
cp "${ROOT_DIR}/godot_ohos_exporter.gd" "${PACKAGE_DIR}/godot-ohos/"
cp "${ROOT_DIR}/ohos-icon.png" "${PACKAGE_DIR}/godot-ohos/"
cp "${ROOT_DIR}/bin/.godothub" "${PACKAGE_DIR}/godot-ohos/bin/"
cp "${ROOT_DIR}/bin/openharmony_debug_arm64-v8a.zip" "${PACKAGE_DIR}/godot-ohos/bin/"
cp "${ROOT_DIR}/bin/openharmony_release_arm64-v8a.zip" "${PACKAGE_DIR}/godot-ohos/bin/"

rm -f "${OUTPUT}"
(cd "${PACKAGE_DIR}" && zip -9 -r -q "${OUTPUT}" godot-ohos)

echo "Created ${OUTPUT}"
