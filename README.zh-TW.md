[English](./README.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v1.1.0

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Auto-Tune](https://img.shields.io/badge/Per--Die%20Auto--Tune-S%2FA%2FB%2FC%20Silicon%20Grading-10b981)

針對 **Pearl（`PRL` / `pearlhash`）** 打造的高能效 NVIDIA CUDA Tensor 挖礦軟體，全面支援 **B200 / H200 / H100 / A100 資料中心加速卡**與 **GeForce RTX 50 / 40 / 30 全系列顯示卡**。

## v1.1.0 版本重點

- **新增：逐卡晶圓體質智慧尋優引擎（`--auto-tune`）** —— 在不中斷真實礦池份額提交的前提下，線上建立每張顯示卡的 CMOS 漏電曲線、安全降壓超頻頻偏與隱性時脈拉伸（Clock Stretching）邊界，自動完成 `S / A / B / C` 晶圓體質分級（預留 `25 MHz` 全天候安全裕度）：
  - **極致省電模式（`--tune-mode efficiency`，功耗降低 `45%–52%`）**：透過核心鎖頻與頻偏雙區間協同控制，突破 RTX 5080 VBIOS 的 `250 W` 功耗限制下限，以 **`162–186 W`（核心溫度 `48–59°C`）** 達成最高 **`1.186 TH/W`** 板卡淨能效（較預設提升 `+65%`）。
  - **整機功耗上限最大化模式（`--tune-mode cap`，32 卡叢集淨增 `+177.4 TH/s`）**：採用 Karush-Kuhn-Tucker（KKT）等邊際斜率配置演算法（`--rig-power-cap`），自動從高溫高漏電插槽移轉功率至低溫 S 級體質卡。於 `32 × RTX 5080` 生產叢集實測中，總功耗較統一 `260 W` 反降 `5.5 W`（`8,304.5 W`），總算力達 **`7,714 TH/s`**（較統一甜點超頻淨增 **`+177.4 TH/s`**、較預設時脈增加 `+580+ TH/s`，相當於免費多出 **0.73 張 RTX 5080**），且全程 `0` 張卡觸發 `88°C` 降頻。
  - **每日淨利最大化模式（`--tune-mode profit`，自動裁切 `Vmax` 無效功耗區）**：自動辨識每張卡達到 VBIOS 升頻上限的飽和瓦數（S 級 RTX 5080 於 `305–309 W` 即跑滿 `265.8 TH/s`，避免設為 `360 W` 白白浪費 `+51 W`），並將曲線持久化於 `/etc/xenith/autotune.json`（權限 `0600`）。後續電價或幣價變動時，可在 **`< 0.06 ms`** 內完成重算（支援 `--api-control` 透過 Bearer 驗證呼叫 `POST /v1/autotune/recompute` 即時熱切換）。
  - **守恆總功耗掃描與全天候自癒**：高功耗點採「單卡逐一標定、其餘卡停靠低功耗檔（`~165–175 W`）」策略，確保掃描期間整機功耗絕不超出日常插座上限；長時間運作遇過熱或重複故障會自動對單卡退火降頻，不中斷其他正常顯示卡。
- **新增：資料中心原生 Tensor Core 引擎（`B200 sm_100a`、`H200 / H100 sm_90a`、`A100 sm_80`）**：
  - **NVIDIA B200（180GB HBM3e）**：啟用第 5 代 `tcgen05.mma` + `256 KB` TMEM 雙緩衝乒乓 + 3 階硬體 TMA 管線，單卡實測達 **`872.4 TH/s @ 984 W`（`0.887 TH/W`）**，較舊版 `mma.sync` 暴增 **`+138.3%`**。
  - **NVIDIA H100 與 H200（`sm_90a`）**：啟用原生 Warpgroup `wgmma.mma_async` + TMA 非同步雙流引擎，**H100 SXM** 達 **`544.3 TH/s`**（`+58.9%`）、**H200 SXM** 達 **`535.2 TH/s`**（`+60.9%`）、**H200 NVL** 達 **`426.3 TH/s`**（`+43.9%`）、**H100 NVL** 達 **`322.0 TH/s`**（`0.806 TH/W`）。
  - **NVIDIA A100（`sm_80`）**：實測 **A100 SXM4** 達 **`193.0 TH/s`**、**A100 PCIe** 達 **`185.5 TH/s`**。
- **完整保留並強化商用執行環境與 NVML 崩潰復原**：涵蓋逐卡 NVML 偏移與鎖頻（`--coff`、`--moff`、`--mclock`、`--cclock`、`--pl`、`--oc-delay`、`--reset-oc`）、異常退出依 PCI 插槽自動還原、長穩 `0` `SIGPIPE` 重設、`--exit-on-error` 確定性結束碼（`70` / `72` / `75`）與啟動 Ed25519 簽章完整性驗證（`78`）。

## 下載與 SHA-256 校驗

兩個官方下載管道提供完全相同的簽章檔案，兩種壓縮套件均另附校驗檔。

[發行頁面與設定工具](https://powcoins.ai/xenith) · [GitHub v1.1.0 發行版](https://github.com/AICoder-xx/xenith/releases/tag/v1.1.0) · [校驗清單](./SHA256SUMS.txt)

| 檔案 | POWCOINS 鏡像站 | GitHub 發行版 |
| --- | --- | --- |
| `xenith-1.1.0-linux-x86_64.tar.zst` | [下載](https://dl.powcoins.ai/xenith/v1.1.0/xenith-1.1.0-linux-x86_64.tar.zst) · [校驗檔](https://dl.powcoins.ai/xenith/v1.1.0/xenith-1.1.0-linux-x86_64.tar.zst.sha256) | [下載](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/xenith-1.1.0-linux-x86_64.tar.zst) · [校驗檔](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/xenith-1.1.0-linux-x86_64.tar.zst.sha256) |
| `xenith-1.1.0-hiveos.tar.gz` | [下載](https://dl.powcoins.ai/xenith/v1.1.0/xenith-1.1.0-hiveos.tar.gz) · [校驗檔](https://dl.powcoins.ai/xenith/v1.1.0/xenith-1.1.0-hiveos.tar.gz.sha256) | [下載](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/xenith-1.1.0-hiveos.tar.gz) · [校驗檔](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/xenith-1.1.0-hiveos.tar.gz.sha256) |
| `install.sh` | [下載](https://powcoins.ai/xenith/install.sh) | [下載](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/install.sh) |

| 檔案 | 大小 | SHA-256 |
| --- | --- | --- |
| `xenith-1.1.0-linux-x86_64.tar.zst` | 174.0 MiB | `c0cc9c4b445c09b1c6243808ba48d0ede8c68f466d2d27c36a061796ba75878c` |
| `xenith-1.1.0-hiveos.tar.gz` | 196.4 MiB | `15808753199e6c686f66cb24350e51206f1d71472c61e3cd6ba4fd049704fdf5` |
| `install.sh` | 999.7 KiB | `46cb53ece034cc716753d63a36d89638db93001239e3480e4410a8a37de8ef0d` |

將三個檔案與儲存庫的校驗清單放在同一個目錄，執行下列指令：

```sh
sha256sum -c SHA256SUMS.txt
```

## 全架構真卡實測基準（資料中心、工作站與 RTX 50 / 40 / 30）

於真實 Stratum 礦池環境（`PearlHash` / `K = 65,536`）跨 **38 款 NVIDIA 型號、共 118 張實體顯示卡**實測：

| 顯示卡型號 | 架構 / SM 數 | 預設基線 | `--auto-tune` / 原生 Tensor 引擎 | 最佳板卡能效 | 最大省電幅度 | 峰值算力（`v1.1.0`） |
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

勾選礦池節點、TLS 連線與自動尋優（`--auto-tune`）或鎖頻參數，再選擇 Linux 或 HiveOS，複製產生的指令或飛行表欄位。[開啟設定工具](https://powcoins.ai/xenith)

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
sudo bash ./install.sh --archive ./xenith-1.1.0-linux-x86_64.tar.zst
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
| `--temp-target` | 單卡核心溫度上限（`°C`，預設 `83`）。 |
| `--elec-price`、`--revenue-per-th-day` | 每度電價（/kWh）與每 TH/s 日收益（相同幣別），供 `--tune-mode profit` 計算邊際平衡點。 |
| `--mclock`、`--cclock` | 鎖定顯示記憶體或核心時脈（MHz）。RTX 50 系列建議 `--mclock 810`；支援的 RTX 30/40/CMP 可選 `405` 省電。 |
| `--coff`、`--moff` | 核心與顯示記憶體時脈偏移（MHz），支援單一數值或逗號分隔的逐卡清單（`*` 代表跳過該卡）。 |
| `--oc-delay`、`--pl` | 啟動後延遲套用秒數與板卡功耗上限（W）。調整時脈及功耗須以 `sudo` 執行。 |
| `--reset-oc` | 將鎖頻、偏移與功耗上限還原為原有或驅動程式預設值後結束程式。 |
| `--api-control` | 啟用 Bearer 驗證的即時策略更新介面（`POST /v1/autotune/recompute`）。 |

### HiveOS 自訂礦工

在飛行表中選取 `PRL` 與對應錢包，將礦工設為 **Custom** 並開啟 **Setup Miner Config**（或直接複製下方 Flight Sheet JSON，於 HiveOS **Flight Sheets → Import from Clipboard** 一鍵匯入）：

| 欄位 | 設定值 |
| --- | --- |
| 礦工名稱（Miner name） | `xenith` |
| 安裝網址（Installation URL） | `https://dl.powcoins.ai/xenith/v1.1.0/xenith-1.1.0-hiveos.tar.gz`（或 GitHub 發行版網址） |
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
        "install_url": "https://dl.powcoins.ai/xenith/v1.1.0/xenith-1.1.0-hiveos.tar.gz",
        "user_config": "--mclock 810"
      },
      "pool_geo": []
    }
  ]
}
```

### 升級現有 Linux 系統服務

再次執行安裝程式並省略 `--user`，即可保留原有設定並平滑升級重啟服務：

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

## 支援平臺與開發費率

支援 NVIDIA **Blackwell**（`B200 sm_100a`、`RTX 50 / RTX PRO sm_120a`）、**Hopper**（`H200 / H100 sm_90a`）、**Ada Lovelace**（`RTX 40 / L40S / RTX Ada sm_89`）與 **Ampere**（`A100 sm_80`、`RTX 30 / RTX A 系列 sm_86`）顯示卡，可在 x86-64 版 Ubuntu 20.04、22.04、24.04 LTS 與 HiveOS 上執行（套件內 ELF 執行檔所需最高 glibc 符號版本為 `2.30`）。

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
