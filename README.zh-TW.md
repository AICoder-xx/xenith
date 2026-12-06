[English](./README.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v1.1.1

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9) ![Auto-Tune](https://img.shields.io/badge/Per--Die%20Auto--Tune-S%2FA%2FB%2FC%20Silicon%20Grading-10b981)

針對 **Pearl（`PRL` / `pearlhash`）** 打造的高能效 Linux `x86_64`、HiveOS 與 Docker NVIDIA CUDA Tensor 挖礦軟體，全面支援 **B200 / H200 / H100 / A100 資料中心加速卡**與 **GeForce RTX 50 / 40 / 30 全系列顯示卡**。

## v1.1.1 版本重點

- **新增：官方 GHCR Docker 映像檔（`ghcr.io/aicoder-xx/xenith:1.1.1`）與 Vast.ai / RunPod / Clore 一鍵雲算力範本**：
  - 內建 `tini` 行程管理、`/opt/xenith` 獨立簽章執行環境與 HTTP 健康檢查（`127.0.0.1:4068`），於裸機 Docker 或租用雲端 GPU 節點拉取即挖。
  - **共享宿主機收款地址防洩漏**：啟動時透過 `--wallet-stdin` 匯入錢包並立即清除環境變數，確保多租戶雲端節點上的 `ps aux` 與 `/proc/<pid>/cmdline` 絕不暴露收款地址。
  - **自動識別雲平台礦機名稱與匯入範本**：設為 `WORKER=auto` 時自動讀取 `VAST_CONTAINERLABEL`、`RUNPOD_POD_ID` 或 `CLORE_ORDER_ID` 產生礦機名稱；一鍵範本位於 [`./docker/templates/`](./docker/templates/)。
- **新增：常駐程序內 NVML 取代 `nvidia-smi` 子程序輪詢 + GDDR6X / GDDR7 記憶體結溫保護（`--mem-temp-target`）**：
  - 全面將 GPU 探索、鎖頻守護與背景巡檢改為程序內常駐 NVML 呼叫，徹底消除單張顯示卡掉線或轉接卡異常時的 `nvidia-smi` 阻塞風險。
  - 精準讀取 64 位元 `NVML_FI_DEV_MEMORY_TEMP` 記憶體結溫、匯出 HiveOS `mtemp` 指標，並將記憶體溫度上限（`--mem-temp-target`，預設 `95°C`）納入 `--auto-tune` 標定與 7×24h 過熱自動退火保護。
- **新增：TUI 終端面板直接顯示 `POOL HR (1h / 6h / 24h)` 池端實收算力**：
  - 於終端監控面板即時顯示 `1h / 6h / 24h` 池端記入淨算力、`Pool/Local` 實收轉換率與核心／記憶體峰值溫度。
- **新增：提交前 `<180x` 壓縮膨脹比自檢 + Pearl `certificate-v4`（PIP-3 FP8）原生 Tensor Core 儲備**：
  - 每次提交份額前自動執行無損解壓往返校驗與 `<180x` 壓縮膨脹比防護（自動依 `zstd -> gzip -> none` 降級），避免稀疏證明觸發礦池解壓防護拒收。
  - 預先封裝 `sm_89`（RTX 40 / Ada）、`sm_90a`（H100 / H200）、`sm_100a`（B200）與 `sm_120a`（RTX 50）原生 FP8（`E4M3FN`）Tensor Core 核心，支援 `--fp8-v4-selftest` 位元級自檢與 `--enable-cert-v4` 無縫切換。
- **完整涵蓋 `v1.1.0` 逐卡晶圓體質智慧尋優（`--auto-tune`）與資料中心原生 Tensor Core 引擎**：
  - **`--auto-tune`（`S / A / B / C` 體質分級）**：`efficiency` 模式於 RTX 5080 省電 **`45%–52%`**（`162–186 W`、最高 **`1.186 TH/W`**）；`cap` 模式以 KKT 配置使 `32 × RTX 5080` 叢集淨增 **`+177.4 TH/s`**（`7,714 TH/s @ 8,304.5 W`）；`profit` 模式自動裁切 `Vmax` 無效功耗區（`< 0.06 ms` 即時重算）。
  - **資料中心加速卡實測**：**NVIDIA B200** 達 **`872.4 TH/s @ 984 W`**（`+138.3%`）、**H100 SXM `544.3 TH/s`**、**H200 SXM `535.2 TH/s`**、**H200 NVL `426.3 TH/s`**、**H100 NVL `322.0 TH/s`**、**A100 SXM4 `193.0 TH/s`**。

## 下載與 SHA-256 校驗

兩個官方下載管道提供完全相同的簽章檔案，兩種壓縮套件均另附校驗檔。

[發行頁面與設定工具](https://powcoins.ai/xenith) · [GitHub v1.1.1 發行版](https://github.com/AICoder-xx/xenith/releases/tag/v1.1.1) · [校驗清單](./SHA256SUMS.txt)

| 檔案 | POWCOINS 鏡像站 | GitHub 發行版 |
| --- | --- | --- |
| `xenith-1.1.1-linux-x86_64.tar.zst` | [下載](https://dl.powcoins.ai/xenith/v1.1.1/xenith-1.1.1-linux-x86_64.tar.zst) · [校驗檔](https://dl.powcoins.ai/xenith/v1.1.1/xenith-1.1.1-linux-x86_64.tar.zst.sha256) | [下載](https://github.com/AICoder-xx/xenith/releases/download/v1.1.1/xenith-1.1.1-linux-x86_64.tar.zst) · [校驗檔](https://github.com/AICoder-xx/xenith/releases/download/v1.1.1/xenith-1.1.1-linux-x86_64.tar.zst.sha256) |
| `xenith-1.1.1-hiveos.tar.gz` | [下載](https://dl.powcoins.ai/xenith/v1.1.1/xenith-1.1.1-hiveos.tar.gz) · [校驗檔](https://dl.powcoins.ai/xenith/v1.1.1/xenith-1.1.1-hiveos.tar.gz.sha256) | [下載](https://github.com/AICoder-xx/xenith/releases/download/v1.1.1/xenith-1.1.1-hiveos.tar.gz) · [校驗檔](https://github.com/AICoder-xx/xenith/releases/download/v1.1.1/xenith-1.1.1-hiveos.tar.gz.sha256) |
| `install.sh` | [下載](https://powcoins.ai/xenith/install.sh) | [下載](https://github.com/AICoder-xx/xenith/releases/download/v1.1.1/install.sh) |

| 檔案 | 大小 | SHA-256 |
| --- | --- | --- |
| `xenith-1.1.1-linux-x86_64.tar.zst` | 175.2 MiB | `7f034868629d91c90314ad73fb6c7d8746d0b2820279719e18659def5490d7e3` |
| `xenith-1.1.1-hiveos.tar.gz` | 197.6 MiB | `48d2bab94727735292c15bfae03b8dcba9316c41be1b44b624e6b99f7af215a2` |
| `install.sh` | 999.7 KiB | `ef84f1eb1b8215e349a16b3285991fe631b9480187570fb000b3718e9e86e6da` |

將三個檔案與儲存庫的校驗清單放在同一個目錄，執行下列指令：

```sh
sha256sum -c SHA256SUMS.txt
```

## 全架構真卡實測基準（資料中心、工作站與 RTX 50 / 40 / 30）

於真實 Stratum 礦池環境（`PearlHash` / `K = 65,536`）跨 **38 款 NVIDIA 型號、共 118 張實體顯示卡**實測：

| 顯示卡型號 | 架構 / SM 數 | 預設基線 | `--auto-tune` / 原生 Tensor 引擎 | 最佳板卡能效 | 最大省電幅度 | 峰值算力（`v1.1.1`） |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **NVIDIA B200 (180GB HBM3e)** | `sm_100a` / 148 | `863.4–872.4 TH/s @ 984 W` | **第 5 代 `tcgen05` + `256 KB` TMEM（較 `mma.sync` `+138%`）** | **`0.887 TH/W`** | — | **`872.4 TH/s`** |
| **NVIDIA H100 SXM (80GB HBM3)** | `sm_90a` / 132 | `539.7–544.3 TH/s @ 699 W` | **原生 Warpgroup `wgmma` + TMA（`+59%`）** | **`0.778 TH/W`** | — | **`544.3 TH/s`** |
| **NVIDIA H200 SXM (141GB HBM3e)** | `sm_90a` / 132 | `508.0–535.2 TH/s @ 696 W` | **原生 Warpgroup `wgmma` + TMA（`+61%`）** | **`0.769 TH/W`** | — | **`535.2 TH/s`** |
| **RTX PRO 6000 Blackwell WS** | `sm_120a` / 188 | `510.6 TH/s @ 600 W` | — | `0.90 TH/W` | — | **`510.6 TH/s`** |
| **GeForce RTX 5090** | `sm_120a` / 170 | `465.8 TH/s @ 569 W` | **`376.1 TH/s @ 351 W`** | **`1.142 TH/W`** | **`-52.7%`** | **`469.6 TH/s`** |
| **NVIDIA H200 NVL (141GB PCIe)** | `sm_90a` / 132 | `421.8–426.3 TH/s @ 597 W` | **原生 Warpgroup `wgmma` + TMA（`+44%`）** | `0.713 TH/W` | — | **`426.3 TH/s`** |
| **NVIDIA H100 NVL (94GB PCIe)** | `sm_90a` / 132 | `303.9–322.0 TH/s @ 399 W` | **原生 Warpgroup `wgmma` + TMA** | **`0.806 TH/W`** | — | **`322.0 TH/s`** |
| **L40S / RTX 6000 Ada** | `sm_89` / 142 | `301.4–310.2 TH/s @ 300–350 W` | **`268.4 TH/s @ 260 W`** | **`1.033 TH/W`** | **`-13.3%`** | **`302.9–312.2 TH/s`** |
| **GeForce RTX 4090** | `sm_89` / 128 | `288.8–316.5 TH/s @ 349–446 W` | **`272.8 TH/s @ 240 W`** | **`1.229 TH/W`** | **`-50.2%`** | **`323.7 TH/s`（`+5.5%`）** |
| **GeForce RTX 5080（32 卡叢集）** | `sm_120a` / 84 | `224–232 TH/s @ 320–355 W` | **`198–212 TH/s @ 162–186 W`** | **`1.186 TH/W`** | **`-51.2%`** | **`267.1 TH/s`（`+17.1%`）** |
| **GeForce RTX 5070 Ti** | `sm_120a` / 70 | `200.4 TH/s @ 263 W` | **`153.9 TH/s @ 118 W`** | **`1.322 TH/W`** | **`-55.1%`** | **`219.3 TH/s`（`+10.8%`）** |
| **NVIDIA A100 SXM4 / PCIe** | `sm_80` / 108 | `185.5–193.0 TH/s @ 234–252 W` | **SMEM `b8a3` Tensor 引擎** | `0.766–0.793 TH/W` | — | **`193.0 TH/s`** |
| **GeForce RTX 4080 SUPER / 4070 Ti S** | `sm_89` / 80–66 | `167.1–197.9 TH/s @ 257–296 W` | **`136.0 TH/s @ 137 W`** | **`0.992 TH/W`** | **`-46.7%`** | **`174.1–197.9 TH/s`** |
| **GeForce RTX 5070 / 5060 Ti** | `sm_120a` / 48–36 | `101.2–142.0 TH/s @ 141–228 W` | **`81.7–118.7 TH/s @ 66–105 W`** | **`1.360 TH/W`** | **`-61.0%`** | **`110.0–148.4 TH/s`** |
| **GeForce RTX 3090 / 3080 Ti / 3080** | `sm_86` / 82–68 | `112.1–132.8 TH/s @ 245–349 W` | **`93.4–111.5 TH/s @ 143–156 W`** | **`0.714 TH/W`** | **`-55.3%`** | **`121.5–135.2 TH/s`** |
| **GeForce RTX 3070 Ti / 3070 / 3060 Ti** | `sm_86` / 48–38 | `63.2–85.7 TH/s @ 170–263 W` | **`37.2–53.8 TH/s @ 53–67 W`** | **`0.827 TH/W`** | **`-69.6%`** | **`63.7–86.3 TH/s`** |

## 快速入門

### 網頁設定工具

勾選礦池節點、TLS 連線與自動尋優（`--auto-tune`）或鎖頻參數，再選擇 Linux、Docker／雲算力或 HiveOS，一鍵複製指令與設定檔。[開啟設定工具](https://powcoins.ai/xenith)

### 官方 Docker 與雲算力租賃（Vast.ai / RunPod / Clore）

適用於安裝 NVIDIA Container Toolkit 的主機或各大 GPU 雲端實例（`B200` / `H200` / `H100` / `RTX 5090` / `RTX 4090`）：

```sh
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='singapore.pool.peryn.ai:3333' \
  -e AUTO_TUNE='1' \
  -e TUNE_MODE='efficiency' \
  -e TEMP_TARGET='83' \
  -e MEM_TEMP_TARGET='95' \
  ghcr.io/aicoder-xx/xenith:1.1.1
```

雲算力平台一鍵範本：[Vast.ai JSON](./docker/templates/vastai-template.json) · [RunPod JSON](./docker/templates/runpod-template.json) · [Clore.ai JSON](./docker/templates/clore-template.json)

### Linux 系統服務（systemd）

將 `<YOUR_PRL_WALLET>` 換成自己的 Pearl 公開收款地址，並將 `rig01` 換成礦機名稱。安裝程式會校驗 SHA-256、寫入 `/etc/xenith/config.json`（權限 `0600`），隨即啟動 `xenith.service` 並設為開機自動執行：

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s -- \
  --algo pearlhash --url 'tls://hk.pool.peryn.ai:3443' \
  --url 'singapore.pool.peryn.ai:3333' --user '<YOUR_PRL_WALLET>' --worker 'rig01' \
  --mclock 810 --auto-tune

systemctl status xenith --no-pager
journalctl -u xenith -f
```

### 前景執行命令列程式與常用參數

```sh
sudo bash ./install.sh --archive ./xenith-1.1.1-linux-x86_64.tar.zst
sudo /opt/xenith/bin/xenith --algo pearlhash \
  --url 'tls://hk.pool.peryn.ai:3443' --url 'singapore.pool.peryn.ai:3333' \
  --user '<YOUR_PRL_WALLET>' --worker 'rig01' --pass 'x' --auto-tune
```

| 選項 | 用途 |
| --- | --- |
| `--algo pearlhash` | 選用 PearlHash 演算法。 |
| `--url` | 指定主要礦池，依優先順序重複填寫可設定備援礦池。使用 `tls://` 即啟用加密連線。 |
| `--user` / `--worker` / `--pass` | 公開的 Pearl 收款地址、礦機名稱與礦池密碼（通常為 `x`）。 |
| `--auto-tune` | 啟用逐卡線上體質尋優、`/etc/xenith/autotune.json` 曲線快取與 24/7 過熱/故障自動退火。 |
| `--re-tune` | 忽略快取曲線並重新進行線上逐卡標定。 |
| `--tune-mode` | 尋優目標：`efficiency`（預設極致省電）、`cap`（整機功耗上限最大化）或 `profit`（每日淨利最大化）。 |
| `--rig-power-cap` | 整機顯示卡總功耗預算（W），供 `--tune-mode cap` 執行 KKT 跨卡最佳化分配。 |
| `--temp-target` / `--mem-temp-target` | 單卡核心溫度上限（`°C`，預設 `83`）與 GDDR6X/GDDR7 記憶體結溫上限（`°C`，預設 `95`）。 |
| `--elec-price`、`--revenue-per-th-day` | 每度電價（/kWh）與每 TH/s 日收益（相同幣別），供 `--tune-mode profit` 計算邊際平衡點。 |
| `--mclock`、`--cclock` | 鎖定顯示記憶體或核心時脈（MHz）。RTX 50 系列建議 `--mclock 810`；支援的 RTX 30/40/CMP 可選 `405` 省電。 |
| `--coff`、`--moff` | 核心與顯示記憶體時脈偏移（MHz），支援單一數值或逗號分隔的逐卡清單（`*` 代表跳過該卡）。 |
| `--oc-delay`、`--pl` | 啟動後延遲套用秒數與板卡功耗上限（W）。調整時脈及功耗須以 `sudo` 執行。 |
| `--reset-oc` | 將鎖頻、偏移與功耗上限還原為原有或驅動程式預設值後結束程式。 |
| `--api-control` | 啟用 Bearer 驗證的即時策略更新介面（`POST /v1/autotune/recompute`）。 |
| `--enable-cert-v4` | 啟用 `certificate-v4`（PIP-3 FP8）協議預備熱切換（離線自檢可執行 `pearl-5080 --fp8-v4-selftest --out /tmp/v4.json`）。 |

### HiveOS 自訂礦工

在飛行表中選取 `PRL` 與對應錢包，將礦工設為 **Custom** 並開啟 **Setup Miner Config**（或直接複製下方 Flight Sheet JSON，於 HiveOS **Flight Sheets → Import from Clipboard** 一鍵匯入）：

| 欄位 | 設定值 |
| --- | --- |
| 礦工名稱（Miner name） | `xenith` |
| 安裝網址（Installation URL） | `https://dl.powcoins.ai/xenith/v1.1.1/xenith-1.1.1-hiveos.tar.gz`（或 GitHub 發行版網址） |
| 雜湊演算法（Hash algorithm） | `pearlhash` |
| 錢包與礦機名稱範本 | `%WAL%.%WORKER_NAME%` |
| 礦池網址（Pool URL） | `hk.pool.peryn.ai:3333`、`singapore.pool.peryn.ai:3333`（或加密連線 `tls://hk.pool.peryn.ai:3443`） |
| 密碼（Pass） | `x` |
| 額外參數（Extra config arguments） | 建議 `--mclock 810 --auto-tune`（或整機限功 `--auto-tune --tune-mode cap --rig-power-cap 1560`，或手動 `--mclock 810 --pl 260 --coff 300`）。 |

[下載可匯入的 Flight Sheet JSON](./hiveos/pearl.json)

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
        "install_url": "https://dl.powcoins.ai/xenith/v1.1.1/xenith-1.1.1-hiveos.tar.gz",
        "user_config": "--mclock 810"
      },
      "pool_geo": []
    }
  ]
}
```

### 升級現有 Linux 系統服務

再次執行安裝程式並省略 `--user`，即可保留原有設定並平滑升級至 `v1.1.1` 重啟服務：

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

## 支援平臺與開發費率

支援 NVIDIA **Blackwell**（`B200 sm_100a`、`RTX 50 / RTX PRO sm_120a`）、**Hopper**（`H200 / H100 sm_90a`）、**Ada Lovelace**（`RTX 40 / L40S / RTX Ada sm_89`）與 **Ampere**（`A100 sm_80`、`RTX 30 / RTX A 系列 sm_86`）顯示卡，可在 x86-64 版 Ubuntu 20.04、22.04、24.04 LTS、HiveOS 與 NVIDIA Docker 容器環境上執行（套件內 ELF 執行檔所需最高 glibc 符號版本為 `2.30`）。

**0.5% 首發開發費率。** 目前首發優惠開發費率為 0.5%（標準費率上限不超過 1.0%，簽章動態配置嚴格限制於 0.25%–1.0%）。各礦池另行收取礦池手續費。

## Peryn 礦池橫向效能實測

使用者淨算力以 Peryn 礦池實際記入使用者名下的工作量除以經過時間，已反映各款軟體的開發費。板卡淨能效以相同工作量除以顯示卡的實測耗電量。

| 顯示卡 | 挖礦軟體 | 開發費率 | 使用者淨算力（TH/s） | 板卡淨能效（TH/W） |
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

![各款顯示卡的使用者淨算力](./assets/benchmark-hashrate.png)

![各款顯示卡的板卡淨能效](./assets/benchmark-efficiency.png)

## 礦池連線設定

| 礦池 | 區域節點 | TCP 連接埠 | TLS 連接埠 | 實測接受份額 |
| --- | --- | --- | --- | --- |
| [Peryn](https://peryn.ai/mine) | `hk.pool.peryn.ai` | 3333 | 3443 | TCP, TLS |
| [Kryptex](https://pool.kryptex.com/en/prl) | `prl-hk.kryptex.network` | 7048 | 8048 | TLS |
| [LuckyPool](https://pearl.luckypool.io/how-to-mine) | `pearl-hk.luckypool.io` | 3360 | 3360 | TCP |
| [HeroMiners](https://pearl.herominers.com/how-to-mine-pearl-prl/) | `hk.pearl.herominers.com` | 1200 | 1200 | TLS |
| [Pearl Fortune](https://github.com/pearlfortune/pearl-miner/blob/main/README.md) | `global.pearlfortune.org` | 8888 | 尚未確認 | TCP |
| [2Miners](https://prl.2miners.com/help) | `asia-prl.2miners.com` | 1818 | 11818 | TCP |

## 多卡連續運行、GPU OS 與問題回報

礦機接入 [GPU OS](https://powcoins.ai/xenith) 管理代理程式後，即可透過桌面或行動瀏覽器遠端監控、批次切換礦池，並在 3D 介面逐卡檢視與調校，即時估算扣除電費後的淨收益。

回報問題時請附上作業系統與核心版本、顯示卡型號與 NVIDIA 驅動程式版本、連線礦池、`xenith --dry-run` 輸出（如適用），以及 `/var/log/xenith/miner.log`（HiveOS 為 `/var/log/miner/custom/xenith.log`）開頭約 40 行日誌。

## 授權條款與第三方聲明

Xenith 以專有商業軟體的二進位套件形式發行。軟體使用條款與隨附元件的授權聲明見 [LICENSE](./LICENSE) 與 [第三方聲明](./THIRD_PARTY_NOTICES.md)。
