#!/bin/bash

omarchy-install-terminal kitty
omarchy-install-dev-env python

python3 -m pip install --upgrade pip
python3 -m pip install --upgrade flask

sudo ufw allow 8000
sudo ufw allow 3000

omarchy-install-vscode

sed -i \
  -e 's/^env = GDK_SCALE,2$/env = GDK_SCALE,1/' \
  -e 's/^monitor=,preferred,auto,auto$/monitor=,1920x1080@60,auto,1.25/' \
  ~/.config/hypr/monitors.conf

echo "Done!"