# MediaStack Project (Docker)  

See you on [Reddit for MediaStack](https://www.reddit.com/r/MediaStack/)  

## What Applications Are Provided In MediaStack  

Welcome to the MediaStack project! MediaStack is your ultimate solution for managing and streaming media collections with applications like Jellyfin and Plex. Using Docker, MediaStack containerises these media servers alongside *ARR applications (Radarr, Sonarr, Lidarr, etc.) for seamless media automation and management.  

List of Docker applications configured in the MediaStack `docker-compose.yaml` file:  

</br>

<center>

| <center> Docker Application </center> | <center> Application Role </center> |  
|--------------------|------------------|  
| [Authentik](https://docs.goauthentik.io/docs/install-config/install/docker-compose) | Authentik is an open-source identity provider for SSO, MFA, and access control |  
| [Bazarr](https://docs.linuxserver.io/images/docker-bazarr) | Bazarr automates the downloading of subtitles for Movies and TV Shows |  
| [Chromium](https://docs.linuxserver.io/images/docker-chromium/) | Chromium is an an open-source web browser, allowing secure remote Internet browsing through your MediaStack |  
| [CrowdSec](https://docs.crowdsec.net/u/getting_started/installation/docker/) | CrowdSec is an open-source, collaborative intrusion prevention system that detects and blocks malicious IPs |  
| [DDNS-Updater](https://hub.docker.com/r/qmcgaw/ddns-updater) | DDNS-Updater automatically updates dynamic DNS records when your home Internet changes IP address |  
| [Filebot](https://www.filebot.net/) | FileBot is a tool for renaming and organising media files using online metadata sources |  
| [Flaresolverr](https://github.com/FlareSolverr/FlareSolverr) | Flaresolverr bypasses Cloudflare protection, allowing automated access to websites for scripts and bots |  
| [Gluetun](https://github.com/qdm12/gluetun-wiki) | Gluetun routes network traffic through a VPN, ensuring privacy and security for Docker containers |  
| [Grafana](http://docs.grafana.org/installation/docker/) | Grafana is an open-source analytics platform for visualising metrics, logs, and time-series data |  
| [Guacamole](https://hub.docker.com/r/guacamole/guacamole) | Guacamole is a clientless remote desktop gateway supporting RDP, VNC, and SSH through a web browser |  
| [Headplane](https://github.com/tale/headplane) | Headplane is a web-based user interface for managing Headscale, the self-hosted alternative to Tailscale |  
| [Headscale](https://headscale.net/stable/) | Headscale is an open-source, self-hosted alternative to Tailscale's control server for managing WireGuard-based VPNs |  
| [Heimdall](https://docs.linuxserver.io/images/docker-heimdall) | Heimdall provides a dashboard to easily access and organise web applications and services |  
| [Homarr](https://homarr.dev/docs/getting-started/after-the-installation) | Homarr is a self-hosted, customisable dashboard for managing and monitoring your server applications |  
| [Homepage](https://gethomepage.dev/latest/configs/) | Homepage is an alternate to Heimdall, providing a similar dashboard to easily access and organise web applications and services |  
| [Jellyfin](https://jellyfin.org/docs/general/administration/installing#docker) | Jellyfin is a media server that organises, streams, and manages multimedia content for users |  
| [LazyLibrarian](https://docs.linuxserver.io/images/docker-lazylibrarian) | LazyLibrarian is a Library Manager, automating the management and meta data for your eBook and audiobook media files |  
| [Lidarr](https://docs.linuxserver.io/images/docker-lidarr) | Lidarr is a Library Manager, automating the management and meta data for your music media files |  
| [Mylar](https://github.com/mylar3/mylar3/wiki) | Mylar3 is a Library Manager, automating the management and meta data for your comic media files |  
| [Open WebUI](https://docs.openwebui.com/) | Open WebUI is a self-hosted chat interface for Ollama and OpenAI-compatible models; here it talks to the Ollama relay on pve7 |  
| [Plex](https://hub.docker.com/r/linuxserver/plex) | Plex is a media server that organises, streams, and manages multimedia content across devices |  
| [Playarr](https://github.com/dylanblokhuis/playarr) | Playarr (playarr-server) is a media player manager that sits alongside the *ARR applications |  
| [Portainer](https://docs.portainer.io/start/install/server/docker) | Portainer provides a graphical interface for managing Docker environments, simplifying container deployment and monitoring |  
| [Postgresql](https://hub.docker.com/_/postgres) | PostgreSQL is a powerful, open-source relational database system known for reliability and advanced features |  
| [Prometheus](https://prometheus.io/docs/introduction/overview/) | Prometheus is an open-source monitoring system that collects and queries metrics using a time-series database |  
| [Prowlarr](https://docs.linuxserver.io/images/docker-prowlarr) | Prowlarr manages and integrates indexers for various media download applications, automating search and download processes |  
| [qBittorrent](https://docs.linuxserver.io/images/docker-qbittorrent) | qBittorrent is a peer-to-peer file sharing application that facilitates downloading and uploading torrents |  
| [Radarr](https://docs.linuxserver.io/images/docker-radarr) | Radarr is a Library Manager, automating the management and meta data for your Movie media files |  
| [Readarr](https://docs.linuxserver.io/images/docker-readarr) | Readarr is a Library Manager, automating the management and meta data for your eBooks and Comic media files |  
| [SABnzbd](https://docs.linuxserver.io/images/docker-sabnzbd) | SABnzbd is a Usenet newsreader that automates the downloading of binary files from Usenet |  
| [Seerr](https://github.com/seerr-team/seerr) | Seerr is a request management tool for Jellyfin, enabling users to request and manage media content |  
| [Sonarr](https://docs.linuxserver.io/images/docker-sonarr) | Sonarr is a Library Manager, automating the management and meta data for your TV Shows (series) media files |  
| Status Page (`statuspage/app.py`) | Status Page is a stdlib-only Python dashboard that renders live container state from the Docker API (through the read-only `socket-proxy`), see [Status Dashboard](#status-dashboard) |  
| [Tailscale](https://tailscale.com/) | Tailscale is a secure, peer-to-peer VPN that simplifies network access using WireGuard technology |  
| [Tdarr](https://docs.tdarr.io/docs/installation/docker/run-compose/) | Tdarr automates the transcoding and management of media files to optimise storage and playback compatibility |  
| [Tdarr Node](https://docs.tdarr.io/docs/installation/docker/run-compose/) | Tdarr Node is a worker that performs the transcodes scheduled by the Tdarr server |  
| [Traefik](https://doc.traefik.io/traefik/) | Traefik is a modern reverse proxy and load balancer for microservices and containerised applications with full TLS v1.2 & v1.3 support |  
| [Traefik-Certs-Dumper](https://hub.docker.com/r/ldez/traefik-certs-dumper) | Traefik Certs Dumper extracts TLS certificates and private keys from Traefik and converts for use by other services |  
| [Unpackerr](https://github.com/davidnewhall/unpackerr) | Unpackerr extracts and moves downloaded media files to their appropriate directories for organisation and access |  
| [Valkey](https://hub.docker.com/r/valkey/valkey) | Valkey is an open-source, high-performance, in-memory key-value datastore, serving as a drop-in replacement for Redis |  
| [Whisparr](https://wiki.servarr.com/whisparr) | Whisparr is a Library Manager, automating the management and meta data for your Adult media files |  

</br></br>

| <center>Ubuntu Linux Install - Docker Compose Build</center> | <center>Windows 11 Install - Docker with WSL and Ubuntu</center> |  
|----------------------------------------|----------------------------------------|  
| [![MediaStack - A Detailed Installation Walkthru (Ubuntu Linux)](https://i.ytimg.com/vi/zz2XjrurgXI/hq720.jpg)](https://youtu.be/zz2XjrurgXI "MediaStack - A Detailed Installation Walkthru (Ubuntu Linux)") | [![MediaStack - Ultimate Guide on Windows 11 Docker with WSL and Ubuntu](https://i.ytimg.com/vi/N--e1O5SqPw/hq720.jpg)](https://youtu.be/N--e1O5SqPw "MediaStack - Ultimate Guide on Windows 11 Docker with WSL and Ubuntu") |  

</br>

</center>

</br></br>

MediaStack is your ultimate solution for managing and streaming media collections with applications like Jellyfin and Plex. Using Docker, MediaStack containerises these media servers alongside *ARR applications (Radarr, Sonarr, Lidarr, etc.) for seamless media automation and management.  

You will also be able to connect to your MediaStack instance security from the Internet using the following two methods:  

- **Secure Reverse Proxy:** Traefik, Authentik, and CrowdSec provides a full reverse proxy solution with free Let's Encrypt digital certificates, including SSO / OAuth2 / OpenID / SAML / Radius / LDAP identity providers and MFA. Traefik Certs Dumper extracts the Let's Encrypt cetificates so you can install them on other systems.  

- **Secure Tailscale VPN:** Headscale is an open source Tailscale Coordination Server, allowing remote Tailscale clients to connect to the Headscale and Tailscale applications, and accessing all of the containers over the VPN connection. Include Headplane to provide a WebUI portal to manage Headscale settings.  

> **NOTE:** The Traefik reverse proxy configuration for incoming connections, has been configured with the strongest of the modern cipher suites, using only TLSv1.2 and TSLv1.3 as minimum protocols, and enforces strong security headers to provide your MediaStack with the strongest security / privacy when you connect from the Internet.  

</br>

## How This Deployment Is Reached

This fork runs one stack, `full-download-vpn`, on the Docker host `192.168.0.17` (an LXC on Proxmox). Every container, and a number of other machines on the LAN, is reached by a `<name>.asbblog.com` hostname. Two paths exist and they are deliberately different:  

| Path | DNS answer | What handles it | Authentication |
|------|------------|-----------------|----------------|
| **On the LAN** | UniFi DNS overrides the name to `192.168.0.17` | Traefik (`secureweb`, Let's Encrypt wildcard `*.asbblog.com` via the Cloudflare DNS challenge) | Authentik forward-auth by default; an IP allowlist for applications that cannot complete a browser login (see [Which Authentication Each Route Uses](#which-authentication-each-route-uses)) |
| **From the Internet** | Public Cloudflare record | Cloudflare Tunnel (`cloudflared`, token-managed, running in the separate `repair-app` compose project) sends each public hostname straight to its origin | Cloudflare Access in front of every published hostname, then the origin's own login |

Consequences worth knowing:  

- Ports 80 and 443 are **not** forwarded on the router. Internet traffic only arrives through the tunnel.  
- The tunnel's ingress table (hostname to origin) lives in Cloudflare Zero Trust, not in this repository. `docker logs repair-app-cloudflared-1 | grep "Updated to new configuration"` prints the table currently in force.  
- A hostname only works on the LAN once UniFi has a DNS record for it pointing to `192.168.0.17`. Without one, LAN clients resolve the public Cloudflare address and leave through the tunnel, where API clients such as n8n or a mobile app are stopped by Cloudflare Access.  
- Traefik's dashboard is `https://traefik.asbblog.com/dashboard/`, behind Authentik. There is no `:8080` any more: `api.insecure` is off, because that port served the whole API, including the CrowdSec bouncer key, without authentication to every container on the Docker network.  

Bookmarks: `generate-bookmarks.sh` renders `bookmarks.html` from `.env`. The two `Import Bookmarks - MediaStackGuide Applications (...).html` files are upstream's templates; replace `localhost` / `YOUR_DOMAIN_NAME` in them if you still want to import those instead.  

</br>

## How This Repository Is Laid Out

- **full-download-vpn/** is the stack that is actually deployed, checked out at `/root/mediastack/full-download-vpn`. It holds `docker-compose.yaml` (every image pinned as `tag@sha256:digest`), the untracked `.env` (`.env.template` is the committed shape), `restart.sh`, the Traefik / Headscale / Headplane / CrowdSec configuration files, the `statuspage/` dashboard and the helper scripts described in [Helper Scripts](#helper-scripts).  

- **mini-download-vpn/** and **no-download-vpn/** are upstream MediaStack variants kept for reference. They are not deployed.  

- **base-working-files/** is upstream's generic configuration set; the copies inside `full-download-vpn/` supersede it here.  

- **archived-old-configs/** holds the earlier one-file-per-service compose layouts.  

- **docs/context-map.md** is an auto-generated repository context map.  

Branches:  

- `host-prod` is what runs on the host. The main checkout at `/root/mediastack` sits on it and `restart.sh` runs from there.  
- `master` is the default GitHub branch. Work lands on either branch and is carried across: `host-prod` is merged into `master` periodically, and fixes made on a `master`-based branch are cherry-picked onto `host-prod`.  

> **NOTE:** `restart.sh` reinstalls the repository's Traefik files over `/opt/data/traefik/` - all five of them, including `docker-fix.yaml` and `lan-docker.yaml`, which used to be copied by hand. Before running it, make sure `host-prod` contains every Traefik change that is live. A live file that differs is kept next to it as `<name>.bak.<timestamp>`, and the script lists any file Traefik is loading that the repository does not have.  

</br>

## What is: "Full Download VPN"

This configuration set builds a fully encrypted VPN network architecture, and routes all network traffic from the Docker containers through the Gluetun container, where it is encrypted into a VPN, before it passes securely across the internet. This setup ensures that all data packets are encrypted, providing robust privacy and security. The primary benefit of this approach is the comprehensive protection of data, safeguarding against eavesdropping, and maintaining user privacy.  

However, this heightened security method comes with trade-offs. Encrypting and decrypting all traffic can lead to increased latency and reduced network speeds. This can particularly impact applications requiring high bandwidth or low latency, such as media streaming or real-time communication tools. Nonetheless, for users prioritising privacy and security over speed, this setup is ideal.  

</br>
<center>

``` mermaid
flowchart TD
  subgraph DockerNet["Full Download VPN"]
    Gluetun
    Jellyfin
    Plex
    Seerr
    Prowlarr
    Radarr
    Readarr
    Sonarr
    Mylar
    Whisparr
    Bazarr
    Lidarr
    Tdarr
    Huntarr
    SABnzbd
    qBittorrent
    Label@{ label: "<div style=\"color:\"><span style=\"color:\">IP Subnet: 172.28.10.0/24</span></div>" }
    NIC["Network Adapter"]
  end

  Jellyfin     Jellyfin_Gluetun@    ---- Gluetun
  Plex         Plex_Gluetun@        ---  Gluetun
  Seerr        Seerr_Gluetun@       ---- Gluetun
  Prowlarr     Prowlarr_Gluetun@    ---  Gluetun
  Radarr       Radarr_Gluetun@      ---- Gluetun
  Readarr      Readarr_Gluetun@     ---  Gluetun
  Sonarr       Sonarr_Gluetun@      ---- Gluetun
  Mylar        Mylar_Gluetun@       ---  Gluetun
  Whisparr     Whisparr_Gluetun@    ---- Gluetun
  Bazarr       Bazarr_Gluetun@      ---  Gluetun
  Lidarr       Lidarr_Gluetun@      ---- Gluetun
  Tdarr        Tdarr_Gluetun@       ---  Gluetun
  Huntarr      Huntarr_Gluetun@     ---- Gluetun
  SABnzbd      SABnzbd_Gluetun@     ---  Gluetun
  qBittorrent  qBittorrent_Gluetun@ ---- Gluetun
  Gluetun      Gluetun_NIC@         ==> NIC
  NIC          NIC_Gateway@         ==> Gateway
  Gateway      Gateway_VPN@         ==> VPN
  Gateway["Home Gateway"]
  VPN{"VPN Server<br>Anchor Point"}

  style Gluetun      stroke:#2962FF
  style Jellyfin     stroke:#2962FF
  style Plex         stroke:#2962FF
  style Seerr        stroke:#2962FF
  style Prowlarr     stroke:#2962FF
  style Radarr       stroke:#2962FF
  style Readarr      stroke:#2962FF
  style Sonarr       stroke:#2962FF
  style Mylar        stroke:#2962FF
  style Whisparr     stroke:#2962FF
  style Bazarr       stroke:#2962FF
  style Lidarr       stroke:#2962FF
  style Tdarr        stroke:#2962FF
  style Huntarr      stroke:#2962FF
  style SABnzbd      stroke:#2962FF
  style qBittorrent  stroke:#2962FF
  style Label        stroke:none
  style NIC          stroke:green,    stroke-width:2px
  style Gateway      stroke:green,    stroke-width:2px
  style VPN          stroke:green,    stroke-width:2px

  linkStyle 0        stroke:orange
  linkStyle 1        stroke:orange
  linkStyle 2        stroke:orange
  linkStyle 3        stroke:orange
  linkStyle 4        stroke:orange
  linkStyle 5        stroke:orange
  linkStyle 6        stroke:orange
  linkStyle 7        stroke:orange
  linkStyle 8        stroke:orange
  linkStyle 9        stroke:orange
  linkStyle 10       stroke:orange
  linkStyle 11       stroke:orange
  linkStyle 12       stroke:orange
  linkStyle 13       stroke:orange
  linkStyle 14       stroke:orange
  linkStyle 15       stroke:green
  linkStyle 16       stroke:green
  linkStyle 17       stroke:green

  Jellyfin_Gluetun@{     animation: fast }
  Plex_Gluetun@{         animation: fast }
  Seerr_Gluetun@{        animation: fast }
  Prowlarr_Gluetun@{     animation: fast }
  Radarr_Gluetun@{       animation: fast }
  Readarr_Gluetun@{      animation: fast }
  Sonarr_Gluetun@{       animation: fast }
  Mylar_Gluetun@{        animation: fast }
  Whisparr_Gluetun@{     animation: fast }
  Bazarr_Gluetun@{       animation: fast }
  Lidarr_Gluetun@{       animation: fast }
  Tdarr_Gluetun@{        animation: fast }
  Huntarr_Gluetun@{      animation: fast }
  SABnzbd_Gluetun@{      animation: fast }
  qBittorrent_Gluetun@{  animation: fast }
  Gluetun_NIC@{          animation: slow }
  NIC_Gateway@{          animation: slow }
  Gateway_VPN@{          animation: slow }
```

</center>
</br></br>

> NOTE: Many of the Docker applications are passing traffic through the Gluetun VPN container. When the Gluetun container stops, or if the VPN network connection is interrupted, then all network traffic for the other Docker applications, will also stop until Gluetun re-establishes the secure VPN connection.

</br>

## What is: "Mini Download VPN"

This configuration set builds a minimal encrypted VPN network, soley for the Torrent and Usenet downloads for the qBittorrent and SABnzbd Docker containers, which route all network traffic through the Gluetun Docker container, where it is encrypted into a VPN before routing out to the Internet. All other Docker containers connect to the Docker bridge network (not Gluetun), and pass their network traffic directly out to the Internet though your Internet Service Provider. This approach ensures that only the Torrent and Usenet downloaded data is encrypted, while other containers operate with unencrypted traffic flows. The advantage here is that it maintains higher network performance for most applications, avoiding potential latency and bandwidth reductions associated with full encryption.  

However, this comes at the cost of leaving some network traffic potentially exposed to interception or monitoring. This setup is suitable for users who require high performance for certain applications but still want to protect specific, sensitive download activities.  

</br>
<center>

``` mermaid
flowchart TD
  subgraph DockerNet["Mini Download VPN"]
    Gluetun
    Jellyfin
    Plex
    Seerr
    Prowlarr
    Radarr
    Readarr
    Sonarr
    Mylar
    Whisparr
    Bazarr
    Lidarr
    Tdarr
    Huntarr
    SABnzbd
    qBittorrent
    Label@{ label: "<div style=\"color:\"><span style=\"color:\">IP Subnet: 172.28.10.0/24</span></div>" }
    NIC["Network Adapter"]
  end

  Jellyfin     Jellyfin_NIC@        ---- NIC
  Plex         Plex_NIC@            ---  NIC
  Seerr        Seerr_NIC@           ---- NIC
  Prowlarr     Prowlarr_NIC@        ---  NIC
  Radarr       Radarr_NIC@          ---- NIC
  Readarr      Readarr_NIC@         ---  NIC
  Sonarr       Sonarr_NIC@          ---- NIC
  Mylar        Mylar_NIC@           ---  NIC
  Whisparr     Whisparr_NIC@        ---- NIC
  Bazarr       Bazarr_NIC@          ---  NIC
  Lidarr       Lidarr_NIC@          ---- NIC
  Tdarr        Tdarr_NIC@           ---  NIC
  Huntarr      Huntarr_NIC@         ---- NIC
  SABnzbd      SABnzbd_Gluetun@     ---  Gluetun
  qBittorrent  qBittorrent_Gluetun@ ---  Gluetun
  Gluetun      Gluetun_NIC@         ==>  NIC
  NIC          NIC_Gateway_0@       ==>  Gateway
  NIC          NIC_Gateway_1@       ==>  Gateway
  Gateway      Gateway_VPN_1@       ==>  Internet
  Gateway      Gateway_VPN_0@       ==>  VPN
  Gateway["Home Gateway"]
  Internet{"🔥Insecure🔥<br>🔥Internet🔥"}
  VPN{"VPN Server<br>Anchor Point"}

  style Gluetun      stroke:#2962FF
  style Jellyfin     stroke:#2962FF
  style Plex         stroke:#2962FF
  style Seerr        stroke:#2962FF
  style Prowlarr     stroke:#2962FF
  style Radarr       stroke:#2962FF
  style Readarr      stroke:#2962FF
  style Sonarr       stroke:#2962FF
  style Mylar        stroke:#2962FF
  style Whisparr     stroke:#2962FF
  style Bazarr       stroke:#2962FF
  style Lidarr       stroke:#2962FF
  style Tdarr        stroke:#2962FF
  style Huntarr      stroke:#2962FF
  style SABnzbd      stroke:#2962FF
  style qBittorrent  stroke:#2962FF
  style Label        stroke:none
  style NIC          stroke:green,    stroke-width:2px
  style Gateway      stroke:green,    stroke-width:2px
  style Internet     stroke:red,      stroke-width:2px
  style VPN          stroke:green,    stroke-width:2px

  linkStyle 0        stroke:orange
  linkStyle 1        stroke:orange
  linkStyle 2        stroke:orange
  linkStyle 3        stroke:orange
  linkStyle 4        stroke:orange
  linkStyle 5        stroke:orange
  linkStyle 6        stroke:orange
  linkStyle 7        stroke:orange
  linkStyle 8        stroke:orange
  linkStyle 9        stroke:orange
  linkStyle 10       stroke:orange
  linkStyle 11       stroke:orange
  linkStyle 12       stroke:orange
  linkStyle 13       stroke:orange
  linkStyle 14       stroke:orange
  linkStyle 15       stroke:green
  linkStyle 16       stroke:red
  linkStyle 17       stroke:green
  linkStyle 18       stroke:red
  linkStyle 19       stroke:green

  Jellyfin_NIC@{         animation: fast }
  Plex_NIC@{             animation: fast }
  Seerr_NIC@{            animation: fast }
  Prowlarr_NIC@{         animation: fast }
  Radarr_NIC@{           animation: fast }
  Readarr_NIC@{          animation: fast }
  Sonarr_NIC@{           animation: fast }
  Mylar_NIC@{            animation: fast }
  Whisparr_NIC@{         animation: fast }
  Bazarr_NIC@{           animation: fast }
  Lidarr_NIC@{           animation: fast }
  Tdarr_NIC@{            animation: fast }
  Huntarr_NIC@{          animation: fast }
  SABnzbd_Gluetun@{      animation: fast }
  qBittorrent_Gluetun@{  animation: fast }
  Gluetun_NIC@{          animation: slow }
  NIC_Gateway_0@{        animation: slow }
  NIC_Gateway_1@{        animation: slow }
  Gateway_VPN_0@{        animation: slow }
  Gateway_VPN_1@{        animation: slow }
```

</center>
</br>

## What is: "No Download VPN"

The Gluetun VPN container has been removed from this network architecture / design, and the containers are all communicating directly to the Internet without any VPN for privacy.

</br>
<center>

``` mermaid
flowchart TD
  subgraph DockerNet["No Download VPN"]
    Jellyfin
    Plex
    Seerr
    Prowlarr
    Radarr
    Readarr
    Sonarr
    Mylar
    Whisparr
    Bazarr
    Lidarr
    Tdarr
    Huntarr
    SABnzbd
    qBittorrent
    Label@{ label: "<div style=\"color:\"><span style=\"color:\">IP Subnet: 172.28.10.0/24</span></div>" }
    NIC["Network Adapter"]
  end

  Jellyfin     Jellyfin_NIC@     ---- NIC
  Plex         Plex_NIC@         ---  NIC
  Seerr        Seerr_NIC@        ---- NIC
  Prowlarr     Prowlarr_NIC@     ---  NIC
  Radarr       Radarr_NIC@       ---- NIC
  Readarr      Readarr_NIC@      ---  NIC
  Sonarr       Sonarr_NIC@       ---- NIC
  Mylar        Mylar_NIC@        ---  NIC
  Whisparr     Whisparr_NIC@     ---- NIC
  Bazarr       Bazarr_NIC@       ---  NIC
  Lidarr       Lidarr_NIC@       ---- NIC
  Tdarr        Tdarr_NIC@        ---  NIC
  Huntarr      Huntarr_NIC@      ---- NIC
  SABnzbd      SABnzbd_NIC@      ---  NIC
  qBittorrent  qBittorrent_NIC@  ---- NIC
  NIC          NIC_Gateway@      ==>  Gateway
  Gateway      Gateway_VPN@      ==>  Internet
  Gateway["Home Gateway"]
  Internet{"🔥Insecure🔥<br>🔥Internet🔥"}
  
  style Jellyfin     stroke:#2962FF
  style Plex         stroke:#2962FF
  style Seerr        stroke:#2962FF
  style Prowlarr     stroke:#2962FF
  style Radarr       stroke:#2962FF
  style Readarr      stroke:#2962FF
  style Sonarr       stroke:#2962FF
  style Mylar        stroke:#2962FF
  style Whisparr     stroke:#2962FF
  style Bazarr       stroke:#2962FF
  style Lidarr       stroke:#2962FF
  style Tdarr        stroke:#2962FF
  style Huntarr      stroke:#2962FF
  style SABnzbd      stroke:#2962FF
  style qBittorrent  stroke:#2962FF
  style Label        stroke:none
  style NIC          stroke:green,    stroke-width:2px
  style Gateway      stroke:green,    stroke-width:2px
  style Internet     stroke:red,      stroke-width:2px
  
  linkStyle 0       stroke:orange
  linkStyle 1       stroke:orange
  linkStyle 2       stroke:orange
  linkStyle 3       stroke:orange
  linkStyle 4       stroke:orange
  linkStyle 5       stroke:orange
  linkStyle 6       stroke:orange
  linkStyle 7       stroke:orange
  linkStyle 8       stroke:orange
  linkStyle 9       stroke:orange
  linkStyle 10      stroke:orange
  linkStyle 11      stroke:orange
  linkStyle 12      stroke:orange
  linkStyle 13      stroke:orange
  linkStyle 14      stroke:orange
  linkStyle 15      stroke:red
  linkStyle 16      stroke:red

  Jellyfin_NIC@{         animation: fast }
  Plex_NIC@{             animation: fast }
  Seerr_NIC@{            animation: fast }
  Prowlarr_NIC@{         animation: fast }
  Radarr_NIC@{           animation: fast }
  Readarr_NIC@{          animation: fast }
  Sonarr_NIC@{           animation: fast }
  Mylar_NIC@{            animation: fast }
  Whisparr_NIC@{         animation: fast }
  Bazarr_NIC@{           animation: fast }
  Lidarr_NIC@{           animation: fast }
  Tdarr_NIC@{            animation: fast }
  Huntarr_NIC@{          animation: fast }
  SABnzbd_NIC@{          animation: fast }
  qBittorrent_NIC@{      animation: fast }
  NIC_Gateway@{          animation: slow }
  Gateway_VPN@{          animation: slow }
```

</center>
</br>

## What Do I Need To Configure

Follow the steps below to deploy your MediaStack quickly:  

- Download all of the files in the `base-working-file` GitHub folder, and **one** of the pre-configured `docker-compose.yaml` files into the same directory  
- Update the `.env` file with all the configuration settings / values for your system needs  
- Replace `example.com` with your Internet domain in the following files:  
  - `headscale-config.yaml`  
  - `headplane-config.yaml`  
  - `traefik-dynamic.yaml`  
  - `traefik-internal.yaml`  
  - `traefik-static.yaml`  
- Update `cookie_secret` variable in `headplane-config.yaml` using 32 random characters  
- Update `restart.sh` script with your values for:  
  - **`FOLDER_FOR_YAMLS`**=/docker &nbsp;  &nbsp;  &nbsp;  &nbsp;  &nbsp;  &nbsp;  &nbsp;  &nbsp; # <-- Folder where the yaml and .env files are located  
- Enable execution of shell scripts with `sudo chmod 775 *sh`  

Start your MediaStack with `./restart.sh`  

> NOTE: The `restart.sh` script reads the variables in the `.env` environment file, then does most of the configuration / management for you - it will tell you if you have issues.  

> On this deployment there is nothing to replace by hand. The Traefik files in the repository carry placeholders (`__DNS_ZONE__`, `__DOCKER_HOST_IP__`, `__DOCKER_GATEWAY__`, `__CROWDSEC_LAPI_KEY__`) and `install-traefik-config.sh`, which `restart.sh` runs, fills them in from `.env` and installs `traefik-static.yaml`, `traefik-dynamic.yaml`, `traefik-internal.yaml`, `traefik-docker-fix.yaml`, `traefik-lan-docker.yaml` and `crowdsec-acquis.yaml` into their live locations, backing up a differing live file first. Never copy one of these files into place yourself: it would still contain the placeholders. See [Traefik Configuration Files](#traefik-configuration-files).  

The Postgresql server still needs some minor configuration to complete the MediaStack deployment:  

- Set access permissions on Authentik Postgresql database with `./secure_authentik_database.sh` script  
- Set up Guacamole Postgresql database and access permissions with `./create_guacamole_database.sh` script  

Restart MediaStack again after changes with `./restart.sh`  

</br>

## Starting / Maintaining MediaStack

To start MediaStack, you first need to configure all of the files for your system... i.e. variables for storage locations and docker user id. Then you can start your stack with the following commands:

``` bash
sudo chmod 775 *sh
./restart.sh
```

The `restart.sh` script will:

- **Reads** the variables and values saved in the `.env` environment file to manage the MediaStack using your configuration.  

- **Creates** folder structure for all of the persistant storage data, and for your download / media files.  

- **Permissions** are set on all files and directories for the persistant data and download / media files.

- **Validates** configuration of the `docker-compose.yaml` and `.env` files for errors to ensure MediaStack will start before shutting down the running containers.  

- **Download** all of the Docker images needed to run MediaStack, if there are newer Docker images on the internet (than on your Docker host), then it will download the `latest` images from the Internet.  

- **Shutdown** all running Docker applications and forcably purge all **non-persistent** Docker containers, volumes, and networks (MediaStack stores all persistent data in the storage locations from the configuration files to survive reboots / system failure).  

- **Moves** all of the configuration files you downloaded / edited, into the correct working locations within the persistent data storage directories.  

- **Restart** all Docker containers. If newer images were downloaded during the restart, then they will be used and the application will use the same persistent data volumes.  

- **Purge** all Docker images that are not presently being used after the restart. This will delete the older / unused images after newer images have been downloaded.  

> NOTE: The **`restart.sh`** script was written to be the most effective / effecient way to easily deploy and update the MediaStack with new releases, and is recommended for new users.  

``` bash
./secure_authentik_database.sh
```

The `secure_authentik_database.sh` script will secure the active Authentik database in Postgresql with a database username and password.

``` bash
./create_guacamole_database.sh
```

The `create_guacamole_database.sh` script will create the new database and schema in Postgresql for Guacamole and secure the database with a username and password.

> NOTE: The **`secure_authentik_database.sh`** and **`create_guacamole_database.sh`** scripts are mainly used during initial setup of MediaStack, and are only considered one-purpose use.

</br>

## Check Status of VPN Connection

The MediaStack project focuses on **Security** and **Privacy** as some of the basic networking concepts, and uses the Gluetun Docker application to encrypt your network traffic as it passes across the Internet.

If you are having network connectivity issues, or would like to check the network status of your Docker applications, there are several commands / checks that you can perform to check on connection status.

- Check running Docker processes:

``` bash
sudo docker ps
```

- Check IP Addresses of containers in the "mediastack" network:

``` bash
sudo docker network inspect mediastack | grep -E '("Name"|IPv4)'
```

- Connect to Gluetun Docker container and check the IP Address:

``` bash
sudo docker exec gluetun /bin/sh -c "wget -qO- ifconfig.io"
```

- Use the following command to connect to the Docker application and start a shell CLI:

``` bash
sudo docker exec -it gluetun /bin/sh
```

- Use the following web links to check your own IP Address, and the location of the VPN IP Address:

  - [https://ifconfig.io](https://ifconfig.io)  
  - [https://iplocation.net](https://iplocation.net)  

</br>  

> **REMEMBER:**   If the Gluetun container is not running, or the VPN connection is down, then all Docker containers behind the Gluetun VPN container will stop passing network traffic.  

</br>

## How To Access The Applications In Home Network

Understanding how to access the Docker applications within your own home network can be a confusing concept for those new to Docker, more so when some of the Docker applications are hidden behind other Docker applications, such as Gluetun.  

Imagine the following deployment scenario:  

- **User 1** has deployed their Docker applications using the "**Mini Download VPN**" YAML files, so only the qBittorrent container is using the Gluetun VPN to encrypt network traffic to the Internet. Therefore, **User 1** accesses the **Jellyfin** application directly, with the URL of: **<http://jellyfin:8096>**.  

- **User 2** has deployed their Docker applications using the "**Full Download VPN**" YAML files, which has all of the "Media Player" and "Downloading" Docker containers connecting to the Internet through the Gluetun VPN, encrypting all network traffic. Therefore, **User 2**  accesses the **Jellyfin** application by using the Gluetun container, which then uses port-redirection to forward the network traffic into Jellyfin. This URL will be: **<http://gluetun:8096>**.  

The YAML configuration files are already set up to do all the network firewalling, port forwarding, and VPN connections as standard, all that most people will need to do, it just update the **`docker-compose.env`** file and update all the IP Addresses for VPN login details for your own environment.  

</br>
<center>

``` mermaid
flowchart TB
  subgraph HomeNet["Home Network"]
    user1
    user2
    NIC
    subgraph DockerNet["Docker Network"]
      Gluetun
      Jellyfin
      Label@{ label: "<div style=\"color:\"><span style=\"color:\">IP Subnet: 172.28.10.0/24</span></div>" }
    end
  Gluetun
  end

  user1     user1_NIC@         -- Port</br>8096 --- NIC
  user2     user2_NIC@         -- Port</br>8096 --- NIC
  NIC       NIC_Jellyfin@      --- Jellyfin
  NIC       NIC_Gluetun@       --- Gluetun
  Gluetun   Gluetun_Jellyfin@  --- Jellyfin

  user1["😊 User 1"]
  user2["😊 User 2"]
  NIC["Network Adapter<p>192.168.1.10"]
  Gluetun["Gluetun HTTP:8096"]
  Jellyfin["Jellyfin HTTP:8096"]
  
  style user1     stroke:#2962FF,   stroke-width:2px
  style user2     stroke:#2962FF,   stroke-width:2px
  style NIC       stroke:#2962FF,   stroke-width:2px
  style Gluetun   stroke:#2962FF,   stroke-width:2px
  style Jellyfin  stroke:#2962FF,   stroke-width:2px

  linkStyle 0     stroke:red,       stroke-width:2px,  stroke-dasharray:5
  linkStyle 1     stroke:green,     stroke-width:2px,  stroke-dasharray:5
  linkStyle 2     stroke:red,       stroke-width:2px,  stroke-dasharray:5
  linkStyle 3     stroke:green,     stroke-width:2px,  stroke-dasharray:5
  linkStyle 4     stroke:green,     stroke-width:2px,  stroke-dasharray:5

  user1_NIC@{        animation: slow }
  user2_NIC@{        animation: fast }
  NIC_Jellyfin@{     animation: slow }
  NIC_Gluetun@{      animation: fast }
  Gluetun_Jellyfin@{ animation: fast }
```

</center>
</br></br>

The network settings for your home network, and the Docker network, can be adjusted in the **`.env`** file. Likewise, if the Gluetun container is routing outbound VPN traffic for any of the Docker applications, it can also accept inbound network traffic and re-route the traffic to any of the Docker containers connected to the Gluetun VPN, based on the port redirect rules in the Gluetun YAML file.

The different network VPN security, and inbound redirection to the Gluetun attached Docker applications have already been configured in the YAML files, most users should just need to adjust the **`.env`** file to suit your network IP addressing, then deploy the applications using the **`./restart.sh`** script.

</br>

## How Are The Filesystems Mapped Between The Docker Application And The Host Computer ?

All of the filesystems are automatically mapped between your host computers hard drives, and the virtual drives within the Docker containers. The filesystem mapping is configured in all of the YAML configuration files, so the Docker applications use the same folder structure.

You will need to set up the following variables in the **`.env`** environment configuration file, so the Docker applications can connect to the media / data storage on the local computer.

``` bash
FOLDER_FOR_MEDIA=/your-media-folder       # Change to where you want your media to be stored
FOLDER_FOR_DATA=/your-app-configs         # Change to where you want your container configurations to be stored
```

The **`FOLDER_FOR_MEDIA`** variable can be either Linux, Windows, MacOS, Synology, or NFS filesystems, and is the location for all of the **media storage, and transient download files** being used by the Bittorrent and Usenet applications. The filesystem mapping and directory structure between the Docker host computer, and the Docker applications, is shown in the folder structure below.  

The **`FOLDER_FOR_DATA`** variable can also be either Linux, Windows, MacOS, Synology, or NFS filesystems, and is the **configuration storage** for all of the Docker applications. Docker will store the running configuration of each of the Docker applications, into their own directory, inside the **`FOLDER_FOR_DATA`** directory.  

The **`restart.sh`** script will automatically create the directory structure below, based on the values you add in the **`.env`** file.  

``` { .text .no-copy }
    $ tree $FOLDER_FOR_MEDIA

    ⠀⠀⠀⠀⠀Docker Host Computer:⠀⠀⠀⠀⠀⠀⠀⠀⠀Inside Docker Containers:
    ├── /FOLDER_FOR_MEDIA   ⠀       ├── /data
    ⠀⠀⠀⠀⠀├── media                  ⠀⠀⠀⠀├── media        <-- Media is stored / managed under this folder
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── anime                 │⠀⠀⠀⠀├── anime       <-- Sonarr Media Library Manager
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── audio                 │⠀⠀⠀⠀├── audio       <-- Lidarr Media Library Manager
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── books                 │⠀⠀⠀⠀├── books       <-- Readarr Media Library Manager
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── comics                │⠀⠀⠀⠀├── comics      <-- Mylar Media Library Manager
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── movies                │⠀⠀⠀⠀├── movies      <-- Radarr Media Library Manager
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── music                 │⠀⠀⠀⠀├── music       <-- Lidarr Media Library Manager
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── photos                │⠀⠀⠀⠀├── photos      <-- N/A - Add Personal Photos
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── tv                    │⠀⠀⠀⠀├── tv          <-- Sonarr Media Library Manager
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀└── xxx                   │⠀⠀⠀⠀└── xxx         <-- Whisparr Media Library Manager
    ⠀⠀⠀⠀⠀├── torrents               ⠀⠀⠀⠀├── torrents     <-- Folder for Torrent Downloads Data
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── anime                 │⠀⠀⠀⠀├── anime       <-- Anime Category (Sonarr)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── audio                 │⠀⠀⠀⠀├── audio       <-- Audio Category (Lidarr)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── books                 │⠀⠀⠀⠀├── books       <-- Book Category (Readarr)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── comics                │⠀⠀⠀⠀├── comics      <-- Comic Category (Mylar)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── complete              │⠀⠀⠀⠀├── complete    <-- Completed / General Downloads
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── console               │⠀⠀⠀⠀├── console     <-- Comic Category (Manual DL)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── incomplete            │⠀⠀⠀⠀├── incomplete  <-- Incomplete / Working Downloads
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── movies                │⠀⠀⠀⠀├── movies      <-- Movie Category (Radarr)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── music                 │⠀⠀⠀⠀├── music       <-- Music Category (Lidarr)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── prowlarr              │⠀⠀⠀⠀├── prowlarr    <-- Uncategorised Downloads from Prowlarr
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── software              │⠀⠀⠀⠀├── software    <-- Software Category (Manual DL)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── tv                    │⠀⠀⠀⠀├── tv          <-- TV Series (Sonarr)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀└── xxx                   │⠀⠀⠀⠀└── xxx         <-- Adult / XXX Category (Whisparr)
    ⠀⠀⠀⠀⠀├── usenet                 ⠀⠀⠀⠀├── usenet       <-- Folder for Usenet Downloads Data
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── anime                 │⠀⠀⠀⠀├── anime       <-- Anime Category (Sonarr)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── audio                 │⠀⠀⠀⠀├── audio       <-- Audio Category (Lidarr)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── books                 │⠀⠀⠀⠀├── books       <-- Book Category (Readarr)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── comics                │⠀⠀⠀⠀├── comics      <-- Comic Category (Mylar)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── complete              │⠀⠀⠀⠀├── complete    <-- Completed / General Downloads
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── console               │⠀⠀⠀⠀├── console     <-- Comic Category (Manual DL)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── incomplete            │⠀⠀⠀⠀├── incomplete  <-- Incomplete / Working Downloads
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── movies                │⠀⠀⠀⠀├── movies      <-- Movie Category (Radarr)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── music                 │⠀⠀⠀⠀├── music       <-- Music Category (Lidarr)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── prowlarr              │⠀⠀⠀⠀├── prowlarr    <-- Uncategorised Downloads from Prowlarr
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── software              │⠀⠀⠀⠀├── software    <-- Software Category (Manual DL)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀├── tv                    │⠀⠀⠀⠀├── tv          <-- TV Series (Sonarr)
    ⠀⠀⠀⠀⠀│⠀⠀⠀⠀└── xxx                   │⠀⠀⠀⠀└── xxx         <-- Adult / XXX Category (Whisparr)
    ⠀⠀⠀⠀⠀├── watch                  ⠀⠀⠀⠀└── watch       <-- Add .nzb and .torrent files for manual download
    ⠀⠀⠀⠀⠀│
    ⠀⠀⠀⠀⠀│    ⠀⠀⠀⠀⠀    ⠀⠀⠀⠀⠀    ⠀⠀⠀ ⠀⠀      Below Folders Only Mapped To Filebot Container
    ⠀⠀⠀⠀⠀└── filebot               ├── /filebot
    ⠀⠀⠀⠀⠀ ⠀⠀⠀⠀├── input                 ├── input      <-- Add Files Here for Renaming by Filebot
    ⠀⠀⠀⠀⠀ ⠀⠀⠀⠀└── output                └── output     <-- Files Moved Here After Renaming by Filebot
```

</br>

## Secure Remote Network Access

> **How it is wired here:** Internet users do not reach Traefik on ports 80/443. They hit Cloudflare, pass Cloudflare Access, and are carried by the Cloudflare Tunnel to the origin named in the tunnel's ingress table, which for most hostnames is the service itself rather than Traefik. The flow below is the one that applies on the LAN (and to any tunnel route whose origin is Traefik), where UniFi DNS points `*.asbblog.com` at Traefik on `192.168.0.17`. See [How This Deployment Is Reached](#how-this-deployment-is-reached).  

All Docker configurations are designed to allow secure remote access to your applications while away from home. The network diagram below illustrates a secure architecture built on Docker, Traefik, Authentik, CrowdSec, Cloudflare DNS, and MFA. This setup ensures that only users you explicitly authorise can access internal Docker-based services from the Internet.  

At the core is your Docker infrastructure, typically running on subnet 172.28.10.0/24 (customisable as needed). Multiple applications are hosted as Docker containers within this network. Once remotely authenticated, users are granted access to Heimdall, Homarr, or Homepage—these serve as landing page portals, providing easy navigation to other internal applications.  

Incoming remote connections are routed through Traefik, which acts as a reverse proxy and terminates SSL using a valid digital certificate to secure all HTTPS sessions. Traefik intercepts all requests and forwards them to the appropriate internal service. CrowdSec analyses incoming traffic against threat intelligence feeds and blocks requests from sources identified as malicious or suspicious.  

This architecture provides a secure, scalable, and manageable solution for remote access. Only authorised, authenticated users can reach your internal applications, with threat detection and strong access controls in place—balancing security with ease of use.  

</br>

<center>

``` mermaid
flowchart LR
  subgraph subGraph0["Internet Zone"]
    goodguy["😊 Good Guys"]
    badguy["🕵 Bad Guys"]
  end
  subgraph subGraph1["Reverse Proxy Layer"]
    traefik["🛡️Traefik"]
    crowdsec["🔍 CrowdSec"]
  end
  subgraph subGraph2["Auth Layer"]
    auth["🛂 Authentik"]
  end
  subgraph subGraph3["Internal Web Applications"]
    webauth["👮‍♂️ Web Apps<p>Auth / SSO / MFA</p>"]
    webapp["🖥️ Web Apps"]
  end

  block["💥 Access Blocked"]
  goodguy  goodguy_traefik@     -- 1 ---> traefik
  badguy   badguy_traefik@      -- 1 ---> traefik
  traefik  traefik_crowdsec_0@  -- 2 ---> crowdsec
  traefik  traefik_crowdsec_1@  -- 2 ---> crowdsec
  crowdsec crowdsec_traefik_0@  -- 3 ---> traefik
  crowdsec crowdsec_traefik_1@  -- 3 ---> traefik
  traefik  traefik_block@       -- 4 ---> block
  traefik  traefik_webauth@     -- 4 ---> webauth
  webauth  webauth_auth@        -- 5 ---> auth
  auth     auth_webauth_0@      -- 6 ---> webauth
  auth     auth_webauth_1@      -- 6 ---> webauth
  webauth  webauth_webapp@      -- 7 ---> webapp
  webauth  webauth_block@       -- 7 -->  block
  crowdsec ~~~~ auth

  style goodguy   stroke:green,        stroke-width:2px
  style badguy    stroke:brown,        stroke-width:2px
  style traefik   stroke:blue,         stroke-width:2px
  style crowdsec  stroke:blue,         stroke-width:2px
  style auth      stroke:orange,       stroke-width:2px
  style webauth   stroke:orange,       stroke-width:2px
  style webapp    stroke:green,        stroke-width:2px
  style block     stroke:brown,        stroke-width:2px
  linkStyle 0     stroke:green,        stroke-width:2px
  linkStyle 1     stroke:red,          stroke-width:2px,  stroke-dasharray:5
  linkStyle 2     stroke:green,        stroke-width:2px
  linkStyle 3     stroke:red,          stroke-width:2px,  stroke-dasharray:5
  linkStyle 4     stroke:green,        stroke-width:2px
  linkStyle 5     stroke:red,          stroke-width:2px,  stroke-dasharray:5
  linkStyle 6     stroke:red,          stroke-width:2px,  stroke-dasharray:5
  linkStyle 7     stroke:green,        stroke-width:2px
  linkStyle 8     stroke:green,        stroke-width:2px
  linkStyle 9     stroke:green,        stroke-width:2px
  linkStyle 10    stroke:red,          stroke-width:2px,  stroke-dasharray:5
  linkStyle 11    stroke:green,        stroke-width:2px
  linkStyle 12    stroke:red,          stroke-width:2px,  stroke-dasharray:5

  goodguy_traefik@{    animation: fast }
  badguy_traefik@{     animation: slow }
  traefik_crowdsec_0@{ animation: fast }
  traefik_crowdsec_1@{ animation: slow }
  crowdsec_traefik_0@{ animation: fast }
  crowdsec_traefik_1@{ animation: slow }
  traefik_block@{      animation: slow }
  traefik_webauth@{    animation: fast }
  webauth_auth@{       animation: fast }
  auth_webauth_0@{     animation: fast }
  auth_webauth_1@{     animation: slow }
  webauth_webapp@{     animation: fast }
  webauth_block@{      animation: slow }
 
```

</br>

| Step:  | Component:   | Action:                                                                                                  |
|:------:|--------------|----------------------------------------------------------------------------------------------------------|
|   1    | User         | Sends HTTPS web request to Docker web application via Traefik.                                           |
|   2    | Traefik      | Reverse proxy receives HTTPS request and requests threat intelligence check.                             |
|   3    | CrowdSec     | Threat analysis identifies traffic as good or bad and notifies Traefik.                                  |
|   4    | Traefik      | Bad traffic is blocked by the Traefik bouncer plugin; good traffic continues toward the web application. |
|   5    | Web Auth     | ForwardAuth middleware intercepts request, delegates authentication / authorisation to Authentik.        |
|   6    | Authentik    | Authenticates user (including MFA) and grants access if user is authorised.                              |
|   7    | Web App      | Allows or blocks access based on Authentik permissions and application-level access controls.            |

</center>
</br></br>

## Tailscale Mesh Network Access

MediaStack also supports secure remote access via a Tailscale mesh network, providing direct, encrypted connectivity between approved devices and internal Docker applications. The architecture leverages Headscale (an open-source Tailscale coordination server) and Headplane (web UI for Headscale) to manage device enrollment, key exchange, and mesh configuration independently of Tailscale’s commercial cloud.

Authorised users install the Tailscale client on their devices, which automatically establish secure peer-to-peer tunnels to the Docker network. These tunnels operate over the internal subnet (typically 172.28.10.0/24, but configurable as needed), allowing seamless, private access to internal applications - even when outside the home or office.

All mesh connections are authenticated and managed through Headscale, ensuring that only devices you approve can participate in the network. Traffic is encrypted end-to-end using WireGuard, and access can be further restricted with network ACLs and exit nodes if required. The result is a secure, manageable, and flexible remote access solution - removing the need for traditional VPNs, exposing minimal attack surface, and retaining full control over your access policy.

<center>

``` mermaid
flowchart LR
  subgraph subGraph0["Internet Zone"]
    client["😊 Tailscale Client"]
    badguy["🕵 Bad Guys"]
  end
  subgraph subGraph1["Reverse Proxy Layer"]
    traefik["🛡️Traefik"]
    crowdsec["🔍 CrowdSec"]
  end
  subgraph subGraph2["Tailscale Meshed Network"]
    traefik    traefik_headscale@    -- 4 ---  headscale
    headplane  headplane_headscale@  -- 8 ---  headscale
    direction TB
    headplane["✈️ Headplane<br>( Headscale WebUI )"]
    headscale["🖧 Headscale<br>( Coordination Server )"]
    tailscale["🛡️ Tailscale<br>( Exit-Node )"]
  end
  subgraph subGraph3["Internal Web Applications"]
    headscale
    webapp["🖥️ Web Apps"]
  end

  block["💥 Access Blocked"]
  exit["🌐 Exit-Node<p>Network Exit"]
  client     client_traefik@       -- 1 ---  traefik
  badguy     badguy_traefik@       -- 1 ---  traefik
  traefik    traefik_crowdsec_0@   -- 2 ---- crowdsec
  traefik    traefik_crowdsec_1@   -- 2 ---- crowdsec
  crowdsec   crowdsec_traefik_0@   -- 3 ---- traefik
  crowdsec   crowdsec_traefik_1@   -- 3 ---- traefik
  traefik    traefik_block@        -- 4 ---  block
  headscale  headscale_tailscale@  -- 5 ---  tailscale
  headscale  headscale_block@      -- 5 ---  block
  tailscale  tailscale_webapp@     -- 6 ---  webapp
  tailscale  tailscale_exit@       -- 7 ---  exit
  crowdsec                         ~~~       headplane

  style client     stroke:green,        stroke-width:2px
  style badguy     stroke:brown,        stroke-width:2px
  style traefik    stroke:blue,         stroke-width:2px
  style crowdsec   stroke:blue,         stroke-width:2px
  style headplane  stroke:orange,       stroke-width:2px
  style headscale  stroke:orange,       stroke-width:2px
  style webapp     stroke:green,        stroke-width:2px
  style block      stroke:brown,        stroke-width:2px
  style tailscale  stroke:orange,       stroke-width:2px
  style exit       stroke:green,        stroke-width:2px

  linkStyle 0      stroke:green,        stroke-width:2px
  linkStyle 1      stroke:green,        stroke-width:2px
  linkStyle 2      stroke:green,        stroke-width:2px
  linkStyle 3      stroke:red,          stroke-width:2px
  linkStyle 4      stroke:green,        stroke-width:2px
  linkStyle 5      stroke:red,          stroke-width:2px
  linkStyle 6      stroke:green,        stroke-width:2px
  linkStyle 7      stroke:red,          stroke-width:2px
  linkStyle 8      stroke:red,          stroke-width:2px
  linkStyle 9      stroke:green,        stroke-width:2px
  linkStyle 10     stroke:red,          stroke-width:2px
  linkStyle 11     stroke:green,        stroke-width:2px
  linkStyle 12     stroke:green,        stroke-width:2px
  linkStyle 13     stroke:transparent

  client_traefik@{       animation: fast }
  badguy_traefik@{       animation: slow }
  traefik_crowdsec_0@{   animation: fast }
  traefik_crowdsec_1@{   animation: slow }
  crowdsec_traefik_0@{   animation: fast }
  crowdsec_traefik_1@{   animation: slow }
  traefik_headscale@{    animation: fast }
  traefik_block@{        animation: slow }
  headplane_headscale@{  animation: fast }
  headscale_tailscale@{  animation: fast }
  headscale_block@{      animation: slow }
  tailscale_webapp@{     animation: fast }
  tailscale_exit@{       animation: fast }
```

</br></br>

| Step:  | Component:       | Action:                                                                                |
|:------:|------------------|----------------------------------------------------------------------------------------|
|   1    | Tailscale Client | Sends network request via Traefik reverse proxy.                                       |
|   2    | Traefik          | Receives network request and submits for threat intelligence check.                    |
|   3    | CrowdSec         | Analyses request for threats and informs Traefik to allow or block the request.        |
|   4    | Traefik          | Allowed request is forwarded to Headscale coordination server.                         |
|   5    | Headscale        | Coordinates device registration, key exchange, and mesh networking via Tailscale.      |
|   6    | Tailscale        | Requests for Docker Web Applications are sent to the relevant web port on Docker host. |
|   7    | Tailscale        | Requests for Internet services are routed out via your home Internet connection.       |
|   8    | Headplane        | Provides Web UI/API for managing Headscale - Manages users, devices, routes and ACLs.  |

</center>
</br></br>

## Configure Headscale / Tailscale / Headplane

Replace all instances of `example.com` in the configuration files with your own domain name  

> NOTE: Tailscale Authkey can't be set in `.env` file until the Headscale container has been deployed after the first restart.  

## Register Tailscale Exit Node with Headscale

Execute these commands once Headscale has been deployed:  

``` bash
sudo docker exec -it headscale headscale users create exit-node
sudo docker exec -it headscale headscale users list
```

List of users will be displayed showing their "ID" number:  

``` bash
ID | Name | Username  | Email | Created            
1  |      | exit-node |       | 2025-05-17 23:30:00
```

Create a PreAuthKey for "exit-node" with following command:  

``` bash
sudo docker exec -it headscale headscale --user 1 preauthkeys create
```

Output will display as:

``` bash
2025-05-18T09:46:34+10:00 TRC expiration has been set expiration=3600000
4f9e5c04a019273ef6356b3f4c173b2a896749e7364993f5
```

Add the authkey to `TAILSCALE_AUTHKEY` in the `.env` file.  

Restart the Tailscale container:  

``` bash
sudo docker compose restart tailscale
```

Check Tailscale exit node has connected and registered with Headscale:  

``` bash
sudo docker exec -it headscale headscale nodes list
```

Check to see if the Tailscale exit node has registered the local / home subnet addresses with the Headscale server:  

``` bash
sudo docker exec -it headscale headscale nodes list-routes
```

List of routes for each host will be displayed showing their "ID" number:  

``` bash
ID | Hostname  | Approved | Available                                       | Serving (Primary)
1  | exit-node |          | 0.0.0.0/0, 192.168.1.0/24, 172.28.10.0/24, ::/0 |  
```

Enable IP routing out of the Tailscale exit node with the following command:  

``` bash
sudo docker exec -it headscale headscale nodes approve-routes --identifier 1 --routes "0.0.0.0/0,192.168.1.0/24,172.28.10.0/24,::/0"
sudo docker exec -it headscale headscale nodes list-routes
```

The IP routes will now be enabled and look like this:  

``` bash
ID | Hostname  | Approved                                        | Available                                       | Serving (Primary)  
1  | exit-node | 0.0.0.0/0, 192.168.1.0/24, 172.28.10.0/24, ::/0 | 0.0.0.0/0, 192.168.1.0/24, 172.28.10.0/24, ::/0 | 192.168.1.0/24, 172.28.10.0/24, 0.0.0.0/0, ::/0
```

### Register Mobile Tailscale Application with Headscale

You can now download the official Tailscale application, and when prompted to login, select a custom URL.  

Enter your home Headscale URL: [https://headscale.example.com](https://headscale.example.com)  

When you select connect, it will ask if you want to go to the URL, select Yes, then it will show a connection string like  

``` bash
headscale nodes register --user USERNAME --key 64LErdY2YcnMdNLNYc6wJJzE
```

We need to first create a user account, then register the Tailscale node against that account:  

``` bash
sudo docker exec -it headscale headscale users create alice
sudo docker exec -it headscale headscale nodes register --user alice --key 64LErdY2YcnMdNLNYc6wJJzE
```

The Tailscale will now automatically connect with the Headscale server, which can be checked with commands:  

``` bash
sudo docker exec -it headscale headscale users list
sudo docker exec -it headscale headscale nodes list
sudo docker exec -it headscale headscale nodes list-routes
```

You can now go to the Tailscale application on your phone, and select `Exit Node` --> `exit-node` and turn on `Allow Local Network Access`.  

You can also go into the Tailscale application settings on your phone, and turn on `VPN On Demand`, so you always have remote access when away from home.  

### WebUI Managed with Headplane

Headplane is a WebUI control for Headscale and is accessible at [https://headplane.example.com/admin/](https://headplane.example.com/admin/)    NOTE: "/" is needed at the end.  

You can generate an API key to connect Headplane to Headscale with:  

``` bash
sudo docker exec -it headscale headscale apikeys create --expiration 999d
```

The API Key can now be used in the Headplane portal:  

``` bash
xRYtN-G.frqhgHAC3jqLMbBqVTTRwAs2lWxSTeHr
```

The API Key can be stored in the Headplane configuration so its always used without prompting:

``` bash
vi headplane-config.yaml
```

Update this section:  

``` bash
  headscale_api_key: "xRYtN-G.frqhgHAC3jqLMbBqVTTRwAs2lWxSTeHr"
```

Restart the MediaStack so the configuration file is copied to the correct locaton:  

``` bash
./restart.sh
```

</br>

### Additional Support for Headscale / Tailscale / Headplane

You can head over to any of the websites for futher configuration details, or connect to the Discord server and discuss issues with other users:  

- Headscale: [https://headscale.net/stable](https://headscale.net/stable)  
- Tailscale: [https://tailscale.com](https://tailscale.com)  
- Headplane: [https://github.com/tale/headplane](https://github.com/tale/headplane)  
</br>
- Support Discord: [https://discord.gg/c84AZQhmpx](https://discord.gg/c84AZQhmpx)  

## Configuring Authentik

Adjust Authentik brand:  

- Admin Interface --> System --> Brands --> Edit "authentik-default"  
- Title: MediaStack - Authentik  
- Select "Update"  

Force MFA for all users:  

- Admin Interface --> Flows and Stages --> Stages --> Edit "default-authentication-mfa-validation"  
- Not configured action: Force the user to configure an authenticator  
- Selected Stages: default-authentication-login (User Login Stage)  
- Select "Update"  

## Add Application in Authentik

Create Authentik Application:  

- Admin Interface --> Applications --> Create with Provider  
- Name: Authentik  
- Slug: authentik  
- Launch URL: <https://auth.example.com>            <-- change to your domain  
  - Open in New Tab: No  
- Select "Next"  
- Choose A Provider: Proxy Provider  
- Select "Next"  
- Name: Provider for Authentik  
- Authorization flow: default-provider-authorization-explicit-consent (Authorize Application)  
- Select "Forward auth (domain level)"  
- Authentication URL: <https://auth.example.com>    <-- change to your domain  
- Cookie domain: example.com                        <-- change to your domain  
- Advanced flow settings:  
- Authentication flow: default-authentication-flow (Welcome to authentik!)  
- Select "Next"  
- Configure Bindings - skip this step  
- Select "Next"  
- Select "Submit"  

Add application to outposts:  

- Admin Interface --> Applications --> Outposts  
- Edit: "authentik Embedded Outpost"  
- Update Outpost:  
- Select "Authentik" application in "Available Applications" and move across to "Selected Applications"  
- Select "Update"  

Restart docker stack:  

``` bash
sudo docker compose down
sudo docker compose up -d
```

or  

``` bash
./restart.sh
```

Goto: [https://auth.example.com](https://auth.example.com) <-- change to your domain  

</br>

## Scripted Authentik Configuration

The click-paths above are upstream's. On this deployment the Authentik objects are created by idempotent scripts fed to the worker's `ak shell`, so they can be re-applied after a reset or an upgrade:  

| Script | What it creates |
|--------|-----------------|
| `fix-authentik-outpost.py` | The domain-level forward-auth Proxy Provider for `*.asbblog.com` (external host `https://auth.asbblog.com`, cookie domain `asbblog.com`), its Application, and the binding to the embedded outpost. Without it `/outpost.goauthentik.io/auth/traefik` returns 404 and every router carrying `authentik-forwardauth@file` is dead. |
| `fix-immich-oidc.py` | A native OIDC provider for Immich: RS256 signing key (otherwise the JWKS is empty and Immich fails *after* a successful token exchange), grant types, the three redirect URIs including `app.immich:///oauth-callback`, and the email + profile scopes. The client secret is copied into the container at run time and never committed. |
| `fix-proxmox-oidc.py` | A native OIDC provider for Proxmox VE, same pattern and same secret handling. |
| `fix-openwebui-oidc.py` | A native OIDC provider for Open WebUI (client `open-webui`, callback `https://openwebui.asbblog.com/oauth/oidc/callback`), bound to the `openwebui` Application, same pattern and same secret handling. The secret also goes into `.env` as `OPENWEBUI_OIDC_SECRET`, which the `open-webui` service reads as `OAUTH_CLIENT_SECRET`. |
| `fix-vaultwarden-oidc.py` | A native OIDC provider for Vaultwarden on Unraid (client `vaultwarden`, callback `https://vault1.asbblog.com/identity/connect/oidc-signin`), attached to the existing `vault1` Application, same pattern and same secret handling. It also creates an `email` scope mapping that reports `email_verified: true`, because the stock mapping reports `false` and Vaultwarden then refuses the first login, and it adds `offline_access` so sessions can refresh. The secret also goes into the Unraid container as `SSO_CLIENT_SECRET`, see [Vaultwarden SSO](#vaultwarden-sso). |
| `fix-nas-oidc.py` | A native OIDC provider for Synology DSM (client `synology-dsm`, redirect URI `https://nas.asbblog.com` with no path), attached to the existing `nas` Application, same pattern and same secret handling. Its `profile` scope mapping returns `preferred_username` from the user attribute `synology_username` when that is set, because DSM matches the claim against an existing DSM account and never creates one. The secret is also typed into DSM, see [Synology DSM SSO](#synology-dsm-sso). |
| `fix-dockhand-oidc.py` | A native OIDC provider for Dockhand (client `dockhand`, redirect URI `https://dockhand.asbblog.com/api/auth/oidc/callback`), attached to the existing `dockhand` Application, same pattern and same secret handling. It also binds the Application to the group `authentik Admins`, because the free Dockhand edition makes every signed-in user an administrator. The secret is also typed into Dockhand, see [Dockhand SSO](#dockhand-sso). |
| `fix-calibre2-basic-auth.py` | No new object. Turns on **Send HTTP-Basic Authentication** on the forward-auth provider, reading the attributes `calibre_username` and `calibre_password` of the signed-in user, so Authentik also passes Calibre's own login. Stores no secret. See [Calibre behind Authentik](#calibre-behind-authentik). |
| `add-authentik-tiles.py` | Launcher tiles (it never sets or clears a provider): **Dockhand** at `https://dockhand.asbblog.com` (Traefik `lan-dockhand`, forward-auth, origin `192.168.0.17:3081`) and **Tdarr** at `https://tdarr.asbblog.com` (the container's own Traefik labels, forward-auth). |
| `set-authentik-icons.py` | Launcher icons for every Application, from the dashboard-icons CDN, using the same names as the `homepage.icon` labels. |

``` bash
docker exec -i authentik-worker ak shell < fix-authentik-outpost.py
```

</br>

### Vaultwarden SSO

Vaultwarden (`vault1.asbblog.com`) runs on Unraid `.95:4743`, outside this stack, so its half of the configuration lives in the Unraid Docker template and not in `docker-compose.yaml`. The running 1.37.5 includes SSO support.  

Single sign-on replaces only the login step. Vaultwarden still asks for the master password afterwards, because that password is what decrypts the vault.  

Create the secret once and register the provider:  

``` bash
openssl rand -hex 32 > /root/.vaultwarden-oidc-secret && chmod 600 /root/.vaultwarden-oidc-secret
docker cp /root/.vaultwarden-oidc-secret authentik-worker:/tmp/vaultwarden-secret
docker exec -u 0 authentik-worker chmod 644 /tmp/vaultwarden-secret
docker exec -i authentik-worker ak shell < fix-vaultwarden-oidc.py
docker exec -u 0 authentik-worker rm -f /tmp/vaultwarden-secret
```

Then set these variables on the Vaultwarden container in Unraid (Docker, vaultwarden, Edit, Add another Path, Port, Variable) and apply:  

| Variable | Value | Why |
|----------|-------|-----|
| `DOMAIN` | `https://vault1.asbblog.com` | The callback URL is built from it. It was `http://`, which Authentik rejects as a redirect URI mismatch. |
| `SSO_ENABLED` | `true` | Shows the "Use single sign-on" button. |
| `SSO_AUTHORITY` | `https://auth.asbblog.com/application/o/vault1/` | Must equal the issuer exactly, trailing slash included. |
| `SSO_CLIENT_ID` | `vaultwarden` | |
| `SSO_CLIENT_SECRET` | contents of `/root/.vaultwarden-oidc-secret` | |
| `SSO_SCOPES` | `email profile offline_access` | `openid` is implicit. `offline_access` yields the refresh token. |
| `SSO_PKCE` | `true` | The default; listed so it is not turned off. |
| `SSO_SIGNUPS_MATCH_EMAIL` | `true` | Links the first SSO login to the existing account with the same email, keeping its vault. |
| `SSO_ONLY` | `false` at first | Leave master-password login available until SSO is proven, then set `true` to make Authentik the only way in. |

Two things on the Unraid side decide whether this works, and neither shows a useful error:  

| Symptom | Cause | Fix |
|---------|-------|-----|
| The Unraid `DOMAIN` variable is ignored; the log says it is "overridden by the config.json file" | The setting was once saved in Vaultwarden's admin page, and saved settings win over environment variables. | Change **Domain URL** at `https://vault1.asbblog.com/admin` instead. |
| Authentik login succeeds, then the vault drops back to its login screen. In the traefik access log `POST /identity/connect/token` is 200 and the next `GET /api/sync` is 401. | Clock skew. Vaultwarden stamps its session token with the "not before" time of the Authentik token and allows 30 seconds of leeway, so an Unraid clock that runs behind `.17` rejects every fresh session. It was 176 seconds behind on Nov 10 2026. | Turn on NTP in Unraid (Settings, Date and Time). Compare with `curl -s http://192.168.0.95:4743/alive` against `date -u`. `SSO_AUTH_ONLY_NOT_SESSION=true` sidesteps it, but a wrong clock also breaks TOTP. |

The email on the Authentik user must equal the email of the existing Vaultwarden account, otherwise the first SSO login creates a new, empty account instead of linking. After that first login the link is by Authentik user id, not email. In the clients, set the server URL to `https://vault1.asbblog.com`, and choose "Use single sign-on". If a client asks for an SSO identifier, any value works; Vaultwarden does not use it.  

</br>

### Synology DSM SSO

The NAS (`nas.asbblog.com`) is a Synology at `192.168.0.87`, with DSM on `https://192.168.0.87:5001`. It is outside this stack, so its half of the configuration is entered in DSM itself.  

Both ways in must name the same origin:  

| Path | Where it is set | Origin |
|------|-----------------|--------|
| LAN | `lan-nas` in `traefik-internal.yaml` | `https://192.168.0.87:5001`, certificate not verified |
| Internet | Cloudflare Zero Trust, Networks, Tunnels, the tunnel, Public Hostname `nas.asbblog.com` | `https://192.168.0.87:5001` with **No TLS Verify** on |

The tunnel entry pointed at `192.168.0.86`, an address nothing answers on, until Nov 10 2026. That gave a Cloudflare 502 from outside while the LAN route kept working.  

Create the secret once and register the provider:  

``` bash
openssl rand -hex 32 > /root/.nas-oidc-secret && chmod 600 /root/.nas-oidc-secret
docker cp /root/.nas-oidc-secret authentik-worker:/tmp/nas-secret
docker exec -u 0 authentik-worker chmod 644 /tmp/nas-secret
docker exec -i authentik-worker ak shell < fix-nas-oidc.py
docker exec -u 0 authentik-worker rm -f /tmp/nas-secret
```

Then in DSM open Control Panel, Domain/LDAP, SSO Client, tick **Enable OpenID Connect SSO service**, choose **OpenID Connect SSO Settings** and enter:  

| Field | Value |
|-------|-------|
| Profile | `OIDC` |
| Account type | `Domain/LDAP/local` |
| Name | `authentik` |
| Well Known URL | `https://auth.asbblog.com/application/o/nas/.well-known/openid-configuration` |
| Application ID | `synology-dsm` |
| Application Key | contents of `/root/.nas-oidc-secret` |
| Redirect URL | `https://nas.asbblog.com` |
| Authorization Scope | `openid profile email` |
| Username Claim | `preferred_username` |

The DSM login page then shows an **authentik** button next to the password form. The password form stays, so a local administrator can still get in if Authentik is down.  

| Symptom | Cause | Fix |
|---------|-------|-----|
| "not privilege" | The browser blocked the SSO pop-up, or the Redirect URL differs from the one in Authentik. | Allow pop-ups for `nas.asbblog.com`. Keep the Redirect URL to the bare origin, without `/#/signin`. |
| "Your SSO is not properly configured" | No DSM account has the name in `preferred_username`. DSM does not create accounts on login. | Create the DSM account, or set the attribute `synology_username: <dsm name>` on the Authentik user (Directory, Users, the user, Attributes). |
| The Synology "page not found" 404 on `https://nas.asbblog.com`, while `https://192.168.0.87:5001` works | `nas.asbblog.com` is entered as the **Customized domain** in DSM (Control Panel, Login Portal, DSM). DSM then serves that name on ports 80 and 443 only, and answers 404 for it on 5000 and 5001. | On the LAN, `lan-nas` sets `passHostHeader: false`, so DSM sees its own address and answers. For the tunnel, clear the Customized domain in DSM, or set **HTTP Host Header** to `192.168.0.87:5001` on the Public Hostname. |
| "The account or password is invalid" right after the authentik button | Same cause as "Your SSO is not properly configured": no DSM account matches `preferred_username`. | Same fix: the `synology_username` attribute. |
| The button only works when DSM is opened as `https://nas.asbblog.com` | The redirect URI is that one origin. | Do not sign in with SSO from `https://192.168.0.87:5001`; use the password form there. |

DSM logs the reason for a refused login in `/var/log/packages/OAuthService.log` on the NAS.  

</br>

### Dockhand SSO

Dockhand (`dockhand.asbblog.com`) is the container `dockhand-dockhand-1` on `192.168.0.17:3081`, from its own compose project in `/root/dockhand`. It stores its OIDC settings in its own database, so its half of the configuration is entered in the Dockhand UI.  

Create the secret once and register the provider:  

``` bash
openssl rand -hex 32 > /root/.dockhand-oidc-secret && chmod 600 /root/.dockhand-oidc-secret
docker cp /root/.dockhand-oidc-secret authentik-worker:/tmp/dockhand-secret
docker exec -u 0 authentik-worker chmod 644 /tmp/dockhand-secret
docker exec -i authentik-worker ak shell < fix-dockhand-oidc.py
docker exec -u 0 authentik-worker rm -f /tmp/dockhand-secret
```

Then sign in to Dockhand with the local administrator, open Settings, Authentication, **SSO / OIDC**, choose **Add OIDC provider** and enter:  

| Field | Value |
|-------|-------|
| Name | `authentik` |
| Issuer URL | `https://auth.asbblog.com/application/o/dockhand/` |
| Client ID | `dockhand` |
| Client secret | contents of `/root/.dockhand-oidc-secret` |
| Redirect URI | `https://dockhand.asbblog.com/api/auth/oidc/callback` |
| Scopes | `openid profile email` |
| Username claim | `preferred_username` |
| Email claim | `email` |
| Display name claim | `name` |
| Enable this OIDC provider | on |

Use the test button on the provider row; it should report **OIDC connection successful**. The login page then shows **Sign in with authentik** under the password form. The password form stays, so the local administrator can still get in if Authentik is down.  

How Dockhand 1.0.49 treats the login:  

- The user is matched on `preferred_username`. If a Dockhand user of that name exists it is reused and keeps its password; otherwise Dockhand creates a new user on the first login.
- In the free edition every signed-in user is an administrator. Roles, **Admin claim** and **Claim to role mappings** need an Enterprise licence.
- For that reason the Authentik Application is bound to the group `authentik Admins` (`ALLOWED_GROUP` in the script). Other Authentik users are refused by Authentik and never get a Dockhand account. Change the constant and re-run the script to use another group.
- The route keeps `authentik-forwardauth@file`, so the Authentik session already exists when the button is pressed and the sign-in is a single click.

| Symptom | Cause | Fix |
|---------|-------|-----|
| "Failed to reach OIDC issuer" on the test button | The container cannot reach `https://auth.asbblog.com`. Dockhand fetches discovery, token and userinfo itself. | Check DNS and outbound HTTPS from the container: `docker exec dockhand-dockhand-1 curl -sI https://auth.asbblog.com`. |
| "Failed to exchange authorization code" with `invalid_client` | The secret in Dockhand differs from `/root/.dockhand-oidc-secret`. | Paste it again, without a trailing space or newline. |
| Authentik shows "Redirect URI Error" | The Redirect URI in Dockhand is not exactly the callback above. | Correct it; no trailing slash, `https`. |
| Authentik shows "Permission denied" | The user is not in `authentik Admins`. | Add the user to the group, or change `ALLOWED_GROUP`. |
| The button only works on `https://dockhand.asbblog.com` | The redirect URI is that one origin. | On `http://192.168.0.17:3081` use the password form. |

</br>

### Calibre behind Authentik

`calibre2.asbblog.com` is the web desktop of the `linuxserver/calibre` container on Unraid. The container publishes its port 8080 as `192.168.0.95:19003` (https 8181 as `19292`, the content server 8081 as `10991` once it is started inside Calibre).  

| Path | Where it is set | Origin |
|------|-----------------|--------|
| LAN and Internet | Cloudflare tunnel, Public Hostname `calibre2.asbblog.com` | `https://192.168.0.17` (type **HTTPS**), **Origin Server Name** `calibre2.asbblog.com` |
| Traefik | `lan-calibre2` in `traefik-internal.yaml` | `http://192.168.0.95:19003` |

The tunnel type must be HTTPS. With `http://192.168.0.17` Traefik answers every request with a redirect to https and the browser loops.  

The container has its own HTTP Basic login (`CUSTOM_USER` / `PASSWORD` in the Unraid template). To avoid a second prompt, Authentik sends it:  

1. In Authentik, Directory, Users, the user, Edit, Attributes, add the two values. A group's attributes work as well.  

``` yaml
calibre_username: the CUSTOM_USER value
calibre_password: the PASSWORD value
```

2. Turn the feature on:  

``` bash
docker exec -i authentik-worker ak shell < fix-calibre2-basic-auth.py
```

3. The route uses `authentik-forwardauth-basic@file`, the only middleware that forwards the `Authorization` header from the outpost.  
4. Sign out of Authentik and in again. The outpost reads attributes at login.  

| Symptom | Cause | Fix |
|---------|-------|-----|
| Calibre keeps asking for a password after the Authentik login, and typing it does not help | The signed-in user has no `calibre_username` / `calibre_password`, or the values are wrong. On this route Traefik replaces whatever the browser sends. | Correct the attributes, then sign out of Authentik and in again. |
| It worked, then asks again after the container password was changed | The attribute still holds the old password. | Same fix. |

User attributes travel inside the id_token, which the shared middleware forwards as `X-authentik-jwt`. Other applications behind forward-auth can therefore read `calibre_password` from that header, although none of them is logged in to with it.  

</br>

## Tailscale widget in Homarr

The Homarr on `192.168.0.21` (`homarr3.asbblog.com`) shows the tailnet devices through a custom widget, `full-download-vpn/homarr-widgets/tailscale.json`. Homarr cannot ask Tailscale directly, so a small collector on this host (`192.168.0.17`, which runs `tailscaled`) turns `tailscale status --json` into the JSON the widget reads. Only name, OS, online state and last-seen time are served; no keys, addresses, routes or user IDs.  

| Piece | Where | Notes |
|-------|-------|-------|
| Collector | `tailscale-collector.py`, run by `tailscale-collector.service` | `http://192.168.0.17:18082/tailscale/devices`, needs `Authorization: Bearer <token>`. `/healthz` is open. |
| Token | `/root/.tailscale-collector-token` (mode 600, never committed) | Read on every request, so replacing the file rotates it. |
| Widget | `homarr-widgets/tailscale.json` | Format `homarr-custom-widget-v2`, source `http://192.168.0.17:18082`, auth `bearer`. |

Install the collector:  

``` bash
openssl rand -hex 32 > /root/.tailscale-collector-token && chmod 600 /root/.tailscale-collector-token
install -m 755 tailscale-collector.py /usr/local/bin/tailscale-collector.py
install -m 644 tailscale-collector.service /etc/systemd/system/tailscale-collector.service
systemctl daemon-reload && systemctl enable --now tailscale-collector
curl -s -H "Authorization: Bearer $(cat /root/.tailscale-collector-token)" http://192.168.0.17:18082/tailscale/devices | head -c 300
```

Then in Homarr, as an administrator: Management, **Custom Widgets**, import `tailscale.json`; on the new entry choose Actions, **Configure sources**, confirm the URL `http://192.168.0.17:18082` and paste the token as the bearer credential. Add the widget to a board in edit mode.  

The widget reports "Tailscale unavailable" when the collector cannot be reached or answers 401 or 503. That means the collector failed, not that the devices are offline.  

</br>

## Which Authentication Each Route Uses

Forward-auth is the default, but it only works for an interactive browser. Anything that talks to an API with its own token, or runs a non-browser client, is given a different gate. The decisions so far, all recorded in `traefik-internal.yaml`:  

| Service | Gate on the LAN route | Why |
|---------|-----------------------|-----|
| Most web UIs (`*arr`, dashboards, Grafana, Portainer, n8n, ...) | `authentik-forwardauth@file` | Browser applications; SSO works. |
| Immich (`immich`, on `192.168.0.104`) | `lan-and-docker`; Immich's own login with the Authentik OIDC button | The mobile app sends an Immich bearer token and never holds an Authentik cookie, so forward-auth redirected every `/api` call to the login page and broke uploads. |
| Proxmox nodes (`pve*`) | `lan-and-docker`; Proxmox OIDC against Authentik | API pollers and the console cannot complete a browser redirect. |
| TrueNAS (`truenas1`) | `lan-and-docker`; TrueNAS login | No practical web-UI OIDC. Forward-auth meant logging in twice and interfered with its websocket. |
| Synology DSM (`nas`, on `192.168.0.87:5001`) | `authentik-forwardauth@file`, then DSM's own login with the **authentik** button (`fix-nas-oidc.py`) | Forward-auth stays because DSM is used from a browser here. Synology's desktop and mobile apps cannot pass it; point them at `192.168.0.87` directly, or move the route to `lan-and-docker` if they must use the name. The tunnel route goes straight to the NAS and is gated by Cloudflare Access. |
| Dockhand (`dockhand`, container `dockhand-dockhand-1` on `.17:3081`) | `authentik-forwardauth@file`, then Dockhand's own login with the **authentik** button (`fix-dockhand-oidc.py`) | Browser application. Forward-auth keeps the page off the open LAN name; the OIDC button replaces the second password. The OIDC Application is limited to `authentik Admins` because every Dockhand user is an administrator in the free edition. |
| Calibre desktop (`calibre2`, container `calibre` on Unraid `192.168.0.95:19003`) | `authentik-forwardauth-basic@file` (`fix-calibre2-basic-auth.py`) | The container has one HTTP Basic login of its own. The outpost supplies it after the Authentik check, so there is a single sign-in. |
| Umbrel (`umbrel`, umbrelOS dashboard on `192.168.0.179:8089`) | `authentik-forwardauth@file`, then Umbrel's own password | The Cloudflare tunnel must send `umbrel.asbblog.com` to `https://192.168.0.17` with **Origin Server Name** `umbrel.asbblog.com`. Pointed straight at `http://192.168.0.179:8089` the request never reaches Traefik, so Authentik is skipped and only Cloudflare Access (if enabled on the hostname) stands in front. |
| Plex web UI (`plex`, `/web/` only) | `lan-only` + CrowdSec bouncer (`fix-plex` in `traefik-docker-fix.yaml`) | Native clients use port 32400 directly and carry their own authentication. |
| Jellyfin (`jellyfin`, this stack) | `authentik-forwardauth@file` (`fix-jellyfin`) | Browser use. Native clients cannot pass forward-auth: point them at `jellyfin3` or at port 8096. |
| Jellyfin for native clients (`jellyfin3`, this stack; `jelly`, Unraid `.95`) | `lan-and-docker`; Jellyfin's own login | Native clients carry their own authentication. |
| Seerr (`seerr`; `jellyseerr`) | `seerr`: `lan-only` (`lan-seerr` in `traefik-lan-docker.yaml`). `jellyseerr`: `lan-and-docker`; Seerr's own login | Native clients carry their own authentication. |
| Open WebUI (`openwebui`, container `open-webui` on `.17:8087`) | `lan-and-docker`; application login (first sign-up becomes admin, after which Open WebUI switches local sign-up off by itself; leave it off, because new accounts are active immediately) or the Authentik OIDC button (`fix-openwebui-oidc.py`). An Authentik login merges into a local account only when the emails match exactly; otherwise it creates a new account with `DEFAULT_USER_ROLE` (`user` here, so Authentik membership is enough; before that it was `pending` and needed approval in Admin Panel, Users) | Replaced the 2024-era instance on Unraid `.95`. API clients and the websocket carry no Authentik cookie, so forward-auth would break them; native OIDC instead. The tunnel route is gated by Cloudflare Access. |
| Vaultwarden (`vault1`, on Unraid `192.168.0.95:4743`) | `lan-and-docker`; Vaultwarden's own login with "Use single sign-on" against Authentik (`fix-vaultwarden-oidc.py`), then the master password | The browser extension and the desktop and mobile apps send a Vaultwarden bearer token and never hold an Authentik cookie, so forward-auth redirected every `/api` and `/identity` call to the login page. The tunnel route is gated by Cloudflare Access. |
| Ollama (`ollama`, relay on pve7 `192.168.0.160:11436`) | `lan-and-docker` | Ollama has no authentication. Port 11434 on pve7 is NVIDIA Personal AI Router's `ollama-proxy`, which only accepts plaintext from loopback; `11436` is an nginx relay to it that, together with pve7's firewall, admits only `.95` and `.17`. The tunnel route is gated by Cloudflare Access. The stack's Open WebUI reaches it directly as `http://192.168.0.160:11436` (`OLLAMA_BASE_URL`). |
| Status page (`status`) | `lan-only` + CrowdSec bouncer | Read-only dashboard, LAN only. |

Two things hold for every row:  

- **`lan-and-docker` is not a LAN-only gate.** It is `lan-only` plus the Docker bridge gateway, and the gateway is the source address of everything `cloudflared` relays from the Internet. Any tunnel hostname pointed at Traefik therefore passes it, and Cloudflare Access is then the only control in front of the application's own login (Ollama has none). Use `lan-only` for anything that must never be reachable through the tunnel, and check in Cloudflare Zero Trust that every published hostname has an Access policy.  
- **Every router carries `traefik-bouncer@file`**, including all of `traefik-internal.yaml`. LAN, Docker and tailnet clients are in the bouncer's `clientTrustedIPs` and are never looked up; a tunnel client is judged on its real address.  

Forward-auth itself is all-or-nothing: one domain-wide provider covers every `authentik-forwardauth` host. `fix-authentik-outpost.py` binds it to one group (`authentik Admins` by default), so an Authentik account that exists only to use Immich or Open WebUI does not also reach Portainer, UniFi and the Traefik dashboard.  

</br>

## Configure CrowdSec

Create a CrowdSec account, and obtain your security engine enrollment key from:  

- [https://app.crowdsec.net/security-engines](https://app.crowdsec.net/security-engines)  

> **Preferred on this deployment:** put the key in `.env` as `CROWDSEC_ENROLL_KEY` (and optionally `CROWDSEC_ENROLL_NAME`, default `mediastack`) and recreate the container with `docker compose up -d crowdsec`. The `crowdsec` service passes these through as `ENROLL_KEY` / `ENROLL_INSTANCE_NAME`, and the image enrolls itself on start-up, so a rebuilt data directory re-enrolls without anyone remembering the command below. A blank key skips enrollment. Either way, finish by accepting the engine in the console UI and confirm with `docker exec crowdsec cscli console status`.  

The manual equivalent, and the rest of the one-time setup (the enroll key shown is upstream's example, use your own):  

``` bash
sudo docker exec crowdsec cscli console enroll cm1yipaufk0021g1u01fq27s3
sudo docker exec crowdsec cscli collections install crowdsecurity/base-http-scenarios crowdsecurity/http-cve crowdsecurity/linux crowdsecurity/iptables crowdsecurity/sshd crowdsecurity/traefik crowdsecurity/plex
sudo docker exec crowdsec cscli parsers install crowdsecurity/syslog-logs crowdsecurity/iptables-logs crowdsecurity/sshd-logs crowdsecurity/traefik-logs crowdsecurity/whitelists
sudo docker exec crowdsec cscli appsec-configs install crowdsecurity/virtual-patching crowdsecurity/appsec-default crowdsecurity/generic-rules
sudo docker exec crowdsec cscli appsec-rules install crowdsecurity/base-config
sudo docker exec crowdsec cscli console enable console_management
sudo docker exec crowdsec cscli capi register
sudo docker exec crowdsec cscli bouncers add traefik-bouncer
```

Crowdsec will output the Local API Key (crowdsecLapiKey) for the bouncer:  

``` bash
API key for 'traefik-bouncer':

   8andilX0JKYIu8z+R4imPkIgG+TMdCttAuMaHrsV7ZU

Please keep this key since you will not be able to retrieve it!
```

The CrowdSec Local API Key goes in `.env`, **not** in `traefik-dynamic.yaml`. The repository copy of that file carries the placeholder `__CROWDSEC_LAPI_KEY__`; a real key was committed there once, and this repository is public.  

``` bash
# .env
CROWDSEC_LAPI_KEY=8andilX0JKYIu8z+R4imPkIgG+TMdCttAuMaHrsV7ZU     # upstream's example value, use your own
```

``` bash
./install-traefik-config.sh     # or ./restart.sh
```

`./rotate-crowdsec-key.sh` does all of this in one step: it mints a key, writes it to `.env`, installs it, checks through Traefik that the new key works and only then revokes the old one.  

You must go back to [https://app.crowdsec.net/security-engines](https://app.crowdsec.net/security-engines) and approve registration of the new CrowdSec docker engine into the online portal.  

Check the status of Crowdsec components:  

``` bash
sudo docker exec crowdsec cscli console status
sudo docker exec crowdsec cscli collections list
sudo docker exec crowdsec cscli scenarios list
sudo docker exec crowdsec cscli parsers list
sudo docker exec crowdsec cscli bouncers list
sudo docker exec crowdsec cscli alerts list
sudo docker exec crowdsec cscli metrics


sudo docker exec crowdsec cscli appsec-configs list
sudo docker exec crowdsec cscli appsec-rules list
```

Crowdsec will display the following output:  

``` bash
+--------------------+-----------+------------------------------------------------------+
| Option Name        | Activated | Description                                          |
+--------------------+-----------+------------------------------------------------------+
| custom             | ✅        | Forward alerts from custom scenarios to the console  |
| manual             | ✅        | Forward manual decisions to the console              |
| tainted            | ✅        | Forward alerts from tainted scenarios to the console |
| context            | ✅        | Forward context with alerts to the console           |
| console_management | ✅        | Receive decisions from console                       |
+--------------------+-----------+------------------------------------------------------+
-------------------------------------------------------------------------------------------------------------
 COLLECTIONS                                                                                                 
-------------------------------------------------------------------------------------------------------------
 Name                               📦 Status    Version  Local Path                                         
-------------------------------------------------------------------------------------------------------------
 crowdsecurity/base-http-scenarios  ✔️  enabled  1.0      /etc/crowdsec/collections/base-http-scenarios.yaml 
 crowdsecurity/http-cve             ✔️  enabled  2.9      /etc/crowdsec/collections/http-cve.yaml            
 crowdsecurity/iptables             ✔️  enabled  0.2      /etc/crowdsec/collections/iptables.yaml            
 crowdsecurity/linux                ✔️  enabled  0.2      /etc/crowdsec/collections/linux.yaml               
 crowdsecurity/plex                 ✔️  enabled  0.1      /etc/crowdsec/collections/plex.yaml                
 crowdsecurity/sshd                 ✔️  enabled  0.5      /etc/crowdsec/collections/sshd.yaml                
 crowdsecurity/traefik              ✔️  enabled  0.1      /etc/crowdsec/collections/traefik.yaml             
-------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------
 PARSERS                                                                                                      
--------------------------------------------------------------------------------------------------------------
 Name                            📦 Status    Version  Local Path                                             
--------------------------------------------------------------------------------------------------------------
 crowdsecurity/cri-logs          ✔️  enabled  0.1      /etc/crowdsec/parsers/s00-raw/cri-logs.yaml            
 crowdsecurity/dateparse-enrich  ✔️  enabled  0.2      /etc/crowdsec/parsers/s02-enrich/dateparse-enrich.yaml 
 crowdsecurity/docker-logs       ✔️  enabled  0.1      /etc/crowdsec/parsers/s00-raw/docker-logs.yaml         
 crowdsecurity/geoip-enrich      ✔️  enabled  0.5      /etc/crowdsec/parsers/s02-enrich/geoip-enrich.yaml     
 crowdsecurity/http-logs         ✔️  enabled  1.3      /etc/crowdsec/parsers/s02-enrich/http-logs.yaml        
 crowdsecurity/iptables-logs     ✔️  enabled  0.5      /etc/crowdsec/parsers/s01-parse/iptables-logs.yaml     
 crowdsecurity/plex-allowlist    ✔️  enabled  0.2      /etc/crowdsec/parsers/s02-enrich/plex-allowlist.yaml   
 crowdsecurity/sshd-logs         ✔️  enabled  2.9      /etc/crowdsec/parsers/s01-parse/sshd-logs.yaml         
 crowdsecurity/syslog-logs       ✔️  enabled  0.8      /etc/crowdsec/parsers/s00-raw/syslog-logs.yaml         
 crowdsecurity/traefik-logs      ✔️  enabled  0.9      /etc/crowdsec/parsers/s01-parse/traefik-logs.yaml      
 crowdsecurity/whitelists        ✔️  enabled  0.3      /etc/crowdsec/parsers/s02-enrich/whitelists.yaml       
--------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------
 Name             IP Address  Valid  Last API pull  Type  Version  Auth Type 
-----------------------------------------------------------------------------
 traefik-bouncer              ✔️                                   api-key   
-----------------------------------------------------------------------------
No active alerts
------------------------------------------------------------------------------------------------------
 APPSEC-CONFIGS                                                                                       
------------------------------------------------------------------------------------------------------
 Name                          📦 Status    Version  Local Path                                       
------------------------------------------------------------------------------------------------------
 crowdsecurity/appsec-default  ✔️  enabled  0.2      /etc/crowdsec/appsec-configs/appsec-default.yaml 
 crowdsecurity/generic-rules   ✔️  enabled  0.3      /etc/crowdsec/appsec-configs/generic-rules.yaml  
------------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------
 APPSEC-RULES                                                                                 
----------------------------------------------------------------------------------------------
 Name                       📦 Status    Version  Local Path                                  
----------------------------------------------------------------------------------------------
 crowdsecurity/base-config  ✔️  enabled  0.1      /etc/crowdsec/appsec-rules/base-config.yaml 
----------------------------------------------------------------------------------------------
```

## Traefik Configuration Files

| Repository file | Installed as (`/opt/data/traefik/`) | Purpose |
|-----------------|--------------------------------------|---------|
| `traefik-static.yaml` | `traefik.yaml` | Entrypoints (which trust `X-Forwarded-*` from the Docker bridge gateway only), Let's Encrypt via the Cloudflare DNS challenge, file + docker providers (the docker provider through `socket-proxy`), Prometheus metrics, the CrowdSec bouncer plugin. Static configuration: a change needs a Traefik restart. |
| `traefik-dynamic.yaml` | `dynamic.yaml` (mode `600`) | TLS options and the `security-headers`, `authentik-forwardauth` and `traefik-bouncer` middlewares. Holds the CrowdSec key once installed. |
| `traefik-internal.yaml` | `internal.yaml` | Split-horizon LAN routers (`lan-*`, priority 100) for every published hostname, including services on other LAN hosts (Unraid `.95`, Immich `.104`, the Proxmox nodes, pve7's Ollama relay). Also defines the `lan-only` and `lan-and-docker` allowlists. Backends in this compose project are addressed by container name. |
| `traefik-docker-fix.yaml` | `docker-fix.yaml` | `fix-*` twins of the `@docker` routers carrying the forward-auth + CrowdSec chain. |
| `traefik-lan-docker.yaml` | `lan-docker.yaml` | Twins of the `@docker` routers that are not in `docker-fix.yaml`. Hand-maintained; the generator is no longer in the repository. |
| (none) | `qb2-api.yaml` | qBittorrent API bypass for LAN callers. **Live only, not tracked in the repository**: the installer leaves it alone and reminds you on every run. Commit it. |

All five tracked files are installed by `./install-traefik-config.sh`, which `restart.sh` runs and which is also safe to run by itself:  

``` bash
./install-traefik-config.sh                    # render and install; no restart
./install-traefik-config.sh --render-only DIR  # render into DIR, touch nothing live
```

The repository copies carry placeholders rather than this deployment's values, and the installer fills them in from `.env`:  

| Placeholder | From `.env` |
|-------------|-------------|
| `__DNS_ZONE__` | `CLOUDFLARE_DNS_ZONE` |
| `__DOCKER_HOST_IP__` | `LOCAL_DOCKER_IP` |
| `__DOCKER_GATEWAY__` | `DOCKER_GATEWAY` |
| `__CROWDSEC_LAPI_KEY__` | `CROWDSEC_LAPI_KEY` |

A file copied into place by hand still contains the placeholders and matches no hostname at all, so always go through the installer. It refuses to install a file with an unresolved placeholder, keeps a differing live file as `*.bak.<timestamp>`, and lists any `*.yaml` Traefik is loading from that directory that the repository does not have.  

The file provider watches `/opt/data/traefik/`, so an installed `internal.yaml`, `dynamic.yaml`, `docker-fix.yaml` or `lan-docker.yaml` takes effect within seconds without a restart.  

A router name must be unique across all of these files. Traefik keeps the first definition it loads (files load in name order) and skips the rest with only a warning; `lan-grafana` and `lan-portainer` were defined twice that way. The CI check fails on a duplicate.  

`lan-only` allows `192.168.0.0/24`, `192.168.30.0/24`, the Headscale tailnet `100.64.0.0/10`, `10.100.0.0/22` and loopback. `lan-and-docker` adds the mediastack bridge **gateway** (`DOCKER_GATEWAY`, `172.28.10.1`), which is the source address of a container that reaches Traefik through the published port and of everything the tunnel relays. It used to add the whole bridge subnet.  

Traefik's access log is `/opt/data/logs/traefik/access.log` (JSON) and is rotated by `logrotate-traefik.conf`, installed as `/etc/logrotate.d/traefik`. For requests relayed by `cloudflared` its `ClientHost` is now the real client, not the bridge gateway, which is what lets CrowdSec see them.  

</br>

## Networks, Ports and the Docker Socket

The stack uses three Docker networks:  

| Network | Who is on it | Why |
|---------|--------------|-----|
| `mediastack` (`DOCKER_SUBNET`) | Traefik and everything it routes to | The front network. |
| `mediastack-data` | PostgreSQL, Valkey, Authentik (server and worker), Guacamole | The database tier. Valkey has no password and PostgreSQL's account is the superuser, so the download clients, `*arr` apps and browser containers must not be able to reach them. |
| `mediastack-socket` (internal) | `socket-proxy`, Traefik, Homarr, the status page | The Docker API, read-only. |

**Docker socket.** Only `socket-proxy` and Portainer mount `/var/run/docker.sock`. A `:ro` bind mount protects the socket file, not the API behind it, so each container that mounted it was root-equivalent on the host. `socket-proxy` answers the container list, inspect and events endpoints and refuses everything else (`POST=0`). Homarr's container start / stop buttons therefore no longer work; its container list does. Portainer keeps the socket because managing Docker is its job.  

**Direct ports.** The `*arr` apps, qBittorrent, SABnzbd, FlareSolverr, Tdarr, Authentik's plain-HTTP port and the status page are published on `APP_BIND_IP`, which defaults to `127.0.0.1`. Whoever reaches those ports skips Traefik and Authentik, so they are no longer on every interface. If something on the LAN talks to them directly (a dashboard on another host, an external Tdarr node, another `*arr` instance), set `APP_BIND_IP` in `.env` to this host's LAN address. Plex, Jellyfin and Traefik's 80 / 443 are on every interface as before. PostgreSQL is on `POSTGRESQL_BIND_IP`, also `127.0.0.1` by default.  

**Images.** Every image is pinned as `name:tag@sha256:digest`; Dependabot proposes bumps (`.github/dependabot.yml`; on a fork it has to be enabled once under Insights, Dependency graph). `restart.sh` still pulls, but only what the file pins, keeps the previous images for rollback, and refuses to replace a running image with an older one unless given `--allow-downgrade`.  

</br>

## Status Dashboard

`statuspage/app.py` is a stdlib-only Python dashboard (service `statuspage`, image `python:3.13-alpine`). It reads the Docker API through `socket-proxy` (it does not mount the socket, and runs as an unprivileged user on a read-only filesystem) and renders every container's state grouped by the `homepage.*` labels already on the services, so there is no second list of services to keep in sync.  

- `http://127.0.0.1:8400/` on the Docker host is the dashboard, auto-refreshing every 20 seconds (`http://192.168.0.17:8400/` only if `APP_BIND_IP` is set to the LAN address: the page has no login and lists every container on the host). `/api` returns the same data as JSON and `/healthz` is the liveness probe used by the compose healthcheck.  
- `https://status.asbblog.com/` is served by the `statuspage@docker` router (Traefik labels on the service) with the `lan-only`, `security-headers` and `traefik-bouncer` middlewares.  
- To reach it by name, add a UniFi DNS record `status.asbblog.com -> 192.168.0.17` for the LAN. For access from outside, add a tunnel public hostname `status.asbblog.com -> http://192.168.0.17:8400` with Cloudflare Access required, because the page has no login of its own; that needs `APP_BIND_IP` set to the LAN address.  

</br>

## Helper Scripts

All live in `full-download-vpn/` and read `.env` from the same directory.  

| Script | Use |
|--------|-----|
| `restart.sh` | Full deploy / update: checks `.env` (and makes it owner-only), generates missing secrets, warns about credentials that were once published, validates the compose file, creates missing data directories, installs the configuration files, refuses to move a service to an older image, stops and removes **this stack's** containers (no longer every container on the host), refuses to start if a non-Docker process owns a published port, starts the stack and verifies it. `--rolling` skips the stop and recreates only what changed; `--fix-permissions` is the one-off recursive ownership / mode repair that used to run every time; `--allow-downgrade` overrides the image check. |
| `install-traefik-config.sh` | Render the Traefik and CrowdSec files from `.env` and install them, see [Traefik Configuration Files](#traefik-configuration-files). |
| `check-leaked-secrets.sh` | Report which values in `.env` are still ones that were committed to this public repository (it holds only their SHA-256). Anything it lists must be replaced at its source. |
| `secure_authentik_database.sh`, `create_guacamole_database.sh` | One-time PostgreSQL setup for Authentik and Guacamole. With `GUACAMOLE_DB_USERNAME` / `GUACAMOLE_DB_PASSWORD` in `.env`, the Guacamole script also gives Guacamole its own non-superuser role, on a new or an existing database. Neither prints the password. |
| `rotate-crowdsec-key.sh` | Mint a new CrowdSec bouncer key, store it in `.env`, install it, check through Traefik that the new key works, and only then revoke the old one. |
| `crowdsec-allowlist.sh` | Re-apply the CrowdSec allowlist. It lives in CrowdSec's SQLite database, not in a config file, so it is lost when that volume is rebuilt. |
| `fix-authentik-outpost.py`, `fix-immich-oidc.py`, `fix-proxmox-oidc.py`, `fix-openwebui-oidc.py`, `fix-vaultwarden-oidc.py`, `fix-nas-oidc.py`, `fix-dockhand-oidc.py`, `set-authentik-icons.py` | Authentik objects, see [Scripted Authentik Configuration](#scripted-authentik-configuration). |
| `generate-bookmarks.sh` | Render `bookmarks.html` from `.env`. |
| `get-apikeys.sh` | Show which `*arr` API keys exist, masked; `--show` prints them in `.env` format (needs `yq` and `xmllint`). |
| `sync-jackett-to-whisparr.sh` / `jackett_to_whisparr.py` | Copy Jackett indexers into Whisparr; the API keys come from `.env`. |
| `fixit.sh` | Refresh the NordLynx private key in `.env` from the NordVPN API. |
| `untrack-env-files.sh` | One-time: remove `.env` files from git tracking while keeping them on disk. |
| `restart-old.sh` | The previous restart script, kept for reference. |

</br>

## WebUI Management For Docker - Portainer  

Managing Docker via the CLI can be complex and challenging, especially for users who are not familiar with command-line syntax and operations. The CLI requires precise commands and a good understanding of Docker’s functionalities, which can be time-consuming and prone to errors.  

MediaStack includes the "**Community Edition**" of Portainer, which offers a user-friendly alternative to CLI, by providing a graphical web application to manage Docker environments. With Portainer, users can easily deploy, configure, and monitor Docker containers through an intuitive interface. This reduces the complexity and learning curve associated with the CLI, making Docker management accessible and efficient for both beginners and experienced users. Portainer simplifies Docker operations, enhances productivity, and improves overall user experience.  

You can access your Portainer instance at: [http://localhost:9000](http://localhost:9000)  

</br>  

## Piracy Notice  

Using Docker to deploy the applications in the MediaStack is a great way to store, manage, and access your digital media that you own, or have legally acquired, and particularly when dealing with the digital media your children are exposed to. Docker allows easy deployment, updates, and maintenance, ensuring optimal performance without system interference.  

We strongly emphasise the ethical and legal use of technology, advocating for managing media that users have rights to, such as purchased copies. Our community does not condone or tolerate piracy or related discussions. Piracy violates intellectual property laws and undermines content creators. Our forums focus on supporting users in managing their media content legally and responsibly.  

By respecting legal guidelines and content creators' rights, we ensure a supportive, ethical community dedicated to lawful media management.

<!-- ARCH-DIAGRAM:START -->

## Architecture

> Auto-generated architecture diagram. See [`docs/context-map.md`](docs/context-map.md) for the full context map (core application, containers/cloud, and database connections).

```mermaid
flowchart TD
  User([User / Client])
  App["mediastack"]
  DB0[("PostgreSQL / AlloyDB")]
  SVC0["Cloudflare Workers"]
  Img["Container image<br/>(Docker/Compose)"]
  Deploy["GKE / Kubernetes"]
  User --> App
  App --> DB0
  App --> SVC0
  App -.deploy.-> Img
  Img -.deploy.-> Deploy
```

<!-- ARCH-DIAGRAM:END -->
