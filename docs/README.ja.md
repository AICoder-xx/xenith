[English](../README.md) | [简体中文](./README.zh-CN.md) | [繁體中文](./README.zh-TW.md) | **日本語** | [한국어](./README.ko.md)

# Xenith v2.4.1

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

**38 種の GPU PoW 銘柄**（**Pearl `PRL` / `pearlhash`** を含む）および同一 GPU デュアルマイニング（`--co-coin`）に対応する高効率 NVIDIA CUDA マイナーです。Linux `x86_64`・HiveOS・Docker・Windows 10 / 11（`POWCOINS Desktop 2.4.1`）に対応し、GeForce RTX 50 / 40 / 30 および B200 / H200 / H100 / A100 をサポートします。
開発者手数料：Pearl（`PRL`）は **0.5%**、その他の対応マルチチェーン銘柄は **2.0%**。**[Web 設定ツール＆ベンチマーク (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[最新リリース](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. ダウンロード

| 環境 | パッケージ / イメージ | サイズ |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-2.4.1-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/xenith-2.4.1-linux-x86_64.tar.zst) · [ミラー](https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/install.sh) | 56.2 MiB |
| **HiveOS Custom Miner** | [`xenith-2.4.1.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/xenith-2.4.1.tar.gz) · [ミラー](https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1.tar.gz) | 62.5 MiB |
| **Docker・クラウド GPU** | `ghcr.io/aicoder-xx/xenith:2.4.1` · [クラウドテンプレート](../docker/templates/) | — |
| **Windows 10 / 11** | **POWCOINS Desktop 2.4.1 (`win64`)** インストーラーおよびポータブル ZIP（[GitHub Releases](https://github.com/AICoder-xx/xenith/releases/tag/v2.4.1) / [powcoins.ai/xenith](https://powcoins.ai/xenith)）。 | — |

<details>
<summary>SHA-256 チェックサム (v2.4.1)</summary>

```text
0fffdc9b3f1555395d90b0e3954511c12fe3e6f76375961493f30e5f5dfdc19f  xenith-2.4.1-linux-x86_64.tar.zst
8b10929dba94af887ed708b51a57fefcfce7df9aaaabc84daf4d91ac49e98009  xenith-2.4.1.tar.gz
0a334c8a12f553a676027796586dc7f6c77cae3ed5fe2b8118e609ad1595ec89  install.sh
```

`sha256sum -c SHA256SUMS.txt` で検証できます（[`SHA256SUMS.txt`](../SHA256SUMS.txt)）。

</details>

## 2. クイックスタート

**Linux（`systemd` 導入＆ワンライン更新）：**

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s --   --algo pearlhash --pool 'tls://hk.pool.peryn.ai:3443'   --pool 'singapore.pool.peryn.ai:3333' --wallet '<YOUR_PRL_WALLET>' --worker 'rig01' --auto-tune

# 既存リグの更新（/etc/xenith/config.json を保持）：
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

**HiveOS Custom Miner**（[`hiveos/pearl.json`](../hiveos/pearl.json)）：
- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1.tar.gz`
- **Hash algorithm**: `pearlhash` · **Miner name**: `xenith`
- **Template**: `%WAL%.%WORKER_NAME%` · **Pool URL**: `hk.pool.peryn.ai:3333`
- **Extra args**: `--auto-tune`（または `--rig-power-cap <W>`）

**Docker・クラウド GPU**（[Vast.ai](../docker/templates/vastai-template.json) · [RunPod](../docker/templates/runpod-template.json) · [Clore.ai](../docker/templates/clore-template.json)）：

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:2.4.1
```

## 3. 主なオプション

| オプション | 説明 |
| :--- | :--- |
| `--pool` | プール接続先（優先順で複数指定可、`tls://` で暗号化接続）。 |
| `--wallet` / `--worker` | Pearl 受取アドレスとワーカー名（`--pass` の既定値は `x`）。 |
| `--auto-tune` / `--re-tune` | GPU 個体別オンライン自動調整（`/etc/xenith/autotune.json` 保存）。`--re-tune` で再計測。 |
| `--rig-power-cap <W>` | リグ全体の消費電力上限（W、異種 GPU 混在リグの電力配分を最適化）。 |
| `--mem-lock` / `--core-lock` / `--core-offset` / `--power-limit` | メモリ/コアクロック固定（MHz）、コアオフセット（MHz）、電力上限（W）。要 `sudo`。 |
| `--temp-target` / `--mem-temp-target` | コア温度上限（`°C`、既定 `83`）と VRAM 温度上限（`°C`、既定 `95`）。 |
| `-x` / `--proxy` | SOCKS5 プロキシ経由接続（`socks5://host:1080`、RFC 1929 認証対応・直結フォールバックなし）。 |

## 4. ベンチマーク（RTX 50 / 40 / 30 実機純ハッシュレート）

`0.5%` 開発手数料控除後の実機検証済み純ハッシュレートおよびボード電力効率です（`1 TH/s` = `10^12` MAC/s）：

| GPU（アーキテクチャ） | プロファイル | Xenith v2.4.1 実効値 (TH/s) | ボード電力 (W) | ボード効率 (TH/W) | 定格 / OC 実効レンジ (TH/s) |
| :--- | :--- | :---: | :---: | :---: | :---: |
| **RTX 5090** (`sm_120`) | `810 MHz` / Peryn `500 W` | **451.9** (Peryn 443.8) | 460 W (496 W) | **0.983** (0.894) | 定格 452.3 / OC **479.8** |
| **RTX 5080** (`sm_120`) | `810 MHz` (`260–288 W`) | **246.6** (Peryn 227.8) | 260 W (258 W) | **0.948** (0.884) | 定格 237.4 / OC **261.6** |
| **RTX 5070 Ti** (`sm_120`) | `810 MHz` (`250 W`) | **211.1** | 250 W | **0.844** | 定格 198.8 / OC **214.3** |
| **RTX 4090** (`sm_89`) | `810 MHz` (`360 W`) | **345.8** | 359 W | **0.963** | 定格 340.4 / OC **369.9** |
| **RTX 4060 Ti** (`sm_89`) | `810 MHz` (`132 W`) | **101.3** | 132 W | **0.769** | 定格 96.6 / OC **104.3** |
| **RTX 3060 12GB** (`sm_86`) | `810 MHz` (`136 W`) | **54.4** | 136 W | **0.401** | 定格 50.3 / OC **56.3** |

![GPU 別の実効ハッシュレート](./assets/benchmark-hashrate.png)

![GPU 別のボード電力効率](./assets/benchmark-efficiency.png)

全 41 モデルの実機ベンチマークとプールプリセットは **[powcoins.ai/xenith](https://powcoins.ai/xenith)** をご覧ください。

## 5. 更新履歴 (v2.4.1)

- **Linux / HiveOS 起動不具合緊急修正・マルチコイン実運用強化・DoH フェイルオーバー ＆ POWCOINS Desktop 2.4.1（`v2.4.1`）**：`v2.4.0` の Linux / HiveOS パッケージで標準ライブラリ `asyncio` が除外され起動時に `ModuleNotFoundError` が発生する不具合を修正し、ビルドおよびリリース検証ゲートに実バイナリ起動・プロキシ・マルチコインドライラン検査を組み込みました。**Tenrai（`TRAI`）**・**QUBIQOIN（`QBQ`）**・**PowMachina（`POWM`）** の実運用クラッシュ修正、**Quantus（`QNT`）** CUDA 12.3+ 条件付きグラフ制御と異常ジョブ耐性、`--doh auto|on` 暗号化 DNS 解決とプロキシ SSRF 防御、Pearl `pps:` / `+nock` 統合ウォレット対応、`--power-profile perf-watt`、Blackwell `405 -> 810 MHz` 保護、38 銘柄ログ匿名化、**POWCOINS Desktop 2.4.1** 同期更新を含みます。
- **38 GPU PoW 銘柄（`TRAI` / `QBQ` / `POWM` 追加）・AMD / Intel マルチベンダー・LAN プロキシ・Pearl `B02+` / V4 FP8 ＆ POWCOINS Desktop 2.4.0 艦隊コマンドセンター（`v2.4.0`）**：対応 GPU 銘柄を **38 銘柄** に拡充し **Tenrai（`TRAI`）**・**QUBIQOIN（`QBQ`）**・**PowMachina（`POWM` `0.8268 MH/s`）** を追加。ForgeMiner v2.3.0 ホスト機能（`--cclk-mode`、`--dag-reset-mclock`、Tenrai TLS プール、NEB エイリアス）、**AMD Radeon（ROCm HIP / OpenCL）** ＆ **Intel Arc（OpenCL）** バックエンド、LAN Stratum/TLS プロキシを搭載。**Nebius（`NEB` / `neb_v2`）** スクリーニングを **+36.8%** 高速化し **7 世代全 429 ネイティブ CUDA カーネルでレジスタスピル 0 B** を達成。RTX 20 / CMP 30HX–170HX・H100 / B200 / GB10・4 世代 Pearl V4 FP8 カーネル（RTX 4080 Laptop 実機検証）と Pearl `B02+` パイプライン（**RTX 5080** 実効 `244.5 TH/s` @ `288 W` / OC `261.2 TH/s` で `3.4 W` 省電力、**RTX 3060** 実効 `54.6 TH/s` @ `135 W` / OC `57.0 TH/s` 効率 `+0.79%`）を実装。`405 MHz` メモリ保護・単一 GPU 独立ロールバックに加え、Windows **POWCOINS Desktop 2.4.0** で LAN 艦隊管理・4 点ファンカーブ・プール遅延ランキング・読取専用ウォレット残高・5 言語 UI・3 段階 `810 MHz` プリセット・自動デュアル配分・ゲーム/AI 自動退避を追加。
- **RTX 50 / 40 / 30 / 20 シリーズ 16 機種の追加実機検証、35 銘柄対応（`BC3` 追加）、Quantus ゼロスピル ＆ Proxima `5.38 GH/s` 高速化（`v2.3.5`）**：実機 GPU で新たに 16 モデルの `0.5%` 手数料控除後純ハッシュレートおよび `12` 機種の 3 段階 `810 MHz` プリセットを拡充（**RTX 5070** `136.8 TH/s` @ `180 W`、**RTX 5060 Ti 16GB** `109.6 TH/s` @ `142 W`、**RTX 5060** `85.7 TH/s` @ `113 W`、**RTX 4080 SUPER** `223.9 TH/s` @ `296 W`、**RTX 4080** `210.1 TH/s` @ `269 W`、**RTX 4070 Ti SUPER** `185.8 TH/s` @ `282 W`、**RTX 4070 Ti** `166.7 TH/s` @ `260 W`、**RTX 4070 SUPER** `153.0 TH/s` @ `220 W`、**RTX 4070** `126.1 TH/s` @ `180 W`、**RTX 3090** `146.0 TH/s` @ `348 W`、**RTX 3080** `133.3 TH/s` @ `378 W`、**RTX 3080 Ti** `121.7 TH/s` @ `259 W`、**RTX 3070 Ti** `97.6 TH/s` @ `308 W`、**RTX 3070** `86.7 TH/s` @ `191 W`、**RTX 3060 Ti** `67.8 TH/s` @ `187 W`、**RTX 2080 Ti** `55.0 TH/s` @ `248 W`）。第 35 銘柄 **Bitcoin III（`BC3` / `bc3hash`）**（Linux ＆ Windows Desktop 対応）、**Quantus（`QNT`）** 21 ラウンドゼロスピルカーネル＆非同期フェイルオーバー、**Proxima（`PROX`）** `5.38 GH/s` カーネル、Windows 版 Pearl PIP-3 FP8（`cert_version=4`）ホットスイッチ、`danusha v0.2.9` / `kobold v1.2.1` 対応、高精度 `--dual-factor auto` デュアル自動配分＆ `--benchmark <SEC> --tidal-standby-coin` スロット切替ベンチマーク検証、マルチ GPU 単一カード障害隔離、`40` 文字ワーカー名、Windows `POWCOINS Desktop 2.4.0` Stale/Rejected 分離統計を追加。
- **Parano1d（`NOID` / Poseidon2b）`+3.39%` カーネル高速化＆ Epic Cash（`EPIC`）Stratum 互換強化**：Poseidon2b GPU スループットを向上し、`EpicCash/epic` 公式 Stratum 仕様（`pre_pow` ハッシュ、63 ビットマルチ GPU ノンス分割、`Epicbox` `address@domain#worker` ログイン、アイドル `keepalive`）に完全対応。ホスト・デバイス間の演算整合性検証と `4096` 文字ポスト量子ウォレット検証を追加。
- **外部 CDN 不要の Web コンソール（`--ui-console`）＆電力プロファイル（`--power-profile quiet|balanced|turbo`）**：`:4068/dashboard` でのリアルタイム監視・ライブ適用（`--live-apply`）および `--re-tune` / `--profit-scan` ダイジェストキャッシュ保護（`--bypass-tune-cache` で再計測）を追加。
- **電気代控除後の純利益スキャン（`--profit-scan [fast|deep]`、`--apply-scan`）**：クラッシュ再開対応のグリッド探索と定期再評価（`--reprice-interval`）を実装。
- **コア電圧・ファブリック・温度ファンカーブ制御**：`--core-mv`、`--undervolt-seek`、`--fabric-scale`、`--fabric-floor-mv`、`--fabric-cap-mhz`、`--sram-floor-mv`、`--thermal-fan 60C@25-75`、`--fan-response`、`--fault-trace` 障害解析を追加。
- **デスクトップ共存＆リージョン RTT 自動選別**：`--desktop-yield`、`--compute-quota`、`--vram-cap`、`--hold-mem-lock`、および `--region-rtt-rank`、`--primary-hold-sec`、`--cert-pin-first`、`--cert-pubkey-sha256` に対応。
- **38 GPU PoW 銘柄・同一 GPU 協調採掘（`--co-coin`）＆ `POWCOINS Desktop 2.4.0`（`win64`）**：手数料は Pearl（`PRL`）0.5%・対応アルトコイン 2.0%。既存の `/etc/xenith/config.json` や旧起動オプションとも後方互換（詳細は [PARAMETERS.md](./PARAMETERS.md)）。

## 6. サポート・ライセンス

- **動作環境**：Linux `x86_64`（`glibc >= 2.30`）はランタイム同梱のため Python・`zstd`・CUDA Toolkit の事前導入は不要です。
- **不具合報告**：OS/カーネル、GPU・ドライバーバージョン、接続先プール、`/var/log/xenith/miner.log`（HiveOS は `/var/log/miner/custom/xenith.log`）先頭約 40 行を添えてください。
- **ライセンス**：プロプライエタリバイナリ配布 — [LICENSE](../LICENSE) および [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md) をご覧ください。
