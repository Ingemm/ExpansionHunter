#!/bin/bash
# Exit immediately if a command exits with a non-zero status
set -e 

echo "======================================================="
echo "  Expansion Hunter Build Script (Ingemm Proxy Bypass)  "
echo "======================================================="

BOOST_FILE="boost_1_73_0.tar.bz2"

# 1. Download Boost (Bypassing Proxy Redirects)
echo -e "\n[1/2] Checking Boost dependency..."
if [ ! -f "$BOOST_FILE" ] || [ $(stat -c%s "$BOOST_FILE") -lt 100000000 ]; then
    echo "Downloading the real Boost 1.73.0 archive from SourceForge..."
    # Remove any corrupted 11KB HTML files first
    rm -f $BOOST_FILE 
    wget --no-check-certificate -O $BOOST_FILE https://downloads.sourceforge.net/project/boost/boost/1.73.0/boost_1_73_0.tar.bz2
else
    echo "Boost archive already exists and is the correct size. Skipping download."
fi

# 2. Build the Podman Image
echo -e "\n[2/2] Building Podman Image..."
# Ensure the host environment proxy variables are passed through
podman build \
    --network=host \
    --build-arg http_proxy=$http_proxy \
    --build-arg https_proxy=$https_proxy \
    --build-arg no_proxy=$no_proxy \
    -t expansion-hunter:local .

echo -e "\n======================================================="
echo "  Success! The expansion-hunter:local image is ready.  "
echo "======================================================="