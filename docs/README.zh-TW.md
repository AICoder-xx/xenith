[English](../README.md) | [简体中文](./README.zh-CN.md) | **繁體中文** | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v1.1.4

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

針對 **Pearl（`PRL` / `pearlhash`）** 打造的高能效 NVIDIA CUDA 挖礦軟體，支援 Linux `x86_64`、HiveOS 與 Docker，涵蓋 GeForce RTX 50 / 40 / 30 及 B200 / H200 / H100 / A100 顯示卡。
首發開發費率：**0.5%**（標準費率上限 1.0%）。**[網頁設定工具與即時基準 (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[最新發行版](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. 下載

| 平台環境 | 安裝包 / 映像檔 | 大小 |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-1.1.4-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.4/xenith-1.1.4-linux-x86_64.tar.zst) · [鏡像站](https://dl.powcoins.ai/xenith/v1.1.4/xenith-1.1.4-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.4/install.sh) | 24.6 MiB |
| **HiveOS 自訂礦工** | [`xenith-1.1.4.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.4/xenith-1.1.4.tar.gz) · [鏡像站](https://dl.powcoins.ai/xenith/v1.1.4/xenith-1.1.4.tar.gz) | 31.4 MiB |
| **Docker 與雲算力** | `ghcr.io/aicoder-xx/xenith:1.1.4` · [雲平台範本](../docker/templates/) | — |
| **Windows 10 / 11** | 安裝標準 Windows NVIDIA 驅動後，於 **WSL2 (Ubuntu)** 中執行 Linux 版或 Docker 版。 | — |

<details>
<summary>SHA-256 校驗碼 (v1.1.4)</summary>

```text
7dfbe3417e3c30bc823dccee5a58fe9b8b62834b05720550ef4b913bf83ffa1b  xenith-1.1.4-linux-x86_64.tar.zst
d0492fe3a1b635d035e3d687bfb02d75b674743177a492c6e94d02206965ebc9  xenith-1.1.4.tar.gz
49a97337decfb1ade7d3df83dbef6b0822c465ebd4e054644d553802c5f113e4  install.sh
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
- **安裝網址（Installation URL）**：`https://dl.powcoins.ai/xenith/v1.1.4/xenith-1.1.4.tar.gz`
- **演算法（Hash algorithm）**：`pearlhash` · **礦工名稱（Miner name）**：`xenith`
- **範本（Template）**：`%WAL%.%WORKER_NAME%` · **礦池位址**：`hk.pool.peryn.ai:3333`
- **額外參數（Extra config arguments）**：`--auto-tune`（或整機限功 `--rig-power-cap <W>`）

**Docker 與雲算力**（[Vast.ai](../docker/templates/vastai-template.json) · [RunPod](../docker/templates/runpod-template.json) · [Clore.ai](../docker/templates/clore-template.json)）：

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:1.1.4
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

## 5. 更新紀錄 (v1.1.4)

- （`pearlhash`）最佳化 `--auto-tune` 與 `--rig-power-cap <W>`：混卡礦機功耗分配更精準，熱機穩定後自動微調，同功耗下算力更高。
- 從 `v1.1.3` 升級可直接沿用既有 `--auto-tune` 設定檔，無須重新測試。
- Linux / HiveOS 安裝包縮減至約 25–31 MB，更新更快速且降低 4 GB 小記憶體多卡礦機的 RAM 佔用。
- 修正 RTX 50 / 40 系列鎖定顯存頻率或變更超頻設定時偶發掉卡（`Xid 62`）的問題。
- 修正多卡礦機停止與重啟緩慢的問題，並依 PCI 匯流排順序固定顯示卡編號。

## 6. 支援與授權

- **執行環境**：Linux `x86_64`（`glibc >= 2.31`）自帶完整執行環境，無須另裝 Python、`zstd` 或 CUDA Toolkit。
- **問題回報**：請附上作業系統/核心、顯示卡與驅動版本、礦池位址及 `/var/log/xenith/miner.log`（HiveOS 為 `/var/log/miner/custom/xenith.log`）前 40 行日誌。
- **授權條款**：閉源商業發行版，見 [LICENSE](../LICENSE) 與 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md)。
