[English](./README.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v1.0.0

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b)

A high-efficiency NVIDIA CUDA miner for Pearl (PRL), using the `pearlhash` algorithm.

## Release v1.0.0 highlights

- Dedicated `pearlhash` CUDA Tensor Core engine (~99.5% Tensor Core active cycles on Blackwell `sm_120a`), with native kernels for Ada Lovelace and Ampere GPUs
- Peryn pool verified net user hashrate (after 0.5% launch fee): **443.8 TH/s** (0.894 TH/W) on RTX 5090, **365.5 TH/s** (0.880 TH/W, 415.5 W avg) on RTX 4090, and **227.8 TH/s** (0.884 TH/W at 260 W / 810 MHz) on RTX 5080
- `--mclock`, `--cclock` and `--pl` persist pre-mining GPU state to disk, clamp power limits to hardware `[min, max]` bounds, and restore stock clocks on `SIGINT`, `SIGTERM` or restart recovery
- Automatic mixed-GPU routing on multi-card rigs assigns each card's kernel and batch size under one daemon and `:4068` telemetry port, naming any skipped GPU in the startup log
- Self-contained Linux x86-64 and HiveOS runtime (`glibc >= 2.31`, ELF symbols `<= 2.30`) runs without Python, Docker, `zstd` or CUDA Toolkit on the host
- Startup Ed25519 manifest check verifies bundled components before CUDA initialization and stops with exit code `78` if modified
- Verified Stratum TCP/TLS share acceptance across Peryn, Kryptex, LuckyPool, HeroMiners, Pearl Fortune and 2Miners with primary/backup failover
- Promotional **0.5%** launch developer fee (cryptographically bounded to `0.25%–1.0%`)

## Platforms and developer fee

Xenith supports NVIDIA Ampere, Ada Lovelace and Blackwell GPUs on x86-64 Ubuntu 20.04, 22.04 and 24.04 LTS, and ships as a HiveOS Custom Miner. Use an NVIDIA driver compatible with your GPU and the bundled CUDA runtime. The supported host baseline is glibc 2.31. The highest glibc symbol version required by the bundled ELF binaries is 2.30.

**0.5% Promotional Launch Fee.** The built-in schedule moves to a standard fee of 1.0% after the promotion. The client verifies signed fee updates and enforces a range of 0.25%–1.0%. Pool fees are set separately by each pool.

## Engineering features

- **Mixed-GPU rigs.** Xenith detects each supported card and selects its kernel and workload size at startup.
- **Self-contained runtime.** The installer includes a decoder and the release supplies its own runtime. You can install it without setting up Python, Docker, zstd or the CUDA Toolkit.
- **Component integrity.** At startup, the launcher verifies the Ed25519-signed inventory and checks the covered components. A failed integrity check stops the launch with exit code `78`.
- **Memory clock and power limit.** Apply the settings in one command. When Xenith stops normally via Ctrl+C or the service manager, it resets the clocks it controls to the driver defaults.

## Peryn benchmarks

Net user hashrate is the share work Peryn credited to the user divided by elapsed time. It already reflects the miner’s developer fee. Net board efficiency divides the same work by measured GPU board energy. In Pearl’s units, 1 TH/s represents 10¹² multiply–accumulate operations per second.

For the RTX 5090 (500 W) and RTX 4090 (450 W), miners ran on the same physical card in eight mirrored windows per GPU, using the driver’s default P2 memory clock. Each miner ran for two windows per GPU, totaling 1,380 seconds. For the RTX 5080 (260 W, memory locked at 810 MHz), four miners rotated across four cards at Peryn HK over four 50-minute rounds, giving each miner about 200 minutes across all four cards.

The four-card RTX 5080 test used the same `sm_120a` scanning kernel as Xenith 1.0.0. The final signed package was not separately retested at these settings.

| GPU | Miner | Developer fee | Net user hashrate (TH/s) | Net board efficiency (TH/W) |
| --- | --- | --- | --- | --- |
| RTX 5090 | `Xenith 1.0.0` | 0.5% | 443.8 | 0.894 |
| RTX 5090 | `OneZ***Miner 1.8.7` | 1% | 382.2 | 0.764 |
| RTX 5090 | `Pe*kMiner 2.22.3` | 2% | 427.6 | 0.855 |
| RTX 5090 | `B*Miner 100.90` | 2% | 329.9 | 0.660 |
| RTX 4090 | `Xenith 1.0.0` | 0.5% | 365.5 | 0.880 |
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

## Downloads and SHA-256 checksums

Use either download channel. Both distribute the same files. Each archive also has a checksum sidecar.

[Release page and configurator](https://powcoins.ai/xenith) · [GitHub Release v1.0.0](https://github.com/AICoder-xx/xenith/releases/tag/v1.0.0) · [Checksum list](./SHA256SUMS.txt)

| File | POWCOINS mirror | GitHub Release |
| --- | --- | --- |
| `xenith-1.0.0-linux-x86_64.tar.zst` | [Download](https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-linux-x86_64.tar.zst) · [Checksums](https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-linux-x86_64.tar.zst.sha256) | [Download](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-linux-x86_64.tar.zst) · [Checksums](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-linux-x86_64.tar.zst.sha256) |
| `xenith-1.0.0-hiveos.tar.gz` | [Download](https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-hiveos.tar.gz) · [Checksums](https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-hiveos.tar.gz.sha256) | [Download](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-hiveos.tar.gz) · [Checksums](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-hiveos.tar.gz.sha256) |
| `install.sh` | [Download](https://powcoins.ai/xenith/install.sh) | [Download](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/install.sh) |

| File | SHA-256 |
| --- | --- |
| `xenith-1.0.0-linux-x86_64.tar.zst` | `056fe2be81b6656fd46ae857c826d7897a3f00a1deca0077573869f442e1e5b0` |
| `xenith-1.0.0-hiveos.tar.gz` | `0aa50fe913f03ab9f097b9a1091c3d17a061e3e336e62ce5fc342818b40515bc` |
| `install.sh` | `cddcb097d4e068b952cf2c383922c7c80ea5b6a70be788db7671eecee8d2626f` |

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

### HiveOS Custom Miner

Select coin `PRL`, choose your wallet, select **Custom** as the miner and open **Setup Miner Config** (or copy the Flight Sheet JSON below and click **Flight Sheets → Import from Clipboard** in HiveOS). Apply the saved flight sheet to your rig.

| Field | Value |
| --- | --- |
| Miner name | `xenith` |
| Installation URL | `https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-hiveos.tar.gz` |
| Hash algorithm | `pearlhash` |
| Wallet and worker template | `%WAL%.%WORKER_NAME%` |
| Pool URL | `tls://hk.pool.peryn.ai:3443` |
| Pass | `x` |
| Extra config arguments | `--mclock 810` recommended across RTX 30/40/50 (`--mclock 810 --pl 260` for the RTX 5080 sweet spot; leave empty for stock driver clocks). |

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
        "install_url": "https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-hiveos.tar.gz",
        "user_config": "--mclock 810"
      },
      "pool_geo": []
    }
  ]
}
```

### Standalone CLI

For a fresh host, download and verify the installer and Linux archive. Install the local archive without a wallet, then start the binary in the foreground. This lets you read pool and share messages directly.

```sh
sudo bash ./install.sh --archive ./xenith-1.0.0-linux-x86_64.tar.zst
/opt/xenith/bin/xenith --algo pearlhash \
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
| `--pl` | Board power limit in watts. Clock and power changes require NVIDIA management permissions. |

## Pool endpoints

The table lists regional connection templates. The last column identifies the transport seen in a physical-GPU accepted-share run. The v1.0.0 measurements on the RTX 5090 and RTX 4090 used Peryn TLS. The other observations come from qualification runs of the mining engine.

| Pool | Regional host | TCP port | TLS port | Observed acceptance |
| --- | --- | --- | --- | --- |
| [Peryn](https://peryn.ai/mine) | `hk.pool.peryn.ai` | 3333 | 3443 | TCP, TLS |
| [Kryptex](https://pool.kryptex.com/en/prl) | `prl-hk.kryptex.network` | 7048 | 8048 | TLS |
| [LuckyPool](https://pearl.luckypool.io/how-to-mine) | `pearl-hk.luckypool.io` | 3360 | 3360 | TCP |
| [HeroMiners](https://pearl.herominers.com/how-to-mine-pearl-prl/) | `hk.pearl.gfwroute.com` | 1200 | 1200 | TLS |
| [Pearl Fortune](https://github.com/pearlfortune/pearl-miner/blob/main/README.md) | `global.pearlfortune.org` | 8888 | Unconfirmed | TCP |
| [2Miners](https://prl.2miners.com/help) | `asia-prl.2miners.com` | 1818 | 11818 | TCP |

## Six-GPU operation and GPU OS

In a two-hour validation run of the mining engine on one six-GPU rig, the workers restarted 0 times and NVIDIA recorded 0 Xid errors. Peak sampled swap use for the miner service was 0 MiB across 1,441 samples taken five seconds apart.

After enrolling rigs with the GPU OS management agent, the fleet console is available from desktop and mobile browsers. Monitor rigs remotely, switch a group of workers to another pool, or inspect and tune an individual card in the 3D view. The console estimates net earnings from pool output, coin prices, measured or estimated power draw, and your electricity rate.

## Reporting problems

Please include your OS and kernel version, GPU model(s) and NVIDIA driver version, pool endpoint, `xenith --dry-run` routing output (if applicable), and the first ~40 lines of `/var/log/xenith/miner.log` (or `/var/log/miner/custom/xenith.log` on HiveOS).

## License and third-party notices

Xenith is a proprietary commercial binary release. The distribution terms and the licenses for bundled components are available in [LICENSE](./LICENSE) and [Third-party notices](./THIRD_PARTY_NOTICES.md).
