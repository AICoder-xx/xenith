[English](./README.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v1.0.0

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b)

Pearl（PRL）の `pearlhash` アルゴリズムに対応した、高効率の NVIDIA CUDA マイナーです。

## v1.0.0 リリースの主な内容

- `pearlhash` 専用 CUDA Tensor Core エンジンを搭載（Blackwell `sm_120a` で Tensor 稼働サイクル約 99.5%）、Ada Lovelace および Ampere 世代のネイティブカーネルも同梱
- Peryn プール実測の実効ハッシュレート（0.5% 手数料控除後）：RTX 5090 **443.8 TH/s**（0.894 TH/W）、RTX 4090 **365.5 TH/s**（平均 415.5 W で 0.880 TH/W）、RTX 5080 **227.8 TH/s**（260 W / 810 MHz で 0.884 TH/W）
- `--mclock`、`--cclock`、`--pl` は変更前の GPU 状態をディスクに記録し、ハードウェアの `[min, max]` 範囲内に電力上限を収め、`SIGINT` / `SIGTERM` や再起動復旧時にドライバーの既定クロックへ復元
- 異なる GPU を混載したリグでも起動時にカード別の最適カーネルとバッチサイズを自動選択し、単一デーモン・`:4068` 監視ポートで統合管理（スキップされたカードは起動ログに明記）
- Linux x86-64 / HiveOS 向けの自己完結型ランタイム（`glibc >= 2.31`、ELF シンボル `<= 2.30`）により、Python、Docker、`zstd`、CUDA Toolkit の事前導入なしで稼働
- 起動時に Ed25519 署名付きマニフェストと各コンポーネントを検証し、改ざん検知時は終了コード `78` で停止
- Peryn、Kryptex、LuckyPool、HeroMiners、Pearl Fortune、2Miners での Stratum TCP/TLS シェア受理と主・予備プールの自動フェイルオーバーを実機確認済み
- リリース記念開発手数料 **0.5%**（署名スケジュールにより `0.25%–1.0%` に制限）

## 対応環境と開発手数料

NVIDIA Ampere、Ada Lovelace、Blackwell 世代の GPU に対応しています。対象 OS は x86-64 版 Ubuntu 20.04 / 22.04 / 24.04 LTS と HiveOS です。HiveOS 向けには Custom Miner パッケージを配布しています。ホストには GPU と同梱 CUDA ランタイムに対応する NVIDIA ドライバー、および glibc 2.31 以降が必要です。同梱 ELF バイナリが要求する glibc シンボルのバージョンは最大 2.30 です。

**0.5% リリース記念特別手数料。** 内蔵の料率表では、キャンペーン終了後の標準開発手数料は 1.0% です。クライアントは料率更新の署名を検証し、適用可能な範囲を 0.25%～1.0% に制限します。プール手数料は各プールが別途定めます。

## 主な機能

- **異なる GPU を混載可能。** 起動時にカードごとの型番を識別し、対応するカーネルと処理単位の大きさを自動選択します。
- **ランタイムを同梱。** インストーラーには展開ツールが組み込まれています。Python、Docker、zstd、CUDA Toolkit を個別にインストールする必要はありません。
- **起動時の整合性検証。** ランチャーはファイル一覧の Ed25519 署名と、一覧に含まれる各ファイルのハッシュを照合します。検証に失敗すると終了コード `78` で起動を中止します。
- **メモリクロックと電力上限。** ひとつのコマンドで設定できます。Ctrl+C またはサービス停止で正常終了すると、マイナーが制御したクロックをドライバーの既定値に戻します。

## Peryn プールでの実測

実効ハッシュレートは、Peryn が利用者に計上した仕事量を経過時間で割った値で、各マイナーの開発手数料を反映しています。ボードの実効電力効率は、同じ仕事量を GPU ボードの実測消費電力量で割った値です。Pearl の換算では 1 TH/s は毎秒 10¹² 回の積和演算に相当します。

RTX 5090（500 W）と RTX 4090（450 W）ではドライバーの P2 既定メモリクロックを使用しました。各 GPU で実行順を反転させながら同じカードで計 8 区間測定し、各マイナーの測定時間はカードごとに 2 区間、計 1,380 秒です。RTX 5080（電力上限 260 W、メモリクロック 810 MHz 固定）では Peryn 香港に接続し、4 枚のカードの間で 4 製品を入れ替えて 50 分ずつ計 4 ラウンド測定しました。製品ごとの測定時間は約 200 分です。

RTX 5080 を 4 枚使った測定では、Xenith 1.0.0 と同じ `sm_120a` スキャンカーネルを使用しました。この設定での最終署名済み配布パッケージの個別再測定は行っていません。

| GPU | マイナー | 開発手数料 | 実効ハッシュレート（TH/s） | ボードの実効電力効率（TH/W） |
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

- **RTX 5090。** 測定期間中、Xenith は両指標で首位でした。`OneZ***Miner` に比べ、実効ハッシュレートは 16.1%、ボードの実効電力効率は 17.0% 上回りました。
- **RTX 4090。** 小数第 1 位までの実効ハッシュレートは Xenith と `OneZ***Miner` が 365.5 TH/s で同率首位でした。平均ボード電力はそれぞれ 415.5 W と 449.4 W で、差は 33.9 W です。Xenith のボード電力効率は 8.2% 高く、首位でした。
- **RTX 5080。** この比較では Xenith が両指標で首位となり、`OneZ***Miner` に対し実効ハッシュレートで 10.8%、ボードの実効電力効率で 10.5% 上回りました。

各 GPU の軸は個別に拡大しており、≈ は軸の省略を表します。

![GPU 別の実効ハッシュレート](./assets/benchmark-hashrate.png)

![GPU 別のボード電力効率](./assets/benchmark-efficiency.png)

## ダウンロードと SHA-256 の照合

いずれの配布元からも同一のファイルを取得できます。各アーカイブには個別のチェックサムファイルも用意しています。

[配布ページ・設定ツール](https://powcoins.ai/xenith) · [GitHub リリース v1.0.0](https://github.com/AICoder-xx/xenith/releases/tag/v1.0.0) · [チェックサム一覧](./SHA256SUMS.txt)

| ファイル | POWCOINS ミラー | GitHub リリース |
| --- | --- | --- |
| `xenith-1.0.0-linux-x86_64.tar.zst` | [ダウンロード](https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-linux-x86_64.tar.zst) · [チェックサム](https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-linux-x86_64.tar.zst.sha256) | [ダウンロード](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-linux-x86_64.tar.zst) · [チェックサム](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-linux-x86_64.tar.zst.sha256) |
| `xenith-1.0.0-hiveos.tar.gz` | [ダウンロード](https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-hiveos.tar.gz) · [チェックサム](https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-hiveos.tar.gz.sha256) | [ダウンロード](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-hiveos.tar.gz) · [チェックサム](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-hiveos.tar.gz.sha256) |
| `install.sh` | [ダウンロード](https://powcoins.ai/xenith/install.sh) | [ダウンロード](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/install.sh) |

| ファイル | SHA-256 |
| --- | --- |
| `xenith-1.0.0-linux-x86_64.tar.zst` | `056fe2be81b6656fd46ae857c826d7897a3f00a1deca0077573869f442e1e5b0` |
| `xenith-1.0.0-hiveos.tar.gz` | `0aa50fe913f03ab9f097b9a1091c3d17a061e3e336e62ce5fc342818b40515bc` |
| `install.sh` | `cddcb097d4e068b952cf2c383922c7c80ea5b6a70be788db7671eecee8d2626f` |

3 つのファイルとリポジトリのチェックサム一覧を同じディレクトリに保存し、次のコマンドで照合してください。

```sh
sha256sum -c SHA256SUMS.txt
```

## クイックスタート

### Web 設定ツール

プールの接続先、TLS の有無、必要に応じてクロック設定を選びます。Linux または HiveOS を選択し、表示されたコマンドまたは Flight Sheet の項目をコピーしてください。[設定ツールを開く](https://powcoins.ai/xenith)

### Linux のシステムサービス（systemd）

`<YOUR_PRL_WALLET>` をご自身の Pearl 受取アドレスに、`rig01` をリグのワーカー名に置き換えてください。インストーラーが `/etc/xenith/config.json` を作成し、`xenith.service` を起動して自動起動も有効にします。

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s -- \
  --algo pearlhash --url 'tls://hk.pool.peryn.ai:3443' \
  --url 'singapore.pool.peryn.ai:3333' --user '<YOUR_PRL_WALLET>' --worker 'rig01' --mclock 810

systemctl status xenith --no-pager
journalctl -u xenith -f
```

### HiveOS Custom Miner

Flight Sheet で `PRL` と受取ウォレットを選び、マイナーを **Custom** にして **Setup Miner Config** を開きます（または下の Flight Sheet JSON をコピーし、HiveOS の **Flight Sheets → Import from Clipboard** で一括インポートできます）。各項目を保存し、対象のリグに Flight Sheet を適用してください。

| 項目 | 設定値 |
| --- | --- |
| マイナー名（Miner name） | `xenith` |
| インストール URL | `https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-hiveos.tar.gz` |
| アルゴリズム（Hash algorithm） | `pearlhash` |
| ウォレットとワーカーのテンプレート | `%WAL%.%WORKER_NAME%` |
| プール URL | `tls://hk.pool.peryn.ai:3443` |
| パスワード（Pass） | `x` |
| 追加引数（Extra config arguments） | RTX 30/40/50 共通で発熱・電力を抑える `--mclock 810` を推奨します（RTX 5080 高効率設定は `--mclock 810 --pl 260`、空欄でドライバー既定値）。 |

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

### コマンドラインから直接起動

新規のホストではインストーラーと Linux アーカイブをダウンロードして照合します。ウォレットを指定せずにローカルのアーカイブをインストールし、バイナリをフォアグラウンドで実行すると、プール接続やシェアの受理状況を端末で確認できます。

```sh
sudo bash ./install.sh --archive ./xenith-1.0.0-linux-x86_64.tar.zst
/opt/xenith/bin/xenith --algo pearlhash \
  --url 'tls://hk.pool.peryn.ai:3443' --url 'singapore.pool.peryn.ai:3333' \
  --user '<YOUR_PRL_WALLET>' --worker 'rig01' --pass 'x'
```

| オプション | 用途 |
| --- | --- |
| `--algo pearlhash` | PearlHash アルゴリズムを指定します。 |
| `--url` | 最初のプールを指定します。繰り返し指定すると優先順に予備プールを登録できます。暗号化接続には `tls://` を使用します。 |
| `--user` | Pearl の公開受取アドレス。 |
| `--worker` | プールに表示するワーカー名。 |
| `--pass` | プールのパスワード。通常は `x` です。 |
| `--mclock` | 対応するカードのメモリクロックを MHz 単位で固定します。 |
| `--pl` | ボードの電力上限（W）。クロックと電力の変更には NVIDIA デバイスの管理権限が必要です。 |

## プール別の接続設定

各地域の接続例を示します。右端の列は実機 GPU でシェアが受理された接続方式です。RTX 5090 と RTX 4090 の v1.0.0 ベンチマークでは Peryn に TLS で接続し、他のプールはマイニングエンジンの互換性試験で確認しました。

| プール | 接続ホスト | TCP ポート | TLS ポート | シェア受理を確認 |
| --- | --- | --- | --- | --- |
| [Peryn](https://peryn.ai/mine) | `hk.pool.peryn.ai` | 3333 | 3443 | TCP, TLS |
| [Kryptex](https://pool.kryptex.com/en/prl) | `prl-hk.kryptex.network` | 7048 | 8048 | TLS |
| [LuckyPool](https://pearl.luckypool.io/how-to-mine) | `pearl-hk.luckypool.io` | 3360 | 3360 | TCP |
| [HeroMiners](https://pearl.herominers.com/how-to-mine-pearl-prl/) | `hk.pearl.gfwroute.com` | 1200 | 1200 | TLS |
| [Pearl Fortune](https://github.com/pearlfortune/pearl-miner/blob/main/README.md) | `global.pearlfortune.org` | 8888 | 未確認 | TCP |
| [2Miners](https://prl.2miners.com/help) | `asia-prl.2miners.com` | 1818 | 11818 | TCP |

## 6 GPU 構成での連続運転と GPU OS

6 GPU 搭載のリグ 1 台でマイニングエンジンを 2 時間連続運転しました。ワーカープロセスの再起動は 0 回、NVIDIA Xid エラーは 0 件でした。マイナーサービスのスワップ使用量は 5 秒間隔で 1,441 回測定し、最大値は 0 MiB でした。

GPU OS の管理エージェントにリグを登録すると、パソコンやスマートフォンのブラウザーからリグを遠隔監視し、複数ワーカーのプールを一括で切り替えたり、3D ビューで個々のカードを確認・調整したりできます。プールの採掘実績、通貨レート、消費電力、設定した電気料金から、電気代を差し引いた推定純収益を随時確認できます。

## 不具合の報告

不具合を報告する際は、OS とカーネルのバージョン、GPU 型番と NVIDIA ドライバーのバージョン、接続先プール、`xenith --dry-run` の出力（該当する場合）、および `/var/log/xenith/miner.log`（HiveOS では `/var/log/miner/custom/xenith.log`）の先頭 40 行前後を添えてください。

## ライセンスと第三者ソフトウェア

Xenith はプロプライエタリな商用バイナリとして配布しています。利用条件と同梱コンポーネントのライセンスは [LICENSE](./LICENSE) と [第三者ソフトウェアに関する表記](./THIRD_PARTY_NOTICES.md) をご覧ください。
