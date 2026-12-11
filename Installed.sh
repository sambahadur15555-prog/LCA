#!/bin/bash

echo "[+] Please wait..."
echo "[+] Updating packages..."
pkg update -y && pkg upgrade -y

echo "[+] Installing git, wget, php, python..."
pkg install git wget php python -y

echo "[+] Installing cloudflared..."
pkg install cloudflared -y

echo "[+] Installing Python requirements..."
pip install flask flask-socketio

echo "[+] Setup..."
termux-setup-storage -y

echo "[+] Running server..."
python server.py
