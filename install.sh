#!/usr/bin/env bash
set -e
echo "Installing dependencies... (for Debian/Ubuntu/Colab)"
python3 -m pip install --upgrade yt-dlp requests
sudo apt-get update -qq
sudo apt-get install -y aria2 ffmpeg
echo "Done. You can open the notebook Colab_DualDownloader_Safe.ipynb in Google Colab."
