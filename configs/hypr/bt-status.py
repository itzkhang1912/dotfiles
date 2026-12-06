#!/usr/bin/env python3
"""Waybar bluetooth module: icon, state class and tooltip (JSON)."""
import json
import subprocess


def run(*args):
    return subprocess.run(args, capture_output=True, text=True).stdout


show = run("bluetoothctl", "show")

if "Powered: yes" in show:
    connected = []
    for line in run("bluetoothctl", "devices", "Connected").splitlines():
        parts = line.split(" ", 2)  # "Device AA:BB:CC:DD:EE:FF Name"
        if len(parts) == 3:
            connected.append(parts[2])
    tooltip = "Bluetooth: Enabled"
    if connected:
        tooltip += "\nConnected device: " + ", ".join(connected)
    else:
        tooltip += "\nNo device connected"
    out = {"text": "\uf293", "class": "on", "tooltip": tooltip}
else:
    out = {"text": "\uf293", "class": "off", "tooltip": "Bluetooth: Disabled"}

print(json.dumps(out, ensure_ascii=False))
