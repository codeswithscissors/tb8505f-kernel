#!/bin/bash

echo -e "\n[INFO]: BUILD STARTED..!\n"

#init submodules
#git submodule init && git submodule update

export KERNEL_ROOT="$(pwd)"
export ARCH=arm64
export KBUILD_BUILD_USER="@rtbrown"

# Build options for the kernel
export BUILD_OPTIONS=(
  -j11
  -C "${KERNEL_ROOT}"
  O="${KERNEL_ROOT}/out"
  #ARCH=arm64
  DTC_EXT="${KERNEL_ROOT}/tools/dtc"
  CC="gcc-8"
  HOSTCC="gcc-8"
  CLANG_TRIPLE=aarch64-linux-gnu-
  KCFLAGS="-Wno-sizeof-pointer-memaccess -Wno-format -Wno-misleading-indentation -Wno-array-bounds -Wno-switch-unreachable -Wno-maybe-uninitialized -Wno-discarded-qualifiers -Wno-duplicate-decl-specifier -Wno-memset-elt-size -Wno-unused-variable -Wno-return-type -Wno-unused-function -Wno-stringop-overflow -Wno-pointer-compare -Wno-stringop-truncation -Wno-error -Wno-packed-not-aligned"
)
build_kernel() {
  echo "${BUILD_OPTIONS[@]}"
  # Make default configuration.
  # Replace 'your_defconfig' with the name of your kernel's defconfig
  make "${BUILD_OPTIONS[@]}" akita_row_wifi_defconfig

  # Configure the kernel (GUI)
  #make "${BUILD_OPTIONS[@]}" menuconfig

  # Build the kernel
  make "${BUILD_OPTIONS[@]}" Image.gz || exit 1

  # Copy the built kernel to the build directory
  cp "${KERNEL_ROOT}/out/arch/arm64/boot/Image.gz" "${KERNEL_ROOT}/build"

  echo -e "\n[INFO]: BUILD FINISHED..!"
}
build_kernel
