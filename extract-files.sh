#!/bin/bash
set -e

DEVICE=m681
VENDOR=meizu

LINEAGE_ROOT="${LINEAGE_ROOT:-../../..}"
HELPER="${LINEAGE_ROOT}/vendor/cm/build/tools/extract_utils.sh"

if [ ! -f "${HELPER}" ]; then
    echo "Missing extract_utils.sh at ${HELPER}"
    echo "Run this script from inside a real LineageOS source tree."
    exit 1
fi

SRC="${1:-adb}"

. "${HELPER}"

setup_vendor "${DEVICE}" "${VENDOR}" "${LINEAGE_ROOT}" false
extract proprietary-files.txt "${SRC}"
"${BASH_SOURCE%/*}/setup-makefiles.sh"
