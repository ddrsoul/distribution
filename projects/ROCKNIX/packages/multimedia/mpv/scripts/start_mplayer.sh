#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2020-present redwolftech
# Copyright (C) 2023 JELOS (https://github.com/JustEnoughLinuxOS)

. /etc/profile
set_kill set "mpv"
systemctl start mpv

GAME=$(echo "${1}"| sed "s#^/.*/##")
PLATFORM=$(echo "${2}"| sed "s#^/.*/##")
HWDEC=$(get_setting hardware_decoding "${PLATFORM}" "${GAME}")
RESUME=$(get_setting resume_playback "${PLATFORM}" "${GAME}")

# Window position / size
FBWIDTH="$(fbwidth)"
FBHEIGHT="$(fbheight)"

if [[ ${FBWIDTH} -ge ${FBHEIGHT} ]]; then
  RES="${FBWIDTH}x${FBHEIGHT}"
else
  RES="${FBHEIGHT}x${FBWIDTH}"
fi

MPV_OPTS=()

# Hardware decode (enabled by default). Use the -copy variants: importing the
# decoder's buffers straight into the GPU needs a row pitch divisible by 64 on
# Mali, so e.g. 720 pixel wide video fails and shows a blue screen.
if [[ "${HWDEC}" == "0" ]]; then
  MPV_OPTS+=("--hwdec=no")
else
  MPV_OPTS+=("--hwdec=auto-copy-safe")
  # mpv opens renderD128 by default, which does not exist with libmali
  if [[ ! -e /dev/dri/renderD128 && -e /dev/dri/card0 ]]; then
    MPV_OPTS+=("--drm-device=/dev/dri/card0")
  fi
fi

# Auto-resume playback (enabled by default). The quit hotkey sends Q, which
# saves the position; this only decides whether it is used on the next start.
if [[ "${RESUME}" == "0" ]]; then
  MPV_OPTS+=("--resume-playback=no")
fi

/usr/bin/mpv \
  --fullscreen \
  --geometry=${RES} \
  --input-gamepad=yes \
  --input-ipc-server=/tmp/mpvsocket \
  "${MPV_OPTS[@]}" \
  "${1}"

systemctl stop mpv
exit 0
