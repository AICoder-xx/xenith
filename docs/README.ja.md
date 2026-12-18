[English](../README.md) | [简体中文](./README.zh-CN.md) | [繁體中文](./README.zh-TW.md) | **日本語** | [한국어](./README.ko.md)

# Xenith v2.0.1

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

**33 種の GPU PoW 銘柄**（**Pearl `PRL` / `pearlhash`** を含む）および同一 GPU デュアルマイニング（`--dual-coin`）に対応する高効率 NVIDIA CUDA マイナーです。Linux `x86_64`・HiveOS・Docker・Windows 10 / 11（`POWCOINS Desktop 2.0.1`）に対応し、GeForce RTX 50 / 40 / 30 および B200 / H200 / H100 / A100 をサポートします。
開発者手数料：Pearl（`PRL`）は **0.5%**、その他の対応マルチチェーン銘柄は **2.0%**。**[Web 設定ツール＆ベンチマーク (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[最新リリース](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. ダウンロード

| 環境 | パッケージ / イメージ | サイズ |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-2.0.1-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/xenith-2.0.1-linux-x86_64.tar.zst) · [ミラー](https://dl.powcoins.ai/xenith/v2.0.1/xenith-2.0.1-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/install.sh) | 37.6 MiB |
| **HiveOS Custom Miner** | [`xenith-2.0.1.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.0.1/xenith-2.0.1.tar.gz) · [ミラー](https://dl.powcoins.ai/xenith/v2.0.1/xenith-2.0.1.tar.gz) | 45.1 MiB |
| **Docker・クラウド GPU** | `ghcr.io/aicoder-xx/xenith:2.0.1` · [クラウドテンプレート](../docker/templates/) | — |
| **Windows 10 / 11** | **POWCOINS Desktop 2.0.1 (`win64`)** インストーラーおよびポータブル ZIP（[GitHub Releases](https://github.com/AICoder-xx/xenith/releases/tag/v2.0.1) / [powcoins.ai/xenith](https://powcoins.ai/xenith)）。 | — |

<details>
<summary>SHA-256 チェックサム (v2.0.1)</summary>

```text
d2addac9b5d0c94d1eba7bcc17862021089c38d45b086037575d7d6760ce8eb9  xenith-2.0.1-linux-x86_64.tar.zst
f2ba6ca4dc8c44698c36fe1e2d1b686577170b34e03ec0da10171821d605c9ef  xenith-2.0.1.tar.gz
00b06a3bd040dde32a5f3ec534788462dca6f202c8ac89de31b5741c606d7d06  install.sh
```

`sha256sum -c SHA256SUMS.txt` で検証できます（[`SHA256SUMS.txt`](../SHA256SUMS.txt)）。

</details>

## 2. クイックスタート

**Linux（`systemd` 導入＆ワンライン更新）：**

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s --   --algo pearlhash --url 'tls://hk.pool.peryn.ai:3443'   --url 'singapore.pool.peryn.ai:3333' --user '<YOUR_PRL_WALLET>' --worker 'rig01' --auto-tune

# 既存リグの更新（/etc/xenith/config.json を保持）：
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

**HiveOS Custom Miner**（[`hiveos/pearl.json`](../hiveos/pearl.json)）：
- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.0.1/xenith-2.0.1.tar.gz`
- **Hash algorithm**: `pearlhash` · **Miner name**: `xenith`
- **Template**: `%WAL%.%WORKER_NAME%` · **Pool URL**: `hk.pool.peryn.ai:3333`
- **Extra args**: `--auto-tune`（または `--rig-power-cap <W>`）

**Docker・クラウド GPU**（[Vast.ai](../docker/templates/vastai-template.json) · [RunPod](../docker/templates/runpod-template.json) · [Clore.ai](../docker/templates/clore-template.json)）：

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:2.0.1
```

## 3. 主なオプション

| オプション | 説明 |
| :--- | :--- |
| `--url` | プール接続先（優先順で複数指定可、`tls://` で暗号化接続）。 |
| `--user` / `--worker` | Pearl 受取アドレスとワーカー名（`--pass` の既定値は `x`）。 |
| `--auto-tune` / `--re-tune` | GPU 個体別オンライン自動調整（`/etc/xenith/autotune.json` 保存）。`--re-tune` で再計測。 |
| `--rig-power-cap <W>` | リグ全体の消費電力上限（W、異種 GPU 混在リグの電力配分を最適化）。 |
| `--mclock` / `--cclock` / `--coff` / `--pl` | メモリ/コアクロック固定（MHz）、コアオフセット（MHz）、電力上限（W）。要 `sudo`。 |
| `--temp-target` / `--mem-temp-target` | コア温度上限（`°C`、既定 `83`）と VRAM 温度上限（`°C`、既定 `95`）。 |
| `-x` / `--proxy` | SOCKS5 プロキシ経由接続（`socks5://host:1080`、RFC 1929 認証対応・直結フォールバックなし）。 |

## 4. ベンチマーク（Peryn プール実効ハッシュレート）

各マイナーの開発手数料控除後に Peryn プールへ計上された実効値です（`1 TH/s` = `10^12` MAC/s）：

| GPU | マイナー | 開発手数料 | 実効ハッシュレート (TH/s) | ボード効率 (TH/W) |
| :--- | :--- | :---: | :---: | :---: |
| RTX 5090 | `Xenith` | 0.5% | **443.8** | **0.894** |
| RTX 5090 | `OneZ***Miner 1.8.7` / `Pe*kMiner 2.22.3` / `B*Miner 100.90` | 1–2% | 382.2 / 427.6 / 329.9 | 0.764 / 0.855 / 0.660 |
| RTX 4090 | `Xenith` | 0.5% | **365.5** | **0.880** |
| RTX 4090 | `OneZ***Miner 1.8.7` / `Pe*kMiner 2.22.3` / `B*Miner 100.90` | 1–2% | 365.5 / 352.5 / 339.4 | 0.813 / 0.785 / 0.755 |
| RTX 5080 | `Xenith` | 0.5% | **227.8** | **0.884** |
| RTX 5080 | `OneZ***Miner 1.8.7` / `Pe*kMiner 2.22.1` / `B*Miner 100.90` | 1–2% | 205.7 / 201.9 / 198.9 | 0.800 / 0.785 / 0.771 |

![GPU 別の実効ハッシュレート](./assets/benchmark-hashrate.png)

![GPU 別のボード電力効率](./assets/benchmark-efficiency.png)

全 38 モデルの実機ベンチマークとプールプリセットは **[powcoins.ai/xenith](https://powcoins.ai/xenith)** をご覧ください。

## 5. 更新履歴 (v2.0.1)

- **PearlHash 全リージョン TLS 直結検証（`tls://`）**：PearlHash 全 6 リージョン（`pearl-hk-1`、`pearl-hk-2`、`pearl-sg-1`、`pearl-eu-1`、`pearl-us-1`、`pearl-br-1` の `:9443` / `:9444`）の SPKI 公開鍵ピン検証（WebPKI 優先フォールバック対応）を内蔵し、`--tls-insecure` なしで暗号化直結とプライマリプール自動復帰に対応。
- **33 GPU PoW 銘柄対応**：33 銘柄のネイティブ CUDA カーネル、C99 ホスト側シェア検証、17 提携プールプリセット（`--coin <id>`）を追加。開発者手数料は Pearl（`PRL`）0.5%、対応アルトコイン 2.0%。
- **同一 GPU デュアルマイニング（`--dual-coin`）**：メモリ帯域重視の主銘柄（`ergo`、`conflux`、`mercatura` 等）と演算重視の副銘柄（`quantus`、`proxima`、`parano1d` 等）を単一 GPU 上で同時実行。
- **Windows ネイティブ版（`POWCOINS Desktop 2.0.1`）**：Windows 10 / 11 64-bit 用デスクトップクライアント（`setup.exe` および `clean.zip`）を公開。
- **統合プールアカウント＆マルチプロトコル対応**：K1Pool（`Kr...`、[登録](https://k1pool.com/invite/7e95852fa3)）および Kryptex（`krx...` / メール、[登録](https://pool.kryptex.com/?ref=f2dbe7c4)）統合アカウントと TLS フェイルオーバーに対応。
- `v1.1.x` からの更新時も既存の `/etc/xenith/config.json` と `/etc/xenith/autotune.json` をそのまま保持。

## 6. サポート・ライセンス

- **動作環境**：Linux `x86_64`（`glibc >= 2.31`）はランタイム同梱のため Python・`zstd`・CUDA Toolkit の事前導入は不要です。
- **不具合報告**：OS/カーネル、GPU・ドライバーバージョン、接続先プール、`/var/log/xenith/miner.log`（HiveOS は `/var/log/miner/custom/xenith.log`）先頭約 40 行を添えてください。
- **ライセンス**：プロプライエタリバイナリ配布 — [LICENSE](../LICENSE) および [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md) をご覧ください。
