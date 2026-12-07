# Orca VPS Build

Reproducible headless Orca runtime build for the Hostinger VPS.

## Pinned upstream

- Repository: `stablyai/orca`
- Release: `v1.4.294`
- Linux x86_64 asset: `orca-linux.AppImage`
- SHA-256: `d3fcce252ed6c708f08bcd057f45a2e14e00b375461fab5f389b7ff20694b053`

The image runs the headless `serve` runtime under Xvfb. It does not publish an SSH port or bind the relay directly to the VPS host. Traefik will terminate HTTPS for `orca.mypaashub.site` and forward to the internal service port.

The first deployment remains an isolated test. GitHub credentials, Hermes credentials and production deployment permissions are intentionally not included here.
