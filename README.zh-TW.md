[English](./README.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v1.0.1

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b)

針對 Pearl（PRL）打造的高能效 NVIDIA CUDA 挖礦軟體，採用 `pearlhash` 演算法。

## v1.0.1 版本重點

- 原生 NVML 支援核心與顯示記憶體時脈偏移（`--coff`、`--moff`，單位 MHz），可用 `--oc-delay` 延後套用。單獨執行 `sudo /opt/xenith/bin/xenith --reset-oc` 可重設鎖頻、偏移與功耗上限。異常退出或強制終止後，Xenith 依 PCI 插槽還原各卡原有的偏移與功耗上限。
- RTX 50 系列建議使用 `--mclock 810`。RTX 5080（GDDR7、驅動程式 595.99.02）在此設定下維持 P5，核心時脈超過 2800 MHz。改用 `--mclock 405` 會降至 P8、核心 180 MHz。支援此檔位的 RTX 30、RTX 40 與 CMP 礦卡可選用 405 MHz 進一步省電。
- 常駐 NVML 遙測提供 TUI 核心時脈偏移（`+coff`）、顯示記憶體溫度（依硬體支援）及每張卡的重啟次數。`Pool credited estimate (1h/6h/24h)` 顯示三個時段的礦池認列算力估算。`--hashrate-avg` 可設定本機算力平均視窗，預設 30 秒。
- 改進長時間執行時的 Stratum 連線 `SIGPIPE` 訊號處理，避免通道關閉時觸發工作程序重設，有助於長期礦池認列算力貼近本機算力。在六台礦機、32 張 RTX 5080（7.537 PH/s）的多機叢集實測中，持續運作期間 `SIGPIPE`、工作程序錯誤及重啟均為零。
- 啟用 `--exit-on-error` 時，工作程序或 GPU 故障回傳 `70`，啟動逾時、程序停滯或驅動程式逾時回傳 `72`，缺卡回傳 `75`。啟動時會列出未偵測到的 PCIe 卡，並可使用其餘卡繼續執行。逐卡調校清單可用 `*` 跳過指定位置，例如 `--coff '300,*,350'`。
- 精簡 Docker 或雲端容器缺少 `/etc/machine-id` 或以 `/tmp` 為工作目錄時也能啟動。

## 下載與 SHA-256 校驗

兩個官方下載管道提供相同的檔案，兩種壓縮套件均另附校驗檔。

[發行頁面與設定工具](https://powcoins.ai/xenith) · [GitHub v1.0.1 發行版](https://github.com/AICoder-xx/xenith/releases/tag/v1.0.1) · [校驗清單](./SHA256SUMS.txt)

| 檔案 | POWCOINS 鏡像站 | GitHub 發行版 |
| --- | --- | --- |
| `xenith-1.0.1-linux-x86_64.tar.zst` | [下載](https://dl.powcoins.ai/xenith/v1.0.1/xenith-1.0.1-linux-x86_64.tar.zst) · [校驗檔](https://dl.powcoins.ai/xenith/v1.0.1/xenith-1.0.1-linux-x86_64.tar.zst.sha256) | [下載](https://github.com/AICoder-xx/xenith/releases/download/v1.0.1/xenith-1.0.1-linux-x86_64.tar.zst) · [校驗檔](https://github.com/AICoder-xx/xenith/releases/download/v1.0.1/xenith-1.0.1-linux-x86_64.tar.zst.sha256) |
| `xenith-1.0.1-hiveos.tar.gz` | [下載](https://dl.powcoins.ai/xenith/v1.0.1/xenith-1.0.1-hiveos.tar.gz) · [校驗檔](https://dl.powcoins.ai/xenith/v1.0.1/xenith-1.0.1-hiveos.tar.gz.sha256) | [下載](https://github.com/AICoder-xx/xenith/releases/download/v1.0.1/xenith-1.0.1-hiveos.tar.gz) · [校驗檔](https://github.com/AICoder-xx/xenith/releases/download/v1.0.1/xenith-1.0.1-hiveos.tar.gz.sha256) |
| `install.sh` | [下載](https://powcoins.ai/xenith/install.sh) | [下載](https://github.com/AICoder-xx/xenith/releases/download/v1.0.1/install.sh) |

| 檔案 | 大小 | SHA-256 |
| --- | --- | --- |
| `xenith-1.0.1-linux-x86_64.tar.zst` | 188.9 MiB | `9fa1bfe42d3075c37ae00cb73a9e1cb980d64bcb7cfc33315c99c97e8af2e8d6` |
| `xenith-1.0.1-hiveos.tar.gz` | 210.4 MiB | `f8b96a09b5c41dc767e4e615eedef92fe421efe400c5ffc2e01bf7cd425cfc28` |
| `install.sh` | 997.8 KiB | `bb8e8c8588ef6e840928eab4177b23e9755c127813fc6e90be45be79197fd78b` |

將三個檔案與儲存庫的校驗清單放在同一個目錄，執行下列指令。

```sh
sha256sum -c SHA256SUMS.txt
```

## 快速入門

### 網頁設定工具

勾選礦池節點、TLS 連線與選用的鎖頻參數，再選擇 Linux 或 HiveOS，複製產生的指令或飛行表欄位。[開啟設定工具](https://powcoins.ai/xenith)

### Linux 系統服務（systemd）

將 `<YOUR_PRL_WALLET>` 換成自己的 Pearl 公開收款地址，並將 `rig01` 換成礦機名稱。安裝程式會寫入 `/etc/xenith/config.json`，隨即啟動 `xenith.service` 並設為開機自動執行。

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s -- \
  --algo pearlhash --url 'tls://hk.pool.peryn.ai:3443' \
  --url 'singapore.pool.peryn.ai:3333' --user '<YOUR_PRL_WALLET>' --worker 'rig01' --mclock 810

systemctl status xenith --no-pager
journalctl -u xenith -f
```

### 前景執行命令列程式

首次安裝時，先下載並校驗安裝程式與 Linux 套件。安裝本機套件時略過錢包設定，再於前景啟動執行檔，即可在終端機查看連線與礦池接受份額的訊息。

```sh
sudo bash ./install.sh --archive ./xenith-1.0.1-linux-x86_64.tar.zst
sudo /opt/xenith/bin/xenith --algo pearlhash \
  --url 'tls://hk.pool.peryn.ai:3443' --url 'singapore.pool.peryn.ai:3333' \
  --user '<YOUR_PRL_WALLET>' --worker 'rig01' --pass 'x'
```

| 選項 | 用途 |
| --- | --- |
| `--algo pearlhash` | 選用 PearlHash 演算法。 |
| `--url` | 指定主要礦池，依優先順序重複填寫可設定備援礦池。使用 `tls://` 即使用加密連線。 |
| `--user` | 公開的 Pearl 收款地址。 |
| `--worker` | 在礦池上辨識本機的名稱。 |
| `--pass` | 礦池密碼，通常為 `x`。 |
| `--mclock` | 將顯示記憶體鎖定於指定時脈，單位為 MHz，須由硬體支援。 |
| `--cclock` | 將核心鎖定於指定時脈，單位為 MHz，須由硬體支援。 |
| `--coff`、`--moff` | 核心與顯示記憶體時脈偏移（MHz），支援單一數值或逗號分隔的逐卡清單（`*` 代表跳過該卡）。 |
| `--oc-delay` | 啟動後延遲指定秒數再套用時脈與功耗設定。 |
| `--pl` | 板卡功耗上限，單位為 W。調整時脈及功耗須以 `sudo` 執行並具備 NVIDIA 裝置管理權限。 |
| `--reset-oc` | 將鎖頻、偏移與功耗上限還原為原有或驅動程式預設值後結束程式。 |

**RTX 5080 調校範例。** 加上 `--mclock 810 --pl 260 --coff 300` 可將功耗限制為 260 W，核心偏移設為 +300 MHz。高時脈範例為 `--mclock 810 --cclock 2872 --coff 438 --pl 306`。請依各卡狀況確認穩定性。

### HiveOS 自訂礦工

在飛行表中選取 `PRL` 與對應錢包，將礦工設為 **Custom** 並開啟 **Setup Miner Config**（或直接複製下方 Flight Sheet JSON，於 HiveOS **Flight Sheets → Import from Clipboard** 一鍵匯入）。填妥並儲存後，將飛行表套用至目標礦機。

| 欄位 | 設定值 |
| --- | --- |
| 礦工名稱（Miner name） | `xenith` |
| 安裝網址（Installation URL） | `https://dl.powcoins.ai/xenith/v1.0.1/xenith-1.0.1-hiveos.tar.gz`（或 GitHub 發行版網址） |
| 雜湊演算法（Hash algorithm） | `pearlhash` |
| 錢包與礦機名稱範本 | `%WAL%.%WORKER_NAME%` |
| 礦池網址（Pool URL） | `hk.pool.peryn.ai:3333`、`singapore.pool.peryn.ai:3333`（或加密連線 `tls://hk.pool.peryn.ai:3443`） |
| 密碼（Pass） | `x` |
| 額外參數（Extra config arguments） | RTX 50 系列建議使用 `--mclock 810`。RTX 5080 的 260 W 範例為 `--mclock 810 --pl 260 --coff 300`。留白可沿用驅動程式預設值。 |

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
        "install_url": "https://dl.powcoins.ai/xenith/v1.0.1/xenith-1.0.1-hiveos.tar.gz",
        "user_config": "--mclock 810"
      },
      "pool_geo": []
    }
  ]
}
```

### 升級現有 Linux 系統服務

再次執行安裝程式並省略 `--user`，即可保留原有設定並重新啟動服務。

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

## 支援平臺與開發費率

支援 NVIDIA Ampere、Ada Lovelace 與 Blackwell 架構顯示卡，可在 x86-64 版 Ubuntu 20.04、22.04、24.04 LTS 上執行，另提供 HiveOS 自訂礦工套件。主機須安裝與顯示卡及隨附 CUDA 執行環境相容的 NVIDIA 驅動程式。支援的主機環境從 glibc 2.31 起，套件內 ELF 執行檔及函式庫所需的最高 glibc 符號版本為 2.30。

**0.5% 首發開發費率。** 目前首發優惠開發費率為 0.5%（標準費率上限不超過 1.0%）。各礦池另行收取礦池手續費。

## 工程特色

- **混插顯示卡自動設定。** 啟動時逐卡辨識型號，自動選擇對應的運算核心與工作量大小。
- **內建執行環境。** 安裝程式自帶解壓縮工具，發行套件備妥執行所需的函式庫，無須另裝 Python、Docker、zstd 或 CUDA Toolkit。
- **啟動時檢查完整性。** 啟動器驗證元件清單的 Ed25519 簽章，並核對清單所列檔案的雜湊值。檢查失敗即停止啟動，結束碼為 `78`。
- **顯示記憶體鎖頻與功耗上限。** 一道指令即可套用設定。按 Ctrl+C 或透過服務管理員正常停止後，程式會將所控制的時脈還原為驅動程式的預設值。

## Peryn 礦池效能實測

使用者淨算力以 Peryn 礦池實際記入使用者名下的工作量除以經過時間，已反映各款軟體的開發費。板卡淨能效以相同工作量除以顯示卡的實測耗電量。依 Pearl 的計量方式，1 TH/s 代表每秒 10¹² 次乘加運算。

RTX 5090（500 W）與 RTX 4090（450 W）沿用驅動程式的 P2 預設記憶體時脈。每張實體顯示卡依正反順序輪測八個時段，每款軟體在同一張卡上各跑兩個時段，共 1,380 秒。RTX 5080 的功耗上限為 260 W，記憶體鎖頻 810 MHz；四款軟體在 Peryn 香港節點以四張卡交叉輪測，共四輪、每輪 50 分鐘，每款軟體合計約 200 分鐘。

RTX 5080 四卡輪測採用 Xenith 的 Blackwell `sm_120a` 掃描核心。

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

- **RTX 5090。** Xenith 在本次量測的淨算力與板卡淨能效均居首位，較 `OneZ***Miner` 分別高出 16.1% 與 17.0%。
- **RTX 4090。** 淨算力取至小數第一位，Xenith 與 `OneZ***Miner` 同為 365.5 TH/s，並列第一。兩者板卡平均功耗分別為 415.5 W 與 449.4 W，相差 33.9 W。Xenith 的板卡淨能效排名第一，領先 8.2%。
- **RTX 5080。** 此組測試中，Xenith 的淨算力與板卡淨能效排名第一，較 `OneZ***Miner` 分別高出 10.8% 與 10.5%。

各圖依顯示卡分別放大座標軸，≈ 標示截斷處。

![各款顯示卡的使用者淨算力](./assets/benchmark-hashrate.png)

![各款顯示卡的板卡淨能效](./assets/benchmark-efficiency.png)

## 礦池連線設定

下表列出各地區節點範例。最右欄標示實體顯示卡曾取得礦池接受份額的連線方式。RTX 5090 與 RTX 4090 的效能實測使用 Peryn TLS 連線，其餘紀錄取自挖礦引擎相容性測試。

| 礦池 | 區域節點 | TCP 連接埠 | TLS 連接埠 | 實測接受份額 |
| --- | --- | --- | --- | --- |
| [Peryn](https://peryn.ai/mine) | `hk.pool.peryn.ai` | 3333 | 3443 | TCP, TLS |
| [Kryptex](https://pool.kryptex.com/en/prl) | `prl-hk.kryptex.network` | 7048 | 8048 | TLS |
| [LuckyPool](https://pearl.luckypool.io/how-to-mine) | `pearl-hk.luckypool.io` | 3360 | 3360 | TCP |
| [HeroMiners](https://pearl.herominers.com/how-to-mine-pearl-prl/) | `hk.pearl.herominers.com` | 1200 | 1200 | TLS |
| [Pearl Fortune](https://github.com/pearlfortune/pearl-miner/blob/main/README.md) | `global.pearlfortune.org` | 8888 | 尚未確認 | TCP |
| [2Miners](https://prl.2miners.com/help) | `asia-prl.2miners.com` | 1818 | 11818 | TCP |

## 多卡連續運行與 GPU OS

在六卡礦機連續運行實測中（每 5 秒取樣一次，累計 1,441 筆遙測紀錄），工作程序重啟 0 次，NVIDIA Xid 錯誤 0 次，礦工服務的交換空間取樣峰值維持 0 MiB。

礦機接入 [GPU OS](https://powcoins.ai/xenith) 管理代理程式後，即可透過桌面或行動瀏覽器遠端監控、批次切換礦池，並在 3D 介面逐卡檢視與調校。管理介面依礦池產出、幣價、耗電量與設定電價，持續估算扣除電費後的淨收益。詳見官方網站 [powcoins.ai/xenith](https://powcoins.ai/xenith)。

## 問題回報

回報問題時請附上作業系統與核心版本、顯示卡型號與 NVIDIA 驅動程式版本、連線礦池、`xenith --dry-run` 輸出（如適用），以及 `/var/log/xenith/miner.log`（HiveOS 為 `/var/log/miner/custom/xenith.log`）開頭約 40 行日誌。

## 授權條款與第三方聲明

Xenith 以專有商業軟體的二進位套件形式發行。軟體使用條款與隨附元件的授權聲明見 [LICENSE](./LICENSE) 與 [第三方聲明](./THIRD_PARTY_NOTICES.md)。
