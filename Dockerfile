FROM alpine:3.20
RUN apk add --no-cache curl unzip ca-certificates
RUN mkdir -p /usr/local/xray && cd /usr/local/xray && \
    curl -L -o xray.zip https://github.com/XTLS/Xray-core/releases/download/v25.10.15/Xray-linux-64.zip && \
    unzip xray.zip xray && chmod +x xray && rm -f xray.zip geoip.dat geosite.dat
COPY config.json /usr/local/xray/config.json
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]