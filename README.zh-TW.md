[English](./README.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v1.0.0

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b)

針對 Pearl（PRL）打造的高能效 NVIDIA CUDA 挖礦軟體，採用 `pearlhash` 演算法。

## v1.0.0 版本重點

- 專為 `pearlhash` 最佳化的 CUDA Tensor Core 運算引擎（Blackwell `sm_120a` Tensor 忙碌週期達約 99.5%），原生支援 Ada Lovelace 與 Ampere 架構顯示卡
- Peryn 礦池實測使用者淨算力（已扣除 0.5% 首發費率）：RTX 5090 **443.8 TH/s**（0.894 TH/W）、RTX 4090 **365.5 TH/s**（0.880 TH/W，平均功耗 415.5 W）、RTX 5080 **227.8 TH/s**（260 W / 810 MHz 下 0.884 TH/W）
- `--mclock`、`--cclock`、`--pl` 會在套用前將原狀態寫入磁碟，依硬體 `[min, max]` 範圍安全限制功耗上限，並在收到 `SIGINT`、`SIGTERM` 或異常重啟恢復時自動還原驅動預設時脈
- 多卡混插機臺於啟動時逐卡自動分配對應核心與批次大小，共用單一常駐程序與 `:4068` 監控連接埠，並在啟動日誌清楚標示略過的顯示卡
- 內建獨立 Linux x86-64 與 HiveOS 執行環境（`glibc >= 2.31`，ELF 符號版本 `<= 2.30`），主機無須安裝 Python、Docker、`zstd` 或 CUDA Toolkit
- 啟動時強制驗證 Ed25519 簽章清單與元件完整性，若遭竄改立即以結束碼 `78` 終止啟動
- 已於實體顯示卡驗證 Peryn、Kryptex、LuckyPool、HeroMiners、Pearl Fortune 與 2Miners 之 Stratum TCP/TLS 份額接受與主備礦池自動切換
- 首發優惠開發費率 **0.5%**（簽章機制硬性限制於 `0.25%–1.0%` 區間）

## 支援平臺與開發費率

支援 NVIDIA Ampere、Ada Lovelace 與 Blackwell 架構顯示卡，可在 x86-64 版 Ubuntu 20.04、22.04、24.04 LTS 上執行，另提供 HiveOS 自訂礦工套件。主機須安裝與顯示卡及隨附 CUDA 執行環境相容的 NVIDIA 驅動程式。支援的主機環境從 glibc 2.31 起，套件內 ELF 執行檔及函式庫所需的最高 glibc 符號版本為 2.30。

**0.5% 首發優惠費率。** 內建費率表在優惠結束後切換至 1.0% 標準開發費率。用戶端會驗證費率更新的數位簽章，並將有效費率限制在 0.25%–1.0%。各礦池另行收取礦池手續費。

## 工程特色

- **混插顯示卡自動設定。** 啟動時逐卡辨識型號，自動選擇對應的運算核心與工作量大小。
- **內建執行環境。** 安裝程式自帶解壓縮工具，發行套件備妥執行所需的函式庫，無須另裝 Python、Docker、zstd 或 CUDA Toolkit。
- **啟動時檢查完整性。** 啟動器驗證元件清單的 Ed25519 簽章，並核對清單所列檔案的雜湊值。檢查失敗即停止啟動，結束碼為 `78`。
- **顯示記憶體鎖頻與功耗上限。** 一道指令即可套用設定。按 Ctrl+C 或透過服務管理員正常停止後，程式會將所控制的時脈還原為驅動程式的預設值。

## Peryn 礦池效能實測

使用者淨算力以 Peryn 礦池實際記入使用者名下的工作量除以經過時間，已反映各款軟體的開發費。板卡淨能效以相同工作量除以顯示卡的實測耗電量。依 Pearl 的計量方式，1 TH/s 代表每秒 10¹² 次乘加運算。

RTX 5090（500 W）與 RTX 4090（450 W）沿用驅動程式的 P2 預設記憶體時脈。每張實體顯示卡依正反順序輪測八個時段，每款軟體在同一張卡上各跑兩個時段，共 1,380 秒。RTX 5080 的功耗上限為 260 W，記憶體鎖頻 810 MHz；四款軟體在 Peryn 香港節點以四張卡交叉輪測，共四輪、每輪 50 分鐘，每款軟體合計約 200 分鐘。

RTX 5080 四卡測試採用與 Xenith 1.0.0 相同的 `sm_120a` 掃描核心。最終簽章發行套件未在這組設定下另行複測。

| 顯示卡 | 挖礦軟體 | 開發費率 | 使用者淨算力（TH/s） | 板卡淨能效（TH/W） |
| --- | --- | --- | --- | --- |
| RTX 5090 | `Xenith 1.0.0` | 0.5% | 443.8 | 0.894 |
| RTX 5090 | `OneZ***Miner 1.8.7` | 1% | 382.2 | 0.764 |
| RTX 5090 | `Pe*kMiner 2.22.3` | 2% | 427.6 | 0.855 |
| RTX 5090 | `B*Miner 100.90` | 2% | 329.9 | 0.660 |
| RTX 4090 | `Xenith 1.0.0` | 0.5% | 365.5 | 0.880 |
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

## 下載與 SHA-256 校驗

兩個官方下載管道提供相同的檔案，兩種壓縮套件均另附校驗檔。

[發行頁面與設定工具](https://powcoins.ai/xenith) · [GitHub v1.0.0 發行版](https://github.com/AICoder-xx/xenith/releases/tag/v1.0.0) · [校驗清單](./SHA256SUMS.txt)

| 檔案 | POWCOINS 鏡像站 | GitHub 發行版 |
| --- | --- | --- |
| `xenith-1.0.0-linux-x86_64.tar.zst` | [下載](https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-linux-x86_64.tar.zst) · [校驗檔](https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-linux-x86_64.tar.zst.sha256) | [下載](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-linux-x86_64.tar.zst) · [校驗檔](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-linux-x86_64.tar.zst.sha256) |
| `xenith-1.0.0-hiveos.tar.gz` | [下載](https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-hiveos.tar.gz) · [校驗檔](https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-hiveos.tar.gz.sha256) | [下載](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-hiveos.tar.gz) · [校驗檔](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-hiveos.tar.gz.sha256) |
| `install.sh` | [下載](https://powcoins.ai/xenith/install.sh) | [下載](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/install.sh) |

| 檔案 | SHA-256 |
| --- | --- |
| `xenith-1.0.0-linux-x86_64.tar.zst` | `056fe2be81b6656fd46ae857c826d7897a3f00a1deca0077573869f442e1e5b0` |
| `xenith-1.0.0-hiveos.tar.gz` | `0aa50fe913f03ab9f097b9a1091c3d17a061e3e336e62ce5fc342818b40515bc` |
| `install.sh` | `cddcb097d4e068b952cf2c383922c7c80ea5b6a70be788db7671eecee8d2626f` |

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

### HiveOS 自訂礦工

在飛行表中選取 `PRL` 與對應錢包，將礦工設為 **Custom** 並開啟 **Setup Miner Config**（或直接複製下方 Flight Sheet JSON，於 HiveOS **Flight Sheets → Import from Clipboard** 一鍵匯入）。填妥並儲存後，將飛行表套用至目標礦機。

| 欄位 | 設定值 |
| --- | --- |
| 礦工名稱（Miner name） | `xenith` |
| 安裝網址（Installation URL） | `https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-hiveos.tar.gz` |
| 雜湊演算法（Hash algorithm） | `pearlhash` |
| 錢包與礦機名稱範本 | `%WAL%.%WORKER_NAME%` |
| 礦池網址（Pool URL） | `tls://hk.pool.peryn.ai:3443` |
| 密碼（Pass） | `x` |
| 額外參數（Extra config arguments） | 建議填入 `--mclock 810`（RTX 30/40/50 通用降溫省電；RTX 5080 甜點檔可填 `--mclock 810 --pl 260`，留白則沿用驅動預設值）。 |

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
        "install_url": "https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-hiveos.tar.gz",
        "user_config": "--mclock 810"
      },
      "pool_geo": []
    }
  ]
}
```

### 前景執行命令列程式

首次安裝時，先下載並校驗安裝程式與 Linux 套件。安裝本機套件時略過錢包設定，再於前景啟動執行檔，即可在終端機查看連線與礦池接受份額的訊息。

```sh
sudo bash ./install.sh --archive ./xenith-1.0.0-linux-x86_64.tar.zst
/opt/xenith/bin/xenith --algo pearlhash \
  --url 'tls://hk.pool.peryn.ai:3443' --url 'singapore.pool.peryn.ai:3333' \
  --user '<YOUR_PRL_WALLET>' --worker 'rig01' --pass 'x'
```

| 選項 | 用途 |
| --- | --- |
| `--algo pearlhash` | 選用 PearlHash 演算法。 |
| `--url` | 指定主要礦池，依優先順序重複填寫可設定備援礦池。加上 `tls://` 即使用加密連線。 |
| `--user` | 公開的 Pearl 收款地址。 |
| `--worker` | 在礦池上辨識本機的名稱。 |
| `--pass` | 礦池密碼，通常為 `x`。 |
| `--mclock` | 將顯示記憶體鎖定於指定時脈，單位為 MHz，須由硬體支援。 |
| `--pl` | 板卡功耗上限，單位為 W。調整時脈及功耗須具備 NVIDIA 裝置管理權限。 |

## 礦池連線設定

下表列出各地區節點範例。最右欄標示實體顯示卡曾取得礦池接受份額的連線方式。RTX 5090 與 RTX 4090 的 v1.0.0 效能實測使用 Peryn TLS 連線，其餘紀錄取自挖礦引擎相容性測試。

| 礦池 | 區域節點 | TCP 連接埠 | TLS 連接埠 | 實測接受份額 |
| --- | --- | --- | --- | --- |
| [Peryn](https://peryn.ai/mine) | `hk.pool.peryn.ai` | 3333 | 3443 | TCP, TLS |
| [Kryptex](https://pool.kryptex.com/en/prl) | `prl-hk.kryptex.network` | 7048 | 8048 | TLS |
| [LuckyPool](https://pearl.luckypool.io/how-to-mine) | `pearl-hk.luckypool.io` | 3360 | 3360 | TCP |
| [HeroMiners](https://pearl.herominers.com/how-to-mine-pearl-prl/) | `hk.pearl.gfwroute.com` | 1200 | 1200 | TLS |
| [Pearl Fortune](https://github.com/pearlfortune/pearl-miner/blob/main/README.md) | `global.pearlfortune.org` | 8888 | 尚未確認 | TCP |
| [2Miners](https://prl.2miners.com/help) | `asia-prl.2miners.com` | 1818 | 11818 | TCP |

## 六卡壓力測試與 GPU OS

挖礦引擎曾在同一部六卡礦機上連續執行兩小時。工作程序重新啟動 0 次，NVIDIA Xid 錯誤 0 次。每五秒量測一次，累計 1,441 筆，礦工服務的交換空間取樣峰值為 0 MiB。

礦機接入 GPU OS 管理代理程式後，即可透過桌面或行動瀏覽器遠端監控、批次切換礦池，並在 3D 介面逐卡檢視與調校。管理介面依礦池產出、幣價、耗電量與設定電價，持續估算扣除電費後的淨收益。

## 問題回報

回報問題時請附上作業系統與核心版本、顯示卡型號與 NVIDIA 驅動程式版本、連線礦池、`xenith --dry-run` 輸出（如適用），以及 `/var/log/xenith/miner.log`（HiveOS 為 `/var/log/miner/custom/xenith.log`）開頭約 40 行日誌。

## 授權條款與第三方聲明

Xenith 以專有商業軟體的二進位套件形式發行。軟體使用條款與隨附元件的授權聲明見 [LICENSE](./LICENSE) 與 [第三方聲明](./THIRD_PARTY_NOTICES.md)。
