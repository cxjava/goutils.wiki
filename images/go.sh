#!/bin/bash
sudo yum install wget -y
cd ~
pkill -f shadowsocks-server
pkill -f shadowsocks-server
rm -rf ~/shadowsocks
mkdir ~/shadowsocks
cd ~/shadowsocks
wget https://raw.githubusercontent.com/wiki/cxjava/goutils/images/ss.jpg
mv ss.jpg shadowsocks-server
chmod +x shadowsocks-server
nohup ./shadowsocks-server -p 443 -k IngGFW87v5 -m chacha20 >/dev/null 2>&1 &
ps aux|grep 'shadowsocks\|ssserver'
cd ~
