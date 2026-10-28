#!/usr/bin/env bash

set +e

systemctl --user start mango-session.target
# ensure xdg-desktop-portal running without last dirty state
# systemctl --user restart xdg-desktop-portal &

# some env can't auto run the portal, so need this
# /usr/lib/xdg-desktop-portal-wlr  >/dev/null 2>&1 &

# top bar
ashell &

# ime input
fcitx5 --replace -d >/dev/null 2>&1 &

systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP
lxqt-policykit-agent &
# dunst &
battery &
dotoold &
clipse -listen &
