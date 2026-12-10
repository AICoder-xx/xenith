[English](../README.md) | [简体中文](./README.zh-CN.md) | [繁體中文](./README.zh-TW.md) | **日本語** | [한국어](./README.ko.md)

# Xenith v1.1.4

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

**Pearl（`PRL` / `pearlhash`）** 向けの高効率 NVIDIA CUDA マイナーです。Linux `x86_64`・HiveOS・Docker に対応し、GeForce RTX 50 / 40 / 30 および B200 / H200 / H100 / A100 をサポートします。
リリース記念開発手数料：**0.5%**（標準上限 1.0%）。**[Web 設定ツール＆ベンチマーク (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[最新リリース](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. ダウンロード

| 環境 | パッケージ / イメージ | サイズ |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-1.1.4-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.4/xenith-1.1.4-linux-x86_64.tar.zst) · [ミラー](https://dl.powcoins.ai/xenith/v1.1.4/xenith-1.1.4-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.4/install.sh) | 24.6 MiB |
| **HiveOS Custom Miner** | [`xenith-1.1.4.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.4/xenith-1.1.4.tar.gz) · [ミラー](https://dl.powcoins.ai/xenith/v1.1.4/xenith-1.1.4.tar.gz) | 31.4 MiB |
| **Docker・クラウド GPU** | `ghcr.io/aicoder-xx/xenith:1.1.4` · [クラウドテンプレート](../docker/templates/) | — |
| **Windows 10 / 11** | 標準の Windows NVIDIA ドライバー導入後、**WSL2 (Ubuntu)** 内で Linux 版または Docker 版を実行してください。 | — |

<details>
<summary>SHA-256 チェックサム (v1.1.4)</summary>

```text
7dfbe3417e3c30bc823dccee5a58fe9b8b62834b05720550ef4b913bf83ffa1b  xenith-1.1.4-linux-x86_64.tar.zst
d0492fe3a1b635d035e3d687bfb02d75b674743177a492c6e94d02206965ebc9  xenith-1.1.4.tar.gz
49a97337decfb1ade7d3df83dbef6b0822c465ebd4e054644d553802c5f113e4  install.sh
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
- **Installation URL**: `https://dl.powcoins.ai/xenith/v1.1.4/xenith-1.1.4.tar.gz`
- **Hash algorithm**: `pearlhash` · **Miner name**: `xenith`
- **Template**: `%WAL%.%WORKER_NAME%` · **Pool URL**: `hk.pool.peryn.ai:3333`
- **Extra args**: `--auto-tune`（または `--rig-power-cap <W>`）

**Docker・クラウド GPU**（[Vast.ai](../docker/templates/vastai-template.json) · [RunPod](../docker/templates/runpod-template.json) · [Clore.ai](../docker/templates/clore-template.json)）：

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:1.1.4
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

## 5. 更新履歴 (v1.1.4)

- （`pearlhash`）`--auto-tune` と `--rig-power-cap <W>` を改善：異種 GPU 混在リグでの電力配分を最適化し、ウォームアップ後の自動微調整で同じ電力上限のままハッシュレートを向上。
- `v1.1.3` からのアップグレード時は保存済みの `--auto-tune` プロファイルをそのまま引き継ぎます（再調整不要）。
- Linux / HiveOS パッケージを約 25〜31 MB に軽量化し、更新時間の短縮と 4 GB 小メモリ多 GPU リグの RAM 使用量を削減。
- RTX 50 / 40 シリーズでメモリクロック固定や OC 変更時に稀に発生する GPU クラッシュ（`Xid 62`）を修正。
- マルチ GPU リグでの停止・再起動の遅延を修正し、GPU 番号を PCI バス順に固定。

## 6. サポート・ライセンス

- **動作環境**：Linux `x86_64`（`glibc >= 2.31`）はランタイム同梱のため Python・`zstd`・CUDA Toolkit の事前導入は不要です。
- **不具合報告**：OS/カーネル、GPU・ドライバーバージョン、接続先プール、`/var/log/xenith/miner.log`（HiveOS は `/var/log/miner/custom/xenith.log`）先頭約 40 行を添えてください。
- **ライセンス**：プロプライエタリバイナリ配布 — [LICENSE](../LICENSE) および [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md) をご覧ください。
