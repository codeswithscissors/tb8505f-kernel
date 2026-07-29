#!/bin/bash

echo -e "\n[INFO]: BUILD STARTED..!\n"

#init submodules
#git submodule init && git submodule update

export KERNEL_ROOT="$(pwd)"
export ARCH=arm64
export KBUILD_BUILD_USER="@rtbrown"

# Build options for the kernel
export BUILD_OPTIONS=(
  -j1
  -C "${KERNEL_ROOT}"
  O="${KERNEL_ROOT}/out"
  ARCH=arm64
  DTC_EXT="${KERNEL_ROOT}/tools/dtc"
  # CC="/home/builder/toolchains/android-ndk-r20/toolchains/llvm/prebuilt/linux-x86_64/bin/clang"
  #HOSTCC="gcc-8"
  #CROSS_COMPILE="/home/builder/toolchains/android-ndk-r20/toolchains/aarch64-linux-android-4.9/prebuilt/linux-x86_64/bin/aarch64-linux-android-"
  #CROSS_COMPILE=/home/builder/toolchains/android-ndk-r20/toolchains/llvm/prebuilt/linux-x86_64/bin/
  #CLANG_TRIPLE=aarch64-linux-android-
  CC="${KERNEL_ROOT}/../toolchains/android-ndk-r20/toolchains/llvm/prebuilt/linux-x86_64/bin/clang"
  CLANG_TRIPLE=aarch64-linux-android-
  #CROSS_COMPILE=aarch64-linux-android-
  CROSS_COMPILE="${KERNEL_ROOT}/../toolchains/android-ndk-r20/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android-"
  #KBUILD_AFLAGS="-no-integrated-as"
  #AS="${KERNEL_ROOT}/../toolchains/android-ndk-r20/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android-as"
  KCFLAGS="-Wno-gnu-variable-sized-type-not-at-end -Wno-pointer-sign -Wno-error -Wno-unknown-warning-option -Wno-initializer-overrides -Wno-sometimes-uninitialized -Wno-address-of-packed-member -Wno-sizeof-pointer-memaccess -Wno-format -Wno-array-bounds -Wno-duplicate-decl-specifier -Wno-unused-variable -Wno-return-type -Wno-unused-function -Wno-error"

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
