#! /bin/bash
rm -rf build && cmake -B build -S . -GNinja && cmake --build build
