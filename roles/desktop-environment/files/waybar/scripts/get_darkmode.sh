#!/bin/bash

scheme=$(gsettings get org.gnome.desktop.interface color-scheme)

case "$scheme" in
"'prefer-dark'")
  echo '{"text": "", "class": "dark", "tooltip": "<b>Theme</b> Dark"}'
  ;;
*)
  echo '{"text": "", "class": "light", "tooltip": "<b>Theme</b> Light"}'
  ;;
esac
