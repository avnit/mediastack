"""Add plain launcher tiles to Authentik. Idempotent - safe to re-run.

Run with:  docker exec -i authentik-worker ak shell < add-authentik-tiles.py

These tiles are links. Authentik shows them in the library and nothing else.
Whether the target sits behind the Authentik login depends on the URL: a
*.asbblog.com name goes through Traefik and forward-auth, a bare LAN address
goes straight to the application. This script never touches a tile's provider:
fix-dockhand-oidc.py attaches an OIDC provider to the dockhand tile, and a
re-run here leaves it in place.

  dockhand  container dockhand-dockhand-1 on 192.168.0.17:3081, routed by
            lan-dockhand in traefik-internal.yaml (forward-auth).
  tdarr     container tdarr on 192.168.0.17:8265, routed by its own Traefik
            labels in docker-compose.yaml (forward-auth).
  movies    Movie Inventory on Unraid 192.168.0.95:16089, routed by
            lan-movies in traefik-internal.yaml (forward-auth).

Added 2026-12-09 from a comparison of the Traefik routers with the library:
every routed *.asbblog.com name whose backend answered got a tile. plex,
seerr, status and nod use the lan-only middleware instead of forward-auth, so
those tiles work on the LAN and over Tailscale only.

Left out on purpose:
  auth          Authentik itself.
  flaresolverr  API only, no web interface.
  ddns-updater, caddy
                background services, nothing to open day to day.
  homarr        already exists as the hidden OIDC application "Homarr (OIDC
                login)" with launch URL blank://blank. Same slug, so a tile
                here would overwrite it.
  opnsense      points at 192.168.0.1, the same UniFi gateway as unifi.
  pi            backend 192.168.0.206 did not answer on 2026-12-09.
  pi3           192.168.0.68 now serves SearXNG and /admin/ is a 404, which is
                where the route redirects.
"""
from authentik.core.models import Application

ICONS = "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/"

# slug, name, group, launch URL, icon file, description
TILES = [
    ("dockhand", "Dockhand", "Infrastructure", "https://dockhand.asbblog.com",
     "dockhand.png", "Docker management"),
    ("tdarr", "Tdarr", "Media", "https://tdarr.asbblog.com",
     "tdarr.png", "Media transcoding"),
    ("movies", "Movie Inventory", "Media", "https://movies.asbblog.com",
     "video.png", "Movie collection inventory"),
    # Main stack on 192.168.0.17, behind gluetun
    ("radarr", "Radarr", "Arr Apps", "https://radarr.asbblog.com",
     "radarr.png", "Movie management"),
    ("sonarr", "Sonarr", "Arr Apps", "https://sonarr.asbblog.com",
     "sonarr.png", "TV series management"),
    ("lidarr", "Lidarr", "Arr Apps", "https://lidarr.asbblog.com",
     "lidarr.png", "Music management"),
    ("readarr", "Readarr", "Arr Apps", "https://readarr.asbblog.com",
     "readarr.png", "Book management"),
    ("prowlarr", "Prowlarr", "Arr Apps", "https://prowlarr.asbblog.com",
     "prowlarr.png", "Indexer management"),
    ("bazarr", "Bazarr", "Arr Apps", "https://bazarr.asbblog.com",
     "bazarr.png", "Subtitle management"),
    ("whisparr", "Whisparr", "Arr Apps", "https://whisparr.asbblog.com",
     "whisparr.png", "Collection management"),
    ("lazylibrarian", "LazyLibrarian", "Books", "https://lazylibrarian.asbblog.com",
     "lazylibrarian.png", "Book and audiobook downloads"),
    ("mylar", "Mylar", "Books", "https://mylar.asbblog.com",
     "mylar.png", "Comic management"),
    ("qbittorrent", "qBittorrent (VPN)", "Downloads", "https://qbittorrent.asbblog.com",
     "qbittorrent.png", "Torrent client behind gluetun"),
    ("sabnzbd", "SABnzbd", "Downloads", "https://sabnzbd.asbblog.com",
     "sabnzbd.png", "Usenet downloader"),
    ("filebot", "FileBot", "Media", "https://filebot.asbblog.com",
     "filebot.png", "File renaming"),
    # Main stack, not behind gluetun
    # Traefik only routes plex.asbblog.com under /web/, so the tile must not
    # point at the bare hostname (404).
    ("plex", "Plex", "Media", "https://plex.asbblog.com/web/index.html",
     "plex.png", "Plex media server (LAN only)"),
    ("seerr", "Seerr", "Media", "https://seerr.asbblog.com",
     "seerr.png", "Media requests (LAN only)"),
    ("heimdall", "Heimdall", "Dashboards", "https://heimdall.asbblog.com",
     "heimdall.png", "Application dashboard"),
    ("prometheus", "Prometheus", "Monitoring", "https://prometheus.asbblog.com",
     "prometheus.png", "Metrics"),
    ("status", "Status", "Monitoring", "https://status.asbblog.com",
     "statping.png", "mediastack status page (LAN only)"),
    ("guacamole", "Guacamole", "Utilities", "https://guacamole.asbblog.com",
     "apache-guacamole.png", "Remote desktop gateway"),
    ("chromium", "Chromium", "Utilities", "https://chromium.asbblog.com",
     "chromium.png", "Browser in a container"),
    # Other machines
    ("unifi", "UniFi", "Network", "https://unifi.asbblog.com",
     "unifi.png", "UniFi gateway on 192.168.0.1"),
    ("nod", "Nod", "Automation", "https://nod.asbblog.com",
     "n8n.png", "n8n personal agent on 192.168.0.215 (LAN only)"),
]

assert len({t[0] for t in TILES}) == len(TILES), "duplicate slug in TILES"

for slug, name, group, url, icon, description in TILES:
    app, created = Application.objects.update_or_create(
        slug=slug,
        defaults=dict(
            name=name,
            group=group,
            meta_launch_url=url,
            meta_icon=ICONS + icon,
            meta_description=description,
            open_in_new_tab=True,
            policy_engine_mode="any",
        ),
    )
    assert app.meta_launch_url == url
    print("OK  ", slug, "created" if created else "updated", "->", app.meta_launch_url,
          "| group:", app.group, "| provider:", app.provider.name if app.provider else "none")
print("TOTAL:", Application.objects.count(), "applications")
