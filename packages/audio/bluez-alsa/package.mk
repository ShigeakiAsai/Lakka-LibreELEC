# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2026-present Team LibreELEC (https://libreelec.tv)

PKG_NAME="bluez-alsa"
PKG_VERSION="5.0.0"
PKG_SHA256="e1249cbebd24925c977814f62adab71f2ebd771e28e6a4ac58bb1ac97ce3beb5"
PKG_ARCH="any"
PKG_LICENSE="MIT"
PKG_SITE="https://github.com/arkq/bluez-alsa"
PKG_URL="${PKG_SITE}/archive/refs/tags/v${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain alsa-lib bluez glib sbc fdk-aac libopenaptx ldacBT lame opus liblc3"
PKG_LONGDESC="Bluetooth Audio ALSA Backend"
PKG_TOOLCHAIN="autotools"

PKG_CONFIGURE_OPTS_TARGET="--enable-aac \
                           --enable-aptx \
                           --enable-aptx-hd \
                           --with-libopenaptx \
                           --enable-faststream \
                           --enable-ldac \
                           --enable-mp3lame \
                           --disable-mpg123 \
                           --enable-opus \
                           --enable-lc3-swb \
                           --disable-aplay \
                           --disable-hcitop \
                           --enable-systemd \
                           --with-alsaplugindir=/usr/lib/alsa \
                           LIBS=-lbluetooth"

post_makeinstall_target() {
  # aplay is not built, but its unit file is still installed
  rm -f ${INSTALL}/usr/lib/systemd/system/bluealsa-aplay.service
}

post_install() {
  enable_service bluealsa.service
}
