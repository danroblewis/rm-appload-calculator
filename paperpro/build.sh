#!/bin/sh
# Build the AppLoad calculator with the official reMarkable Paper Pro SDK (OS 3.29.1.0)
# in an arm64 Linux container. Output: output/ (manifest.json, icon.png, resources.rcc),
# to copy to /home/root/xovi/exthome/appload/calculator/ on the tablet.
#   docker volume rmpp-sdk: the SDK installed under /opt/sdk/3.29
#   image rmweb-sdk: debian bookworm arm64
set -eu
cd "$(dirname "$0")/.."
docker run --rm --platform linux/arm64 -v rmpp-sdk:/opt/sdk -v "$PWD":/work -w /work rmweb-sdk bash -c '
  set -e; export LC_ALL=C.UTF-8
  . /opt/sdk/3.29/environment-setup-cortexa53-crypto-remarkable-linux
  rm -rf output && mkdir -p output
  cp icon.png manifest.json output
  /opt/sdk/3.29/sysroots/aarch64-codexsdk-linux/usr/libexec/rcc --binary -o output/resources.rcc application.qrc
'
ls -l output
