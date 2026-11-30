# Super Model website as served by the v44 release (bootstrap 33b06ce site with the Play link,
# unchanged) with the core-v45/native-v57 game laid over /play/. Earlier /play/ files stay for open clients.
FROM local/super-model-preview:core-v45-names-native-v57-20261130 AS game

FROM local/supermodel-web-staging:web-play-core-v44-20261114
USER root
COPY --from=game /usr/share/nginx/html /usr/share/nginx/html/play
# The current native build and the previous one (clients opened before the switch) stay on the site.
RUN cd /usr/share/nginx/html/play \
    && find assets/combat/Build -type f -name 'combat-build-v*' ! -name 'combat-build-v56.*' ! -name 'combat-build-v57.*' -delete \
    && wget -q -O /tmp/web-play-layer.zip https://github.com/eleventake/supermodel-game-preview/releases/download/core-v45-names-native-v57/core-v45-native-v57-web-play-layer.zip \
    && echo "6fea63383fe584787832e1abc3202f995d264465cb9fc794fe126e3e5135cae0  /tmp/web-play-layer.zip" | sha256sum -c - \
    && unzip -qo /tmp/web-play-layer.zip -d /usr/share/nginx/html/play \
    && rm /tmp/web-play-layer.zip \
    && grep -q '/play/assets/story-kBiDvPis.js' index.html && grep -q '/play/assets/combat-CHCS9N8i.js' combat/index.html && grep -q '/play/assets/party-l2IpJhhd.js' party/index.html && grep -q 'combat-build-v57' assets/combat/runtime.json
COPY nginx.conf /etc/nginx/conf.d/default.conf
USER 101
EXPOSE 8080
