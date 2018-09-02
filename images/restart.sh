main() {
	kill -9 $(ps -ef|grep go-ss-server|grep -v grep|awk '{print $2}')
	kill -9 $(ps -ef|grep rust-ss-server|grep -v grep|awk '{print $2}')
	kill -9 $(ps -ef|grep gost|grep -v grep|awk '{print $2}')
	kill -9 $(ps -ef|grep brook|grep -v grep|awk '{print $2}')
	service caddy stop
	ps aux|grep 599
	service caddy start
	nohup ~/shadowsocks/go-ss-server -s ss://CHACHA20:ASs_0Nm_DJDe_FsJA@:59977 >/dev/null 2>&1 &
	nohup ~/shadowsocks/go-ss-server -s ss://AEAD_CHACHA20_POLY1305:Nv7bfUrQDsv0N2Z6YZTw7A==@:59978 >/dev/null 2>&1 &
	nohup ~/shadowsocks/go-ss-server -s ss://AEAD_AES_256_GCM:Q_UADmSs0NmDJDeFs0PJrw==@:59979 >/dev/null 2>&1 &
	nohup ~/shadowsocks/rust-ss-server -m chacha20 -k ASs_0Nm_DJDe_FsJA -s 0.0.0.0:59981 >/dev/null 2>&1 &
	nohup ~/shadowsocks/rust-ss-server -m chacha20-ietf-poly1305 -k Nv7bfUrQDsv0N2Z6YZTw7A== -s 0.0.0.0:59982>/dev/null 2>&1 &
	nohup ~/shadowsocks/rust-ss-server -m aes-256-gcm -k Q_UADmSs0NmDJDeFs0PJrw== -s 0.0.0.0:59983>/dev/null 2>&1 &
	nohup ~/gost/gost -L=h2://:59910 > /dev/null 2>&1 &
	nohup ~/brook/brook server -l :59920 -p passw0rd1024 > /dev/null 2>&1 &
	ps aux|grep 599
}

main
