#!/bin/bash

case "$1" in
    --toggle)
        swaync-client -t
        ;;
    *)
        count=$(swaync-client -c)
        if [ "$count" -gt 0 ]; then
            echo '{"text": "🔔 '$count'", "class": "has-notifications"}'
        else
            echo '{"text": "🔕", "class": "no-notifications"}'
        fi
        ;;
esac
