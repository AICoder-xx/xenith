[English](./README.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v1.1.0

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Auto-Tune](https://img.shields.io/badge/Per--Die%20Auto--Tune-S%2FA%2FB%2FC%20Silicon%20Grading-10b981)

**Pearl（`PRL` / `pearlhash`）** 向けに設計された高効率 NVIDIA CUDA Tensor マイナーです。データセンター向け **B200 / H200 / H100 / A100** から **GeForce RTX 50 / 40 / 30 シリーズ**まで幅広くネイティブ対応しています。

## v1.1.0 リリースの主な内容

- **新機能：GPU 個体別シリコン自動チューニング（`--auto-tune`）** —— 実際のマイニングシェアを提出しながら、各 GPU の CMOS リーク電流、安全な V/F アンダーボルトオフセット、隠れたクロックストレッチング（Clock Stretching）境界をオンラインで自動計測し、`S / A / B / C` のシリコン品質グレードを判定します（24 時間安定稼働のため `25 MHz` の安全マージンを適用）：
  - **省電力優先モード（`--tune-mode efficiency`、消費電力を `45%–52%` 削減）**：コアクロック固定とオフセットの二段階制御により RTX 5080 の VBIOS 電力制限下限（`250 W`）を下回る領域を解放。**`162–186 W`（コア温度 `48–59°C`）** で動作し、最大 **`1.186 TH/W`**（既定比 `+65%`）のボード電力効率を達成します。
  - **リグ総電力上限モード（`--tune-mode cap`、32 枚構成で `+177.4 TH/s` 向上）**：Karush-Kuhn-Tucker（KKT）等限界勾配配分（`--rig-power-cap`）により、高温・高リークのスロットから低温の S グレード個体へ電力を最適再配分します。`32 × RTX 5080` 実機クラスターでは、均一 `260 W` 設定より総電力を `5.5 W` 抑えつつ（`8,304.5 W`）合計 **`7,714 TH/s`**（均一 OC 比 **`+177.4 TH/s`**、定格比 `+580+ TH/s`、**RTX 5080 約 0.73 枚分の無償増設に相当**）を達成し、`88°C` のサーマルスロットリングも `0` 件に解消しました。
  - **純利益最大化モード（`--tune-mode profit`、`Vmax` 無効電力域の自動カット）**：各個体が VBIOS ブースト上限に達する電力を自動検出し（S グレード RTX 5080 は `305–309 W` で `265.8 TH/s` に到達し、`360 W` 設定時の無駄な `+51 W` をカット）、`/etc/xenith/autotune.json`（権限 `0600`）に特性曲線を保存します。電気料金やコイン価格が変わっても再計測なしで **`< 0.06 ms`** で最適解を再計算できます（`--api-control` による `POST /v1/autotune/recompute` のライブ更新に対応）。
  - **総電力枠を守る逐次スイープと自己修復**：高電力ポイントの計測は **1 枚ずつ順番に実行**し、他のカードは低電力クロック（`~165–175 W`）で待機するため、キャリブレーション中もリグ全体の消費電力が通常運用枠を超えません。
- **新機能：データセンター向けネイティブ Tensor Core エンジン（`B200 sm_100a`、`H200 / H100 sm_90a`、`A100 sm_80`）**：
  - **NVIDIA B200（180GB HBM3e）**：第 5 世代 `tcgen05.mma` + `256 KB` TMEM ダブルバッファリング + 3 段ハードウェア TMA により **`872.4 TH/s @ 984 W`（`0.887 TH/W`）** を達成（従来の `mma.sync` 比 **`+138.3%`**）。
  - **NVIDIA H100 / H200（`sm_90a`）**：ネイティブ Warpgroup `wgmma.mma_async` + TMA により、**H100 SXM** で **`544.3 TH/s`**（`+58.9%`）、**H200 SXM** で **`535.2 TH/s`**（`+60.9%`）、**H200 NVL** で **`426.3 TH/s`**（`+43.9%`）、**H100 NVL** で **`322.0 TH/s`**（`0.806 TH/W`）を記録。
  - **NVIDIA A100（`sm_80`）**：**A100 SXM4** で **`193.0 TH/s`**、**A100 PCIe** で **`185.5 TH/s`** を実測確認。
- **堅牢な商用ランタイムと NVML 自動復元**：カード別の NVML オフセット・クロック制御（`--coff`、`--moff`、`--mclock`、`--cclock`、`--pl`、`--oc-delay`、`--reset-oc`）、異常終了後の PCI スロット別設定復元、`SIGPIPE` ゼロ設計、`--exit-on-error` 終了コード（`70` / `72` / `75`）、起動時の Ed25519 署名検証（`78`）をすべて継承・強化しています。

## ダウンロードと SHA-256 の照合

いずれの公式配布元からも同一の署名済みバイナリを取得できます。各アーカイブには個別のチェックサムファイルも用意しています。

[配布ページ・設定ツール](https://powcoins.ai/xenith) · [GitHub リリース v1.1.0](https://github.com/AICoder-xx/xenith/releases/tag/v1.1.0) · [チェックサム一覧](./SHA256SUMS.txt)

| ファイル | POWCOINS ミラー | GitHub リリース |
| --- | --- | --- |
| `xenith-1.1.0-linux-x86_64.tar.zst` | [ダウンロード](https://dl.powcoins.ai/xenith/v1.1.0/xenith-1.1.0-linux-x86_64.tar.zst) · [チェックサム](https://dl.powcoins.ai/xenith/v1.1.0/xenith-1.1.0-linux-x86_64.tar.zst.sha256) | [ダウンロード](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/xenith-1.1.0-linux-x86_64.tar.zst) · [チェックサム](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/xenith-1.1.0-linux-x86_64.tar.zst.sha256) |
| `xenith-1.1.0-hiveos.tar.gz` | [ダウンロード](https://dl.powcoins.ai/xenith/v1.1.0/xenith-1.1.0-hiveos.tar.gz) · [チェックサム](https://dl.powcoins.ai/xenith/v1.1.0/xenith-1.1.0-hiveos.tar.gz.sha256) | [ダウンロード](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/xenith-1.1.0-hiveos.tar.gz) · [チェックサム](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/xenith-1.1.0-hiveos.tar.gz.sha256) |
| `install.sh` | [ダウンロード](https://powcoins.ai/xenith/install.sh) | [ダウンロード](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/install.sh) |

| ファイル | サイズ | SHA-256 |
| --- | --- | --- |
| `xenith-1.1.0-linux-x86_64.tar.zst` | 174.0 MiB | `c0cc9c4b445c09b1c6243808ba48d0ede8c68f466d2d27c36a061796ba75878c` |
| `xenith-1.1.0-hiveos.tar.gz` | 196.4 MiB | `15808753199e6c686f66cb24350e51206f1d71472c61e3cd6ba4fd049704fdf5` |
| `install.sh` | 999.7 KiB | `46cb53ece034cc716753d63a36d89638db93001239e3480e4410a8a37de8ef0d` |

3 つのファイルとリポジトリのチェックサム一覧を同じディレクトリに保存し、次のコマンドで照合してください。

```sh
sha256sum -c SHA256SUMS.txt
```

## マルチアーキテクチャ実機ベンチマーク（38 モデル・118 GPU）

本番 Stratum プール環境（`PearlHash` / `K = 65,536`）で **NVIDIA 38 モデル・計 118 枚の実機 GPU** を測定した結果です。

| GPU モデル | アーキテクチャ / SM | 定格ベースライン | `--auto-tune` / ネイティブ Tensor | 最高ボード効率 | 最大電力削減 | ピーク出力（`v1.1.0`） |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **NVIDIA B200 (180GB HBM3e)** | `sm_100a` / 148 | `863.4–872.4 TH/s @ 984 W` | **第 5 世代 `tcgen05` + `256 KB` TMEM（`+138%`）** | **`0.887 TH/W`** | — | **`872.4 TH/s`** |
| **NVIDIA H100 SXM (80GB HBM3)** | `sm_90a` / 132 | `539.7–544.3 TH/s @ 699 W` | **Warpgroup `wgmma` + TMA（`+59%`）** | **`0.778 TH/W`** | — | **`544.3 TH/s`** |
| **NVIDIA H200 SXM (141GB HBM3e)** | `sm_90a` / 132 | `508.0–535.2 TH/s @ 696 W` | **Warpgroup `wgmma` + TMA（`+61%`）** | **`0.769 TH/W`** | — | **`535.2 TH/s`** |
| **RTX PRO 6000 Blackwell WS** | `sm_120a` / 188 | `510.6 TH/s @ 600 W` | — | `0.90 TH/W` | — | **`510.6 TH/s`** |
| **GeForce RTX 5090** | `sm_120a` / 170 | `465.8 TH/s @ 569 W` | **`376.1 TH/s @ 351 W`** | **`1.142 TH/W`** | **`-52.7%`** | **`469.6 TH/s`** |
| **NVIDIA H200 NVL (141GB PCIe)** | `sm_90a` / 132 | `421.8–426.3 TH/s @ 597 W` | **Warpgroup `wgmma` + TMA（`+44%`）** | `0.713 TH/W` | — | **`426.3 TH/s`** |
| **NVIDIA H100 NVL (94GB PCIe)** | `sm_90a` / 132 | `303.9–322.0 TH/s @ 399 W` | **Warpgroup `wgmma` + TMA** | **`0.806 TH/W`** | — | **`322.0 TH/s`** |
| **L40S / RTX 6000 Ada** | `sm_89` / 142 | `301.4–310.2 TH/s @ 300–350 W` | **`268.4 TH/s @ 260 W`** | **`1.033 TH/W`** | **`-13.3%`** | **`302.9–312.2 TH/s`** |
| **GeForce RTX 4090** | `sm_89` / 128 | `288.8–316.5 TH/s @ 349–446 W` | **`272.8 TH/s @ 240 W`** | **`1.229 TH/W`** | **`-50.2%`** | **`323.7 TH/s`（`+5.5%`）** |
| **GeForce RTX 5080（32 GPU）** | `sm_120a` / 84 | `224–232 TH/s @ 320–355 W` | **`198–212 TH/s @ 162–186 W`** | **`1.186 TH/W`** | **`-51.2%`** | **`267.1 TH/s`（`+17.1%`）** |
| **GeForce RTX 5070 Ti** | `sm_120a` / 70 | `200.4 TH/s @ 263 W` | **`153.9 TH/s @ 118 W`** | **`1.322 TH/W`** | **`-55.1%`** | **`219.3 TH/s`（`+10.8%`）** |
| **NVIDIA A100 SXM4 / PCIe** | `sm_80` / 108 | `185.5–193.0 TH/s @ 234–252 W` | **SMEM `b8a3` Tensor エンジン** | `0.766–0.793 TH/W` | — | **`193.0 TH/s`** |
| **GeForce RTX 4080 SUPER / 4070 Ti S** | `sm_89` / 80–66 | `167.1–197.9 TH/s @ 257–296 W` | **`136.0 TH/s @ 137 W`** | **`0.992 TH/W`** | **`-46.7%`** | **`174.1–197.9 TH/s`** |
| **GeForce RTX 5070 / 5060 Ti** | `sm_120a` / 48–36 | `101.2–142.0 TH/s @ 141–228 W` | **`81.7–118.7 TH/s @ 66–105 W`** | **`1.360 TH/W`** | **`-61.0%`** | **`110.0–148.4 TH/s`** |
| **GeForce RTX 3090 / 3080 Ti / 3080** | `sm_86` / 82–68 | `112.1–132.8 TH/s @ 245–349 W` | **`93.4–111.5 TH/s @ 143–156 W`** | **`0.714 TH/W`** | **`-55.3%`** | **`121.5–135.2 TH/s`** |
| **GeForce RTX 3070 Ti / 3070 / 3060 Ti** | `sm_86` / 48–38 | `63.2–85.7 TH/s @ 170–263 W` | **`37.2–53.8 TH/s @ 53–67 W`** | **`0.827 TH/W`** | **`-69.6%`** | **`63.7–86.3 TH/s`** |

## クイックスタート

### Web 設定ツール

プールの接続先、TLS の有無、自動チューニング（`--auto-tune`）やクロック設定を選び、Linux または HiveOS 用のコマンド／Flight Sheet をワンクリックで生成できます。[設定ツールを開く](https://powcoins.ai/xenith)

### Linux のシステムサービス（systemd）

`<YOUR_PRL_WALLET>` をご自身の Pearl 受取アドレスに、`rig01` をワーカー名に置き換えてください。インストーラーが SHA-256 を検証し、`/etc/xenith/config.json`（権限 `0600`）を作成して `xenith.service` を起動・自動起動登録します。

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s -- \
  --algo pearlhash --url 'tls://hk.pool.peryn.ai:3443' \
  --url 'singapore.pool.peryn.ai:3333' --user '<YOUR_PRL_WALLET>' --worker 'rig01' \
  --mclock 810 --auto-tune

systemctl status xenith --no-pager
journalctl -u xenith -f
```

### コマンドラインから直接起動・主なオプション

```sh
sudo bash ./install.sh --archive ./xenith-1.1.0-linux-x86_64.tar.zst
sudo /opt/xenith/bin/xenith --algo pearlhash \
  --url 'tls://hk.pool.peryn.ai:3443' --url 'singapore.pool.peryn.ai:3333' \
  --user '<YOUR_PRL_WALLET>' --worker 'rig01' --pass 'x' --auto-tune
```

| オプション | 用途 |
| --- | --- |
| `--algo pearlhash` | PearlHash アルゴリズムを指定します。 |
| `--url` | 優先プールを指定します（複数指定でフェイルオーバー、`tls://` で暗号化接続）。 |
| `--user` / `--worker` / `--pass` | Pearl の公開受取アドレス、ワーカー名、プールパスワード（通常は `x`）。 |
| `--auto-tune` | GPU 個体別の自動キャリブレーション、`/etc/xenith/autotune.json` へのキャッシュ保存、24/7 自動保護を有効化します。 |
| `--re-tune` | 保存済みのキャッシュ曲線を無視して再キャリブレーションを実行します。 |
| `--tune-mode` | 最適化モード：`efficiency`（既定・省電力優先）、`cap`（総電力上限内で最大化）、`profit`（純利益最大化）。 |
| `--rig-power-cap` | `--tune-mode cap` で使用するリグ全体の GPU 電力上限（W）。KKT によりカード間へ最適配分します。 |
| `--temp-target` | GPU ごとの目標上限温度（`°C`、既定 `83`）。 |
| `--elec-price`、`--revenue-per-th-day` | 1 kWh あたりの電気料金と 1 TH/s あたりの日次収益（同一通貨、`--tune-mode profit` 用）。 |
| `--mclock`、`--cclock` | メモリまたはコアクロックを MHz 単位で固定します（RTX 50 は `810` 推奨、対応 RTX 30/40/CMP は `405` も選択可）。 |
| `--coff`、`--moff` | コアとメモリのクロックオフセット（MHz）。単一値またはカンマ区切りリスト（`*` でスキップ）。 |
| `--oc-delay`、`--pl` | 起動後の適用待機秒数とボード電力上限（W）。クロック・電力制御には `sudo` が必要です。 |
| `--reset-oc` | クロック固定、オフセット、電力上限を保存値またはドライバー既定値に戻して終了します。 |
| `--api-control` | Bearer トークン認証付きのライブ設定再計算 API（`POST /v1/autotune/recompute`）を有効化します。 |

### HiveOS Custom Miner

Flight Sheet で `PRL` とウォレットを選び、マイナーを **Custom** にして **Setup Miner Config** を開きます（または下の Flight Sheet JSON をコピーし、HiveOS の **Flight Sheets → Import from Clipboard** で一括インポートできます）。

| 項目 | 設定値 |
| --- | --- |
| マイナー名（Miner name） | `xenith` |
| インストール URL | `https://dl.powcoins.ai/xenith/v1.1.0/xenith-1.1.0-hiveos.tar.gz`（または GitHub リリース URL） |
| アルゴリズム（Hash algorithm） | `pearlhash` |
| ウォレットとワーカーのテンプレート | `%WAL%.%WORKER_NAME%` |
| プール URL | `hk.pool.peryn.ai:3333`、`singapore.pool.peryn.ai:3333`（TLS 接続は `tls://hk.pool.peryn.ai:3443`） |
| パスワード（Pass） | `x` |
| 追加引数（Extra config arguments） | `--mclock 810 --auto-tune` を推奨（電力上限指定は `--auto-tune --tune-mode cap --rig-power-cap 1560`、手動設定例は `--mclock 810 --pl 260 --coff 300`）。 |

[インポート用の Flight Sheet JSON をダウンロード](./hiveos/pearl.json)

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

### 既存の Linux サービスを更新

`--user` を省略してインストーラーを再実行すると、既存の設定を保持したまま `v1.1.0` へ更新してサービスを再起動します。

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

## 対応環境と開発手数料

NVIDIA **Blackwell**（`B200 sm_100a`、`RTX 50 / RTX PRO sm_120a`）、**Hopper**（`H200 / H100 sm_90a`）、**Ada Lovelace**（`RTX 40 / L40S / RTX Ada sm_89`）、**Ampere**（`A100 sm_80`、`RTX 30 / RTX A シリーズ sm_86`）に対応しています。対象 OS は x86-64 版 Ubuntu 20.04 / 22.04 / 24.04 LTS と HiveOS です（同梱 ELF バイナリが要求する glibc シンボルは最大 `2.30`）。

**0.5% リリース記念開発手数料。** 現在の開発手数料は特別料率の 0.5% です（標準料率の上限は 1.0%、署名付き設定更新の範囲は 0.25%–1.0%）。プール手数料は各プールが別途定めます。

## Peryn プールでの比較実測

実効ハッシュレートは Peryn が利用者に計上した仕事量を経過時間で割った値で、各マイナーの開発手数料を反映しています。

| GPU | マイナー | 開発手数料 | 実効ハッシュレート（TH/s） | ボードの実効電力効率（TH/W） |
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

![GPU 別の実効ハッシュレート](./assets/benchmark-hashrate.png)

![GPU 別のボード電力効率](./assets/benchmark-efficiency.png)

## プール別の接続設定

| プール | 接続ホスト | TCP ポート | TLS ポート | シェア受理を確認 |
| --- | --- | --- | --- | --- |
| [Peryn](https://peryn.ai/mine) | `hk.pool.peryn.ai` | 3333 | 3443 | TCP, TLS |
| [Kryptex](https://pool.kryptex.com/en/prl) | `prl-hk.kryptex.network` | 7048 | 8048 | TLS |
| [LuckyPool](https://pearl.luckypool.io/how-to-mine) | `pearl-hk.luckypool.io` | 3360 | 3360 | TCP |
| [HeroMiners](https://pearl.herominers.com/how-to-mine-pearl-prl/) | `hk.pearl.herominers.com` | 1200 | 1200 | TLS |
| [Pearl Fortune](https://github.com/pearlfortune/pearl-miner/blob/main/README.md) | `global.pearlfortune.org` | 8888 | 未確認 | TCP |
| [2Miners](https://prl.2miners.com/help) | `asia-prl.2miners.com` | 1818 | 11818 | TCP |

## GPU OS と不具合の報告

[GPU OS](https://powcoins.ai/xenith) の管理エージェントにリグを登録すると、PC やスマートフォンのブラウザーから遠隔監視、プール一括切り替え、3D ビューでの個別 GPU チューニング、電気代控除後の推定純収益の確認が行えます。

不具合を報告する際は、OS とカーネルのバージョン、GPU 型番と NVIDIA ドライバーのバージョン、接続先プール、`xenith --dry-run` の出力、および `/var/log/xenith/miner.log`（HiveOS では `/var/log/miner/custom/xenith.log`）の先頭 40 行前後を添えてください。

## ライセンスと第三者ソフトウェア

Xenith はプロプライエタリな商用バイナリとして配布しています。利用条件と同梱コンポーネントのライセンスは [LICENSE](./LICENSE) と [第三者ソフトウェアに関する表記](./THIRD_PARTY_NOTICES.md) をご覧ください。
