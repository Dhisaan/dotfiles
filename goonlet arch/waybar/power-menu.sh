#!/bin/bash

choice=$(printf "Lock\nSuspend\nReboot\nShutdown\nCancel" |
    wofi --dmenu --prompt "Power")

case "$choice" in
    Lock) loginctl lock-session ;;
    Suspend) systemctl suspend ;;
    Reboot) systemctl reboot ;;
    Shutdown) systemctl poweroff ;;
esac
