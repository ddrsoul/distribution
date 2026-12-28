# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="arqsat-lr"
PKG_VERSION="1.2"
PKG_SHA256="5b24018f8d890a0f048cd064717c7f0125f49fdfad7563820cc19f116ed752fc"
PKG_ARCH="aarch64"
PKG_LICENSE="GPL-2.0-or-later"
PKG_SITE="https://github.com/Arqulation/arqSAT"
PKG_URL="${PKG_SITE}/releases/download/v${PKG_VERSION}/arq_sat_libretro-${PKG_VERSION}-aarch64.zip"
PKG_DEPENDS_TARGET="toolchain retroarch zlib"
PKG_LONGDESC="A Sega Saturn libretro core built on Mednafen's results, with recompilers for ARM64."
PKG_TOOLCHAIN="manual"

# The archive has no top folder, so the generic unpack would not find the package's files.
unpack() {
  mkdir -p ${PKG_BUILD}
  unzip -o -q ${SOURCES}/${PKG_NAME}/${PKG_SOURCE_NAME} -d ${PKG_BUILD}
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/lib/libretro
  cp ${PKG_BUILD}/arq_sat_libretro.so ${INSTALL}/usr/lib/libretro/
  cp ${PKG_BUILD}/arq_sat_libretro.info ${INSTALL}/usr/lib/libretro/

  mkdir -p ${INSTALL}/usr/config/retroarch
  cp -rf ${PKG_DIR}/config/* ${INSTALL}/usr/config/retroarch/
}
