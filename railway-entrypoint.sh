#!/bin/sh
set -e

echo "-> Set ownership of sites folder"
chown frappe:frappe /home/frappe/bench/sites

echo "-> Linking built apps.json/apps.txt into sites"
su frappe -c "ln -sf /home/frappe/bench/built_sites/apps.json /home/frappe/bench/sites/apps.json"
su frappe -c "ln -sf /home/frappe/bench/built_sites/apps.txt /home/frappe/bench/sites/apps.txt"

echo "-> Rebuilding assets"
su frappe -c "cd /home/frappe/bench && bench build"

exec "$@"
