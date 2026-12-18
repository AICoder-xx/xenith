[English](../README.md) | **简体中文** | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v2.0.1

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

支持 **33 种 GPU PoW 矿币**（含 **Pearl `PRL` / `pearlhash`**）与同卡空间双挖（`--dual-coin`）的高能效 NVIDIA CUDA 挖矿客户端，覆盖 Linux `x86_64`、HiveOS、Docker 与 Windows 10 / 11（`POWCOINS Desktop 2.0.1`），原生适配 GeForce RTX 50 / 40 / 30 及 B200 / H200 / H100 / A100 显卡。
开发者费率：Pearl（`PRL`）保持 **0.5%**，其余已支持多链小币种为 **2.0%**。**[网页参数生成器与实时矿池预设 (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[最新版发布页](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. 下载

| 平台 | 安装包 / 镜像 | 大小 |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-2.0.1-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/xenith-2.0.1-linux-x86_64.tar.zst) · [国内镜像](https://dl.powcoins.ai/xenith/v2.0.1/xenith-2.0.1-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/install.sh) | 37.6 MiB |
| **HiveOS 自定义内核** | [`xenith-2.0.1.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/xenith-2.0.1.tar.gz) · [国内镜像](https://dl.powcoins.ai/xenith/v2.0.1/xenith-2.0.1.tar.gz) | 45.1 MiB |
| **Docker 与云算力** | `ghcr.io/aicoder-xx/xenith:2.0.1` · [云平台模板](../docker/templates/) | — |
| **Windows 10 / 11** | **POWCOINS Desktop 2.0.1 (`win64`)** 原生安装包与便携免安装 ZIP，前往 [GitHub Releases](https://github.com/AICoder-xx/xenith/releases/tag/v2.0.1) 或 [powcoins.ai/xenith](https://powcoins.ai/xenith) 下载。 | — |

<details>
<summary>SHA-256 校验值 (v2.0.1)</summary>

```text
d2addac9b5d0c94d1eba7bcc17862021089c38d45b086037575d7d6760ce8eb9  xenith-2.0.1-linux-x86_64.tar.zst
f2ba6ca4dc8c44698c36fe1e2d1b686577170b34e03ec0da10171821d605c9ef  xenith-2.0.1.tar.gz
00b06a3bd040dde32a5f3ec534788462dca6f202c8ac89de31b5741c606d7d06  install.sh
```

可使用 `sha256sum -c SHA256SUMS.txt` 校验（[`SHA256SUMS.txt`](../SHA256SUMS.txt)）。

</details>

## 2. 快速上手

**Linux（`systemd` 一键安装与无缝升级）：**

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s --   --algo pearlhash --url 'tls://hk.pool.peryn.ai:3443'   --url 'singapore.pool.peryn.ai:3333' --user '<YOUR_PRL_WALLET>' --worker 'rig01' --auto-tune

# 升级已有矿机（自动保留 /etc/xenith/config.json）：
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

**HiveOS 自定义内核**（[`hiveos/pearl.json`](../hiveos/pearl.json)）：
- **安装网址（Installation URL）**：`https://dl.powcoins.ai/xenith/v2.0.1/xenith-2.0.1.tar.gz`
- **算法（Hash algorithm）**：`pearlhash` · **矿工名（Miner name）**：`xenith`
- **模板（Template）**：`%WAL%.%WORKER_NAME%` · **矿池地址**：`hk.pool.peryn.ai:3333`
- **额外参数（Extra config arguments）**：`--auto-tune`（或指定整机功耗上限 `--rig-power-cap <W>`）

**Docker 与云算力**（[Vast.ai](../docker/templates/vastai-template.json) · [RunPod](../docker/templates/runpod-template.json) · [Clore.ai](../docker/templates/clore-template.json)）：

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:2.0.1
```

## 3. 常用参数

| 参数 | 说明 |
| :--- | :--- |
| `--url` | 矿池地址（按优先级重复传入可做主备切换；`tls://` 启用加密连接）。 |
| `--user` / `--worker` | Pearl 钱包地址与矿机名（`--pass` 默认为 `x`）。 |
| `--auto-tune` / `--re-tune` | 在线逐卡自动调优（结果缓存于 `/etc/xenith/autotune.json`）；`--re-tune` 强制重测。 |
| `--rig-power-cap <W>` | 整机功耗上限（瓦），自动在混插多卡间按能效分配功耗。 |
| `--mclock` / `--cclock` / `--coff` / `--pl` | 锁显存/核心频率（MHz）、核心频偏（MHz）及单卡功耗上限（W），需 `sudo`。 |
| `--temp-target` / `--mem-temp-target` | 核心温度上限（`°C`，默认 `83`）与显存结温上限（`°C`，默认 `95`）。 |
| `-x` / `--proxy` | 全局 SOCKS5 代理（`socks5://host:1080`，支持 RFC 1929 账密验证，断连不直连）。 |

## 4. 实测对比（Peryn 矿池净算力）

以下为扣除各内核开发费后，Peryn 矿池实际入账的净算力与整卡净能效（`1 TH/s` = `10^12` MAC/s）：

| 显卡 | 挖矿内核 | 开发费率 | 净入账算力 (TH/s) | 整卡净能效 (TH/W) |
| :--- | :--- | :---: | :---: | :---: |
| RTX 5090 | `Xenith` | 0.5% | **443.8** | **0.894** |
| RTX 5090 | `OneZ***Miner 1.8.7` / `Pe*kMiner 2.22.3` / `B*Miner 100.90` | 1–2% | 382.2 / 427.6 / 329.9 | 0.764 / 0.855 / 0.660 |
| RTX 4090 | `Xenith` | 0.5% | **365.5** | **0.880** |
| RTX 4090 | `OneZ***Miner 1.8.7` / `Pe*kMiner 2.22.3` / `B*Miner 100.90` | 1–2% | 365.5 / 352.5 / 339.4 | 0.813 / 0.785 / 0.755 |
| RTX 5080 | `Xenith` | 0.5% | **227.8** | **0.884** |
| RTX 5080 | `OneZ***Miner 1.8.7` / `Pe*kMiner 2.22.1` / `B*Miner 100.90` | 1–2% | 205.7 / 201.9 / 198.9 | 0.800 / 0.785 / 0.771 |

![各显卡净算力对比](./assets/benchmark-hashrate.png)

![各显卡整卡能效对比](./assets/benchmark-efficiency.png)

完整 38 款显卡基准数据与各矿池实时预设请见：**[powcoins.ai/xenith](https://powcoins.ai/xenith)**。

## 5. 更新日志 (v2.0.1)

- **PearlHash 全区域原生 TLS 直连校验（`tls://`）**：内置 PearlHash 全球 6 大区域节点（`pearl-hk-1`、`pearl-hk-2`、`pearl-sg-1`、`pearl-eu-1`、`pearl-us-1`、`pearl-br-1` 的 `:9443` / `:9444` 端口）SPKI 公钥指纹校验与标准 WebPKI 优先双轨验证，无需 `--tls-insecure` 即可安全直连，并支持主矿池恢复自动回切。
- **33 币种 GPU 挖矿引擎**：新增 33 种 PoW 矿币原生 CUDA 内核、C99 主机侧份额预验与 17 家合作矿池节点预设（`--coin <id>`）；Pearl（`PRL`）维持 0.5% 开发者费率，其余已支持小币种为 2.0%。
- **同卡空间双挖（`--dual-coin`）**：支持在同一张显卡上并行调度显存带宽型主币（`ergo`、`conflux`、`mercatura`、`ravencoin`、`xelis`）与计算型副币（`quantus`、`proxima`、`parano1d`、`csd_coin`、`midstate`），内置显存结温自动限流保护。
- **Windows 原生工作站（`POWCOINS Desktop 2.0.1`）**：发布 64 位 Windows 10 / 11 原生桌面客户端（`setup.exe` 安装包与 `clean.zip` 便携版），支持显卡自动识别、实时净利切币防抖与高分屏多视口界面。
- **统一矿池账户与多协议容灾**：原生支持 K1Pool（`Kr...`，[快捷注册](https://k1pool.com/invite/7e95852fa3)）与 Kryptex（`krx...` / 邮箱，[快捷注册](https://pool.kryptex.com/?ref=f2dbe7c4)）统一账户，完善 Conflux `octopus_v1`、Tari `xmrig`、Beam JSON-RPC 与 Flux Zcash Stratum 握手。
- 从 `v1.1.x` 升级自动保留 `/etc/xenith/config.json` 与 `/etc/xenith/autotune.json` 调优配置。

## 6. 运行环境与许可

- **运行依赖**：Linux `x86_64`（`glibc >= 2.31`）开箱即用，内置运行库，无需另装 Python、`zstd` 或 CUDA Toolkit。
- **问题反馈**：请附带系统/内核版本、显卡型号与驱动版本、矿池地址，以及 `/var/log/xenith/miner.log`（HiveOS 为 `/var/log/miner/custom/xenith.log`）前 40 行日志。
- **软件许可**：闭源商业发行版，详见 [LICENSE](../LICENSE) 与 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md)。
