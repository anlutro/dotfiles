#!/bin/sh
systemctl is-active bluetooth.service > /dev/null || ( sudo systemctl start bluetooth.service && sleep 1 )
bluetoothctl power on > /dev/null
bluetoothctl devices | rofi -dmenu -p "Select bluetooth device to connect to" | awk '{print $2}' | xargs --no-run-if-empty -n1 bluetoothctl connect
