[English](./README.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v1.1.3

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

針對 **Pearl（`PRL` / `pearlhash`）** 打造的高能效 NVIDIA CUDA 挖礦軟體，支援 **Linux `x86_64`**、**HiveOS** 與 **Docker**，涵蓋 **GeForce RTX 50 / 40 / 30** 及 **B200 / H200 / H100 / A100** 顯示卡。

> **網頁設定工具：** 前往 **[powcoins.ai/xenith](https://powcoins.ai/xenith)** 勾選礦池與調校模式，一鍵產生 Linux、HiveOS 或 Docker 啟動指令。

## 1. 下載（依作業系統選擇）

| 平台環境 | 下載檔案 / 映像檔 | 大小 | SHA-256 |
| :--- | :--- | :--- | :--- |
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-1.1.3-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/xenith-1.1.3-linux-x86_64.tar.zst) · [鏡像站](https://dl.powcoins.ai/xenith/v1.1.3/xenith-1.1.3-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/xenith-1.1.3-linux-x86_64.tar.zst.sha256)<br>一鍵安裝腳本：[`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/install.sh) · [鏡像站](https://powcoins.ai/xenith/install.sh) | 176.0 MiB<br>1000.9 KiB | `8c2c72047016906a8605ce3c801c7b97882a06f10d3d31e036b6e399e8b0427b`<br>`aa8b1a2e462d2adc5640df434945e50662eb875e725ed1bfaefa1ea29ecb6888` |
| **HiveOS**<br>自訂礦工套件 | [`xenith-1.1.3.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/xenith-1.1.3.tar.gz) · [鏡像站](https://dl.powcoins.ai/xenith/v1.1.3/xenith-1.1.3.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/xenith-1.1.3.tar.gz.sha256)<br>*(依 HiveOS `custom-get` 規範命名為 `xenith-1.1.3.tar.gz`)* | 198.0 MiB | `43efad0cadcd78197868e76aeb6d8cbfe753bfa687a301b14262e249d16f8bf7` |
| **Docker 與雲算力**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:1.1.3` · [雲平台範本](./docker/templates/) | — | [RELEASE-v1.1.3.md](./RELEASE-v1.1.3.md) |
| **Windows 10 / 11** | 暫無原生 `.exe` —— 請安裝標準 Windows NVIDIA 驅動後，於 **WSL2 (Ubuntu)** 或 Docker Desktop 中執行 Linux 版本。 | — | — |

下載後可搭配 [SHA256SUMS.txt](./SHA256SUMS.txt) 校驗完整性：`sha256sum -c SHA256SUMS.txt`

## 2. 快速入門

### Linux 系統服務（systemd）

將 `<YOUR_PRL_WALLET>` 換成 Pearl 收款地址，`rig01` 換成礦機名稱：

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s -- \
  --algo pearlhash --url 'tls://hk.pool.peryn.ai:3443' \
  --url 'singapore.pool.peryn.ai:3333' --user '<YOUR_PRL_WALLET>' --worker 'rig01' \
  --auto-tune

systemctl status xenith --no-pager
journalctl -u xenith -f
```

**升級現有 Linux 服務**（自動保留 `/etc/xenith/config.json`）：

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

### HiveOS 自訂礦工

開啟 **Flight Sheets → Custom → Setup Miner Config**，或複製 [hiveos/pearl.json](./hiveos/pearl.json) 由剪貼簿一鍵匯入：

| 欄位 | 設定值 |
| :--- | :--- |
| **礦工名稱（Miner name）** | `xenith` |
| **安裝網址（Installation URL）** | `https://dl.powcoins.ai/xenith/v1.1.3/xenith-1.1.3.tar.gz`（或 GitHub 發行版網址） |
| **雜湊演算法（Hash algorithm）** | `pearlhash` |
| **錢包與礦機範本** | `%WAL%.%WORKER_NAME%` |
| **礦池網址（Pool URL）** | `hk.pool.peryn.ai:3333`、`singapore.pool.peryn.ai:3333`（或加密連線 `tls://hk.pool.peryn.ai:3443`） |
| **密碼（Pass）** | `x` |
| **額外參數（Extra config）** | `--auto-tune`（或手動 `--mclock 810 --pl 260 --coff 300`） |

<details>
<summary><b>點擊展開可一鍵匯入的 HiveOS Flight Sheet JSON</b></summary>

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
        "install_url": "https://dl.powcoins.ai/xenith/v1.1.3/xenith-1.1.3.tar.gz",
        "user_config": "--auto-tune"
      },
      "pool_geo": []
    }
  ]
}
```

</details>

### Docker 與雲算力租賃（Vast.ai / RunPod / Clore）

```sh
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='singapore.pool.peryn.ai:3333' \
  -e AUTO_TUNE='1' \
  ghcr.io/aicoder-xx/xenith:1.1.3
```

雲平台一鍵匯入範本：[Vast.ai](./docker/templates/vastai-template.json) · [RunPod](./docker/templates/runpod-template.json) · [Clore.ai](./docker/templates/clore-template.json)

### 命令列直接執行與常用參數

```sh
sudo bash ./install.sh --archive ./xenith-1.1.3-linux-x86_64.tar.zst
sudo /opt/xenith/bin/xenith --algo pearlhash \
  --url 'tls://hk.pool.peryn.ai:3443' --url 'singapore.pool.peryn.ai:3333' \
  --user '<YOUR_PRL_WALLET>' --worker 'rig01' --pass 'x' --auto-tune
```

| 參數 | 說明 |
| :--- | :--- |
| `--url` | 礦池位址（重複填寫可設定備援礦池；`tls://` 啟用加密連線）。 |
| `--user` / `--worker` / `--pass` | Pearl 收款地址、礦機名稱與礦池密碼（預設 `x`）。 |
| `-x` / `--proxy` / `--socks5` | 透過 SOCKS5 代理轉發所有對外 Stratum 與健康檢查連線（`socks5://host:1080`，支援 RFC 1929 帳密驗證與遠端 DNS 解析，失敗不直連回退）。 |
| `--auto-tune` / `--re-tune` | 啟用逐卡體質自動尋優並快取至 `/etc/xenith/autotune.json`；`--re-tune` 強制重新標定。 |
| `--tune-mode` | `efficiency`（預設省電）、`cap`（搭配 `--rig-power-cap <W>` 整機限功）或 `profit`（搭配 `--elec-price` 與 `--revenue-per-th-day`）。 |
| `--temp-target` / `--mem-temp-target` | 核心溫度上限（`°C`，預設 `83`）與 GDDR6X/GDDR7 記憶體結溫上限（`°C`，預設 `95`）。 |
| `--mclock` / `--cclock` | 鎖定顯示記憶體或核心時脈（MHz；RTX 50 建議 `--mclock 810`，RTX 30/40/CMP 可選 `405`）。 |
| `--coff` / `--moff` / `--pl` | 核心／記憶體時脈偏移（MHz，`*` 跳過單卡）與功耗上限（W），須以 `sudo` 執行。 |
| `--oc-delay` / `--reset-oc` | 啟動後延遲套用秒數，或將時脈與功耗還原為預設值後結束程式。 |

## 3. 效能實測

### Peryn 礦池橫向對比

以 Peryn 礦池扣除各軟體開發費後實際記入使用者名下的淨算力與板卡淨能效計算：

| 顯示卡 | 挖礦軟體 | 開發費率 | 使用者淨算力（TH/s） | 板卡淨能效（TH/W） |
| :--- | :--- | :--- | :--- | :--- |
| RTX 5090 | `Xenith` | 0.5% | **443.8** | **0.894** |
| RTX 5090 | `OneZ***Miner 1.8.7` | 1% | 382.2 | 0.764 |
| RTX 5090 | `Pe*kMiner 2.22.3` | 2% | 427.6 | 0.855 |
| RTX 5090 | `B*Miner 100.90` | 2% | 329.9 | 0.660 |
| RTX 4090 | `Xenith` | 0.5% | **365.5** | **0.880** |
| RTX 4090 | `OneZ***Miner 1.8.7` | 1% | 365.5 | 0.813 |
| RTX 4090 | `Pe*kMiner 2.22.3` | 2% | 352.5 | 0.785 |
| RTX 4090 | `B*Miner 100.90` | 2% | 339.4 | 0.755 |
| RTX 5080 | `Xenith` | 0.5% | **227.8** | **0.884** |
| RTX 5080 | `OneZ***Miner 1.8.7` | 1% | 205.7 | 0.800 |
| RTX 5080 | `Pe*kMiner 2.22.1` | 2% | 201.9 | 0.785 |
| RTX 5080 | `B*Miner 100.90` | 2% | 198.9 | 0.771 |

![各款顯示卡的使用者淨算力](./assets/benchmark-hashrate.png)

![各款顯示卡的板卡淨能效](./assets/benchmark-efficiency.png)

<details>
<summary><b>點擊展開全架構 38 款顯示卡實測參考表（B200、H200、H100、RTX 50 / 40 / 30）</b></summary>

| 顯示卡型號 | 預設基線 | `--auto-tune` / Tensor 引擎 | 最佳能效 | 峰值算力（`v1.1.1`） |
| :--- | :--- | :--- | :---: | :---: |
| **NVIDIA B200 (180GB)** | `863.4–872.4 TH/s @ 984 W` | 第 5 代 `tcgen05`（`+138%`） | `0.887 TH/W` | **`872.4 TH/s`** |
| **NVIDIA H100 SXM** | `539.7–544.3 TH/s @ 699 W` | 原生 `wgmma` + TMA（`+59%`） | `0.778 TH/W` | **`544.3 TH/s`** |
| **NVIDIA H200 SXM** | `508.0–535.2 TH/s @ 696 W` | 原生 `wgmma` + TMA（`+61%`） | `0.769 TH/W` | **`535.2 TH/s`** |
| **RTX PRO 6000 Blackwell** | `510.6 TH/s @ 600 W` | — | `0.900 TH/W` | **`510.6 TH/s`** |
| **GeForce RTX 5090** | `465.8 TH/s @ 569 W` | `376.1 TH/s @ 351 W`（最高省電 `-52.7%`） | **`1.142 TH/W`** | **`469.6 TH/s`** |
| **NVIDIA H200 NVL / H100 NVL** | `303.9–426.3 TH/s @ 399–597 W` | 原生 `wgmma` + TMA | `0.713–0.806 TH/W` | **`322.0–426.3 TH/s`** |
| **L40S / RTX 6000 Ada** | `301.4–310.2 TH/s @ 300–350 W` | `268.4 TH/s @ 260 W` | `1.033 TH/W` | **`302.9–312.2 TH/s`** |
| **GeForce RTX 4090** | `288.8–316.5 TH/s @ 349–446 W` | `272.8 TH/s @ 240 W`（最高省電 `-50.2%`） | **`1.229 TH/W`** | **`323.7 TH/s`** |
| **GeForce RTX 5080** | `224–232 TH/s @ 320–355 W` | `198–212 TH/s @ 162–186 W`（省電 `-51.2%`） | **`1.186 TH/W`** | **`267.1 TH/s`** |
| **GeForce RTX 5070 Ti** | `200.4 TH/s @ 263 W` | `153.9 TH/s @ 118 W`（省電 `-55.1%`） | **`1.322 TH/W`** | **`219.3 TH/s`** |
| **NVIDIA A100 SXM4 / PCIe** | `185.5–193.0 TH/s @ 234–252 W` | SMEM `b8a3` Tensor 引擎 | `0.793 TH/W` | **`193.0 TH/s`** |
| **RTX 4080 SUPER / 4070 Ti S** | `167.1–197.9 TH/s @ 257–296 W` | `136.0 TH/s @ 137 W` | `0.992 TH/W` | **`174.1–197.9 TH/s`** |
| **RTX 5070 / 5060 Ti / 5060** | `82.4–142.0 TH/s @ 136–228 W` | `81.7–118.7 TH/s @ 66–105 W` | **`1.360 TH/W`** | **`110.0–148.4 TH/s`** |
| **RTX 3090 / 3080 Ti / 3080** | `112.1–132.8 TH/s @ 245–349 W` | `93.4–111.5 TH/s @ 143–156 W` | `0.714 TH/W` | **`121.5–135.2 TH/s`** |
| **RTX 3070 Ti / 3070 / 3060 Ti** | `49.1–85.7 TH/s @ 162–263 W` | `37.2–53.8 TH/s @ 53–67 W` | `0.827 TH/W` | **`53.9–86.3 TH/s`** |

</details>

## 4. 礦池連線節點

| 礦池 | 區域節點 | TCP 連接埠 | TLS 連接埠 | 實測接受份額 |
| :--- | :--- | :---: | :---: | :---: |
| [Peryn](https://peryn.ai/mine) | `hk.pool.peryn.ai` | 3333 | 3443 | TCP, TLS |
| [Kryptex](https://pool.kryptex.com/en/prl) | `prl-hk.kryptex.network` | 7048 | 8048 | TLS |
| [LuckyPool](https://pearl.luckypool.io/how-to-mine) | `pearl-hk.luckypool.io` | 3360 | 3360 | TCP |
| [HeroMiners](https://pearl.herominers.com/how-to-mine-pearl-prl/) | `hk.pearl.herominers.com` | 1200 | 1200 | TLS |
| [Pearl Fortune](https://github.com/pearlfortune/pearl-miner/blob/main/README.md) | `global.pearlfortune.org` | 8888 | 尚未確認 | TCP |
| [2Miners](https://prl.2miners.com/help) | `asia-prl.2miners.com` | 1818 | 11818 | TCP |
| [Pearlhash](https://pearlhash.io/coins/pearl) | `pearl-hk-1.pearlhash.io` | 9000 | 9443 | TCP, TLS |

## 5. v1.1.3 更新重點

- **30 秒滑動視窗算力平滑統計與背景非同步 TLS 預熱**：統一跨高頻任務輪轉的單卡完成工作量取樣，並將上游 Stratum TLS 連線交握移至獨立背景執行緒預熱，消除 `:4068`、HiveOS、TUI 與叢集面板中的瞬時算力抖動。
- **RTX 40／`4070m`（`sm_89`）算力與行動端 `P5` 降頻防護**：將 `sm_89` 預設核心恢復為帶廣播重排的 `compact-b8a3`，並為 `24–46 SM` 顯卡（`RTX 4070m` / `RTX 4060`）按 SM 比例縮放單輪掃描規模（`<= 400 ms/scan`），在 `5s` 換塊輪轉下比 `v1.1.1` 的 `38,016` 列 `compact-k6x32` 取得 `+6.8%` `TH/s/GHz` 提升且功耗更低；同時更新 HiveOS `pearl.json` 與 `--auto-tune` 避免 `--mclock 810` 導致行動端／工作站 Ada 顯卡掉入 `-10%`–`-15%` 的 `P5` 低頻狀態。
- **SOCKS5 代理隧道（`-x` / `--proxy` / `--socks5`）**：全面支援 RFC 1928/1929 帳密驗證與遠端 DNS 解析（`ATYP=0x03`，嚴格失敗關閉不直連），自動遮罩日誌／TUI（`Proxy: socks5h://***@...`）與子程序命令列敏感憑證，同步支援 Docker（`-e PROXY=...`）與 HiveOS。
- **V3 壓縮守衛修復與 `PearlHash.io` 預設優化**：將 `SAFE_EXPANSION_GUARD` 限定於 `cert_version=4`，解決 V3 `zstd` 證明回退 3.38 MB 未壓縮封包的問題，並更新 `pearlhash-tls`／`pearlhash-*-proxy(-tls)` 別名適配 `pearlhash.io`。
- **延續 `v1.1.1` 核心特性**：官方 Docker 與雲算力範本、`xenith-<ver>.tar.gz` 命名規範、常駐 NVML 與 `--mem-temp-target`、TUI `POOL HR (1h / 6h / 24h)` 及 `certificate-v4` 預備支援。

## 6. 支援平臺、費率、GPU OS 與授權

- **支援環境**：x86-64 Ubuntu 20.04 / 22.04 / 24.04+ LTS（`glibc >= 2.31`）、HiveOS、NVIDIA Docker 容器，以及 Windows 10/11（透過 WSL2）。Linux 發行包自帶完整執行環境，無須另裝 Python、Docker、`zstd` 或 CUDA Toolkit。
- **開發費率**：目前首發優惠開發費率為 **0.5%**（標準費率上限不超過 1.0%）。各礦池另行收取礦池手續費。
- **叢集管理（[GPU OS](https://powcoins.ai/xenith)）**：接入代理程式後可透過瀏覽器遠端監控、批次切池、3D 逐卡調校並即時估算淨收益，詳見 [powcoins.ai/xenith](https://powcoins.ai/xenith)。
- **問題回報與授權**：回報問題請附上作業系統／核心、顯示卡與驅動版本、礦池位址及 `/var/log/xenith/miner.log`（HiveOS 為 `/var/log/miner/custom/xenith.log`）開頭約 40 行日誌。軟體使用條款見 [LICENSE](./LICENSE) 與 [第三方聲明](./THIRD_PARTY_NOTICES.md)。
