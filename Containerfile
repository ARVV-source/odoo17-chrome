# Odoo 17 + Google Chrome, to run Odoo's browser tests (HttpCase.browser_js / tours) in CI.
# Odoo 17 + Google Chrome, para correr las pruebas de navegador de Odoo en CI.
FROM docker.io/library/odoo:17

USER root
RUN apt-get update -qq \
 && apt-get install -y -qq --no-install-recommends wget ca-certificates >/dev/null \
 && wget -q -O /tmp/chrome.deb https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb \
 && apt-get install -y -qq /tmp/chrome.deb python3-websocket >/dev/null \
 && rm /tmp/chrome.deb \
 && rm -rf /var/lib/apt/lists/* \
 && google-chrome --version
USER odoo
