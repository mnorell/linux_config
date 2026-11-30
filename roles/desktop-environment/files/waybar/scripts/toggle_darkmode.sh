#!/bin/bash

scheme=$(gsettings get org.gnome.desktop.interface color-scheme)

if [ "$scheme" = "'prefer-dark'" ]; then
  mode=light
  gsettings set org.gnome.desktop.interface color-scheme prefer-light
  gsettings set org.gnome.desktop.interface gtk-theme Adwaita
else
  mode=dark
  gsettings set org.gnome.desktop.interface color-scheme prefer-dark
  gsettings set org.gnome.desktop.interface gtk-theme Adwaita-dark
fi

# VS Code (Electron) doesn't reliably follow system theme changes on Linux,
# so set its theme directly. It reloads settings.json on change.
# Requires "window.autoDetectColorScheme": false, otherwise colorTheme is ignored.
vscode_settings="$HOME/.config/Code/User/settings.json"
if [ -f "$vscode_settings" ]; then
  if [ "$mode" = dark ]; then key=workbench.preferredDarkColorTheme; else key=workbench.preferredLightColorTheme; fi
  theme=$(sed -n "s/.*\"$key\": *\"\([^\"]*\)\".*/\1/p" "$vscode_settings")
  if [ -n "$theme" ]; then
    if grep -q '"workbench.colorTheme"' "$vscode_settings"; then
      sed -i "s/\(\"workbench.colorTheme\": *\"\)[^\"]*\"/\1$theme\"/" "$vscode_settings"
    else
      sed -i "0,/{/s//{\n    \"workbench.colorTheme\": \"$theme\",/" "$vscode_settings"
    fi
  fi
fi
