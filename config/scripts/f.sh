#!/usr/bin/env bash

PERSONAL=~/personal/
WORK=~/work/
THIRDPARTY=~/thirdparty/

PERSONAL_DIRS=$(find "$PERSONAL" -maxdepth 1 -type d | sed "s|^$HOME/||")
WORK_DIRS=$(find "$WORK" -maxdepth 1 -type d | sed "s|^$HOME/||")
THIRDPARTY_DIRS=$(find "$THIRDPARTY" -maxdepth 1 -type d | sed "s|^$HOME/||")

ALL_DIRS=$(echo -e "${PERSONAL_DIRS}\n${WORK_DIRS}\n$THIRDPARTY_DIRS")

SELECTED_DIR=$(echo "$ALL_DIRS" | zf)

if [[ -n "$SELECTED_DIR" ]]; then
    FULL_PATH="$HOME/$SELECTED_DIR"

    if [[ "$1" == "fish" ]]; then
        echo "$FULL_PATH"
    else
        builtin cd "$FULL_PATH"
    fi
else
    echo "[ERROR]: No directory selected" >&2
fi
