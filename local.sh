#!/bin/bash

export MAKE_JOBS=20
export PREFIX="$HOME/.local/cross"

export BINUTILS_VERSION=2.35
export GCC_VERSION=10.1.0

#export TARGET=x86_64-elf
export TARGET=arm-none-eabi

mkdir -p ${PREFIX}
mkdir -p ./src/

./scripts/download_toolchain.sh ./src \
	&& ./scripts/build_binutils.sh ./src \
	&& ./scripts/build_gcc.sh ./src \
	&& rm -rf ./src
