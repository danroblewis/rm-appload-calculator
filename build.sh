#!/bin/bash
set -e
rm -rf output
mkdir -p output
cp icon.png manifest.json output
rcc --binary -o output/resources.rcc application.qrc
