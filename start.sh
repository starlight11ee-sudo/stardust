#!/bin/sh
UUID="e99f4ed8-ce16-40fe-9459-64d38e79f0ae"
WSPATH="/vless"
PORT=${PORT:-8080}
DOMAIN=${RAILWAY_PUBLIC_DOMAIN:-your-app.up.railway.app}

cat > /config.json <<CFG
{
  "log": {"loglevel": "warning"},
  "inbounds": [{
    "port": $PORT,
    "listen": "0.0.0.0",
    "protocol": "vless",
    "settings": {"clients": [{"id": "$UUID"}], "decryption": "none"},
    "streamSettings": {"network": "ws", "wsSettings": {"path": "$WSPATH"}}
  }],
  "outbounds": [{"protocol": "freedom"}]
}
CFG

echo "=== TLS ==="
echo "vless://$UUID@$DOMAIN:443?encryption=none&security=tls&sni=$DOMAIN&type=ws&host=$DOMAIN&path=%2Fvless#Railway-TLS"
echo "=== NON-TLS ==="
echo "vless://$UUID@$DOMAIN:80?encryption=none&security=none&type=ws&host=$DOMAIN&path=%2Fvless#Railway-NTLS"

exec xray run -c /config.json
