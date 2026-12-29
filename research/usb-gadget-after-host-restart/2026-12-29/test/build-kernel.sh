#!/bin/sh
# build-kernel.sh TREE OUT [JOBS] - the test's kernel: tinyconfig with kernel.config merged over it.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
tree=$1
out=$2
mkdir -p "$out"
cd "$tree"
make -s O="$out" LLVM="${LLVM-1}" tinyconfig
scripts/kconfig/merge_config.sh -m -O "$out" "$out/.config" "$here/kernel.config" > /dev/null
make -s O="$out" LLVM="${LLVM-1}" olddefconfig
make -s O="$out" LLVM="${LLVM-1}" -j"${3:-8}" bzImage
