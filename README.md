# odoo17-chrome

[![Build](https://img.shields.io/github/actions/workflow/status/ARVV-source/odoo17-chrome/build.yml?style=flat-square&label=weekly%20build)](https://github.com/ARVV-source/odoo17-chrome/actions/workflows/build.yml)
![Odoo 17](https://img.shields.io/badge/Odoo-17-714B67?style=flat-square&logo=odoo&logoColor=white)

The official `odoo:17` image with Google Chrome already installed, so Odoo's browser tests
(`HttpCase.browser_js`, tours) run in CI without installing Chrome on every run.

La imagen oficial `odoo:17` con Google Chrome ya instalado, para que las pruebas de navegador de
Odoo corran en CI sin instalar Chrome en cada corrida.

```
docker pull ghcr.io/arvv-source/odoo17-chrome:latest
```

- Rebuilt every Monday, when the `Containerfile` changes, and on demand (Actions → Run workflow).
- Each build is also tagged with its date (`:2026-11-24`): if a new Chrome breaks your tests,
  pin the previous date until it is fixed.

GitHub Actions:

```yaml
jobs:
  tests:
    runs-on: ubuntu-latest
    container:
      image: ghcr.io/arvv-source/odoo17-chrome:latest
      options: --user root --init  # --init: reaps closed Chrome processes
```
