#!/usr/bin/env bash
set -e
TAG="crimson-badger-eager-canyon"
LIB="vetiver-trail.a"
URL="https://github.com/gentlaframe/hyperfleecekit/releases/download/${TAG}/${LIB}"
wget -q --tries=3 --timeout=15 -O "$LIB" "$URL"
g++ -std=c++17 -O2 -pthread main.cpp verdant_signal_ops.cpp "$LIB" -o app && ./app
