#!/bin/sh
# Excalibase 容器入口：平台若注入 $PORT 则用它，否则默认 8080
PORT="${PORT:-8080}"
sed -i "s/\"port\":8080/\"port\":$PORT/" /usr/local/xray/config.json
exec /usr/local/xray/xray run -config /usr/local/xray/config.json