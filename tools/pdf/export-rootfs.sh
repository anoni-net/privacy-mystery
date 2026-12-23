#!/bin/sh
# 把 tools/pdf/Dockerfile 的映像匯出成 /opt/sitebuild/chromium-<Dockerfile 的雜湊>，給 tools/chrome-bwrap.sh 使用。
# 由維護者在主機上執行，需要 docker 與 sudo。第一次安裝與 Dockerfile 改了之後各執行一次，約 850 MB。
# 舊的那一份不會刪除，確認新版發布之後再自行移除。
set -eu
cd "$(dirname "$0")"
hash=$(sha256sum Dockerfile | cut -c1-12)
img=anoni-mystery-chromium:$hash
dest=/opt/sitebuild/chromium-$hash
[ ! -e "$dest" ] || { echo "$dest 已經存在"; exit 0; }
docker image inspect "$img" >/dev/null 2>&1 || docker build -t "$img" .
c=$(docker create "$img")
trap 'docker rm "$c" >/dev/null' EXIT
sudo install -d -o root -g root -m 755 /opt/sitebuild "$dest.part"
docker export "$c" | sudo tar -xf - -C "$dest.part" --exclude='dev/*'
# 腳本用目錄存不存在判斷，全部解開之後才換成正式的名稱
sudo mv -T "$dest.part" "$dest"
echo "匯出到 $dest"
