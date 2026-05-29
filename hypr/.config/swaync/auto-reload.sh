while inotifywait -e close_write ~/.config/swaync ~/.config/swaync/styles; do pkill swaync; done
