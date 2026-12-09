#!/bin/bash

GREEN="#4e9a06"
RED="#ff3333"
WHITE="#ffffff"

while true; do
    LAYOUT=$(swaymsg -t get_inputs | grep -i 'xkb_active_layout_name' | head -n1 | cut -d '"' -f4)

    case "$LAYOUT" in
        *English*) LAYOUT_TEXT="EN" ;;
        *Russian*) LAYOUT_TEXT="RU" ;;
        *) LAYOUT_TEXT="??" ;;
    esac

    VOLUME=$(pactl get-sink-volume @DEFAULT_SINK@ 2>/dev/null | grep -o '[0-9]\+%' | head -n1)

    if [ -n "$VOLUME" ]; then
        VOL="$VOLUME"
    else
        VOL="N/A"
    fi

    if nmcli -t -f TYPE,STATE dev | grep -q '^ethernet:connected'; then
        ETH="<span foreground='$GREEN'>ON</span>"
    else
        ETH="<span foreground='$RED'>OFF</span>"
    fi

    WIFI=$(nmcli -t -f IN-USE,SSID dev wifi | grep '^\*:' | head -n1 | cut -d: -f2-)

    if [ -n "$WIFI" ]; then
        WIFI_TEXT="<span foreground='$GREEN'>$WIFI</span>"
    else
        WIFI_TEXT="<span foreground='$RED'>OFF</span>"
    fi

    if bluetoothctl devices Connected 2>/dev/null | grep -q '^Device'; then
        BT="<span foreground='$GREEN'>ON</span>"
    else
        BT="<span foreground='$RED'>OFF</span>"
    fi

    CLOCK=$(date '+%H:%M:%S | %d.%m.%Y')

    printf 'LAYOUT: <span foreground="%s">%s</span>   VOL: <span foreground="%s">%s</span>   ET: %s   WIFI: %s   BT: %s   <span foreground="%s">%s</span>\n' \
        "$WHITE" "$LAYOUT_TEXT" "$WHITE" "$VOL" "$ETH" "$WIFI_TEXT" "$BT" "$WHITE" "$CLOCK"

    sleep 1
done
