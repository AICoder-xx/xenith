[English](./README.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v1.0.1

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b)

A high-efficiency NVIDIA CUDA miner for Pearl (PRL), using the `pearlhash` algorithm.

## Release v1.0.1 highlights

- Set core and memory clock offsets in MHz with native NVML (`--coff`, `--moff`), apply settings after startup with `--oc-delay`, or reset clocks, offsets and the power limit with `sudo /opt/xenith/bin/xenith --reset-oc`. After an unexpected exit or forced stop, Xenith recovers each card’s saved offsets and power limit by PCI slot.
- For RTX 50 series, use `--mclock 810`. On RTX 5080 with GDDR7 and driver 595.99.02, the core sustained 2800+ MHz in P5 at this setting. `--mclock 405` put the core in P8 at 180 MHz. The 405 MHz memory lock is an optional low-power setting for supported RTX 30, RTX 40 and CMP cards.
- The TUI now shows the core clock offset (`+coff`), memory temperature where available, restart count per GPU, and `Pool credited estimate (1h/6h/24h)`. Persistent NVML telemetry feeds the display. Set the local averaging window with `--hashrate-avg` (default 30 seconds).
- Improved Stratum socket `SIGPIPE` handling in long-running worker processes so transient stream closures no longer reset active workers, helping long-run pool-credited hashrate track local hashrate. In multi-rig fleet validation across six rigs (32× RTX 5080 at 7.537 PH/s), `SIGPIPE` events, worker errors and restarts were all zero.
- `--exit-on-error` returns `70` for a worker or GPU fault, `72` for a startup timeout, stall or driver timeout, and `75` for a missing GPU. Startup identifies missing PCIe cards and can continue on available GPUs. A `*` skips one position in a per-card tuning list, e.g. `--coff '300,*,350'`.
- Slim Docker and cloud containers can start without `/etc/machine-id` or with `/tmp` as the working directory.

## Downloads and SHA-256 checksums

Use either download channel. Both distribute the same files. Each archive also has a checksum sidecar.

[Release page and configurator](https://powcoins.ai/xenith) · [GitHub Release v1.0.1](https://github.com/AICoder-xx/xenith/releases/tag/v1.0.1) · [Checksum list](./SHA256SUMS.txt)

| File | POWCOINS mirror | GitHub Release |
| --- | --- | --- |
| `xenith-1.0.1-linux-x86_64.tar.zst` | [Download](https://dl.powcoins.ai/xenith/v1.0.1/xenith-1.0.1-linux-x86_64.tar.zst) · [Checksums](https://dl.powcoins.ai/xenith/v1.0.1/xenith-1.0.1-linux-x86_64.tar.zst.sha256) | [Download](https://github.com/AICoder-xx/xenith/releases/download/v1.0.1/xenith-1.0.1-linux-x86_64.tar.zst) · [Checksums](https://github.com/AICoder-xx/xenith/releases/download/v1.0.1/xenith-1.0.1-linux-x86_64.tar.zst.sha256) |
| `xenith-1.0.1-hiveos.tar.gz` | [Download](https://dl.powcoins.ai/xenith/v1.0.1/xenith-1.0.1-hiveos.tar.gz) · [Checksums](https://dl.powcoins.ai/xenith/v1.0.1/xenith-1.0.1-hiveos.tar.gz.sha256) | [Download](https://github.com/AICoder-xx/xenith/releases/download/v1.0.1/xenith-1.0.1-hiveos.tar.gz) · [Checksums](https://github.com/AICoder-xx/xenith/releases/download/v1.0.1/xenith-1.0.1-hiveos.tar.gz.sha256) |
| `install.sh` | [Download](https://powcoins.ai/xenith/install.sh) | [Download](https://github.com/AICoder-xx/xenith/releases/download/v1.0.1/install.sh) |

| File | Size | SHA-256 |
| --- | --- | --- |
| `xenith-1.0.1-linux-x86_64.tar.zst` | 188.9 MiB | `9fa1bfe42d3075c37ae00cb73a9e1cb980d64bcb7cfc33315c99c97e8af2e8d6` |
| `xenith-1.0.1-hiveos.tar.gz` | 210.4 MiB | `f8b96a09b5c41dc767e4e615eedef92fe421efe400c5ffc2e01bf7cd425cfc28` |
| `install.sh` | 997.8 KiB | `bb8e8c8588ef6e840928eab4177b23e9755c127813fc6e90be45be79197fd78b` |

Download the three files and the repository checksum list into the same directory, then run

```sh
sha256sum -c SHA256SUMS.txt
```

## Quick start

### Web configurator

Select a pool region, TLS and optional clock settings, then choose Linux or HiveOS and copy the generated command or flight sheet fields. [Open the configurator](https://powcoins.ai/xenith)

### Linux service (systemd)

Replace `<YOUR_PRL_WALLET>` with your public Pearl payout address and `rig01` with a worker name. The installer writes `/etc/xenith/config.json`, then enables and starts `xenith.service`.

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s -- \
  --algo pearlhash --url 'tls://hk.pool.peryn.ai:3443' \
  --url 'singapore.pool.peryn.ai:3333' --user '<YOUR_PRL_WALLET>' --worker 'rig01' --mclock 810

systemctl status xenith --no-pager
journalctl -u xenith -f
```

### Standalone CLI

For a fresh host, download and verify the installer and Linux archive. Install the local archive without a wallet, then start the binary in the foreground. This lets you read pool and share messages directly.

```sh
sudo bash ./install.sh --archive ./xenith-1.0.1-linux-x86_64.tar.zst
sudo /opt/xenith/bin/xenith --algo pearlhash \
  --url 'tls://hk.pool.peryn.ai:3443' --url 'singapore.pool.peryn.ai:3333' \
  --user '<YOUR_PRL_WALLET>' --worker 'rig01' --pass 'x'
```

| Option | Meaning |
| --- | --- |
| `--algo pearlhash` | PearlHash algorithm. |
| `--url` | Primary pool. Repeat in priority order to add a backup. Use `tls://` for an encrypted connection. |
| `--user` | Public Pearl payout address. |
| `--worker` | Worker name for this rig. |
| `--pass` | Pool password, usually `x`. |
| `--mclock` | Lock memory clock in MHz, where supported. |
| `--cclock` | Lock core clock in MHz, where supported. |
| `--coff`, `--moff` | Core and memory clock offsets in MHz (single value or comma-separated per-GPU list; `*` skips a slot). |
| `--oc-delay` | Delay in seconds before applying clock and power settings after startup. |
| `--pl` | Board power limit in watts. Clock and power changes require `sudo` / NVIDIA management permissions. |
| `--reset-oc` | Reset locked clocks, offsets and power limits to saved or driver defaults and exit. |

**RTX 5080 tuning.** Use `--mclock 810 --pl 260 --coff 300` for a 260 W power limit and +300 MHz core offset. An alternative high-clock profile is `--mclock 810 --cclock 2872 --coff 438 --pl 306`. Check stability on your own card.

### HiveOS Custom Miner

Select coin `PRL`, choose your wallet, select **Custom** as the miner and open **Setup Miner Config** (or copy the Flight Sheet JSON below and click **Flight Sheets → Import from Clipboard** in HiveOS). Apply the saved flight sheet to your rig.

| Field | Value |
| --- | --- |
| Miner name | `xenith` |
| Installation URL | `https://dl.powcoins.ai/xenith/v1.0.1/xenith-1.0.1-hiveos.tar.gz` (or GitHub Release URL) |
| Hash algorithm | `pearlhash` |
| Wallet and worker template | `%WAL%.%WORKER_NAME%` |
| Pool URL | `hk.pool.peryn.ai:3333` and `singapore.pool.peryn.ai:3333` (or `tls://hk.pool.peryn.ai:3443` for TLS) |
| Pass | `x` |
| Extra config arguments | Use `--mclock 810` on RTX 50 series. For an RTX 5080 at 260 W, use `--mclock 810 --pl 260 --coff 300`. Leave empty for driver defaults. |

[Download the importable Flight Sheet JSON](./hiveos/pearl.json)

```json
{
  "name": "PRL_XENITH_CUSTOM",
  "isFavorite": false,
  "items": [
    {
      "coin": "PRL",
      "pool_ssl": false,
      "pool_urls": [
        "hk.pool.peryn.ai:3333",
        "singapore.pool.peryn.ai:3333"
      ],
      "dpool_ssl": false,
      "miner": "custom",
      "miner_alt": "xenith",
      "miner_config": {
        "url": "hk.pool.peryn.ai:3333\nsingapore.pool.peryn.ai:3333",
        "algo": "pearlhash",
        "pass": "x",
        "miner": "xenith",
        "template": "%WAL%.%WORKER_NAME%",
        "install_url": "https://dl.powcoins.ai/xenith/v1.0.1/xenith-1.0.1-hiveos.tar.gz",
        "user_config": "--mclock 810"
      },
      "pool_geo": []
    }
  ]
}
```

### Upgrade an existing Linux service

Run the installer again without `--user` to keep the existing configuration and restart the service.

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

## Platforms and developer fee

Xenith supports NVIDIA Ampere, Ada Lovelace and Blackwell GPUs on x86-64 Ubuntu 20.04, 22.04 and 24.04 LTS, and ships as a HiveOS Custom Miner. Use an NVIDIA driver compatible with your GPU and the bundled CUDA runtime. The supported host baseline is glibc 2.31. The highest glibc symbol version required by the bundled ELF binaries is 2.30.

**0.5% Launch Developer Fee.** The current launch developer fee is 0.5% (capped at a standard maximum of 1.0%). Pool fees are set separately by each pool.

## Engineering features

- **Mixed-GPU rigs.** Xenith detects each supported card and selects its kernel and workload size at startup.
- **Self-contained runtime.** The installer includes a decoder and the release supplies its own runtime. You can install it without setting up Python, Docker, zstd or the CUDA Toolkit.
- **Component integrity.** At startup, the launcher verifies the Ed25519-signed inventory and checks the covered components. A failed integrity check stops the launch with exit code `78`.
- **Memory clock and power limit.** Apply the settings in one command. When Xenith stops normally via Ctrl+C or the service manager, it resets the clocks it controls to the driver defaults.

## Peryn benchmarks

Net user hashrate is the share work Peryn credited to the user divided by elapsed time. It already reflects the miner’s developer fee. Net board efficiency divides the same work by measured GPU board energy. In Pearl’s units, 1 TH/s represents 10¹² multiply–accumulate operations per second.

For the RTX 5090 (500 W) and RTX 4090 (450 W), miners ran on the same physical card in eight mirrored windows per GPU, using the driver’s default P2 memory clock. Each miner ran for two windows per GPU, totaling 1,380 seconds. For the RTX 5080 (260 W, memory locked at 810 MHz), four miners rotated across four cards at Peryn HK over four 50-minute rounds, giving each miner about 200 minutes across all four cards.

The four-card RTX 5080 test ran on Xenith’s Blackwell `sm_120a` scanning kernel.

| GPU | Miner | Developer fee | Net user hashrate (TH/s) | Net board efficiency (TH/W) |
| --- | --- | --- | --- | --- |
| RTX 5090 | `Xenith` | 0.5% | 443.8 | 0.894 |
| RTX 5090 | `OneZ***Miner 1.8.7` | 1% | 382.2 | 0.764 |
| RTX 5090 | `Pe*kMiner 2.22.3` | 2% | 427.6 | 0.855 |
| RTX 5090 | `B*Miner 100.90` | 2% | 329.9 | 0.660 |
| RTX 4090 | `Xenith` | 0.5% | 365.5 | 0.880 |
| RTX 4090 | `OneZ***Miner 1.8.7` | 1% | 365.5 | 0.813 |
| RTX 4090 | `Pe*kMiner 2.22.3` | 2% | 352.5 | 0.785 |
| RTX 4090 | `B*Miner 100.90` | 2% | 339.4 | 0.755 |
| RTX 5080 | `Xenith` | 0.5% | 227.8 | 0.884 |
| RTX 5080 | `OneZ***Miner 1.8.7` | 1% | 205.7 | 0.800 |
| RTX 5080 | `Pe*kMiner 2.22.1` | 2% | 201.9 | 0.785 |
| RTX 5080 | `B*Miner 100.90` | 2% | 198.9 | 0.771 |

- **RTX 5090.** Xenith ranked first on both measures in these windows. Compared with `OneZ***Miner`, net hashrate was 16.1% higher and net board efficiency was 17.0% higher.
- **RTX 4090.** Xenith and `OneZ***Miner` tied at 365.5 TH/s to one decimal place. Xenith averaged 415.5 W against 449.4 W, a reduction of 33.9 W. Its board efficiency ranked first, 8.2% higher.
- **RTX 5080.** In the comparison shown, Xenith ranked first on both measures, 10.8% ahead of `OneZ***Miner` in net hashrate and 10.5% in net board efficiency.

Each chart uses a separate zoomed axis for each GPU. The ≈ mark indicates a truncated scale.

![Net user hashrate by GPU](./assets/benchmark-hashrate.png)

![Net board efficiency by GPU](./assets/benchmark-efficiency.png)

## Pool endpoints

The table lists regional connection templates. The last column identifies the transport seen in a physical-GPU accepted-share run. The benchmark measurements on the RTX 5090 and RTX 4090 used Peryn TLS. The other observations come from qualification runs of the mining engine.

| Pool | Regional host | TCP port | TLS port | Observed acceptance |
| --- | --- | --- | --- | --- |
| [Peryn](https://peryn.ai/mine) | `hk.pool.peryn.ai` | 3333 | 3443 | TCP, TLS |
| [Kryptex](https://pool.kryptex.com/en/prl) | `prl-hk.kryptex.network` | 7048 | 8048 | TLS |
| [LuckyPool](https://pearl.luckypool.io/how-to-mine) | `pearl-hk.luckypool.io` | 3360 | 3360 | TCP |
| [HeroMiners](https://pearl.herominers.com/how-to-mine-pearl-prl/) | `hk.pearl.herominers.com` | 1200 | 1200 | TLS |
| [Pearl Fortune](https://github.com/pearlfortune/pearl-miner/blob/main/README.md) | `global.pearlfortune.org` | 8888 | Unconfirmed | TCP |
| [2Miners](https://prl.2miners.com/help) | `asia-prl.2miners.com` | 1818 | 11818 | TCP |

## Multi-GPU operation and GPU OS

In continuous six-GPU rig verification across 1,441 telemetry samples (5-second intervals), workers recorded 0 restarts, NVIDIA logged 0 Xid errors, and peak swap usage for the miner service remained 0 MiB.

After enrolling rigs with the [GPU OS](https://powcoins.ai/xenith) management agent, the fleet console is available from desktop and mobile browsers. Monitor rigs remotely, switch a group of workers to another pool, or inspect and tune an individual card in the 3D view. The console estimates net earnings from pool output, coin prices, measured or estimated power draw, and your electricity rate. Learn more at [powcoins.ai/xenith](https://powcoins.ai/xenith).

## Reporting problems

Please include your OS and kernel version, GPU model(s) and NVIDIA driver version, pool endpoint, `xenith --dry-run` routing output (if applicable), and the first ~40 lines of `/var/log/xenith/miner.log` (or `/var/log/miner/custom/xenith.log` on HiveOS).

## License and third-party notices

Xenith is a proprietary commercial binary release. The distribution terms and the licenses for bundled components are available in [LICENSE](./LICENSE) and [Third-party notices](./THIRD_PARTY_NOTICES.md).
