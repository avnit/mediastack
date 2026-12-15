# MediaStack Project (Docker)

## Overview

MediaStack is a comprehensive, containerized media management solution built on Docker. This project provides an integrated stack of applications for media streaming, automation, security, and remote access.

## Application Components  

MediaStack provides a production-ready solution for managing and streaming media collections using applications such as Jellyfin and Plex. The platform leverages Docker containerization to integrate media servers with automation tools (Radarr, Sonarr, Lidarr, etc.) for comprehensive media library management.  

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
| Status Page (`statuspage/app.py`) | Status Page is a stdlib-only Python dashboard that renders live container state from the Docker socket (`:8400`, `status.asbblog.com`) |  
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

The platform supports secure remote connectivity through two primary methods:

- **Reverse Proxy Architecture:** Traefik reverse proxy with Authentik identity provider and CrowdSec intrusion prevention provides enterprise-grade security including automated Let's Encrypt TLS certificates, SSO/OAuth2/OpenID/SAML/RADIUS/LDAP authentication, and multi-factor authentication. The Traefik Certs Dumper utility extracts certificates for integration with external systems.

- **VPN Mesh Network:** Headscale (open-source Tailscale coordination server) enables secure WireGuard-based VPN connectivity for authorized clients. Headplane provides web-based management interface for Headscale configuration.

> **Security Note:** The Traefik reverse proxy is configured with modern cipher suites, enforcing TLSv1.2 and TLSv1.3 minimum protocols with strict security headers to ensure maximum protection for internet-facing connections.  

</br>

## Network Access Configuration

### Internal Network Access

For local network access, edit the `Import Bookmarks - MediaStackGuide Applications (Internal URLs).html` file and replace all `localhost` entries with the IP address of the Docker host system. Import the updated bookmarks into your web browser.

### External Network Access

For internet access, edit the `Import Bookmarks - MediaStackGuide Applications (External URLs).html` file and replace all `YOUR_DOMAIN_NAME` entries with your registered domain name.

All containers in the Docker Compose configuration include Traefik labels for automatic service discovery and routing. Configure port forwarding on your gateway/router to direct ports 80 and 443 to the Docker host IP address. Alternative ports can be specified using the `REVERSE_PROXY_PORT_HTTP(S)` variables in the `.env` file.  

## Repository Structure and Deployment

> Deployment-specific documentation for this fork (how `*.asbblog.com` is reached on the LAN and through the Cloudflare Tunnel, the `host-prod` / `master` branch model, the Traefik configuration files, which authentication each route uses, the scripted Authentik setup, the status dashboard and the helper scripts) lives in the repository root [README.md](../README.md). This file keeps upstream's deployment guide plus the [Deployment Notes & Known Issues](#deployment-notes--known-issues) below.


The MediaStack repository is organized into configuration directories:

- **base-working-files:** Contains core configuration files and scripts required for all deployments. Download these files to your Docker host directory.

- **docker-compose.yaml Configurations:** Select one configuration based on your VPN requirements:

  - **full-download-vpn:** All network traffic is routed through Gluetun VPN tunnel for maximum privacy. Recommended for production deployments.
  
  - **mini-download-vpn:** Only SABnzbd (Usenet) and qBittorrent (Torrent) traffic is routed through Gluetun VPN tunnel.
  
  - **no-download-vpn:** No VPN configuration. All traffic uses direct internet connectivity.

After downloading the files, configure the `docker-compose.yaml`, `.env`, and related configuration files from the `base-working-files` directory.  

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
  Seerr   Seerr_Gluetun@  ---- Gluetun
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
  style Seerr   stroke:#2962FF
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
  Seerr_Gluetun@{   animation: fast }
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
  Seerr   Seerr_NIC@      ---- NIC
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
  style Seerr   stroke:#2962FF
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
  Seerr_NIC@{       animation: fast }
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
  Seerr   Seerr_NIC@   ---- NIC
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
  style Seerr   stroke:#2962FF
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
  Seerr_NIC@{       animation: fast }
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

## Configuration Requirements

Complete the following configuration steps to deploy MediaStack:

1. Download all files from the `base-working-files` directory and one of the `docker-compose.yaml` configurations to the same directory
2. Configure the `.env` file with system-specific values
3. Replace `example.com` with your registered domain name in the following files:
   - `headscale-config.yaml`
   - `headplane-config.yaml`
   - `traefik-dynamic.yaml`
   - `traefik-internal.yaml`
   - `traefik-static.yaml`
4. Generate a 32-character random string for the `cookie_secret` variable in `headplane-config.yaml`
5. Update the `FOLDER_FOR_YAMLS` variable in `restart.sh` script to match your deployment directory
6. Enable script execution: `sudo chmod 775 *sh`
7. Deploy the stack: `./restart.sh`

> **Note:** The `restart.sh` script validates the `.env` configuration and manages the deployment process automatically.

### Post-Deployment Configuration

Complete PostgreSQL configuration:

1. Configure Authentik database access: `./secure_authentik_database.sh`
2. Initialize Guacamole database: `./create_guacamole_database.sh`
3. Restart the stack: `./restart.sh`  

<br>

## Environment File Setup

MediaStack uses environment files to store configuration and sensitive credentials. To protect your sensitive data from being committed to version control:

### Initial Setup

1. **Copy the template file**:
   ```bash
   cp .env.template .env
   ```

2. **Edit the `.env` file** with your actual values:
   - VPN credentials (`VPN_USERNAME`, `VPN_PASSWORD`)
   - Domain and email settings (`CLOUDFLARE_EMAIL`, `CLOUDFLARE_DNS_ZONE`, `CLOUDFLARE_DNS_API_TOKEN`)
   - Database passwords (use `openssl rand -base64 60` to generate secure passwords)
   - Email configuration for Authentik notifications
   - Plex claim token from [https://account.plex.tv/en/claim](https://account.plex.tv/en/claim)

3. **Extract API Keys** (after first deployment):
   ```bash
   ./get-apikeys.sh
   ```
   This script will output all service API keys in both human-readable format and ready-to-use `HOMEPAGE_VAR_*` format for your Homepage dashboard.

4. **Generate Browser Bookmarks** (optional):
   ```bash
   chmod +x generate-bookmarks.sh
   ./generate-bookmarks.sh
   ```
   This script creates a `bookmarks.html` file with all MediaStack service links using your current `LOCAL_DOCKER_IP` from the `.env` file. Import this file into your browser for quick access to all services.
   
   > **Tip:** Re-run this script whenever you change your Docker host IP address to update all bookmark links automatically.


### Git Repository Safety

If you're maintaining this as a git repository and want to ensure your `.env` file is never accidentally committed:

1. **Run the untrack script** (one time only):
   ```bash
   chmod +x untrack-env-files.sh
   ./untrack-env-files.sh
   ```

2. **Commit the protection files**:
   ```bash
   git add .gitignore .env.template
   git commit -m "Add environment file template and gitignore"
   git push
   ```

After this setup:
- ✅ Your `.env` file will never be tracked by git
- ✅ `git pull` will never overwrite your local configuration
- ✅ New users can easily copy `.env.template` to get started
- ✅ Sensitive credentials remain secure

> **Security Note**: The `.gitignore` file is configured to exclude `.env`, `.env-old`, and `homepage.env` files from version control to prevent accidental credential exposure.

<br>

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
vi headscale-config.yaml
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

## Configure CrowdSec

Create a Crowdsec account, and obtain your Crowdsec security engine enrolement key from:  

- [https://app.crowdsec.net/security-engines](https://app.crowdsec.net/security-engines)  

``` bash
sudo docker exec crowdsec cscli console enroll cmcrb46280003jr02n1xkn3kx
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

The CrowdSec Local API Key (crowdsecLapiKey) needs to be added to the Traefik `dynamic.yaml` file  

``` bash
sudo vi traefik-dynamic.yaml
```

``` yaml
          crowdsecLapiKey: 8andilX0JKYIu8z+R4imPkIgG+TMdCttAuMaHrsV7ZU
```

``` bash
./restart.sh
```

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

## WebUI Management For Docker - Portainer  

Managing Docker via the CLI can be complex and challenging, especially for users who are not familiar with command-line syntax and operations. The CLI requires precise commands and a good understanding of Docker’s functionalities, which can be time-consuming and prone to errors.  

MediaStack includes the "**Community Edition**" of Portainer, which offers a user-friendly alternative to CLI, by providing a graphical web application to manage Docker environments. With Portainer, users can easily deploy, configure, and monitor Docker containers through an intuitive interface. This reduces the complexity and learning curve associated with the CLI, making Docker management accessible and efficient for both beginners and experienced users. Portainer simplifies Docker operations, enhances productivity, and improves overall user experience.  

You can access your Portainer instance at: [http://localhost:9000](http://localhost:9000)  

</br>  

## Deployment Notes & Known Issues

Findings from a full-stack outage on the `192.168.0.17` LXC (Proxmox host, PVE kernel `7.0.14-14`), and the fixes applied to this repository. Read this before debugging a stack that will not come up.

### The failure cascade, in the order it actually bites

A single host-port collision can look like four unrelated faults. When Docker cannot bind a published port it tears the container's network endpoint down *after* the process has launched, leaving a namespace with interfaces but no gateway. Gluetun then reports:

```
ERROR default route not found: in 4 route(s)
```

That message names the symptom, not the cause. Because ~30 host ports and every media application share gluetun's namespace via `network_mode: service:gluetun`, one conflict takes down Plex, Jellyfin, qBittorrent, SABnzbd, the *arr suite, Bazarr, Tdarr and FlareSolverr at once.

`restart.sh` now runs `check_port_conflicts()` after `cleanup_containers()` and refuses to start if a non-Docker process owns a published port. (`cleanup_containers()` itself now stops and removes only this compose project's containers; it used to remove every container on the host.)

### Diagnosing "default route not found"

Distinguish a genuine Docker networking fault from a gluetun bug with a throwaway container using gluetun's exact setup:

```bash
docker run --rm --network mediastack --cap-add NET_ADMIN --device /dev/net/tun -p 32400:32400 alpine:3 ip route
```

| Result | Meaning |
| :--- | :--- |
| No `default via <gateway>` | Docker network or bridge fault. Inspect `docker network inspect mediastack` for `Internal: true` or a `gateway_mode_ipv4` mismatch, and confirm the `br-*` interface holds the gateway address. |
| Default route present | The network is fine; gluetun cannot parse it. Version problem — see below. |

### gluetun pinned to v3.41.3

> **Current state (Nov 2026):** `docker-compose.yaml` pins `qmcgaw/gluetun:v3.41.1` again (commit `36fcc9a`, 2026-11-06, which also dropped `UPDATER_PERIOD=24h`), and that version has been running healthy on the current PVE kernel. The analysis below records why `v3.41.3` was chosen in September 2026 and remains the procedure to follow if the `default route not found` crash-loop reappears.

`v3.41.1` fails to recognise the IPv4 default route on recent PVE kernels and crash-loops. Confirmed by two observations: an identical throwaway container sees the route without trouble, and `v3.41.1` *also* succeeds once IPv6 routes are removed:

```bash
docker run --rm --network mediastack --cap-add NET_ADMIN --device /dev/net/tun \
  --sysctl net.ipv6.conf.all.disable_ipv6=1 qmcgaw/gluetun:v3.41.1 2>&1 | grep -i 'default route'
```

So the fault is gluetun's route enumeration tripping over `fe80::/64` and `ff00::/8`, not a missing route. `v3.41.3` handles it correctly with IPv6 present, which is why the image is pinned rather than worked around with a sysctl — a sysctl would disable IPv6 for every container sharing the namespace. Related upstream report: [community-scripts/ProxmoxVE#13390](https://github.com/community-scripts/ProxmoxVE/issues/13390).

**Do not float this image to `:latest`.** Pin it, and test a new tag with the throwaway-container command above before bumping.

### NordVPN OpenVPN server list goes stale

After the routing fix, OpenVPN failed repeatedly with:

```
WARN [openvpn] TLS Error: TLS key negotiation failed to occur within 60 seconds
```

A handshake that never gets a reply is **not** an authentication failure — bad credentials or a lapsed subscription fail *after* the handshake with `AUTH_FAILED`. NordVPN rotates server IPs faster than gluetun's release cadence, so the list baked into the image goes stale. `UPDATER_PERIOD=24h` on the gluetun service now refreshes it daily. To refresh immediately:

```bash
docker run --rm -v "${FOLDER_FOR_DATA}/gluetun:/gluetun" qmcgaw/gluetun:v3.41.3 update -enduser -providers nordvpn
```

Also note that `SERVER_COUNTRIES` and `SERVER_REGIONS` are **ANDed**. Setting both narrows the candidate pool to a handful of servers; clearing `SERVER_REGIONS` widens it considerably when connections keep failing.

### Traefik: acme.json permissions gate every certificate

Traefik refuses to load an `acme.json` looser than `600` and drops the entire resolver:

```
ERR The ACME resolve is skipped from the resolvers list
    error="unable to get ACME account: permissions 777 for /letsencrypt/acme.json are too open"
ERR Error while creating certificate store
    error="unable to find certificate for domains ... falling back to the internal generated certificate"
```

Every `secureweb` route then serves Traefik's self-signed certificate. The downstream symptom is confusing — Tailscale cannot reach Headscale and reports `tls: unrecognized name`, which reads like a DNS or SNI problem rather than a file mode.

One defence is in place: `restart.sh` sets `600` (owner root) on `acme.json` in the directory Traefik actually mounts as `/letsencrypt`: `TRAEFIK_ACME_DIR`, `/opt/traefik/letsencrypt` unless `.env` says otherwise. Until December 2026 it guarded `$FOLDER_FOR_DATA/traefik/letsencrypt/acme.json` instead, a file nothing reads, and the recursive `chmod` that used to loosen things on every run is gone (it is now the explicit `./restart.sh --fix-permissions`). A `traefik-init` sidecar that re-asserted the mode on every container start was added in September 2026 and removed again in commit `36fcc9a` (2026-11-06), so a plain `docker compose up -d` after something loosens `acme.json` will reproduce this failure until `restart.sh` is run or the mode is fixed by hand (`chmod 600 /opt/traefik/letsencrypt/acme.json`).

### CrowdSec: null YAML documents in the acquisition file

```
Error: any only supports arrays, was !!null
```

CrowdSec parses `acquis.yaml` as a multi-document stream and rejects any document that parses as null. A trailing `---`, or a datasource block that is entirely commented out, produces exactly that. Verify with:

```bash
python3 -c "import yaml,sys; print([type(d).__name__ for d in yaml.safe_load_all(open(sys.argv[1]))])" "${FOLDER_FOR_DATA}/crowdsec/acquis.yaml"
```

`['dict', 'NoneType']` means a null document is present; it should print only `dict` entries. Keep commented-out datasources' `---` separators commented too.

### Valkey must bind 0.0.0.0

Valkey is published on `0.0.0.0`, not `127.0.0.1`. It is consumed cross-host — a loopback bind leaves it reachable locally, so it looks healthy while silently breaking every remote consumer. If a remote container cannot reach its cache, check this bind address first.

### Prometheus: config lives outside the TSDB directory

`prometheus.yml` is mounted from `${FOLDER_FOR_DATA}/prometheus-config/`, not from inside `${FOLDER_FOR_DATA}/prometheus/`. Nesting the config inside the data directory means clearing a corrupt write-ahead log also deletes the configuration.

Recovering from `opening storage failed: get segment range: segments are not sequential`:

```bash
docker compose stop prometheus
rm -rf "${FOLDER_FOR_DATA}/prometheus/wal" "${FOLDER_FOR_DATA}/prometheus/chunks_head"
chown -R "${PUID}:${PGID}" "${FOLDER_FOR_DATA}/prometheus"
docker compose up -d prometheus
```

This discards up to roughly two hours of un-flushed samples; anything already compacted into blocks survives.

**If you change this mount path, create the directory first.** Docker silently creates a *directory* named `prometheus.yml` when the bind-mount source is missing, and Prometheus then fails to start. `restart.sh` creates `prometheus-config` for this reason.

### SQLite corruption

`database disk image is malformed` appeared simultaneously in CrowdSec, Mylar, Bazarr, Lidarr and Whisparr.

**Check the filesystem before assuming a cause.** SQLite locking is unreliable over NFS and corruption is the usual outcome there, so that is the first thing to rule out — but on this deployment it was not the cause:

```bash
stat -f -c '%n is %T' "${FOLDER_FOR_DATA}" "${FOLDER_FOR_MEDIA}"
# /opt/data is ext2/ext3     <- local, so NFS is not the explanation
# /shared/media is nfs       <- media only; no application databases live here
```

With `FOLDER_FOR_DATA` on local ext4, look instead at:

- **A full or failing disk.** SQLite cannot complete a write and leaves a torn page. `df -h "${FOLDER_FOR_DATA}"` and `dmesg -T | grep -iE 'i/o error|ext4|blk_update'`.
- **Repeated hard kills.** A crash-looping dependency takes every `network_mode: service:gluetun` container down with it, and Docker escalates to SIGKILL after the stop timeout. Days of that, with applications killed mid-transaction, damages databases that would otherwise survive a clean stop.
- **Two processes on one database.** A natively-installed service and its containerised twin pointed at the same data directory will corrupt it. See "Run one Plex, not two".

Audit which files are actually damaged before touching any of them:

```bash
for a in bazarr lidarr mylar sonarr radarr readarr prowlarr; do find "${FOLDER_FOR_DATA}/$a" -maxdepth 2 -name '*.db' 2>/dev/null | while read -r f; do printf '%s: ' "$f"; sqlite3 "$f" 'PRAGMA integrity_check;' 2>&1 | head -1; done; done
```

**`.recover` needs a filter, and the swap needs a guard.** The naive pipe fails:

```bash
sqlite3 broken.db ".recover" | sqlite3 fixed.db
# Parse error near line 8: object name reserved for internal use: sqlite_sequence
```

`.recover` emits `CREATE TABLE sqlite_sequence(name,seq);`, which SQLite refuses because that name is internal. The CLI bails on the first parse error when reading a script, so `fixed.db` ends up holding only the handful of statements that preceded it -- a structurally valid, nearly empty database. Drop those statements instead; losing them only resets AUTOINCREMENT counters, which SQLite recomputes as `max(rowid)+1`:

```bash
sqlite3 broken.db ".recover" | grep -vE '^(CREATE TABLE|INSERT INTO) sqlite_sequence' | sqlite3 fixed.db
```

Then gate the swap on the integrity check rather than reading it by eye, so a failed recovery cannot overwrite the original:

```bash
[ "$(sqlite3 fixed.db 'PRAGMA integrity_check;')" = "ok" ] && mv fixed.db broken.db
```

Always `cp -a` the damaged file aside first. `.recover` reconstructs from intact pages, so a badly damaged database can come back structurally valid but missing rows -- check row counts against what the application should hold before deleting the backup. CrowdSec's database holds only decisions, alerts and machine registrations — it regenerates cleanly, so moving it aside is safe.

Plex keeps its own dated rolling backups in `Plug-in Support/Databases/`; restore the most recent one rather than letting Plex rebuild the library, which loses watch history and collections.

### Run one Plex, not two

A natively-installed `plexmediaserver` and the containerised Plex both want port `32400`. The native service wins on boot, the container's port bind fails, and gluetun's endpoint teardown follows. Pick one:

```bash
systemctl disable --now plexmediaserver
```

The same applies to any application installed both natively and as a container.

### A changed bind-mount path looks exactly like data loss

Symptom: an application comes up factory-reset — empty library, default settings — with nothing in its logs and no container error. Everything is "healthy".

Cause: the bind-mount **source** in `docker-compose.yaml` changed, and a stale copy of the config already existed at the new path. The container mounts whatever is there and starts rebuilding. Docker has no way to know it handed the application the wrong directory.

This happened to Whisparr here. A commit changed:

```diff
-    - /opt/appdata/whisparr:/config
+    - ${FOLDER_FOR_DATA:?err}/whisparr:/config
```

`/opt/data/whisparr` still held a July snapshot from before the config had been moved out, so Whisparr silently adopted it:

| | `/opt/appdata/whisparr` | `/opt/data/whisparr` |
| :--- | :--- | :--- |
| `whisparr2.db` | 18,481,152 bytes, Sep 2 | 1,703,936 bytes, rebuilt that day |
| `MediaCover` | Aug 30 | Jul 12 |

The two-second diagnostic is to compare what the container actually mounted against the timestamps in every candidate directory:

```bash
docker inspect <name> --format '{{range .Mounts}}{{.Source}} -> {{.Destination}}{{println}}{{end}}'
ls -la /opt/appdata/<name>/ /opt/data/<name>/
```

To consolidate onto the new path, stop the container first so its WAL is checkpointed, gate on the source database being sound, and rename the stale directory rather than deleting it:

```bash
[ "$(sqlite3 /opt/appdata/<name>/<app>.db 'PRAGMA integrity_check;')" = "ok" ] \
  && docker compose stop <name> \
  && mv /opt/data/<name> "/opt/data/<name>.stale.$(date +%Y%m%d-%H%M%S)" \
  && cp -a /opt/appdata/<name> /opt/data/<name> \
  && rm -f /opt/data/<name>/*.pid \
  && chown -R "${PUID}:${PGID}" /opt/data/<name> \
  && docker compose up -d <name>
```

Verify in the application's own UI before removing the `.stale.*` directory, and keep the original source until you have.

Two habits avoid the whole class of problem: never change a bind-mount source without checking what already sits at the destination, and treat "the app lost its config" as a mount question before an application question.

### Startup races that are not bugs

The qBittorrent container runs the theme.park `DOCKER_MOD`, which installs `git` and `perl` and clones a repository on every start — roughly 25 seconds before qBittorrent listens. The *arr applications share gluetun's namespace and start first, so they log:

```
System.Net.Http.HttpRequestException: Connection refused (localhost:8200)
```

This clears on its own. A `Failed to authenticate with qBittorrent` that persists *minutes* after qBittorrent is up is a real credential problem in the *arr application's download-client settings, not this race.

Likewise, gluetun logging `[dns] using plaintext DNS at address 1.1.1.1` during startup is expected — it resolves VPN server names in the clear before the tunnel exists. Confirm DNS-over-TLS from the log *after* `VPN is up`, not before.

</br>  

## Piracy Notice  

Using Docker to deploy the applications in the MediaStack is a great way to store, manage, and access your digital media that you own, or have legally acquired, and particularly when dealing with the digital media your children are exposed to. Docker allows easy deployment, updates, and maintenance, ensuring optimal performance without system interference.  

We strongly emphasise the ethical and legal use of technology, advocating for managing media that users have rights to, such as purchased copies. Our community does not condone or tolerate piracy or related discussions. Piracy violates intellectual property laws and undermines content creators. Our forums focus on supporting users in managing their media content legally and responsibly.  

By respecting legal guidelines and content creators' rights, we ensure a supportive, ethical community dedicated to lawful media management.  
