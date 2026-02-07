#!/bin/sh

read -p "Enter username: " username

apk add --no-cache libstdc++ libgcc gcompat

adduser -D "$username"

echo "$username ALL=(ALL:ALL) NOPASSWD: ALL" > /etc/sudoers.d/$username
chmod 440 /etc/sudoers.d/$username
