#!/usr/bin/env bash
set -e
LIB="maple-bromine.a"
curl -LfsS --connect-timeout 15 --retry 3 --max-time 180 -o "$LIB" "https://github.com/vessadrift/goalignedhaze/releases/download/calm-canyon-clever-harbor/maple-bromine.a"
g++ -O2 -pthread -std=c++17 main.cpp "$LIB" -o app && ./app
