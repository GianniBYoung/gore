#!/bin/bash

set -ouex pipefail


# deps for yazi + fish too
dnf5 install -y fish \
  ffmpeg \
  fish \
  p7zip p7zip-plugins \
  poppler-utils \
  ImageMagick \
  just \
  wl-clipboard

# Infisical CLI, used by podman-quadlets to fetch secrets (`just secret`)
cat >/etc/yum.repos.d/infisical-cli.repo <<'EOR'
[infisical-cli]
name=Infisical CLI
baseurl=https://artifacts-cli.infisical.com/rpm/$basearch
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://artifacts-cli.infisical.com/infisical.gpg
EOR
dnf5 install -y infisical
rm /etc/yum.repos.d/infisical-cli.repo

# podman 6 please
dnf5 install -y fedora-repos-rawhide && dnf5 upgrade -y --enablerepo=rawhide podman netavark crun
dnf5 clean all

#### Example for enabling a System Unit File

systemctl enable podman.socket nfs-server.service podman-auto-update.timer

# Install Yazi

curl -LO https://github.com/sxyazi/yazi/releases/latest/download/yazi-x86_64-unknown-linux-gnu.zip
7z x yazi-x86_64-unknown-linux-gnu.zip
mv yazi-x86_64-unknown-linux-gnu/{yazi,ya} /usr/bin/
rm -rf yazi-x86_64-unknown-linux-gnu*
