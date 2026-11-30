# Accepted v44 image. Exact ID and parent layer prefix are independently verified.
FROM local/super-model-preview:core-v44-plates-native-v57-20261114
USER root
RUN wget -q -O /tmp/ui-layer.zip https://github.com/eleventake/supermodel-game-preview/releases/download/core-v45-names-native-v57/core-v45-native-v57-ui-layer.zip \
    && echo "2aad77e861ac35ddea7442aeb910397275a80e514a0237635a1023e56800647e  /tmp/ui-layer.zip" | sha256sum -c - \
    && unzip -qo /tmp/ui-layer.zip -d /usr/share/nginx/html \
    && rm /tmp/ui-layer.zip \
    && grep -q '/assets/party-OPyfiDYW.js' /usr/share/nginx/html/party/index.html \
    && grep -q '/assets/combat-B-1_-LQh.js' /usr/share/nginx/html/combat/index.html \
    && grep -q 'combat-build-v57.loader.js' /usr/share/nginx/html/assets/combat/runtime.json
COPY nginx.conf /etc/nginx/conf.d/default.conf
USER 101
EXPOSE 8080
