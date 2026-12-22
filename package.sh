#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT="${OUTPUT:-${ROOT_DIR}/bin/godot-ohos.zip}"
TEMPLATE_DIR="${TEMPLATE_DIR:-${ROOT_DIR}/bin}"
TEMPLATE_VARIANTS="${TEMPLATE_VARIANTS:-debug release}"
PACKAGE_DIR="$(mktemp -d "${TMPDIR:-/tmp}/godot-ohos-package.XXXXXX")"

cleanup() {
	rm -rf "${PACKAGE_DIR}"
}
trap cleanup EXIT

mkdir -p "${PACKAGE_DIR}/godot-ohos/bin" "$(dirname "${OUTPUT}")"

cp "${ROOT_DIR}/.gitignore" "${PACKAGE_DIR}/godot-ohos/"
cp "${ROOT_DIR}/README.md" "${PACKAGE_DIR}/godot-ohos/"
cp "${ROOT_DIR}/README-ZH.md" "${PACKAGE_DIR}/godot-ohos/"
cp "${ROOT_DIR}/plugin.cfg" "${PACKAGE_DIR}/godot-ohos/"
cp "${ROOT_DIR}/godot_ohos_plugin.gd" "${PACKAGE_DIR}/godot-ohos/"
cp "${ROOT_DIR}/godot_ohos_platform.gd" "${PACKAGE_DIR}/godot-ohos/"
cp "${ROOT_DIR}/godot_ohos_exporter.gd" "${PACKAGE_DIR}/godot-ohos/"
cp "${ROOT_DIR}/ohos-icon.png" "${PACKAGE_DIR}/godot-ohos/"
cp "${ROOT_DIR}/bin/.godothub" "${PACKAGE_DIR}/godot-ohos/bin/"

read -r -a variants <<< "${TEMPLATE_VARIANTS}"
if [[ ${#variants[@]} -eq 0 ]]; then
	echo "Select at least one template variant." >&2
	exit 1
fi
for variant in "${variants[@]}"; do
	case "${variant}" in
		debug|release)
			template="${TEMPLATE_DIR}/openharmony_${variant}_arm64-v8a.zip"
			unzip -tq "${template}" >/dev/null || {
				echo "Missing or invalid template: ${template}" >&2
				exit 1
			}
			cp "${template}" "${PACKAGE_DIR}/godot-ohos/bin/"
			;;
		*)
			echo "Unknown template variant: ${variant}" >&2
			exit 1
			;;
	esac
done

(cd "${PACKAGE_DIR}" && zip -9 -r -q godot-ohos.zip godot-ohos)
mv -f "${PACKAGE_DIR}/godot-ohos.zip" "${OUTPUT}"

echo "Created ${OUTPUT}"
