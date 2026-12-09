[English](./README.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v1.1.3

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

**Pearl（`PRL` / `pearlhash`）** 向けの高効率 NVIDIA CUDA マイナーです。**Linux `x86_64`**・**HiveOS**・**Docker** に対応し、**GeForce RTX 50 / 40 / 30** から **B200 / H200 / H100 / A100** までサポートします。

> **Web 設定ツール：** **[powcoins.ai/xenith](https://powcoins.ai/xenith)** でプールやチューニング設定を選択し、Linux・HiveOS・Docker 用コマンドをワンクリックで生成できます。

## 1. ダウンロード（環境別）

| 環境・OS | ファイル / イメージ | サイズ | SHA-256 |
| :--- | :--- | :--- | :--- |
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-1.1.3-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/xenith-1.1.3-linux-x86_64.tar.zst) · [ミラー](https://dl.powcoins.ai/xenith/v1.1.3/xenith-1.1.3-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/xenith-1.1.3-linux-x86_64.tar.zst.sha256)<br>自動インストーラー：[`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/install.sh) · [ミラー](https://powcoins.ai/xenith/install.sh) | 176.0 MiB<br>1000.9 KiB | `8c2c72047016906a8605ce3c801c7b97882a06f10d3d31e036b6e399e8b0427b`<br>`aa8b1a2e462d2adc5640df434945e50662eb875e725ed1bfaefa1ea29ecb6888` |
| **HiveOS**<br>Custom Miner | [`xenith-1.1.3.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/xenith-1.1.3.tar.gz) · [ミラー](https://dl.powcoins.ai/xenith/v1.1.3/xenith-1.1.3.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.3/xenith-1.1.3.tar.gz.sha256)<br>*(HiveOS `custom-get` の仕様に合わせた `xenith-1.1.3.tar.gz` 形式)* | 198.0 MiB | `43efad0cadcd78197868e76aeb6d8cbfe753bfa687a301b14262e249d16f8bf7` |
| **Docker・クラウド GPU**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:1.1.3` · [クラウドテンプレート](./docker/templates/) | — | [RELEASE-v1.1.3.md](./RELEASE-v1.1.3.md) |
| **Windows 10 / 11** | ネイティブ `.exe` は未提供です。通常の Windows 用 NVIDIA ドライバーを導入の上、**WSL2 (Ubuntu)** または Docker Desktop 内で Linux 版を実行してください。 | — | — |

チェックサム検証（[SHA256SUMS.txt](./SHA256SUMS.txt)）：`sha256sum -c SHA256SUMS.txt`

## 2. クイックスタート

### Linux システムサービス（systemd）

`<YOUR_PRL_WALLET>` を Pearl 受取アドレスに、`rig01` をワーカー名に置き換えて実行します：

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s -- \
  --algo pearlhash --url 'tls://hk.pool.peryn.ai:3443' \
  --url 'singapore.pool.peryn.ai:3333' --user '<YOUR_PRL_WALLET>' --worker 'rig01' \
  --auto-tune

systemctl status xenith --no-pager
journalctl -u xenith -f
```

**既存サービスの更新**（`/etc/xenith/config.json` を保持）：

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

### HiveOS Custom Miner

**Flight Sheets → Custom → Setup Miner Config** を開くか、[hiveos/pearl.json](./hiveos/pearl.json) をクリップボードからインポートします：

| 項目 | 設定値 |
| :--- | :--- |
| **Miner name** | `xenith` |
| **Installation URL** | `https://dl.powcoins.ai/xenith/v1.1.3/xenith-1.1.3.tar.gz`（または GitHub リリース URL） |
| **Hash algorithm** | `pearlhash` |
| **Wallet & worker template** | `%WAL%.%WORKER_NAME%` |
| **Pool URL** | `hk.pool.peryn.ai:3333`、`singapore.pool.peryn.ai:3333`（TLS は `tls://hk.pool.peryn.ai:3443`） |
| **Pass** | `x` |
| **Extra config arguments** | `--auto-tune`（手動設定例：`--mclock 810 --pl 260 --coff 300`） |

<details>
<summary><b>クリックしてインポート用 HiveOS Flight Sheet JSON を表示</b></summary>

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

### Docker・クラウド GPU（Vast.ai / RunPod / Clore）

```sh
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='singapore.pool.peryn.ai:3333' \
  -e AUTO_TUNE='1' \
  ghcr.io/aicoder-xx/xenith:1.1.3
```

ワンクリックテンプレート：[Vast.ai](./docker/templates/vastai-template.json) · [RunPod](./docker/templates/runpod-template.json) · [Clore.ai](./docker/templates/clore-template.json)

### コマンドライン実行・主なオプション

```sh
sudo bash ./install.sh --archive ./xenith-1.1.3-linux-x86_64.tar.zst
sudo /opt/xenith/bin/xenith --algo pearlhash \
  --url 'tls://hk.pool.peryn.ai:3443' --url 'singapore.pool.peryn.ai:3333' \
  --user '<YOUR_PRL_WALLET>' --worker 'rig01' --pass 'x' --auto-tune
```

| オプション | 説明 |
| :--- | :--- |
| `--url` | 接続先プール（複数指定でフェイルオーバー、`tls://` で暗号化接続）。 |
| `--user` / `--worker` / `--pass` | Pearl 受取アドレス、ワーカー名、プールパスワード（通常 `x`）。 |
| `-x` / `--proxy` / `--socks5` | SOCKS5 プロキシ経由で接続（`socks5://host:1080`、RFC 1929 認証・リモート DNS 対応、失敗時は直接接続へフォールバックせず停止）。 |
| `--auto-tune` / `--re-tune` | GPU 個体別自動チューニング（`/etc/xenith/autotune.json` に保存）。`--re-tune` で再測定。 |
| `--tune-mode` | `efficiency`（既定）、`cap`（`--rig-power-cap <W>` と併用）、または `profit`（`--elec-price`・`--revenue-per-th-day` と併用）。 |
| `--temp-target` / `--mem-temp-target` | コア温度上限（`°C`、既定 `83`）と GDDR6X/GDDR7 メモリ上限温度（`°C`、既定 `95`）。 |
| `--mclock` / `--cclock` | メモリ・コアクロック固定（MHz。RTX 50 は `--mclock 810` 推奨）。 |
| `--coff` / `--moff` / `--pl` | コア／メモリオフセット（MHz、`*` でスキップ）と電力上限（W）。要 `sudo`。 |
| `--oc-delay` / `--reset-oc` | 起動後の適用待機秒数、またはクロック・電力制限を既定値に戻して終了。 |

## 3. ベンチマーク

### Peryn プール実測比較

各マイナーの開発手数料反映後、Peryn プールで実際に計上された仕事量に基づく実効ハッシュレートと電力効率です：

| GPU | マイナー | 開発手数料 | 実効ハッシュレート（TH/s） | ボード電力効率（TH/W） |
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

![GPU 別の実効ハッシュレート](./assets/benchmark-hashrate.png)

![GPU 別のボード電力効率](./assets/benchmark-efficiency.png)

<details>
<summary><b>クリックして全 38 モデル実機ベンチマーク一覧を表示（B200 / H200 / H100 / RTX 50・40・30）</b></summary>

| GPU モデル | 定格ベースライン | `--auto-tune` / Tensor エンジン | 最高効率 | ピーク出力（`v1.1.1`） |
| :--- | :--- | :--- | :---: | :---: |
| **NVIDIA B200 (180GB)** | `863.4–872.4 TH/s @ 984 W` | 第 5 世代 `tcgen05`（`+138%`） | `0.887 TH/W` | **`872.4 TH/s`** |
| **NVIDIA H100 SXM** | `539.7–544.3 TH/s @ 699 W` | `wgmma` + TMA（`+59%`） | `0.778 TH/W` | **`544.3 TH/s`** |
| **NVIDIA H200 SXM** | `508.0–535.2 TH/s @ 696 W` | `wgmma` + TMA（`+61%`） | `0.769 TH/W` | **`535.2 TH/s`** |
| **RTX PRO 6000 Blackwell** | `510.6 TH/s @ 600 W` | — | `0.900 TH/W` | **`510.6 TH/s`** |
| **GeForce RTX 5090** | `465.8 TH/s @ 569 W` | `376.1 TH/s @ 351 W`（最大 `-52.7%` 削減） | **`1.142 TH/W`** | **`469.6 TH/s`** |
| **NVIDIA H200 NVL / H100 NVL** | `303.9–426.3 TH/s @ 399–597 W` | `wgmma` + TMA | `0.713–0.806 TH/W` | **`322.0–426.3 TH/s`** |
| **L40S / RTX 6000 Ada** | `301.4–310.2 TH/s @ 300–350 W` | `268.4 TH/s @ 260 W` | `1.033 TH/W` | **`302.9–312.2 TH/s`** |
| **GeForce RTX 4090** | `288.8–316.5 TH/s @ 349–446 W` | `272.8 TH/s @ 240 W`（最大 `-50.2%` 削減） | **`1.229 TH/W`** | **`323.7 TH/s`** |
| **GeForce RTX 5080** | `224–232 TH/s @ 320–355 W` | `198–212 TH/s @ 162–186 W`（`-51.2%` 削減） | **`1.186 TH/W`** | **`267.1 TH/s`** |
| **GeForce RTX 5070 Ti** | `200.4 TH/s @ 263 W` | `153.9 TH/s @ 118 W`（`-55.1%` 削減） | **`1.322 TH/W`** | **`219.3 TH/s`** |
| **NVIDIA A100 SXM4 / PCIe** | `185.5–193.0 TH/s @ 234–252 W` | SMEM `b8a3` Tensor | `0.793 TH/W` | **`193.0 TH/s`** |
| **RTX 4080 SUPER / 4070 Ti S** | `167.1–197.9 TH/s @ 257–296 W` | `136.0 TH/s @ 137 W` | `0.992 TH/W` | **`174.1–197.9 TH/s`** |
| **RTX 5070 / 5060 Ti / 5060** | `82.4–142.0 TH/s @ 136–228 W` | `81.7–118.7 TH/s @ 66–105 W` | **`1.360 TH/W`** | **`110.0–148.4 TH/s`** |
| **RTX 3090 / 3080 Ti / 3080** | `112.1–132.8 TH/s @ 245–349 W` | `93.4–111.5 TH/s @ 143–156 W` | `0.714 TH/W` | **`121.5–135.2 TH/s`** |
| **RTX 3070 Ti / 3070 / 3060 Ti** | `49.1–85.7 TH/s @ 162–263 W` | `37.2–53.8 TH/s @ 53–67 W` | `0.827 TH/W` | **`53.9–86.3 TH/s`** |

</details>

## 4. プール接続先一覧

| プール | 接続ホスト | TCP ポート | TLS ポート | 受理確認 |
| :--- | :--- | :---: | :---: | :---: |
| [Peryn](https://peryn.ai/mine) | `hk.pool.peryn.ai` | 3333 | 3443 | TCP, TLS |
| [Kryptex](https://pool.kryptex.com/en/prl) | `prl-hk.kryptex.network` | 7048 | 8048 | TLS |
| [LuckyPool](https://pearl.luckypool.io/how-to-mine) | `pearl-hk.luckypool.io` | 3360 | 3360 | TCP |
| [HeroMiners](https://pearl.herominers.com/how-to-mine-pearl-prl/) | `hk.pearl.herominers.com` | 1200 | 1200 | TLS |
| [Pearl Fortune](https://github.com/pearlfortune/pearl-miner/blob/main/README.md) | `global.pearlfortune.org` | 8888 | 未確認 | TCP |
| [2Miners](https://prl.2miners.com/help) | `asia-prl.2miners.com` | 1818 | 11818 | TCP |
| [Pearlhash](https://pearlhash.io/coins/pearl) | `pearl-hk-1.pearlhash.io` | 9000 | 9443 | TCP, TLS |

## 5. v1.1.3 の主な変更点

- **30 秒移動平均ハッシュレート平滑化＆バックグラウンド非同期 TLS ウォームアップ**：高頻度のジョブ切替をまたぐ GPU 完了ワーク集計を一貫化し、上流 Stratum TLS ハンドシェイクを非ブロッキングのバックグラウンドスレッドで事前確立することで、`:4068`・HiveOS・TUI・フリート監視における一時的な表示ゆらぎを解消しました。
- **RTX 40 / `4070m`（`sm_89`）ハッシュレート＆モバイル Ada `P5` 保護**：`sm_89` の既定エンジンをブロードキャスト再配置付きの `compact-b8a3` に戻し、`24–46 SM` GPU（`RTX 4070m` / `RTX 4060`）向けに SM 数比例のウェーブサイズ（`<= 400 ms/scan`）を導入して、`5s` ブロック切替環境で `v1.1.1` の `38,016` 行 `compact-k6x32` 比 `+6.8%` `TH/s/GHz` 向上・低消費電力化を達成。あわせて HiveOS `pearl.json` と `--auto-tune` を更新し、`--mclock 810` による `-10%`〜`-15%` の `P5` コアクロック低下を防止しました。
- **SOCKS5 プロキシ対応（`-x` / `--proxy` / `--socks5`）**：RFC 1928/1929 認証とリモート DNS（`ATYP=0x03`・直接接続フォールバックなし）に対応し、子プロセス引数・ログ・TUI 表示（`Proxy: socks5h://***@...`）から認証情報を保護。Docker（`-e PROXY=...`）および HiveOS でも利用可能です。
- **V3 圧縮ガード修正＆`PearlHash.io` プリセット整備**：`SAFE_EXPANSION_GUARD` を `cert_version=4` のみに限定し、V3 `zstd` 証明が 3.38 MB 非圧縮フレームへフォールバックする不具合を解消。`pearlhash-tls` や `pearlhash-*-proxy(-tls)` エイリアスを更新しました。
- **`v1.1.1` からの主な機能を継承**：公式 Docker／クラウドテンプレート、`xenith-<ver>.tar.gz` 命名、常駐 NVML・`--mem-temp-target`、TUI `POOL HR (1h / 6h / 24h)`、`certificate-v4` 予備対応。

## 6. 対応環境・手数料・GPU OS・ライセンス

- **対応環境**：x86-64 版 Ubuntu 20.04 / 22.04 / 24.04+ LTS（`glibc >= 2.31`）、HiveOS、NVIDIA Docker、および Windows 10/11（WSL2 経由）。Linux パッケージはランタイム同梱のため Python・Docker・`zstd`・CUDA Toolkit の事前導入は不要です。
- **開発手数料**：リリース記念特別料率 **0.5%**（標準料率の上限は 1.0%）。プール手数料は各プールが別途定めます。
- **リグ管理（[GPU OS](https://powcoins.ai/xenith)）**：エージェント登録によりブラウザーからの遠隔監視、プール一括切替、3D チューニング、純収益試算が利用できます（詳細：[powcoins.ai/xenith](https://powcoins.ai/xenith)）。
- **サポート・ライセンス**：不具合報告時は OS／カーネル、GPU・ドライバーバージョン、接続先プール、`/var/log/xenith/miner.log`（HiveOS は `/var/log/miner/custom/xenith.log`）の先頭約 40 行を添えてください。利用条件は [LICENSE](./LICENSE) と [第三者ソフトウェア表記](./THIRD_PARTY_NOTICES.md) をご覧ください。
