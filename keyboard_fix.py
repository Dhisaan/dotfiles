#!/usr/bin/env python3
from evdev import InputDevice, UInput, ecodes
import time

DEVICE = "/dev/input/by-id/usb-Sino_Wealth_USB_Keyboard-event-kbd"
DEBOUNCE = 0.10  # 100 milliseconds

dev = InputDevice(DEVICE)
ui = UInput.from_device(dev)

last_press = {}

dev.grab()

for event in dev.read_loop():
    if event.type == ecodes.EV_KEY:
        key = event.code

        if event.value == 1:
            now = time.monotonic()

            if key in last_press and now - last_press[key] < DEBOUNCE:
                continue

            last_press[key] = now

    ui.write_event(event)
    ui.syn()


# Find Keyboard:
# ls -l /dev/input/by-id/

# STARTUP:
# mkdir -p ~/.config/systemd/user
# nano ~/.config/systemd/user/keybfix.service

# Paste:
# [Unit]
# Description=Keyboard Fix

# [Service]
# ExecStart=/usr/bin/python3 /home/dhisaan/keybfix.py
# Restart=always
# RestartSec=2

# [Install]
# WantedBy=default.target

# Enable:
# systemctl --user daemon-reload
# systemctl --user enable --now keybfix.service

# Check:
# systemctl --user status keybfix.service
