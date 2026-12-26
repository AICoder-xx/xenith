# Xenith Intel Arc Linux & Docker Deployment Guide (B580 / A770 OpenCL)

Deployment template for **Intel Arc B580** (Battlemage, Xe2) and **Intel Arc A770** (Alchemist, Xe-HPG) GPUs on Linux using Intel Compute Runtime (OpenCL / Level Zero) across Xenith's multi-coin PoW suite (`PRL`, `BC3`, `QTC`, `PROX`).

> Developer fee disclosure: **0.5%** on Pearl (`PRL` / `pearlhash`) and **2.0%** on supported altcoins.

## 1. Linux Host Driver & Compute Runtime Setup

1. Use Linux kernel `>= 6.8` for **Arc A770** (`i915` / `xe`) or `>= 6.12` for **Arc B580** (`xe` DRM driver).
2. Install Intel Compute Runtime OpenCL ICD and Level Zero loader on Ubuntu 22.04 / 24.04:

```sh
sudo apt-get update
sudo apt-get install -y --no-install-recommends \
  intel-opencl-icd \
  libze1 \
  clinfo
sudo usermod -aG render,video "${USER}"
```

3. Verify OpenCL device enumeration before starting the container:

```sh
ls -la /dev/dri/renderD*
clinfo -l
```

## 2. Docker Deployment (`docker run`)

Mount `/dev/dri` and pass the host `render` group so the container accesses Intel Arc render nodes without privileged mode:

```sh
RENDER_GID="$(stat -c '%g' /dev/dri/renderD128)"

docker run -d --name xenith-intel-arc --restart unless-stopped \
  --device=/dev/dri:/dev/dri \
  --group-add "${RENDER_GID}" \
  --group-add video \
  --security-opt no-new-privileges:true \
  -p 127.0.0.1:4068:4068 \
  -e GPU_BACKEND="opencl" \
  -e ZE_FLAT_DEVICE_HIERARCHY="COMPOSITE" \
  -e COIN="pearl" \
  -e WALLET="<YOUR_PRL_WALLET>" \
  -e WORKER="arc-b580-01" \
  -e POOL="tls://hk.pool.peryn.ai:3443" \
  -e BACKUP_POOL="singapore.pool.peryn.ai:3333" \
  -e AUTO_TUNE="0" \
  -e TEMP_TARGET="82" \
  -e API_BIND="127.0.0.1:4068" \
  ghcr.io/aicoder-xx/xenith:2.4.0
```

## 3. Multi-Coin Environment Presets

Switch coins by setting `COIN`, `WALLET`, and `POOL`:

| Coin | `COIN` Env | `ALGO` Env | Example Primary Pool | Backup Pool |
| :--- | :--- | :--- | :--- | :--- |
| **Pearl (`PRL`)** | `pearl` | `pearlhash` | `tls://hk.pool.peryn.ai:3443` | `singapore.pool.peryn.ai:3333` |
| **Bitcoin III (`BC3`)** | `bitcoin_iii` | `bc3hash` | `theminershaven.org:3612` | `us.theminershaven.org:3612` |
| **Quantus (`QTC`)** | `quantus` | `qpow_poseidon2` | `tls://qtc-hk.kryptex.network:8049` | `eu.himpool.com:1582` |
| **Proxima (`PROX`)** | `proxima` | `proxima_pow` | `tls://eu.prox.k1pool.com:9701` | `eu.prox.k1pool.com:9700` |

## 4. Health & Power Telemetry Checks

```sh
curl -fsS http://127.0.0.1:4068/
docker logs --tail 40 xenith-intel-arc
```

- Keep Resizable BAR (`ReBAR`) enabled in BIOS/UEFI for optimal Arc B580 / A770 throughput.
- Keep `API_BIND=127.0.0.1:4068` bound to loopback (or place behind an authenticated LAN reverse proxy).
