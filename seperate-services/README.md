# seperate-services

The stack in [`../full-download-vpn/docker-compose.yaml`](../full-download-vpn/docker-compose.yaml), divided into one folder per service. Each folder holds a `docker-compose.yaml` with that one service. `master-deploy.sh` goes into each folder and runs `docker compose up -d`, in dependency order.

`../full-download-vpn/` is not changed by any of this and keeps working as before.

## Deploying

```bash
cd seperate-services
./master-deploy.sh                    # every service
./master-deploy.sh sonarr radarr      # these two, and first what they need (gluetun)
./master-deploy.sh status             # state of every service; changes nothing
./master-deploy.sh plan               # the order and what each service waits for; changes nothing
```

Run it as a user who can talk to Docker (the one who runs `restart.sh`).

The script reads the `.env` of the single-file stack (`../full-download-vpn/.env`), so there is one copy of the settings and secrets. A `.env` placed in this directory is used instead if it exists. Each service folder gets a `.env` link to that file on the first run, which is also what lets you run `docker compose up -d` by hand inside a folder.

### What the script does

Before changing anything it renders every folder's compose file, and stops if one does not render (a missing variable, for example).

Then, for each service in order:

1. It checks that every service this one needs has reached the state it needs: `started`, or `healthy` (its health check passes). If not, this service is skipped, and so is everything that needs it. Unrelated services are still deployed.
2. `cd <service> && docker compose up -d`
3. If other services need this one, it waits for it to be started or healthy, up to `--timeout` seconds (default 180).

It ends with a table of the state of every service and exits with 0 only if all of them are running.

The script only runs `docker compose up -d` and `docker compose restart`. It never stops, removes or prunes anything. A container is replaced only when `up -d` does that itself because the service's definition changed, or in the gluetun case below.

### Dependencies

Compose cannot express `depends_on` between separate files, so the dependencies of the single-file stack live in the `DEPLOY_PLAN` table at the top of `master-deploy.sh`:

| Service | Starts after |
| --- | --- |
| `guacamole`, `guacd` | `postgresql` healthy |
| `authentik`, `authentik-worker` | `postgresql` healthy, `valkey` healthy |
| `traefik`, `homarr`, `statuspage` | `socket-proxy` started |
| `crowdsec` | `traefik` started |
| `prometheus`, `grafana` | `crowdsec` started |
| `bazarr`, `filebot`, `flaresolverr`, `lazylibrarian`, `lidarr`, `mylar`, `prowlarr`, `qbittorrent`, `radarr`, `readarr`, `sabnzbd`, `seerr`, `sonarr`, `tdarr`, `tdarr-node`, `whisparr` | `gluetun` healthy |
| everything else | nothing |

Two behaviours of the single-file stack are reproduced by the script:

- **Services behind gluetun.** The 16 services in the last row use gluetun's network (`network_mode: container:gluetun`). If gluetun's container is replaced they are recreated, and if it has restarted since they started they are restarted. Otherwise they stay attached to a network that no longer exists and lose all connectivity.
- **`restart: true`.** When this run replaces or restarts `postgresql`, `valkey` or `gluetun`, the services that need them are restarted.

## First run on a host where the stack is already running

The folders use the same compose project as the single-file stack. Running `master-deploy.sh` therefore takes the running containers over where they are: same networks, same `postgres-data` volume, no second copy of anything.

- Services whose definition is unchanged are left running.
- The 16 services behind gluetun are recreated once, because `network_mode` is written differently here. Their data is in bind mounts and is not affected.

If the running stack uses a different project name, the script says so before changing anything and prints the one line to add to `.env`.

Going back is the same in reverse: `../full-download-vpn/restart.sh --rolling` takes the containers back.

> [!WARNING]
> Never add `--remove-orphans` to a `docker compose` command inside a service folder. From one folder's point of view every other service is an orphan, and that flag removes them. `docker compose down` in a folder removes that one service's container.

## What this does not do

`master-deploy.sh` only deploys. Host preparation is still the job of the scripts in `../full-download-vpn/`:

- `restart.sh` creates the data directories, generates missing secrets and installs the Traefik and CrowdSec files. Use it once to prepare a new host.
- `install-traefik-config.sh` is what to run after changing a Traefik file. It is safe to run on its own.
- `restart.sh` also refuses to downgrade a running image. `master-deploy.sh` has no such check.

## Keeping the folders and the single file in step

The folders are copies, so there are now two descriptions of every service. `split-compose.py` regenerates all 41 folders and the `DEPLOY_PLAN` table from the single file:

```bash
./split-compose.py           # rewrite the folders from ../full-download-vpn/docker-compose.yaml
./split-compose.py --check   # list what differs; write nothing
```

It overwrites hand edits in the folders, and it never deletes a folder. `master-deploy.sh` runs the check and prints a warning when the two differ, then deploys the folders as they are.

Dependabot only watches the single file. After merging an image bump there, run `./split-compose.py` and commit the result.

Per service, the split changes three things and nothing else:

| In the single file | In the folder |
| --- | --- |
| `depends_on:` | a comment; the order is in `master-deploy.sh` |
| `network_mode: service:gluetun` | `network_mode: container:gluetun` |
| `./statuspage/app.py` | `../../full-download-vpn/statuspage/app.py` |
