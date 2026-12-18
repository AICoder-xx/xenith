[English](../README.md) | [简体中文](./README.zh-CN.md) | **繁體中文** | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v2.0.1

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

支援 **33 種 GPU PoW 礦幣**（含 **Pearl `PRL` / `pearlhash`**）與同卡空間雙挖（`--dual-coin`）的高能效 NVIDIA CUDA 挖礦軟體，涵蓋 Linux `x86_64`、HiveOS、Docker 與 Windows 10 / 11（`POWCOINS Desktop 2.0.1`），原生適配 GeForce RTX 50 / 40 / 30 及 B200 / H200 / H100 / A100 顯示卡。
開發者費率：Pearl（`PRL`）維持 **0.5%**，其餘已支援多鏈小幣種為 **2.0%**。**[網頁設定工具與即時基準 (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[最新發行版](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. 下載

| 平台環境 | 安裝包 / 映像檔 | 大小 |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-2.0.1-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/xenith-2.0.1-linux-x86_64.tar.zst) · [鏡像站](https://dl.powcoins.ai/xenith/v2.0.1/xenith-2.0.1-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/install.sh) | 37.6 MiB |
| **HiveOS 自訂礦工** | [`xenith-2.0.1.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/xenith-2.0.1.tar.gz) · [鏡像站](https://dl.powcoins.ai/xenith/v2.0.1/xenith-2.0.1.tar.gz) | 45.1 MiB |
| **Docker 與雲算力** | `ghcr.io/aicoder-xx/xenith:2.0.1` · [雲平台範本](../docker/templates/) | — |
| **Windows 10 / 11** | **POWCOINS Desktop 2.0.1 (`win64`)** 原生安裝檔與免安裝 ZIP，請至 [GitHub Releases](https://github.com/AICoder-xx/xenith/releases/tag/v2.0.1) 或 [powcoins.ai/xenith](https://powcoins.ai/xenith) 下載。 | — |

<details>
<summary>SHA-256 校驗碼 (v2.0.1)</summary>

```text
d2addac9b5d0c94d1eba7bcc17862021089c38d45b086037575d7d6760ce8eb9  xenith-2.0.1-linux-x86_64.tar.zst
f2ba6ca4dc8c44698c36fe1e2d1b686577170b34e03ec0da10171821d605c9ef  xenith-2.0.1.tar.gz
00b06a3bd040dde32a5f3ec534788462dca6f202c8ac89de31b5741c606d7d06  install.sh
```

可使用 `sha256sum -c SHA256SUMS.txt` 驗證（[`SHA256SUMS.txt`](../SHA256SUMS.txt)）。

</details>

## 2. 快速入門

**Linux（`systemd` 安裝與一鍵升級）：**

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s --   --algo pearlhash --url 'tls://hk.pool.peryn.ai:3443'   --url 'singapore.pool.peryn.ai:3333' --user '<YOUR_PRL_WALLET>' --worker 'rig01' --auto-tune

# 升級現有礦機（自動保留 /etc/xenith/config.json）：
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

**HiveOS 自訂礦工**（[`hiveos/pearl.json`](../hiveos/pearl.json)）：
- **安裝網址（Installation URL）**：`https://dl.powcoins.ai/xenith/v2.0.1/xenith-2.0.1.tar.gz`
- **演算法（Hash algorithm）**：`pearlhash` · **礦工名稱（Miner name）**：`xenith`
- **範本（Template）**：`%WAL%.%WORKER_NAME%` · **礦池位址**：`hk.pool.peryn.ai:3333`
- **額外參數（Extra config arguments）**：`--auto-tune`（或整機限功 `--rig-power-cap <W>`）

**Docker 與雲算力**（[Vast.ai](../docker/templates/vastai-template.json) · [RunPod](../docker/templates/runpod-template.json) · [Clore.ai](../docker/templates/clore-template.json)）：

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:2.0.1
```

## 3. 常用參數

| 參數 | 說明 |
| :--- | :--- |
| `--url` | 礦池位址（依優先序重複傳入作為備援；`tls://` 啟用加密連線）。 |
| `--user` / `--worker` | Pearl 收款地址與礦機名稱（`--pass` 預設為 `x`）。 |
| `--auto-tune` / `--re-tune` | 線上逐卡體質調校（快取於 `/etc/xenith/autotune.json`）；`--re-tune` 強制重新標定。 |
| `--rig-power-cap <W>` | 整機功耗上限（瓦），自動於混卡礦機間分配功耗。 |
| `--mclock` / `--cclock` / `--coff` / `--pl` | 鎖定記憶體/核心時脈（MHz）、核心頻偏（MHz）與功耗上限（W），須以 `sudo` 執行。 |
| `--temp-target` / `--mem-temp-target` | 核心溫度上限（`°C`，預設 `83`）與顯存結溫上限（`°C`，預設 `95`）。 |
| `-x` / `--proxy` | 全域 SOCKS5 代理（`socks5://host:1080`，支援 RFC 1929 驗證，失敗不直連回退）。 |

## 4. 效能實測（Peryn 礦池淨算力）

以下為扣除各軟體開發費後，Peryn 礦池實際計入使用者名下的淨算力與板卡淨能效（`1 TH/s` = `10^12` MAC/s）：

| 顯示卡 | 挖礦軟體 | 開發費率 | 淨算力 (TH/s) | 板卡淨能效 (TH/W) |
| :--- | :--- | :---: | :---: | :---: |
| RTX 5090 | `Xenith` | 0.5% | **443.8** | **0.894** |
| RTX 5090 | `OneZ***Miner 1.8.7` / `Pe*kMiner 2.22.3` / `B*Miner 100.90` | 1–2% | 382.2 / 427.6 / 329.9 | 0.764 / 0.855 / 0.660 |
| RTX 4090 | `Xenith` | 0.5% | **365.5** | **0.880** |
| RTX 4090 | `OneZ***Miner 1.8.7` / `Pe*kMiner 2.22.3` / `B*Miner 100.90` | 1–2% | 365.5 / 352.5 / 339.4 | 0.813 / 0.785 / 0.755 |
| RTX 5080 | `Xenith` | 0.5% | **227.8** | **0.884** |
| RTX 5080 | `OneZ***Miner 1.8.7` / `Pe*kMiner 2.22.1` / `B*Miner 100.90` | 1–2% | 205.7 / 201.9 / 198.9 | 0.800 / 0.785 / 0.771 |

![各款顯示卡的使用者淨算力](./assets/benchmark-hashrate.png)

![各款顯示卡的板卡淨能效](./assets/benchmark-efficiency.png)

完整 38 款顯示卡實測數據與各礦池即時預設請見：**[powcoins.ai/xenith](https://powcoins.ai/xenith)**。

## 5. 更新紀錄 (v2.0.1)

- **PearlHash 全區域原生 TLS 直連校驗（`tls://`）**：內建 PearlHash 全球 6 大區域節點（`pearl-hk-1`、`pearl-hk-2`、`pearl-sg-1`、`pearl-eu-1`、`pearl-us-1`、`pearl-br-1` 之 `:9443` / `:9444` 連接埠）SPKI 公鑰指紋校驗與標準 WebPKI 優先雙軌驗證，無須 `--tls-insecure` 即可安全直連，並支援主礦池恢復自動回切。
- **33 幣種 GPU 挖礦引擎**：新增 33 種 PoW 礦幣原生 CUDA 核心、C99 主機端份額驗證與 17 家合作礦池節點預設（`--coin <id>`）；Pearl（`PRL`）維持 0.5% 開發者費率，其餘已支援小幣種為 2.0%。
- **同卡空間雙挖（`--dual-coin`）**：支援於單一顯示卡並行排程記憶體頻寬型主幣（`ergo`、`conflux`、`mercatura`、`ravencoin`、`xelis`）與運算型副幣（`quantus`、`proxima`、`parano1d`、`csd_coin`、`midstate`）。
- **Windows 原生工作站（`POWCOINS Desktop 2.0.1`）**：推出 64 位元 Windows 10 / 11 原生桌面版（`setup.exe` 安裝檔與 `clean.zip` 免安裝版），內建硬體自動偵測與即時淨利切幣防抖。
- **統一礦池帳戶與多協定容錯**：原生支援 K1Pool（`Kr...`，[快速註冊](https://k1pool.com/invite/7e95852fa3)）與 Kryptex（`krx...` / 信箱，[快速註冊](https://pool.kryptex.com/?ref=f2dbe7c4)）統一帳戶與多區 TLS 備援。
- 從 `v1.1.x` 升級自動保留 `/etc/xenith/config.json` 與 `/etc/xenith/autotune.json` 調校設定。

## 6. 支援與授權

- **執行環境**：Linux `x86_64`（`glibc >= 2.31`）自帶完整執行環境，無須另裝 Python、`zstd` 或 CUDA Toolkit。
- **問題回報**：請附上作業系統/核心、顯示卡與驅動版本、礦池位址及 `/var/log/xenith/miner.log`（HiveOS 為 `/var/log/miner/custom/xenith.log`）前 40 行日誌。
- **授權條款**：閉源商業發行版，見 [LICENSE](../LICENSE) 與 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md)。
