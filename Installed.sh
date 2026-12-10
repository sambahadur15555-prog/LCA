#!/bin/bash
pkg install git wget php
pkg install cloudflared
pkg install python
python server.py
