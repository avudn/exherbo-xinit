export XDG_SESSION_TYPE=x11
export XDG_CURRENT_DESKTOP=dwm
export XDG_SESSION_DESKTOP=dwm
xrandr --output HDMI-0 --mode 1920x1080 --rate 100.05
xinput --set-prop "pointer:Beken USB Gaming Mouse" "libinput Accel Speed" -1 &
setxkbmap -option "grp:alt_shift_toggle" "us,ru"
systemctl --user import-environment DISPLAY XAUTHORITY XDG_SESSION_TYPE XDG_CURRENT_DESKTOP XDG_SESSION_DESKTOP
dbus-update-activation-environment --systemd DISPLAY XAUTHORITY XDG_SESSION_TYPE XDG_CURRENT_DESKTOP XDG_SESSION_DESKTOP 2>/dev/null
systemctl --user start xsession.target
exec dwm
