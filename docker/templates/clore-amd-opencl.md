# Xenith AMD Consumer GPU Deployment Guide (Clore.ai & Linux OpenCL / ROCm)

One-click container template and host setup notes for consumer **AMD Radeon RX 7900 XTX** (`gfx1100`, RDNA 3) and **AMD Radeon RX 9070 XT** (`gfx1201`, RDNA 4) GPUs using ROCm / OpenCL across Xenith's multi-coin suite (`PRL`, `BC3`, `QTC`, `PROX`, and other supported GPU PoW algorithms).

> Developer fee disclosure: **0.5%** on Pearl (`PRL` / `pearlhash`) and **2.0%** on supported altcoins.

## 1. Host Prerequisites (Linux / Clore.ai)

Ensure the host provides the AMD kernel fusion driver (`/dev/kfd`) and DRI render nodes (`/dev/dri/renderD*`) with ROCm 6.2+ or Mesa/ROCm OpenCL ICD installed:

```sh
ls -la /dev/kfd /dev/dri
rocminfo | grep -E "Name:|Marketing Name:" || clinfo -l
```

- **RX 7900 XTX (`gfx1100`)**: supported natively on ROCm 6.x (`HSA_OVERRIDE_GFX_VERSION=11.0.0` only if your host ROCm userland requires override).
- **RX 9070 XT (`gfx1201`)**: requires Linux kernel `>= 6.12` + ROCm `>= 6.3` / `amdgpu` firmware with RDNA 4 OpenCL ICD.

## 2. Clore.ai Container Template (JSON)

Paste into the Clore.ai custom Docker template editor and replace `<YOUR_WALLET>` with your payout address:

```json
{
  "image": "ghcr.io/aicoder-xx/xenith:2.4.1",
  "ports": {
    "4068": "http"
  },
  "devices": [
    "/dev/kfd",
    "/dev/dri"
  ],
  "group_add": [
    "video",
    "render"
  ],
  "env": {
    "GPU_BACKEND": "opencl",
    "ROCM_VISIBLE_DEVICES": "all",
    "COIN": "pearl",
    "ALGO": "pearlhash",
    "WALLET": "<YOUR_PRL_WALLET>",
    "WORKER": "auto",
    "POOL": "tls://hk.pool.peryn.ai:3443",
    "BACKUP_POOL": "singapore.pool.peryn.ai:3333",
    "PROXY": "",
    "AUTO_TUNE": "0",
    "TEMP_TARGET": "83",
    "MEM_TEMP_TARGET": "95",
    "API_BIND": "127.0.0.1:4068",
    "EXTRA_ARGS": ""
  },
  "command": "/usr/local/bin/docker-entrypoint.sh"
}
```

## 3. Direct `docker run` Examples (Multi-Coin)

### Pearl (`PRL` / `pearlhash`)

```sh
docker run -d --name xenith-amd --restart unless-stopped \
  --device=/dev/kfd --device=/dev/dri \
  --group-add video --group-add render \
  --ipc=host --security-opt seccomp=unconfined \
  -p 127.0.0.1:4068:4068 \
  -e GPU_BACKEND="opencl" \
  -e COIN="pearl" \
  -e WALLET="<YOUR_PRL_WALLET>" \
  -e WORKER="amd-7900xtx-01" \
  -e POOL="tls://hk.pool.peryn.ai:3443" \
  -e BACKUP_POOL="singapore.pool.peryn.ai:3333" \
  ghcr.io/aicoder-xx/xenith:2.4.1
```

### Multi-Coin Presets (`BC3` / `Quantus` / `Proxima`)

| Coin | `COIN` Env | `ALGO` Env | Example Primary Pool |
| :--- | :--- | :--- | :--- |
| **Bitcoin III (`BC3`)** | `bitcoin_iii` | `bc3hash` | `theminershaven.org:3612` |
| **Quantus (`QTC`)** | `quantus` | `qpow_poseidon2` | `tls://qtc-hk.kryptex.network:8049` |
| **Proxima (`PROX`)** | `proxima` | `proxima_pow` | `tls://eu.prox.k1pool.com:9701` |

## 4. Telemetry & Thermal Verification

Inspect local HTTP telemetry (never expose `:4068` directly to the public internet without authentication):

```sh
curl -fsS http://127.0.0.1:4068/
```
