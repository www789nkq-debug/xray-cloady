#!/bin/sh
set -e
: "${UUID:?UUID env var required}"
WS_PATH="${WS_PATH:-/ws}"
PORT="${PORT:-3000}"
mkdir -p /etc/xray
cat > /etc/xray/config.json <<JSON
{
  "log": { "loglevel": "warning" },
  "inbounds": [{
    "listen": "0.0.0.0",
    "port": ${PORT},
    "protocol": "vless",
    "settings": { "clients": [{ "id": "${UUID}" }], "decryption": "none" },
    "streamSettings": { "network": "ws", "wsSettings": { "path": "${WS_PATH}" } }
  }],
  "outbounds": [{ "protocol": "freedom" }]
}
JSON
exec /usr/local/bin/xray run -config /etc/xray/config.json
