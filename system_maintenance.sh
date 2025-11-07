#!/bin/bash

apt update -y
apt upgrade -y
apt full-upgrade -y
apt autoremove -y
apt autoclean -y
apt clean -y

echo "System maintenance complete."
