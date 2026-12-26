[English](../README.md) | [简体中文](./README.zh-CN.md) | **繁體中文** | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v2.4.1

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

支援 **38 種 GPU PoW 礦幣**（含 **Pearl `PRL` / `pearlhash`**）與同卡空間雙挖（`--co-coin`）的高能效 NVIDIA CUDA 挖礦軟體，涵蓋 Linux `x86_64`、HiveOS、Docker 與 Windows 10 / 11（`POWCOINS Desktop 2.4.1`），原生適配 GeForce RTX 50 / 40 / 30 及 B200 / H200 / H100 / A100 顯示卡。
開發者費率：Pearl（`PRL`）維持 **0.5%**，其餘已支援多鏈小幣種為 **2.0%**。**[網頁設定工具與即時基準 (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[最新發行版](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. 下載

| 平台環境 | 安裝包 / 映像檔 | 大小 |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-2.4.1-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/xenith-2.4.1-linux-x86_64.tar.zst) · [鏡像站](https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/install.sh) | 56.2 MiB |
| **HiveOS 自訂礦工** | [`xenith-2.4.1.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/xenith-2.4.1.tar.gz) · [鏡像站](https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1.tar.gz) | 62.5 MiB |
| **Docker 與雲算力** | `ghcr.io/aicoder-xx/xenith:2.4.1` · [雲平台範本](../docker/templates/) | — |
| **Windows 10 / 11** | **POWCOINS Desktop 2.4.1 (`win64`)** 原生安裝檔與免安裝 ZIP，請至 [GitHub Releases](https://github.com/AICoder-xx/xenith/releases/tag/v2.4.1) 或 [powcoins.ai/xenith](https://powcoins.ai/xenith) 下載。 | — |

<details>
<summary>SHA-256 校驗碼 (v2.4.1)</summary>

```text
0fffdc9b3f1555395d90b0e3954511c12fe3e6f76375961493f30e5f5dfdc19f  xenith-2.4.1-linux-x86_64.tar.zst
8b10929dba94af887ed708b51a57fefcfce7df9aaaabc84daf4d91ac49e98009  xenith-2.4.1.tar.gz
0a334c8a12f553a676027796586dc7f6c77cae3ed5fe2b8118e609ad1595ec89  install.sh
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
- **安裝網址（Installation URL）**：`https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1.tar.gz`
- **演算法（Hash algorithm）**：`pearlhash` · **礦工名稱（Miner name）**：`xenith`
- **範本（Template）**：`%WAL%.%WORKER_NAME%` · **礦池位址**：`hk.pool.peryn.ai:3333`
- **額外參數（Extra config arguments）**：`--auto-tune`（或整機限功 `--rig-power-cap <W>`）

**Docker 與雲算力**（[Vast.ai](../docker/templates/vastai-template.json) · [RunPod](../docker/templates/runpod-template.json) · [Clore.ai](../docker/templates/clore-template.json)）：

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:2.4.1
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

## 4. 效能實測（RTX 50 / 40 / 30 三代真卡淨算力）

以下為扣除 `0.5%` 開發費後的實體真卡實測到手淨算力與板卡淨能效（`1 TH/s` = `10^12` MAC/s，均附完整實測回執）：

| 顯示卡（架構） | 測試檔位 | Xenith v2.4.1 淨算力 (TH/s) | 板卡功耗 (W) | 板卡淨能效 (TH/W) | 預設檔 / 超頻檔淨算力 (TH/s) |
| :--- | :--- | :---: | :---: | :---: | :---: |
| **RTX 5090** (`sm_120`) | `810 MHz` / Peryn `500 W` | **451.9**（Peryn 443.8） | 460 W（496 W） | **0.983**（0.894） | 預設 452.3 / 超頻 **479.8** |
| **RTX 5080** (`sm_120`) | `810 MHz`（`260–288 W`） | **246.6**（Peryn 227.8） | 260 W（258 W） | **0.948**（0.884） | 預設 237.4 / 超頻 **261.6** |
| **RTX 5070 Ti** (`sm_120`) | `810 MHz`（`250 W`） | **211.1** | 250 W | **0.844** | 預設 198.8 / 超頻 **214.3** |
| **RTX 4090** (`sm_89`) | `810 MHz`（`360 W`） | **345.8** | 359 W | **0.963** | 預設 340.4 / 超頻 **369.9** |
| **RTX 4060 Ti** (`sm_89`) | `810 MHz`（`132 W`） | **101.3** | 132 W | **0.769** | 預設 96.6 / 超頻 **104.3** |
| **RTX 3060 12GB** (`sm_86`) | `810 MHz`（`136 W`） | **54.4** | 136 W | **0.401** | 預設 50.3 / 超頻 **56.3** |

![各款顯示卡的使用者淨算力](./assets/benchmark-hashrate.png)

![各款顯示卡的板卡淨能效](./assets/benchmark-efficiency.png)

完整 41 款顯示卡實測數據與各礦池即時預設請見：**[powcoins.ai/xenith](https://powcoins.ai/xenith)**。

## 5. 更新紀錄 (v2.4.1)

- **Linux / HiveOS 啟動報錯緊急熱修、多幣實盤加固、DoH 抗劫持解析與 POWCOINS Desktop 2.4.1（`v2.4.1`）**：修復 `v2.4.0` Linux / HiveOS 打包環境誤裁標準庫 `asyncio` 導致啟動報 `ModuleNotFoundError` 的問題，並於建置與商業殼門禁新增實裝執行檔啟動、區域網路代理與多幣種乾跑驗證；同步修復 **Tenrai（`TRAI`）**、**QUBIQOIN（`QBQ`）** 與 **PowMachina（`POWM`）** 實盤與代理多處異常退出，新增 **Quantus（`QNT`）** CUDA 12.3+ 條件圖門控與異常任務容錯，全鏈路接入 `--doh auto|on` 加密域名解析與代理 SSRF 防護，支援 Pearl `pps:` 前綴與 `+nock` 合併錢包、`--power-profile perf-watt`、Blackwell `405 -> 810 MHz` 回退保護、超頻 `0 MHz` 精確回讀、全 38 幣種日誌隱私脫敏與 **POWCOINS Desktop 2.4.1** 同步更新。
- **38 幣種（新增 `TRAI` / `QBQ` / `POWM`）、AMD / Intel 跨廠商後端、區域網路代理、Pearl `B02+` / V4 FP8 與 POWCOINS Desktop 2.4.0 礦場指揮艙（`v2.4.0`）**：全平台擴充至 **38 種 GPU 礦幣**，新增 **Tenrai（`TRAI`）**、**QUBIQOIN（`QBQ`）** 與 **PowMachina（`POWM` `0.8268 MH/s`）**，對齊 ForgeMiner v2.3.0 宿主參數（`--cclk-mode`、`--dag-reset-mclock`、Tenrai TLS 礦池預設、NEB 別名），新增 **AMD Radeon（ROCm HIP / OpenCL）** 與 **Intel Arc（OpenCL）** 後端及區域網路 Stratum/TLS 中轉代理；**Nebius（`NEB` / `neb_v2`）** 篩查提速 **+36.8%** 並達成 **429 個原生 CUDA 核心全七代架構 0 B 暫存器溢位**，重構圖靈 RTX 20 系與破解 CMP 30HX–170HX 核心，補齊 H100 / B200 / GB10 與四代 Pearl V4 FP8 原生/雙模核心（RTX 4080 Laptop 實機驗證），實裝 Pearl `B02+` 顯存常駐與單流追趕管線（**RTX 5080** 淨算力 `244.5 TH/s` @ `288 W` / 滿載 `261.2 TH/s` 省電 `3.4 W`；**RTX 3060** 淨算力 `54.6 TH/s` @ `135 W` / 滿載 `57.0 TH/s` 能效 `+0.79%`）；新增 `405 MHz` 記憶體鎖頻保護、雙軌降壓探針、單卡超頻獨立回退，以及 Win 桌面版 **POWCOINS Desktop 2.4.0** 區域網路艦隊面板、四點風扇曲線、礦池一鍵測速擇優、唯讀錢包餘額查詢、五語種介面、三檔 `810 MHz` 預設、自動雙挖配比與遊戲/AI 自動讓渡。
- **RTX 50 / 40 / 30 / 20 全系 16 款顯示卡真機實測補全、35 幣種（新增 `BC3`）、Quantus 零溢位與 Proxima `5.38 GH/s` 核心加速（`v2.3.5`）**：於實體真卡連接真實礦池補全客戶回饋缺失的 16 款主力顯示卡扣除 `0.5%` 費率後淨算力與 `12` 款內建三檔 `810 MHz` 甜點預設（**RTX 5070** `136.8 TH/s` @ `180 W`、**RTX 5060 Ti 16GB** `109.6 TH/s` @ `142 W`、**RTX 5060** `85.7 TH/s` @ `113 W`、**RTX 4080 SUPER** `223.9 TH/s` @ `296 W`、**RTX 4080** `210.1 TH/s` @ `269 W`、**RTX 4070 Ti SUPER** `185.8 TH/s` @ `282 W`、**RTX 4070 Ti** `166.7 TH/s` @ `260 W`、**RTX 4070 SUPER** `153.0 TH/s` @ `220 W`、**RTX 4070** `126.1 TH/s` @ `180 W`、**RTX 3090** `146.0 TH/s` @ `348 W`、**RTX 3080** `133.3 TH/s` @ `378 W`、**RTX 3080 Ti** `121.7 TH/s` @ `259 W`、**RTX 3070 Ti** `97.6 TH/s` @ `308 W`、**RTX 3070** `86.7 TH/s` @ `191 W`、**RTX 3060 Ti** `67.8 TH/s` @ `187 W`、**RTX 2080 Ti** `55.0 TH/s` @ `248 W`）。全平台新增第 35 種 GPU PoW 礦幣 **Bitcoin III（`BC3` / `bc3hash`）**、**Quantus（`QNT`）** 21 輪零溢位核心與非阻塞備援切換、**Proxima（`PROX`）** `5.38 GH/s` 核心、Windows 端 Pearl PIP-3 FP8（`cert_version=4`）熱切換、`danusha v0.2.9` 與 `kobold v1.2.1` 協定升級、十進位高精度 `--dual-factor auto` 雙挖自動配比與 `--benchmark <SEC> --tidal-standby-coin` 潮汐切槽基準驗證、多卡單槽故障隔離、`40` 字元長礦工名與 Windows `POWCOINS Desktop 2.4.0` 有效 / 陳舊 / 拒絕份額獨立統計。
- **修復 RTX 30 / 40 系 Pearl 核心管線低功耗排程 Bug（淨算力提升 `+10%..+14%`）與無碟系統原生支援（`v2.3.4`）**：修復先前版本於 `sm_86`/`sm_89` 的管線排程缺陷（先前導致 30/40 系運算單元未吃滿、整卡功耗偏低，並非原生架構問題），單頻效率直達物理稠密極限 `98.9%–99.6%`（扣除 `0.5%` 費率後實測到手淨算力：**RTX 4090** `810 MHz` 甜點檔 `359 W` 實收 `345.8 TH/s` / 超頻檔 `369.9 TH/s`；**RTX 4060 Ti** 預設 `96.6` / `132 W` 甜點檔 `101.3` / 超頻檔 `104.3 TH/s`；**RTX 3060 12GB** 預設 `50.3` / `136 W` 甜點檔 `54.4` / 超頻檔 `56.3 TH/s`），同時降低 RTX 50 系同鎖頻動態功耗。新增 Linux 無碟 `--tune-profile-url` 依 MAC 內網 HTTP 自動拉取/回傳曲線、`--tune-model-fallback`、`--export-oc-config` 與唯讀 NFS 相容，Windows 無碟唯讀遊戲碟母版自動載入、`{HOST}`/`{MAC}` 動態礦工名與依顯示卡型號匹配超頻，以及中轉代理 `--pool-format` `wallet.worker` 透傳、Windows 內建 `zstd` 份額校驗與背景算力滑桿即時控功耗。
- **Parano1d（`NOID` / Poseidon2b）`+3.39%` 核心加速與 Epic Cash（`EPIC`）礦池相容升級**：全面提升 Poseidon2b 顯示卡算力，完整對齊 `EpicCash/epic` 官方 Stratum 協定（`pre_pow` 雜湊、63 位元多卡隨機數分區、`Epicbox` `address@domain#worker` 登入與閒置 `keepalive` 保活），強化主機與顯示卡運算完整性校驗，並支援 `4096` 字元後量子長錢包地址驗證。
- **內建零外連 Web 調校工作台（`--ui-console`）與三檔能效模式（`--power-profile quiet|balanced|turbo`）**：原生提供 `:4068/dashboard` 即時遙測與熱套用面板（`--live-apply`），並具備 `--re-tune` / `--profit-scan` 摘要快取保護（`--bypass-tune-cache` 強制重測）。
- **電費淨收益網格尋優掃描（`--profit-scan [fast|deep]`、`--apply-scan`）**：支援斷點續掃核心/記憶體/電壓/功耗組合並依扣除電費後的淨收益排序（`--reprice-interval` 週期重評）。
- **核心降壓、互聯匯流排與溫控風扇曲線**：新增 `--core-mv`、`--undervolt-seek`、`--fabric-scale`、`--fabric-floor-mv`、`--fabric-cap-mhz`、`--sram-floor-mv`、`--thermal-fan 60C@25-75`、`--fan-response` 與 `--fault-trace` 故障診斷。
- **桌面日用自動避讓與區域 TLS 智慧選路**：支援 `--desktop-yield`、`--compute-quota`、`--vram-cap`、`--hold-mem-lock` 桌面共存，以及 `--region-rtt-rank`、`--primary-hold-sec`、`--cert-pin-first`、`--cert-pubkey-sha256`。
- **38 幣種 GPU 引擎、同卡協挖（`--co-coin`）與 `POWCOINS Desktop 2.4.0`（`win64`）**：Pearl（`PRL`）維持 0.5% 開發者費率、其餘支援幣種 2.0%，完整相容既有 `/etc/xenith/config.json`、`autotune.json` 與舊版腳本；詳見 [PARAMETERS.md](./PARAMETERS.md)。

## 6. 支援與授權

- **執行環境**：Linux `x86_64`（`glibc >= 2.30`）自帶完整執行環境，無須另裝 Python、`zstd` 或 CUDA Toolkit。
- **問題回報**：請附上作業系統/核心、顯示卡與驅動版本、礦池位址及 `/var/log/xenith/miner.log`（HiveOS 為 `/var/log/miner/custom/xenith.log`）前 40 行日誌。
- **授權條款**：閉源商業發行版，見 [LICENSE](../LICENSE) 與 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md)。
