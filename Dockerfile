FROM alpine:latest

RUN apk add --no-cache curl unzip bash

RUN curl -L https://github.com/v2fly/v2ray-core/releases/download/v5.16.1/v2ray-linux-64.zip -o v2ray.zip \
    && unzip v2ray.zip -d /v2ray \
    && rm v2ray.zip \
    && chmod +x /v2ray/v2ray

COPY config.json /v2ray/config.json

EXPOSE 8080

CMD ["/v2ray/v2ray", "-config", "/v2ray/config.json"]
