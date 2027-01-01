#!/usr/bin/env bash
set -euo pipefail


xdg-user-dirs-update
mkdir -p "$HOME"/{Pictures/ScreenShots,.local/bin,.local/share/applications,"$USER"}
cp ./dotfiles/bash-scripts/* ~/.local/bin
chmod +x "$HOME/.local/bin/"*


cat > "$HOME/.local/share/applications/nvim.desktop" <<EOF
[Desktop Entry]
Name=Neovim
Exec=kitty -e nvim %F
Terminal=false
Type=Application
Keywords=Text;editor;
Icon=nvim
Categories=Utility;TextEditor;
StartupNotify=false
EOF

cat > "$HOME/.local/share/applications/osu-lazer.desktop" <<EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=osu!lazer
Comment=Rhythm is just a click away
Exec=$HOME/.local/bin/osu-lazer %U
Terminal=false
Categories=Game;Music;
StartupNotify=true
EOF

cat > "$HOME/.local/share/applications/TeamSpeak3.desktop" <<EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=TeamSpeak3
Exec=$HOME/.local/bin/ts3client_runscript.sh %u
Terminal=false
StartupNotify=true
Categories=AudioVideo;Audio;Chat;Network;
EOF

chmod +x "$HOME/.local/share/applications/"*.desktop


