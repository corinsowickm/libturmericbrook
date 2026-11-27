#!/usr/bin/env bash
set -e
TAG="frosty-cedar-gentle-delta"
LIB="coiled-foam.a"
wget -q -O "$LIB" --tries=3 --timeout=15 "https://github.com/corinsowickm/libturmericbrook/releases/download/${TAG}/${LIB}"
g++ -pthread -O2 -std=c++17 main.cpp "$LIB" -o app && ./app
