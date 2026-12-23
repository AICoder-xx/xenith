[English](../README.md) | [简体中文](./README.zh-CN.md) | **繁體中文** | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v2.3.4

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

支援 **34 種 GPU PoW 礦幣**（含 **Pearl `PRL` / `pearlhash`**）與同卡空間雙挖（`--co-coin`）的高能效 NVIDIA CUDA 挖礦軟體，涵蓋 Linux `x86_64`、HiveOS、Docker 與 Windows 10 / 11（`POWCOINS Desktop 2.3.4`），原生適配 GeForce RTX 50 / 40 / 30 及 B200 / H200 / H100 / A100 顯示卡。
開發者費率：Pearl（`PRL`）維持 **0.5%**，其餘已支援多鏈小幣種為 **2.0%**。**[網頁設定工具與即時基準 (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[最新發行版](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. 下載

| 平台環境 | 安裝包 / 映像檔 | 大小 |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-2.3.4-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/xenith-2.3.4-linux-x86_64.tar.zst) · [鏡像站](https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/install.sh) | 41.2 MiB |
| **HiveOS 自訂礦工** | [`xenith-2.3.4.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/xenith-2.3.4.tar.gz) · [鏡像站](https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4.tar.gz) | 49.5 MiB |
| **Docker 與雲算力** | `ghcr.io/aicoder-xx/xenith:2.3.4` · [雲平台範本](../docker/templates/) | — |
| **Windows 10 / 11** | **POWCOINS Desktop 2.3.4 (`win64`)** 原生安裝檔與免安裝 ZIP，請至 [GitHub Releases](https://github.com/AICoder-xx/xenith/releases/tag/v2.3.4) 或 [powcoins.ai/xenith](https://powcoins.ai/xenith) 下載。 | — |

<details>
<summary>SHA-256 校驗碼 (v2.3.4)</summary>

```text
63c79a795fe3cde2c21b1c4e551e68b9130a927fa8b3d9d984bbba4422e32287  xenith-2.3.4-linux-x86_64.tar.zst
03777f029a20e8d7779d9ebab10a941fb7c6537c6820303d3d7c1aa447969329  xenith-2.3.4.tar.gz
b15080ae66c35bc4093a15fa61a8aa57a3ec42a17f6e88af5c1af5ea89425bbd  install.sh
```

可使用 `sha256sum -c SHA256SUMS.txt` 驗證（[`SHA256SUMS.txt`](../SHA256SUMS.txt)）。

</details>

## 2. 快速入門

**Linux（`systemd` 安裝與一鍵升級）：**

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s --   --algo pearlhash --pool 'tls://hk.pool.peryn.ai:3443'   --pool 'singapore.pool.peryn.ai:3333' --wallet '<YOUR_PRL_WALLET>' --worker 'rig01' --auto-tune

# 升級現有礦機（自動保留 /etc/xenith/config.json）：
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

**HiveOS 自訂礦工**（[`hiveos/pearl.json`](../hiveos/pearl.json)）：
- **安裝網址（Installation URL）**：`https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4.tar.gz`
- **演算法（Hash algorithm）**：`pearlhash` · **礦工名稱（Miner name）**：`xenith`
- **範本（Template）**：`%WAL%.%WORKER_NAME%` · **礦池位址**：`hk.pool.peryn.ai:3333`
- **額外參數（Extra config arguments）**：`--auto-tune`（或整機限功 `--rig-power-cap <W>`）

**Docker 與雲算力**（[Vast.ai](../docker/templates/vastai-template.json) · [RunPod](../docker/templates/runpod-template.json) · [Clore.ai](../docker/templates/clore-template.json)）：

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:2.3.4
```

## 3. 常用參數

| 參數 | 說明 |
| :--- | :--- |
| `--pool` | 礦池位址（依優先序重複傳入作為備援；`tls://` 啟用加密連線）。 |
| `--wallet` / `--worker` | Pearl 收款地址與礦機名稱（`--pass` 預設為 `x`）。 |
| `--auto-tune` / `--re-tune` | 線上逐卡體質調校（快取於 `/etc/xenith/autotune.json`）；`--re-tune` 強制重新標定。 |
| `--rig-power-cap <W>` | 整機功耗上限（瓦），自動於混卡礦機間分配功耗。 |
| `--mem-lock` / `--core-lock` / `--core-offset` / `--power-limit` | 鎖定記憶體/核心時脈（MHz）、核心頻偏（MHz）與功耗上限（W），須以 `sudo` 執行。 |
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

## 5. 更新紀錄 (v2.3.4)

- **修復 RTX 30 / 40 系 Pearl 核心管線低功耗排程 Bug（淨算力提升 `+10%..+14%`）與無碟系統原生支援（`v2.3.4`）**：修復先前版本於 `sm_86`/`sm_89` 的管線排程缺陷（先前導致 30/40 系運算單元未吃滿、整卡功耗偏低，並非原生架構問題），單頻效率直達物理稠密極限 `98.9%–99.6%`（扣除 `0.5%` 費率後實測到手淨算力：**RTX 4090** `810 MHz` 甜點檔 `359 W` 實收 `345.8 TH/s` / 超頻檔 `369.9 TH/s`；**RTX 4060 Ti** 預設 `96.6` / `132 W` 甜點檔 `101.3` / 超頻檔 `104.3 TH/s`；**RTX 3060 12GB** 預設 `50.3` / `136 W` 甜點檔 `54.4` / 超頻檔 `56.3 TH/s`），同時降低 RTX 50 系同鎖頻動態功耗。新增 Linux 無碟 `--tune-profile-url` 依 MAC 內網 HTTP 自動拉取/回傳曲線、`--tune-model-fallback`、`--export-oc-config` 與唯讀 NFS 相容，Windows 無碟唯讀遊戲碟母版自動載入、`{HOST}`/`{MAC}` 動態礦工名與依顯示卡型號匹配超頻，以及中轉代理 `--pool-format` `wallet.worker` 透傳、Windows 內建 `zstd` 份額校驗與背景算力滑桿即時控功耗。
- **Parano1d（`NOID` / Poseidon2b）`+3.39%` 核心加速與 Epic Cash（`EPIC`）礦池相容升級**：全面提升 Poseidon2b 顯示卡算力，完整對齊 `EpicCash/epic` 官方 Stratum 協定（`pre_pow` 雜湊、63 位元多卡隨機數分區、`Epicbox` `address@domain#worker` 登入與閒置 `keepalive` 保活），強化主機與顯示卡運算完整性校驗，並支援 `4096` 字元後量子長錢包地址驗證。
- **內建零外連 Web 調校工作台（`--ui-console`）與三檔能效模式（`--power-profile quiet|balanced|turbo`）**：原生提供 `:4068/dashboard` 即時遙測與熱套用面板（`--live-apply`），並具備 `--re-tune` / `--profit-scan` 摘要快取保護（`--bypass-tune-cache` 強制重測）。
- **電費淨收益網格尋優掃描（`--profit-scan [fast|deep]`、`--apply-scan`）**：支援斷點續掃核心/記憶體/電壓/功耗組合並依扣除電費後的淨收益排序（`--reprice-interval` 週期重評）。
- **核心降壓、互聯匯流排與溫控風扇曲線**：新增 `--core-mv`、`--undervolt-seek`、`--fabric-scale`、`--fabric-floor-mv`、`--fabric-cap-mhz`、`--sram-floor-mv`、`--thermal-fan 60C@25-75`、`--fan-response` 與 `--fault-trace` 故障診斷。
- **桌面日用自動避讓與區域 TLS 智慧選路**：支援 `--desktop-yield`、`--compute-quota`、`--vram-cap`、`--hold-mem-lock` 桌面共存，以及 `--region-rtt-rank`、`--primary-hold-sec`、`--cert-pin-first`、`--cert-pubkey-sha256`。
- **34 幣種 GPU 引擎、同卡協挖（`--co-coin`）與 `POWCOINS Desktop 2.3.4`（`win64`）**：Pearl（`PRL`）維持 0.5% 開發者費率、其餘支援幣種 2.0%，完整相容既有 `/etc/xenith/config.json`、`autotune.json` 與舊版腳本；詳見 [PARAMETERS.md](./PARAMETERS.md)。

## 6. 支援與授權

- **執行環境**：Linux `x86_64`（`glibc >= 2.30`）自帶完整執行環境，無須另裝 Python、`zstd` 或 CUDA Toolkit。
- **問題回報**：請附上作業系統/核心、顯示卡與驅動版本、礦池位址及 `/var/log/xenith/miner.log`（HiveOS 為 `/var/log/miner/custom/xenith.log`）前 40 行日誌。
- **授權條款**：閉源商業發行版，見 [LICENSE](../LICENSE) 與 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md)。
