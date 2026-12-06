# Xenith Miner — Intelligent Silicon-Aware CUDA Miner for Pearl (PRL)

[![Latest Release](https://img.shields.io/badge/release-v1.1.0-10b981?style=flat-square)](../../releases/latest)
[![Platform](https://img.shields.io/badge/platform-Linux%20x86__64%20%7C%20HiveOS-2563eb?style=flat-square)](https://powcoins.ai/xenith)
[![GPUs](https://img.shields.io/badge/NVIDIA-B200%20%7C%20H200%20%7C%20H100%20%7C%20RTX%2050%2F40%2F30-76b900?style=flat-square)](#supported-architectures)
[![Auto-Tune](https://img.shields.io/badge/Per--Die%20Auto--Tune-S%2FA%2FB%2FC%20Silicon%20Grading-f59e0b?style=flat-square)](#per-die-silicon-auto-tune---why-uniform-overclocks-leave-money-on-the-table)

**[Interactive Command Generator & Official Downloads (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[中文完整说明 (跳至底部)](#xenith-v110-中文完整指南按卡体质智能寻优)**

**Xenith** is a high-efficiency Linux `x86_64` & HiveOS CUDA Tensor miner for **Pearl (`PRL` / `PearlHash`)**, featuring **wave-aligned SASS Tensor kernels** and the industry's first **Per-Die Silicon Auto-Tune Engine (`--auto-tune`)** that models each individual GPU's physical CMOS leakage, V/F undervolt frontier, clock-stretching threshold, and chassis thermal envelope while mining live.

- **Launch Fee**: **`0.5%`** below Pearl block `180,000` (`1.0%` starting at block `180,000`; signed configuration updates bounded strictly within `0.25%–1.0%`).
- **Zero Host Dependencies**: Portable native binaries (`GLIBC >= 2.30`) verified out-of-the-box on **Ubuntu 20.04 / 22.04 / 24.04+**, **HiveOS**, **MMPOS**, and headless containers.

---

## Per-Die Silicon Auto-Tune — Why Uniform Overclocks Leave Money on the Table

No two GPUs off the same wafer are identical. Across a controlled **32 × NVIDIA GeForce RTX 5080** production fleet audit, identical-model cards exhibited massive physical silicon variance:

- **`40.2 W` Silicon Leakage Spread at the Exact Same Clock**: Locked at `2,250 MHz` core / `810 MHz` memory, an **S-Tier Golden die** draws just **`160.3 W` (`1.180 TH/W`)**, whereas a **C-Tier high-leakage die** draws **`200.5 W` (`0.956 TH/W`)**.
- **`+18.0 TH/s` (`+7.7%`) Throughput Gap at `260 W`**: Output across identical RTX 5080s ranges from **`233.7 TH/s` to `251.7 TH/s`** at the same `260 W` power limit.
- **Hidden PLL Clock-Stretching Trap**: Pushing uniform high core offsets (`+415 MHz`) causes weaker dies to report higher MHz in `nvidia-smi` while **actual Tensor proof work drops by `-5.5 TH/s`** before any crash occurs.
- **Zero-Gain $V_{\max}$ Power Waste Above `308 W`**: Under optimal undervolt, S-Tier RTX 5080s hit NVIDIA's `3,082 MHz` VBIOS boost ceiling at **`305–309 W` (`265.8 TH/s`)** — setting `--pl 360` wastes **`+51 W` of PSU headroom for `0.0 TH/s` gain**.

### Verified Real-Hardware Gains (`Xenith v1.1.0 --auto-tune`)

| Operating Profile | Measured GPU Power | Measured Hashrate | Board Efficiency | Verified Hardware Impact |
| :--- | :---: | :---: | :---: | :--- |
| **Stock Out-of-Box (`360 W` PL, stock clocks)** | `320–355 W` / GPU | `224–232 TH/s` | `0.68–0.72 TH/W` | High GDDR7 heat & wasted $V_{\max}$ power |
| **`--auto-tune --tune-mode efficiency`** | **`162–186 W` / GPU (`-45% ~ -52%` Power!)** | `207–212 TH/s` | **`1.14–1.186 TH/W` (`+65%` Efficiency!)** | Breaks below NVIDIA's `250 W` VBIOS PL floor via dual-regime core lock; runs at **`48–59°C`** |
| **`--auto-tune --tune-mode cap` (`32 × RTX 5080` Fleet)** | **`8,304.5 W` (`-5.5 W` lower than uniform `260 W`)** | **`7,714 TH/s` (`+177.4 TH/s` vs uniform OC / `+580+ TH/s` vs stock offset!)** | **`0.928 TH/W`** | **Equivalent to +0.73 FREE RTX 5080** on the exact same wall power; `0` cards in `88°C` thermal throttle |
| **`--auto-tune --tune-mode profit` (Peak Output)** | **`305–309 W` (auto-clips `360 W` dead zone)** | **Up to `265.8–267.1 TH/s` (`+17%~18%` vs stock)** | `0.86 TH/W` | Solves $\frac{dH_i}{dP_i} = \frac{\text{Elec Cost}}{\text{Revenue}}$ per die in **`< 0.06 ms`** |

### Multi-Architecture Real-Hardware Benchmark Matrix (Datacenter, Workstation & RTX 50 / 40 / 30)

Measured live on **118 physical GPUs across 38 NVIDIA models** against production Stratum pools (`PearlHash` / `K = 65,536`):

| GPU Model | Arch / SMs | Stock Baseline | `--auto-tune` / Native Tensor Engine | Best Board Efficiency | Max Power Cut | Peak Output (`v1.1.0`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **NVIDIA B200 (180GB HBM3e)** | `sm_100a` / 148 | `863.4–872.4 TH/s @ 984 W` | **5th-Gen `tcgen05` + `256 KB` TMEM (`+138%` vs `mma.sync`)** | **`0.887 TH/W`** | — | **`872.4 TH/s`** |
| **NVIDIA H100 SXM (80GB HBM3)** | `sm_90a` / 132 | `539.7–544.3 TH/s @ 699 W` | **Native Warpgroup `wgmma` + TMA (`+59%` vs `mma.sync`)** | **`0.778 TH/W`** | — | **`544.3 TH/s`** |
| **NVIDIA H200 SXM (141GB HBM3e)** | `sm_90a` / 132 | `508.0–535.2 TH/s @ 696 W` | **Native Warpgroup `wgmma` + TMA (`+61%` vs `mma.sync`)** | **`0.769 TH/W`** | — | **`535.2 TH/s`** |
| **RTX PRO 6000 Blackwell WS** | `sm_120a` / 188 | `510.6 TH/s @ 600 W` | — | `0.90 TH/W` (Server Ed.) | — | **`510.6 TH/s`** |
| **GeForce RTX 5090** | `sm_120a` / 170 | `465.8 TH/s @ 569 W` | **`376.1 TH/s @ 351 W`** | **`1.142 TH/W`** | **`-52.7%`** | **`469.6 TH/s`** |
| **NVIDIA H200 NVL (141GB PCIe)** | `sm_90a` / 132 | `421.8–426.3 TH/s @ 597 W` | **Native Warpgroup `wgmma` + TMA (`+44%` vs `mma.sync`)** | `0.713 TH/W` | — | **`426.3 TH/s`** |
| **NVIDIA H100 NVL (94GB PCIe)** | `sm_90a` / 132 | `303.9–322.0 TH/s @ 399 W` | **Native Warpgroup `wgmma` + TMA** | **`0.806 TH/W`** | — | **`322.0 TH/s`** |
| **RTX 6000 Ada Generation** | `sm_89` / 142 | `301.4 TH/s @ 300 W` | **`268.4 TH/s @ 260 W`** | **`1.033 TH/W`** | **`-13.3%`** | **`302.9 TH/s`** |
| **L40S** | `sm_89` / 142 | `310.2 TH/s @ 350 W` | — | `0.887 TH/W` | — | **`312.2 TH/s`** |
| **GeForce RTX 4090** | `sm_89` / 128 | `288.8–316.5 TH/s @ 349–446 W` | **`272.8 TH/s @ 240 W`** | **`1.229 TH/W`** | **`-50.2%`** | **`323.7 TH/s` (`+5.5%`)** |
| **RTX PRO 5000 Blackwell** | `sm_120a` / 110 | `278.1 TH/s @ 300 W` | — | `0.927 TH/W` | — | **`278.1 TH/s`** |
| **GeForce RTX 5080 (32-GPU Fleet)** | `sm_120a` / 84 | `224–232 TH/s @ 320–355 W` | **`198–212 TH/s @ 162–186 W`** | **`1.186 TH/W`** | **`-51.2%`** | **`267.1 TH/s` (`+17.1%`)** |
| **RTX 5000 Ada Generation** | `sm_89` / 100 | `226.7 TH/s @ 250 W` | **`201.5 TH/s @ 160 W`** | **`1.261 TH/W`** | **`-36.0%`** | **`238.1 TH/s` (`+5.0%`)** |
| **GeForce RTX 5070 Ti** | `sm_120a` / 70 | `200.4 TH/s @ 263 W` | **`153.9 TH/s @ 118 W`** | **`1.322 TH/W`** | **`-55.1%`** | **`219.3 TH/s` (`+10.8%`)** |
| **NVIDIA A100 SXM4 / PCIe** | `sm_80` / 108 | `185.5–193.0 TH/s @ 234–252 W` | **In-SMEM `b8a3` Tensor Engine** | `0.766–0.793 TH/W` | — | **`193.0 TH/s`** |
| **GeForce RTX 4080 SUPER / 4080** | `sm_89` / 80–76 | `190.1–197.9 TH/s @ 269–296 W` | — | `0.708 TH/W` (stock) | — | **`197.9 TH/s`** |
| **GeForce RTX 4070 Ti SUPER** | `sm_89` / 66 | `167.1 TH/s @ 257 W` | **`136.0 TH/s @ 137 W`** | **`0.992 TH/W`** | **`-46.7%`** | **`174.1 TH/s` (`+4.2%`)** |
| **GeForce RTX 5070** | `sm_120a` / 48 | `142.0 TH/s @ 228 W` | **`118.7 TH/s @ 105 W`** | **`1.135 TH/W`** | **`-54.0%`** | **`148.4 TH/s` (`+4.5%`)** |
| **GeForce RTX 4070 SUPER / 4070** | `sm_89` / 56–46 | `117.9–136.1 TH/s @ 189–219 W` | — | `0.626 TH/W` (stock) | — | **`136.9 TH/s`** |
| **GeForce RTX 3090 / 3080 Ti** | `sm_86` / 82–80 | `117.2–132.8 TH/s @ 245–349 W` | **`111.5 TH/s @ 156 W`** | **`0.714 TH/W`** | **`-53.0%`** | **`135.2 TH/s`** |
| **GeForce RTX 3080** | `sm_86` / 68 | `112.1 TH/s @ 301 W` | **`93.4 TH/s @ 143 W`** | **`0.655 TH/W`** | **`-55.3%`** | **`121.5 TH/s` (`+10.6%`)** |
| **GeForce RTX 5060 Ti / 5060** | `sm_120a` / 36–30 | `82.4–101.2 TH/s @ 136–141 W` | **`81.7 TH/s @ 65.8 W`** | **`1.360 TH/W`** | **`-61.0%`** | **`110.0 TH/s` (`+11.6%`)** |
| **GeForce RTX 3070 Ti / 3070** | `sm_86` / 48–46 | `79.6–85.7 TH/s @ 219–263 W` | **`53.8 TH/s @ 66.8 W`** | **`0.827 TH/W`** | **`-69.6%`** | **`86.3 TH/s` (`+9.7%`)** |
| **GeForce RTX 3060 Ti / 3060** | `sm_86` / 38–28 | `49.1–63.2 TH/s @ 162–170 W` | **`37.2 TH/s @ 53.0 W`** | **`0.702 TH/W`** | **`-67.3%`** | **`53.9–63.7 TH/s` (`+9.8%`)** |

### How `--auto-tune` Works (100% Online While Mining User Shares)

1. **Zero-Lag Work-Edge Telemetry**: Measures exact per-card Tensor work between hardware batch completions (`Δwork / Δseen`), automatically re-sampling if a devfee window overlaps.
2. **Per-Die V/F Undervolt & Clock-Stretching Detection**: Sweeps core offsets per card, stopping immediately upon proof error, worker restart, or `H / cclk` IPC degradation, then applies a `25 MHz` 24/7 guardband and grades each wafer (**`S / A / B / C`**).
3. **Power-Envelope-Conserving Sweep**: High-power curve points are calibrated **one card at a time** while peer GPUs park at low-power clocks (`~165–175 W`), ensuring whole-rig power **never exceeds your normal breaker or PSU envelope** during calibration.
4. **Dual-Regime Actuator + KKT Multi-GPU Budget Solver**: Seamlessly bridges `< P_min` (`--cclock` lock) and `>= P_min` (`--pl` control), reallocating watts from hot/leaky C-tier slots to cool S-tier Golden dies via Karush-Kuhn-Tucker equal-marginal-slope optimization.
5. **Instant `< 1 ms` Cache Re-Solve & 24/7 Self-Healing**: Curves are sealed in `/etc/xenith/autotune.json` (`0600`) keyed by `(uuid_digest, pci_bus_id, driver, kernel_edition, mclock)`. Changing `--tune-mode`, `--rig-power-cap`, or electricity/coin prices re-solves in **`< 1 ms`** with zero re-sweeping. Sustained thermal limits or repeated worker faults trigger automatic per-card `-15 MHz` / power annealing without interrupting healthy cards.

---

## Quick Start

### 1. Linux One-Line Install (With Intelligent Auto-Tune)

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s -- \
  --url 'tls://hk.pool.peryn.ai:3443' \
  --user 'YOUR_PUBLIC_PEARL_ADDRESS' \
  --worker 'rig01' \
  --auto-tune
```

Common Auto-Tune modes:

```sh
# 1) Maximum Wall-Plug Efficiency (cuts RTX 5080 power to ~165-185W @ up to 1.186 TH/W)
xenith -o peryn-hk -u YOUR_PRL_ADDRESS -w rig01 --auto-tune --tune-mode efficiency

# 2) Multi-GPU Breaker / Power-Strip Cap (KKT optimal allocation across 6x GPUs under 1560W)
xenith -o peryn-hk -u YOUR_PRL_ADDRESS -w rig01 --auto-tune --tune-mode cap --rig-power-cap 1560 --temp-target 83

# 3) Net Daily Profit Maximization (electricity per kWh & daily revenue per TH/s in same currency)
xenith -o peryn-hk -u YOUR_PRL_ADDRESS -w rig01 --auto-tune --tune-mode profit --elec-price 0.08 --revenue-per-th-day 0.09

# 4) Hardware Capability Probe (read-only, no pool/wallet needed, 0 NVML writes)
xenith --auto-tune --dry-run
```

### 2. HiveOS Flight Sheet Setup

In **Flight Sheets → Miner → Custom → Setup Miner Config**:
- **Miner Name**: `xenith`
- **Installation URL**: `https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/xenith-1.1.0-hiveos.tar.gz`
- **Hash algorithm**: `pearlhash`
- **Wallet and worker template**: `%WAL%.%WORKER_NAME%`
- **Pool URL**: `tls://hk.pool.peryn.ai:3443` (or select any pool at [powcoins.ai/xenith](https://powcoins.ai/xenith))
- **Extra config arguments** (choose Auto-Tune or manual per-card OC):
  ```text
  --auto-tune --tune-mode cap --rig-power-cap 1560
  ```

---

## Manual Overclocking, Safety & Fleet Control Flags

Prefer manual settings? Xenith `v1.1.0` provides full root NVML overclocking with **guaranteed crash/exit stock restoration** (per-PCI-slot journaled recovery):

| Flag | Description | Example |
| :--- | :--- | :--- |
| `--auto-tune` | Enable per-GPU silicon calibration, curve caching & 24/7 thermal/crash self-healing | `--auto-tune` |
| `--re-tune` | Ignore cached curves in `/etc/xenith/autotune.json` and recalibrate live | `--re-tune` |
| `--tune-mode` | Optimization objective: `efficiency` (default), `cap`, or `profit` | `--tune-mode cap` |
| `--rig-power-cap` | Total GPU power budget in Watts for KKT cross-card allocation | `--rig-power-cap 1560` |
| `--temp-target` | Per-GPU junction temperature target in `°C` (default `83`) | `--temp-target 80` |
| `--coff` | Core V/F clock offset in MHz (scalar, per-GPU list, or `*` to skip) | `--coff 400,385,370,*` |
| `--moff` | Memory clock offset in Linux NVML MHz (scalar, per-GPU list, or `*`) | `--moff 0` |
| `--mclock` / `--lmc` | Lock memory clock in MHz (`810` for RTX 50; `405`/`810` for RTX 40/30) | `--mclock 810` |
| `--cclock` / `--lgc` | Lock core clock in MHz (scalar, per-GPU list, or `*` to leave unlocked) | `--cclock *,*,*,2715` |
| `--pl` | Power limit in Watts (auto-clamped to each card's VBIOS `[min, max]`) | `--pl 270,260,250,265` |
| `--oc-delay` | Delay OC application for N seconds per GPU until DAG/workspace is warm | `--oc-delay 4` |
| `--reset-oc` | Restore stock clocks, offsets, and default PL on selected GPUs and exit | `sudo xenith --reset-oc` |
| `--exit-on-error` | Drain shares and exit with deterministic watchdog codes (`70` GPU, `72` stall, `75` missing card) | `--exit-on-error` |
| `--api-control` | Enable Bearer-authenticated live policy updates (`POST /v1/autotune/recompute`) | `--api-control --api-key @/etc/xenith/control.key` |

---

## Downloads & Checksums (`v1.1.0`)

| Asset | URL | SHA-256 |
| :--- | :--- | :--- |
| **Linux x86-64 Archive** | [`xenith-1.1.0-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/xenith-1.1.0-linux-x86_64.tar.zst) | [`SHA-256`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/xenith-1.1.0-linux-x86_64.tar.zst.sha256) |
| **HiveOS Custom Miner** | [`xenith-1.1.0-hiveos.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/xenith-1.1.0-hiveos.tar.gz) | [`SHA-256`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/xenith-1.1.0-hiveos.tar.gz.sha256) |
| **One-Line / Offline Installer** | [`install.sh`](https://powcoins.ai/xenith/install.sh) · [`GitHub Mirror`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/install.sh) | Verified pinned archive digest |

```text
c0cc9c4b445c09b1c6243808ba48d0ede8c68f466d2d27c36a061796ba75878c  xenith-1.1.0-linux-x86_64.tar.zst
15808753199e6c686f66cb24350e51206f1d71472c61e3cd6ba4fd049704fdf5  xenith-1.1.0-hiveos.tar.gz
46cb53ece034cc716753d63a36d89638db93001239e3480e4410a8a37de8ef0d  install.sh
```

### Supported Architectures
- **NVIDIA Blackwell Datacenter (`sm_100a`)**: NVIDIA B200 (`872.4 TH/s` via native 5th-Gen `tcgen05.mma` + `256 KB` TMEM ping-pong + TMA)
- **NVIDIA Hopper Datacenter (`sm_90a`)**: NVIDIA H200 SXM (`535.2 TH/s`), H100 SXM (`544.3 TH/s`), H200 NVL (`426.3 TH/s`), H100 NVL (`322.0 TH/s`) via native Warpgroup `wgmma.mma_async` + TMA
- **NVIDIA Ampere Datacenter (`sm_80`)**: NVIDIA A100 SXM4 (`193.0 TH/s`), A100 PCIe (`185.5 TH/s`)
- **NVIDIA Blackwell Consumer & WS (`sm_120a`)**: GeForce RTX 5090, RTX 5080, RTX 5070 Ti, RTX 5070, RTX 5060 Ti, RTX 5060, RTX PRO 6000 / 5000 Blackwell (driver `580+` / `595+`)
- **NVIDIA Ada Lovelace (`sm_89`)**: GeForce RTX 4090 / 4090 D, RTX 4080 SUPER / 4080, RTX 4070 Ti SUPER / 4070 SUPER / 4070 / 4060, RTX 6000 Ada, RTX 5000 Ada, L40S, L40
- **NVIDIA Ampere (`sm_86`)**: GeForce RTX 3090 Ti / 3090, RTX 3080 Ti / 3080, RTX 3070 Ti / 3070, RTX 3060 Ti / 3060, A40, RTX A6000 / A5000 / A4000

---

## Xenith v1.1.0 中文完整指南（按卡体质智能寻优 + 数据中心原生加速）

**Xenith** 是覆盖 NVIDIA **B200 / H200 / H100 / A100 数据中心专业卡**与 **RTX 30 / 40 / 50 消费及工作站全系**的 **Pearl (`PRL` / `PearlHash`)** 高能效 Linux 与 HiveOS 矿工。`v1.1.0` 全新搭载 **逐卡硅片体质智能寻优引擎（`--auto-tune`）**，同时为 `B200`（第 5 代 `tcgen05` + `256 KB` TMEM 异步乒乓，单卡实测 **`872.4 TH/s`**）与 `H100 / H200`（原生 Warpgroup `wgmma` + TMA 异步双流，单卡实测 **`535.2–544.3 TH/s`**）提供专属满血 Tensor 内核！

### 为什么要「一卡一策」智能调优？（32 张 RTX 5080 真机实测数据）

即便是同一批次、同型号的显卡，晶圆体质（Silicon Lottery）与机箱槽位散热也存在巨大差异。我们在 **6 台生产矿机共 32 张 RTX 5080** 上的全样本实测揭示：
1. **同频漏电差距高达 `40.2 W`**：同样锁在 `2,250 MHz` 核心 + `810 MHz` 显存，**S 级极品大雕**仅耗电 **`160.3 W`（`1.180 TH/W`）**，而 **C 级高漏电卡**耗电高达 **`200.5 W`（`0.956 TH/W`）**。
2. **统一超频既伤雷卡又埋没大雕**：弱体质卡在 `+350 MHz` 以上会出现**隐性频率拉伸（面板频率虚涨、真实算力倒退 `-5.5 TH/s`）**；而低温大雕卡可稳定工作在 `+395 ~ +415 MHz`，且在 **`305–309 W` 就已跑满 `3,082 MHz` 频率上限（`265.8 TH/s`）**——盲拉 `360 W` 只会多费 **`50+ W`** 无效电耗与发热。
3. **开启 `--auto-tune` 后的真实实测收益**：
   - **极致省电模式（`--auto-tune --tune-mode efficiency`）**：自动突破 5080 VBIOS 的 `250 W` 功耗墙下限，将单卡功耗从默认 `320~355 W` **直降至 `162–186 W`（功耗暴降 `45% ~ 52%`！）**，单瓦能效飙升至 **`1.14 ~ 1.186 TH/W`（提升 `+65%`）**，核心温度仅 **`48–59°C`**！
   - **整机限功最大化模式（`--auto-tune --tune-mode cap --rig-power-cap 1560`）**：在 32 张 RTX 5080 集群上，通过逐卡定制最佳频偏 + **KKT 等边际斜率跨卡功率分配**（自动从高温高漏电槽位抽走 `10~15 W` 补给低温大雕卡），在**总功耗反降 `5.5 W`** 的前提下，全群算力较统一手动甜点参数**净增 `+177.4 TH/s`（较零偏移提升 `+580+ TH/s`，相当于凭空多赚 0.73 张 RTX 5080！）**，且彻底消灭 `88°C` 高温撞墙降频！
   - **动态币价/电价净利模式（`--auto-tune --tune-mode profit`）**：曲线一次标定永久缓存至 `/etc/xenith/autotune.json`，后续电价或币价变动时 **`< 1 毫秒`** 闭式重算最佳瓦数（支持 `POST /v1/autotune/recompute` 在线毫秒级热切换），无需重新跑测试。

### Ubuntu 一键安装与自动寻优启动

将 `YOUR_PUBLIC_PEARL_ADDRESS` 替换为你的 Pearl 收款地址即可一键核验 SHA-256 并启用自动寻优：

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s -- \
  --url 'tls://hk.pool.peryn.ai:3443' \
  --user 'YOUR_PUBLIC_PEARL_ADDRESS' \
  --worker 'rig01' \
  --auto-tune --tune-mode cap --rig-power-cap 1560
```

- **首发优惠费率**：Pearl 区块高度 `< 180,000` 期间开发费仅 **`0.5%`**，高度 `>= 180,000` 起为 **`1.0%`**。
- **HiveOS 用户**：在飞行表自定义矿工粘贴上方 `xenith-1.1.0-hiveos.tar.gz` 链接，Extra Config 填入 `--auto-tune --tune-mode efficiency`（极致省电）或 `--auto-tune --tune-mode cap --rig-power-cap 1560`（按整机插座安全功率压榨最高算力），也可前往 [powcoins.ai/xenith](https://powcoins.ai/xenith) 一键生成全部主流矿池配置。
