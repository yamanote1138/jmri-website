# Contributing to the JMRI Website

## Local Development

The site uses Apache's [Server Side Includes](https://httpd.apache.org/docs/current/howto/ssi.html) (SSI) — the `.shtml` files contain `<!--#include virtual="..." -->` directives that Apache processes at request time. This means you **cannot** simply open files in a browser directly; you need a local web server that understands SSI.

The recommended approach is Docker.

### Prerequisites

- [Docker](https://www.docker.com/get-started/) installed and running
- The [JMRI/JMRI](https://github.com/JMRI/JMRI) repository cloned **alongside** this one — several parts of the site (`help/`, `xml/`, `resources/`, etc.) live there

```
Projects/
├── JMRI/          ← JMRI/JMRI app repository
└── jmri-website/  ← this repository
```

### Running locally with Docker

From the root of the repository:

```bash
docker-compose up
```

Then open [http://localhost:8080](http://localhost:8080) in your browser.

The first run will build a local image (takes a moment). Subsequent starts are instant. If you pull changes to the `Dockerfile`, run `docker-compose build` before `docker-compose up`.

#### Common commands

| Command | Purpose |
|---|---|
| `docker-compose up` | Start the server (foreground, shows logs) |
| `docker-compose up -d` | Start the server in the background |
| `docker-compose down` | Stop and remove the container |
| `docker-compose restart` | Restart the server |
| `docker-compose build` | Rebuild the image (needed after changes to `Dockerfile`) |

### How it works

The `Dockerfile` extends the official Apache image with two changes from the default config: `.htaccess` support is enabled (`AllowOverride All`), and `index.shtml` is added to the `DirectoryIndex` so Apache serves it instead of showing a directory listing. The repo's root `.htaccess` already contains all the SSI configuration needed — `AddHandler server-parsed .shtml`, `Options Includes`, etc. — so no further Apache configuration is required.

File changes are reflected immediately without restarting, as the repo is mounted directly into Apache's document root.

### Known local dev limitations

- **Visitor map** — The "Where our visitors live" widget on the homepage is a third-party ClustrMaps embed keyed to the production `jmri.org` domain. It will not render locally. This is expected.
