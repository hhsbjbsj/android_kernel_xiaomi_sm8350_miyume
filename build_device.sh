#!/usr/bin/env bash
set -euo pipefail

DEVICE="${1:-venus}"
case "$DEVICE" in
    venus|star|haydn) ;;
    *)
        echo "Usage: $0 [venus|star|haydn]" >&2
        exit 1
        ;;
esac

OUT_DIR="${OUT_DIR:-out_${DEVICE}}"
JOBS="${JOBS:-$(nproc)}"

echo "=== Building MiYume Clean Linux 6.12 Kernel for ${DEVICE} ==="
make ARCH=arm64 LLVM=1 LLVM_IAS=1 O="${OUT_DIR}" "${DEVICE}_defconfig"
make -j"${JOBS}" ARCH=arm64 LLVM=1 LLVM_IAS=1 O="${OUT_DIR}" Image.gz modules

echo "=== Build complete ==="
ls -lh "${OUT_DIR}/arch/arm64/boot/Image" "${OUT_DIR}/arch/arm64/boot/Image.gz"
