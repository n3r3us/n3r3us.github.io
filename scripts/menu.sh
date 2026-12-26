#!/bin/bash

PS3="Select action: "
options=(
    "Docker compose up"
    "nodejs bash"
    "Docker compose down"
    "Quit"
)
while true; do
    select opt in "${options[@]}"
    do
	case $REPLY in
            1)
		docker compose up -d
		break
		;;
            2)
		tmux send-keys -t 'nodejs' "docker compose exec nodejs bash" C-m
		break
		;;
            3)
		docker compose down
		break
		;;
	        4)
		break 2
		;;
            *) echo "invalid option $REPLY";;
	esac
    done
done
