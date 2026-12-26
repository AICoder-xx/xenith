[English](../README.md) | **简体中文** | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v2.4.1

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

支持 **38 种 GPU PoW 矿币**（含 **Pearl `PRL` / `pearlhash`**）与同卡空间双挖（`--co-coin`）的高能效 NVIDIA CUDA 挖矿客户端，覆盖 Linux `x86_64`、HiveOS、Docker 与 Windows 10 / 11（`POWCOINS Desktop 2.4.1`），原生适配 GeForce RTX 50 / 40 / 30 及 B200 / H200 / H100 / A100 显卡。
开发者费率：Pearl（`PRL`）保持 **0.5%**，其余已支持多链小币种为 **2.0%**。**[网页参数生成器与实时矿池预设 (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[最新版发布页](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. 下载

| 平台 | 安装包 / 镜像 | 大小 |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-2.4.1-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/xenith-2.4.1-linux-x86_64.tar.zst) · [国内镜像](https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/install.sh) | 56.2 MiB |
| **HiveOS 自定义内核** | [`xenith-2.4.1.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/xenith-2.4.1.tar.gz) · [国内镜像](https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1.tar.gz) | 62.5 MiB |
| **Docker 与云算力** | `ghcr.io/aicoder-xx/xenith:2.4.1` · [云平台模板](../docker/templates/) | — |
| **Windows 10 / 11** | **POWCOINS Desktop 2.4.1 (`win64`)** 原生安装包与便携免安装 ZIP，前往 [GitHub Releases](https://github.com/AICoder-xx/xenith/releases/tag/v2.4.1) 或 [powcoins.ai/xenith](https://powcoins.ai/xenith) 下载。 | — |

<details>
<summary>SHA-256 校验值 (v2.4.1)</summary>

```text
0fffdc9b3f1555395d90b0e3954511c12fe3e6f76375961493f30e5f5dfdc19f  xenith-2.4.1-linux-x86_64.tar.zst
8b10929dba94af887ed708b51a57fefcfce7df9aaaabc84daf4d91ac49e98009  xenith-2.4.1.tar.gz
0a334c8a12f553a676027796586dc7f6c77cae3ed5fe2b8118e609ad1595ec89  install.sh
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
- **安装网址（Installation URL）**：`https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1.tar.gz`
- **算法（Hash algorithm）**：`pearlhash` · **矿工名（Miner name）**：`xenith`
- **模板（Template）**：`%WAL%.%WORKER_NAME%` · **矿池地址**：`hk.pool.peryn.ai:3333`
- **额外参数（Extra config arguments）**：`--auto-tune`（或指定整机功耗上限 `--rig-power-cap <W>`）

**Docker 与云算力**（[Vast.ai](../docker/templates/vastai-template.json) · [RunPod](../docker/templates/runpod-template.json) · [Clore.ai](../docker/templates/clore-template.json)）：

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:2.4.1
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

## 4. 实测对比（RTX 50 / 40 / 30 三代真卡净算力）

以下为扣除 `0.5%` 开发费后的物理真卡实测到手净算力与整卡净能效（`1 TH/s` = `10^12` MAC/s，全部带有落盘 JSON 回执）：

| 显卡（架构） | 测试档位 | Xenith v2.4.1 净算力 (TH/s) | 板卡功耗 (W) | 整卡净能效 (TH/W) | 默认档 / 超频档净算力 (TH/s) |
| :--- | :--- | :---: | :---: | :---: | :---: |
| **RTX 5090** (`sm_120`) | `810 MHz` / Peryn `500 W` | **451.9**（Peryn 443.8） | 460 W（496 W） | **0.983**（0.894） | 默认 452.3 / 超频 **479.8** |
| **RTX 5080** (`sm_120`) | `810 MHz`（`260–288 W`） | **246.6**（Peryn 227.8） | 260 W（258 W） | **0.948**（0.884） | 默认 237.4 / 超频 **261.6** |
| **RTX 5070 Ti** (`sm_120`) | `810 MHz`（`250 W`） | **211.1** | 250 W | **0.844** | 默认 198.8 / 超频 **214.3** |
| **RTX 5070** (`sm_120`) | 默认档真卡实测 | **136.8** | 180 W | **0.759** | 默认 **136.8** |
| **RTX 5060 Ti 16GB** (`sm_120`) | `810 MHz`（`150 W`） | **109.6** | 142 W | **0.770** | 默认 100.9 / 超频 **111.6** |
| **RTX 5060** (`sm_120`) | `810 MHz`（`123 W`） | **85.7** | 113 W | **0.756** | 默认 79.3 / 超频 **88.4** |
| **RTX 4090** (`sm_89`) | `810 MHz`（`360 W`） | **345.8** | 359 W | **0.963** | 默认 340.4 / 超频 **369.9** |
| **RTX 4080 SUPER** (`sm_89`) | 默认档真卡实测 | **223.9** | 296 W | **0.756** | 默认 **223.9** |
| **RTX 4080** (`sm_89`) | 默认档真卡实测 | **210.1** | 269 W | **0.781** | 默认 **210.1** |
| **RTX 4070 Ti SUPER** (`sm_89`) | 默认档真卡实测 | **185.8** | 282 W | **0.658** | 默认 **185.8** |
| **RTX 4070 Ti** (`sm_89`) | 默认档真卡实测 | **166.7** | 260 W | **0.641** | 默认 **166.7** |
| **RTX 4070 SUPER** (`sm_89`) | 默认档真卡实测 | **153.0** | 220 W | **0.697** | 默认 **153.0** |
| **RTX 4070** (`sm_89`) | 默认档真卡实测 | **126.1** | 180 W | **0.700** | 默认 **126.1** |
| **RTX 4060 Ti** (`sm_89`) | `810 MHz`（`132 W`） | **101.3** | 132 W | **0.769** | 默认 96.6 / 超频 **104.3** |
| **RTX 3090** (`sm_86`) | 默认档真卡实测 | **146.0** | 348 W | **0.419** | 默认 **146.0** |
| **RTX 3080 10GB** (`sm_86`) | 默认档真卡实测 | **133.3** | 378 W | **0.352** | 默认 **133.3** |
| **RTX 3080 Ti** (`sm_86`) | `260 W` 限功实测 | **121.7** | 259 W | **0.471** | `260 W` 限功 **121.7** |
| **RTX 3070 Ti** (`sm_86`) | 默认档真卡实测 | **97.6** | 308 W | **0.317** | 默认 **97.6** |
| **RTX 3070** (`sm_86`) | `810 MHz`（`192 W`） | **86.7** | 191 W | **0.454** | 默认 84.2 / 超频 **94.6** |
| **RTX 3060 Ti** (`sm_86`) | 默认档真卡实测 | **67.8** | 187 W | **0.363** | 默认 **67.8** |
| **RTX 3060 12GB** (`sm_86`) | `810 MHz`（`136 W`） | **54.4** | 136 W | **0.401** | 默认 50.3 / 超频 **56.3** |
| **RTX 2080 Ti** (`sm_75`) | 默认档真卡实测 | **55.0** | 248 W | **0.222** | 默认 **55.0** |

![各显卡净算力对比](./assets/benchmark-hashrate.png)

![各显卡整卡能效对比](./assets/benchmark-efficiency.png)

完整 41 款显卡基准数据与各矿池实时预设请见：**[powcoins.ai/xenith](https://powcoins.ai/xenith)**。

## 5. 更新日志 (v2.4.1)

- **Linux / HiveOS 启动报错紧急热修、多币实盘加固、DoH 抗劫持解析与 POWCOINS Desktop 2.4.1（`v2.4.1`）**：修复 `v2.4.0` Linux / HiveOS 打包环境裁剪标准库 `asyncio` 导致启动报 `ModuleNotFoundError` 的严重问题，并在构建与商业壳验收门禁中焊死实装二进制启动、局域网代理与 5 币种干跑自检；同步修复 **Tenrai（`TRAI`）**、**QUBIQOIN（`QBQ`）** 与 **PowMachina（`POWM`）** 实盘与代理下的多处异常退出，新增 **Quantus（`QNT`）** CUDA 12.3+ 条件图门控与坏任务容错，全链路接入防运营商污染的 `--doh auto|on` 加密解析（覆盖延迟测速与主备切池）与代理 SSRF 防护，补齐 Pearl `pps:` 前缀与 `+nock` 合并钱包格式、`--power-profile perf-watt`（RTX 5090 1800 MHz）、Blackwell `405 -> 810 MHz` 回退保护、超频 `0 MHz` 精确回读、`install.sh` 全量 v2.4 参数与全 38 币种日志隐私脱敏，并同步更新 **POWCOINS Desktop 2.4.1**。
- **38 币种（新增 `TRAI` / `QBQ` / `POWM`）、AMD / Intel 跨厂商后端、局域网代理、Pearl `B02+` / V4 FP8 与 POWCOINS Desktop 2.4.0 矿场指挥舱（`v2.4.0`）**：全平台扩充至 **38 种 GPU 矿币**，新增 **Tenrai（`TRAI`）**、**QUBIQOIN（`QBQ`）** 与 **PowMachina（`POWM` `0.8268 MH/s`）**，对齐 ForgeMiner v2.3.0 宿主参数（`--cclk-mode`、`--dag-reset-mclock`、Tenrai TLS 矿池预设、NEB 别名），新增 **AMD Radeon（ROCm HIP / OpenCL）** 与 **Intel Arc（OpenCL）** 后端及开源局域网 Stratum/TLS 中转代理；**Nebius（`NEB` / `neb_v2`）** 筛查提速 **+36.8%** 并达成 **429 个原生 CUDA 内核全七代架构 0 B 寄存器溢出**，重构图灵 RTX 20 系与破解 CMP 30HX–170HX 核心，补齐 H100 / B200 / GB10 与四代 Pearl V4 FP8 原生/双模核心（RTX 4080 Laptop 真机验证），实装 Pearl `B02+` 显存常驻与单流追赶流水线（**RTX 5080** 净算力 `244.5 TH/s` @ `288 W` / 满载 `261.2 TH/s` 降功耗 `3.4 W`；**RTX 3060** 净算力 `54.6 TH/s` @ `135 W` / 满载 `57.0 TH/s` 能效 `+0.79%`）；新增 `405 MHz` 显存保护、双轨降压探针、单卡超频独立回退，以及 Win 桌面版 **POWCOINS Desktop 2.4.0** 局域网多机舰队面板、四点风扇曲线、矿池一键测速择优、只读钱包余额查询、简繁英日韩五语界面、三档 `810 MHz` 预设、帕累托自动双挖与游戏/AI 自动让渡。
- **RTX 50 / 40 / 30 / 20 全系 16 款缺失显卡真机实测补全、35 币种（新增 `BC3`）、Quantus 零溢出与 Proxima `5.38 GH/s` 核函数提速（`v2.3.5`）**：在物理真卡上连接真实矿池补全客户反馈缺失的 16 款主力显卡扣除 `0.5%` 费率后净算力与 `12` 款内置三档 `810 MHz` 甜点预设（**RTX 5070** `136.8 TH/s` @ `180 W`、**RTX 5060 Ti 16GB** `109.6 TH/s` @ `142 W`、**RTX 5060** `85.7 TH/s` @ `113 W`、**RTX 4080 SUPER** `223.9 TH/s` @ `296 W`、**RTX 4080** `210.1 TH/s` @ `269 W`、**RTX 4070 Ti SUPER** `185.8 TH/s` @ `282 W`、**RTX 4070 Ti** `166.7 TH/s` @ `260 W`、**RTX 4070 SUPER** `153.0 TH/s` @ `220 W`、**RTX 4070** `126.1 TH/s` @ `180 W`、**RTX 3090** `146.0 TH/s` @ `348 W`、**RTX 3080** `133.3 TH/s` @ `378 W`、**RTX 3080 Ti** `121.7 TH/s` @ `259 W`、**RTX 3070 Ti** `97.6 TH/s` @ `308 W`、**RTX 3070** `86.7 TH/s` @ `191 W`、**RTX 3060 Ti** `67.8 TH/s` @ `187 W`、**RTX 2080 Ti** `55.0 TH/s` @ `248 W`）。全平台（含 Windows 桌面版）新增第 35 种 GPU PoW 矿币 **Bitcoin III（`BC3` / `bc3hash`）**、**Quantus（`QNT`）** 21 轮立即数零寄存器溢出核函数与 32 倍异步探测及无阻塞主备切池、**Proxima（`PROX`）** `5.38 GH/s` 核函数、Windows 端 Pearl PIP-3 FP8（`cert_version=4`）不断连热切换、`danusha v0.2.9` 与 `kobold v1.2.1` 协议升级、十进制高精度 `--dual-factor auto` 双挖自动配比寻优与 `--benchmark <SEC> --tidal-standby-coin` 三阶段潮汐切槽基准验证、多卡单槽故障隔离（单卡异常不拖垮整机健康卡）、`40` 字符长矿工名以及 Windows `POWCOINS Desktop 2.4.0` 有效 / 陈旧 / 拒绝份额独立统计。
- **修复 RTX 30 / 40 系 Pearl 内核管线低功耗调度 Bug（净算力提升 `+10%..+14%`）与无盘系统原生支持（`v2.3.4`）**：修复此前版本在 `sm_86`/`sm_89` 上的管线调度缺陷（此前导致 30/40 系计算单元未吃满、整卡功耗偏低，并非原生架构问题），单频效率直达物理稠密极限 `98.9%–99.6%`（扣除 `0.5%` 费率后实测到手净算力：**RTX 4090** `810 MHz` 甜点档 `359 W` 实收 `345.8 TH/s` / 超频档 `369.9 TH/s`；**RTX 4060 Ti** 默认 `96.6` / `132 W` 甜点档 `101.3` / 超频档 `104.3 TH/s`；**RTX 3060 12GB** 默认 `50.3` / `136 W` 甜点档 `54.4` / 超频档 `56.3 TH/s`），同时降低 RTX 50 系同锁频动态功耗。新增 Linux 无盘 `--tune-profile-url` 按 MAC 内网 HTTP 自动拉取/回传曲线、`--tune-model-fallback`、`--export-oc-config` 与只读 NFS 兼容，Windows 无盘只读游戏盘母版自动初始化、`{HOST}`/`{MAC}` 动态矿工名与按显卡型号匹配超频，以及中转代理 `--pool-format` `wallet.worker` 透传、Windows 内置 `zstd` 份额校验与后台算力滑块实时控功耗。
- **Parano1d（`NOID` / Poseidon2b）`+3.39%` 核函数提速与 Epic Cash（`EPIC`）矿池兼容增强**：全架构提升 Poseidon2b 算力吞吐，完整对齐 `EpicCash/epic` 官方 Stratum 协议（`pre_pow` 哈希、63 位多卡随机数分区、`Epicbox` `address@domain#worker` 登录与空闲 `keepalive` 保活），强化宿主机与显卡计算完整性校验，并放宽至 `4096` 字符抗量子长钱包地址校验。
- **内置零外链 Web 调优工作台（`--ui-console`）与三档能效模式（`--power-profile quiet|balanced|turbo`）**：原生提供 `:4068/dashboard` 实时遥测与在线改参面板（支持 `--live-apply` 热下发），以及 `--re-tune` / `--profit-scan` 一次性摘要防重测保护（`--bypass-tune-cache` 强制重标定）。
- **电费净收益网格寻优扫描（`--profit-scan [fast|deep]`、`--apply-scan`）**：断点续扫各核心/显存/电压/功率组合并按扣除电费后的净收益排序，支持 `--reprice-interval` 周期重评。
- **核心锁频/V-F 偏移、温控风扇曲线与供电拓扑校验**：原生支持 `--core-lock`、`--core-offset`、`--thermal-fan 60C@25-75`、`--fan-response`，以及供电轨拓扑校验参数（`--core-mv`、`--undervolt-seek`、`--fabric-scale` 等，在驱动锁定的 Linux 环境诚实识别 `driver_locked`）与 `--fault-trace` 掉卡故障溯源。
- **桌面日用自动避让与区域 TLS 智能择优**：支持 `--desktop-yield`、`--compute-quota`、`--vram-cap`、`--hold-mem-lock` 桌面平滑共存，以及 `--region-rtt-rank`、`--primary-hold-sec`、`--cert-pin-first`、`--cert-pubkey-sha256` 安全连接策略。
- **38 币种 GPU 引擎、同卡协挖（`--co-coin`）与 `POWCOINS Desktop 2.4.0`（`win64`）**：Pearl（`PRL`）维持 0.5% 开发者费率、其余支持币种 2.0%，完整兼容既有 `/etc/xenith/config.json`、`autotune.json` 与旧版启动脚本；完整参数手册见 [PARAMETERS.md](./PARAMETERS.md)。

## 6. 运行环境与许可

- **运行依赖**：Linux `x86_64`（`glibc >= 2.30`）开箱即用，内置运行库，无需另装 Python、`zstd` 或 CUDA Toolkit。
- **问题反馈**：请附带系统/内核版本、显卡型号与驱动版本、矿池地址，以及 `/var/log/xenith/miner.log`（HiveOS 为 `/var/log/miner/custom/xenith.log`）前 40 行日志。
- **软件许可**：闭源商业发行版，详见 [LICENSE](../LICENSE) 与 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md)。
