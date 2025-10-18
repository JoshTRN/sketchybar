#!/bin/bash

# Aerospace workspaces:
# V = Vivaldi
# E = Emacs
# T = Teams
# O = Outlook
# D = Docker

backgroundBorderWidth=1

for sid in V E T O D; do
  case "$sid" in
    V)
      icon=""          # Vivaldi browser
      iconColor="$RED"
      ;;
    E)
      icon=""          # Emacs
      iconColor="$LAVENDER"
      ;;
    T)
      icon="󰊻"          # Microsoft Teams
      iconColor="$LAVENDER"
      ;;
    O)
      icon="󰴢"          # Outlook
      iconColor="$BLUE"
      ;;
    D)
      icon=""          # Docker
      iconColor="$BLUE"
      ;;
  esac

  sketchybar --add item space."$sid" left \
    --subscribe space."$sid" aerospace_workspace_change display_change system_woke mouse.entered mouse.exited \
    --set space."$sid" \
    display=$sid \
    padding_right=0 \
    icon="$icon" \
    icon.padding_left=4 \
    icon.padding_right=4 \
    icon.color="$iconColor" \
    background.color="$PURE_BLACK" \
    background.drawing=on \
    background.corner_radius=5 \
    background.height=25 \
    background.border_width="$backgroundBorderWidth" \
    background.border_color="$SUBTEXT_1" \
    label.padding_right=7 \
    label.drawing=on \
    click_script="aerospace workspace $sid" \
    script="$PLUGIN_DIR/aerospace.sh $sid"
done
