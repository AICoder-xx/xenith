[English](../README.md) | [简体中文](./README.zh-CN.md) | [繁體中文](./README.zh-TW.md) | **日本語** | [한국어](./README.ko.md)

# Xenith v2.3.4

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

**34 種の GPU PoW 銘柄**（**Pearl `PRL` / `pearlhash`** を含む）および同一 GPU デュアルマイニング（`--co-coin`）に対応する高効率 NVIDIA CUDA マイナーです。Linux `x86_64`・HiveOS・Docker・Windows 10 / 11（`POWCOINS Desktop 2.3.4`）に対応し、GeForce RTX 50 / 40 / 30 および B200 / H200 / H100 / A100 をサポートします。
開発者手数料：Pearl（`PRL`）は **0.5%**、その他の対応マルチチェーン銘柄は **2.0%**。**[Web 設定ツール＆ベンチマーク (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[最新リリース](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. ダウンロード

| 環境 | パッケージ / イメージ | サイズ |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-2.3.4-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/xenith-2.3.4-linux-x86_64.tar.zst) · [ミラー](https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/install.sh) | 41.2 MiB |
| **HiveOS Custom Miner** | [`xenith-2.3.4.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/xenith-2.3.4.tar.gz) · [ミラー](https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4.tar.gz) | 49.5 MiB |
| **Docker・クラウド GPU** | `ghcr.io/aicoder-xx/xenith:2.3.4` · [クラウドテンプレート](../docker/templates/) | — |
| **Windows 10 / 11** | **POWCOINS Desktop 2.3.4 (`win64`)** インストーラーおよびポータブル ZIP（[GitHub Releases](https://github.com/AICoder-xx/xenith/releases/tag/v2.3.4) / [powcoins.ai/xenith](https://powcoins.ai/xenith)）。 | — |

<details>
<summary>SHA-256 チェックサム (v2.3.4)</summary>

```text
63c79a795fe3cde2c21b1c4e551e68b9130a927fa8b3d9d984bbba4422e32287  xenith-2.3.4-linux-x86_64.tar.zst
03777f029a20e8d7779d9ebab10a941fb7c6537c6820303d3d7c1aa447969329  xenith-2.3.4.tar.gz
b15080ae66c35bc4093a15fa61a8aa57a3ec42a17f6e88af5c1af5ea89425bbd  install.sh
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
- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4.tar.gz`
- **Hash algorithm**: `pearlhash` · **Miner name**: `xenith`
- **Template**: `%WAL%.%WORKER_NAME%` · **Pool URL**: `hk.pool.peryn.ai:3333`
- **Extra args**: `--auto-tune`（または `--rig-power-cap <W>`）

**Docker・クラウド GPU**（[Vast.ai](../docker/templates/vastai-template.json) · [RunPod](../docker/templates/runpod-template.json) · [Clore.ai](../docker/templates/clore-template.json)）：

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:2.3.4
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

## 5. 更新履歴 (v2.3.4)

- **Parano1d（`NOID` / Poseidon2b）`+3.39%` カーネル高速化＆ Epic Cash（`EPIC`）Stratum 互換強化**：Poseidon2b GPU スループットを向上し、`EpicCash/epic` 公式 Stratum 仕様（`pre_pow` ハッシュ、63 ビットマルチ GPU ノンス分割、`Epicbox` `address@domain#worker` ログイン、アイドル `keepalive`）に完全対応。ホスト・デバイス間の演算整合性検証と `4096` 文字ポスト量子ウォレット検証を追加。
- **外部 CDN 不要の Web コンソール（`--ui-console`）＆電力プロファイル（`--power-profile quiet|balanced|turbo`）**：`:4068/dashboard` でのリアルタイム監視・ライブ適用（`--live-apply`）および `--re-tune` / `--profit-scan` ダイジェストキャッシュ保護（`--bypass-tune-cache` で再計測）を追加。
- **電気代控除後の純利益スキャン（`--profit-scan [fast|deep]`、`--apply-scan`）**：クラッシュ再開対応のグリッド探索と定期再評価（`--reprice-interval`）を実装。
- **コア電圧・ファブリック・温度ファンカーブ制御**：`--core-mv`、`--undervolt-seek`、`--fabric-scale`、`--fabric-floor-mv`、`--fabric-cap-mhz`、`--sram-floor-mv`、`--thermal-fan 60C@25-75`、`--fan-response`、`--fault-trace` 障害解析を追加。
- **デスクトップ共存＆リージョン RTT 自動選別**：`--desktop-yield`、`--compute-quota`、`--vram-cap`、`--hold-mem-lock`、および `--region-rtt-rank`、`--primary-hold-sec`、`--cert-pin-first`、`--cert-pubkey-sha256` に対応。
- **34 GPU PoW 銘柄・同一 GPU 協調採掘（`--co-coin`）＆ `POWCOINS Desktop 2.3.4`（`win64`）**：手数料は Pearl（`PRL`）0.5%・対応アルトコイン 2.0%。既存の `/etc/xenith/config.json` や旧起動オプションとも後方互換（詳細は [PARAMETERS.md](./PARAMETERS.md)）。

## 6. サポート・ライセンス

- **動作環境**：Linux `x86_64`（`glibc >= 2.30`）はランタイム同梱のため Python・`zstd`・CUDA Toolkit の事前導入は不要です。
- **不具合報告**：OS/カーネル、GPU・ドライバーバージョン、接続先プール、`/var/log/xenith/miner.log`（HiveOS は `/var/log/miner/custom/xenith.log`）先頭約 40 行を添えてください。
- **ライセンス**：プロプライエタリバイナリ配布 — [LICENSE](../LICENSE) および [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md) をご覧ください。
