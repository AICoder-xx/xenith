[English](../README.md) | **简体中文** | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v2.3.4

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

支持 **34 种 GPU PoW 矿币**（含 **Pearl `PRL` / `pearlhash`**）与同卡空间双挖（`--co-coin`）的高能效 NVIDIA CUDA 挖矿客户端，覆盖 Linux `x86_64`、HiveOS、Docker 与 Windows 10 / 11（`POWCOINS Desktop 2.3.4`），原生适配 GeForce RTX 50 / 40 / 30 及 B200 / H200 / H100 / A100 显卡。
开发者费率：Pearl（`PRL`）保持 **0.5%**，其余已支持多链小币种为 **2.0%**。**[网页参数生成器与实时矿池预设 (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[最新版发布页](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. 下载

| 平台 | 安装包 / 镜像 | 大小 |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-2.3.4-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/xenith-2.3.4-linux-x86_64.tar.zst) · [国内镜像](https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/install.sh) | 41.2 MiB |
| **HiveOS 自定义内核** | [`xenith-2.3.4.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/xenith-2.3.4.tar.gz) · [国内镜像](https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4.tar.gz) | 49.5 MiB |
| **Docker 与云算力** | `ghcr.io/aicoder-xx/xenith:2.3.4` · [云平台模板](../docker/templates/) | — |
| **Windows 10 / 11** | **POWCOINS Desktop 2.3.4 (`win64`)** 原生安装包与便携免安装 ZIP，前往 [GitHub Releases](https://github.com/AICoder-xx/xenith/releases/tag/v2.3.4) 或 [powcoins.ai/xenith](https://powcoins.ai/xenith) 下载。 | — |

<details>
<summary>SHA-256 校验值 (v2.3.4)</summary>

```text
63c79a795fe3cde2c21b1c4e551e68b9130a927fa8b3d9d984bbba4422e32287  xenith-2.3.4-linux-x86_64.tar.zst
03777f029a20e8d7779d9ebab10a941fb7c6537c6820303d3d7c1aa447969329  xenith-2.3.4.tar.gz
b15080ae66c35bc4093a15fa61a8aa57a3ec42a17f6e88af5c1af5ea89425bbd  install.sh
```

可使用 `sha256sum -c SHA256SUMS.txt` 校验（[`SHA256SUMS.txt`](../SHA256SUMS.txt)）。

</details>

## 2. 快速上手

**Linux（`systemd` 一键安装与无缝升级）：**

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s --   --algo pearlhash --pool 'tls://hk.pool.peryn.ai:3443'   --pool 'singapore.pool.peryn.ai:3333' --wallet '<YOUR_PRL_WALLET>' --worker 'rig01' --auto-tune

# 升级已有矿机（自动保留 /etc/xenith/config.json）：
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

**HiveOS 自定义内核**（[`hiveos/pearl.json`](../hiveos/pearl.json)）：
- **安装网址（Installation URL）**：`https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4.tar.gz`
- **算法（Hash algorithm）**：`pearlhash` · **矿工名（Miner name）**：`xenith`
- **模板（Template）**：`%WAL%.%WORKER_NAME%` · **矿池地址**：`hk.pool.peryn.ai:3333`
- **额外参数（Extra config arguments）**：`--auto-tune`（或指定整机功耗上限 `--rig-power-cap <W>`）

**Docker 与云算力**（[Vast.ai](../docker/templates/vastai-template.json) · [RunPod](../docker/templates/runpod-template.json) · [Clore.ai](../docker/templates/clore-template.json)）：

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:2.3.4
```

## 3. 常用参数

| 参数 | 说明 |
| :--- | :--- |
| `--pool` | 矿池地址（按优先级重复传入可做主备切换；`tls://` 启用加密连接）。 |
| `--wallet` / `--worker` | Pearl 钱包地址与矿机名（`--pass` 默认为 `x`）。 |
| `--auto-tune` / `--re-tune` | 在线逐卡自动调优（结果缓存于 `/etc/xenith/autotune.json`）；`--re-tune` 强制重测。 |
| `--rig-power-cap <W>` | 整机功耗上限（瓦），自动在混插多卡间按能效分配功耗。 |
| `--mem-lock` / `--core-lock` / `--core-offset` / `--power-limit` | 锁显存/核心频率（MHz）、核心频偏（MHz）及单卡功耗上限（W），需 `sudo`。 |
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

## 5. 更新日志 (v2.3.4)

- **修复 RTX 30 / 40 系 Pearl 内核管线低功耗调度 Bug（净算力提升 `+10%..+14%`）与无盘系统原生支持（`v2.3.4`）**：修复此前版本在 `sm_86`/`sm_89` 上的管线调度缺陷（此前导致 30/40 系计算单元未吃满、整卡功耗偏低，并非原生架构问题），单频效率直达物理稠密极限 `98.9%–99.6%`（扣除 `0.5%` 费率后实测到手净算力：**RTX 4090** `810 MHz` 甜点档 `359 W` 实收 `345.8 TH/s` / 超频档 `369.9 TH/s`；**RTX 4060 Ti** 默认 `96.6` / `132 W` 甜点档 `101.3` / 超频档 `104.3 TH/s`；**RTX 3060 12GB** 默认 `50.3` / `136 W` 甜点档 `54.4` / 超频档 `56.3 TH/s`），同时降低 RTX 50 系同锁频动态功耗。新增 Linux 无盘 `--tune-profile-url` 按 MAC 内网 HTTP 自动拉取/回传曲线、`--tune-model-fallback`、`--export-oc-config` 与只读 NFS 兼容，Windows 无盘只读游戏盘母版自动初始化、`{HOST}`/`{MAC}` 动态矿工名与按显卡型号匹配超频，以及中转代理 `--pool-format` `wallet.worker` 透传、Windows 内置 `zstd` 份额校验与后台算力滑块实时控功耗。
- **Parano1d（`NOID` / Poseidon2b）`+3.39%` 核函数提速与 Epic Cash（`EPIC`）矿池兼容增强**：全架构提升 Poseidon2b 算力吞吐，完整对齐 `EpicCash/epic` 官方 Stratum 协议（`pre_pow` 哈希、63 位多卡随机数分区、`Epicbox` `address@domain#worker` 登录与空闲 `keepalive` 保活），强化宿主机与显卡计算完整性校验，并放宽至 `4096` 字符抗量子长钱包地址校验。
- **内置零外链 Web 调优工作台（`--ui-console`）与三档能效模式（`--power-profile quiet|balanced|turbo`）**：原生提供 `:4068/dashboard` 实时遥测与在线改参面板（支持 `--live-apply` 热下发），以及 `--re-tune` / `--profit-scan` 一次性摘要防重测保护（`--bypass-tune-cache` 强制重标定）。
- **电费净收益网格寻优扫描（`--profit-scan [fast|deep]`、`--apply-scan`）**：断点续扫各核心/显存/电压/功率组合并按扣除电费后的净收益排序，支持 `--reprice-interval` 周期重评。
- **核心锁频/V-F 偏移、温控风扇曲线与供电拓扑校验**：原生支持 `--core-lock`、`--core-offset`、`--thermal-fan 60C@25-75`、`--fan-response`，以及供电轨拓扑校验参数（`--core-mv`、`--undervolt-seek`、`--fabric-scale` 等，在驱动锁定的 Linux 环境诚实识别 `driver_locked`）与 `--fault-trace` 掉卡故障溯源。
- **桌面日用自动避让与区域 TLS 智能择优**：支持 `--desktop-yield`、`--compute-quota`、`--vram-cap`、`--hold-mem-lock` 桌面平滑共存，以及 `--region-rtt-rank`、`--primary-hold-sec`、`--cert-pin-first`、`--cert-pubkey-sha256` 安全连接策略。
- **34 币种 GPU 引擎、同卡协挖（`--co-coin`）与 `POWCOINS Desktop 2.3.4`（`win64`）**：Pearl（`PRL`）维持 0.5% 开发者费率、其余支持币种 2.0%，完整兼容既有 `/etc/xenith/config.json`、`autotune.json` 与旧版启动脚本；完整参数手册见 [PARAMETERS.md](./PARAMETERS.md)。

## 6. 运行环境与许可

- **运行依赖**：Linux `x86_64`（`glibc >= 2.30`）开箱即用，内置运行库，无需另装 Python、`zstd` 或 CUDA Toolkit。
- **问题反馈**：请附带系统/内核版本、显卡型号与驱动版本、矿池地址，以及 `/var/log/xenith/miner.log`（HiveOS 为 `/var/log/miner/custom/xenith.log`）前 40 行日志。
- **软件许可**：闭源商业发行版，详见 [LICENSE](../LICENSE) 与 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md)。
