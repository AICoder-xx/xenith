[English](./README.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v1.0.1

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b)

Pearl(PRL)의 `pearlhash` 알고리즘에 맞춰 설계한 고효율 NVIDIA CUDA 채굴 프로그램입니다.

## v1.0.1 릴리스 주요 변경 사항

- NVML로 코어 및 메모리 클록 오프셋을 MHz 단위로 지정할 수 있습니다(`--coff`, `--moff`). `--oc-delay`로 적용을 늦추거나 `sudo /opt/xenith/bin/xenith --reset-oc`로 클록 잠금, 오프셋, 전력 제한을 초기화할 수 있습니다. 비정상 종료 또는 강제 종료 후에는 PCI 슬롯별로 기존 오프셋과 전력 제한을 복원합니다.
- RTX 50 시리즈에는 `--mclock 810`을 권장합니다. RTX 5080(GDDR7, 드라이버 595.99.02)에서 이 설정은 P5를 유지하고 코어 클록이 2800 MHz를 넘었습니다. `--mclock 405`를 적용하면 P8로 전환되어 코어 클록이 180 MHz로 떨어졌습니다. 405 MHz 메모리 잠금은 이를 지원하는 RTX 30, RTX 40, CMP 카드에서 전력을 더 줄일 때 사용할 수 있습니다.
- 상시 NVML 모니터링을 통해 TUI에서 코어 오프셋(`+coff`), 지원 카드의 메모리 온도, 카드별 재시작 횟수를 확인할 수 있습니다. `Pool credited estimate (1h/6h/24h)`는 세 구간의 풀 인정 해시레이트 추정치입니다. `--hashrate-avg`로 로컬 평균 구간을 조정할 수 있으며 기본값은 30초입니다.
- 장시간 실행 시 Stratum 소켓의 `SIGPIPE` 처리를 개선하여 스트림 종료 시 워커가 초기화되는 현상을 방지하고, 장기 풀 인정 해시레이트와 로컬 표시 간의 차이를 줄였습니다. 채굴기 6대·RTX 5080 총 32장(7.537 PH/s) 규모의 멀티 리그 연속 가동 검증에서 `SIGPIPE`, 워커 오류, 재시작은 모두 0건이었습니다.
- `--exit-on-error` 사용 시 워커 또는 GPU 오류는 `70`, 시작 시간 초과·워커 정지·드라이버 시간 초과는 `72`, GPU 누락은 `75`를 반환합니다. 시작 시 누락된 PCIe 카드를 표시하며 사용 가능한 GPU로 계속 동작할 수 있습니다. 카드별 설정 목록에서 `*`는 해당 위치를 건너뜁니다(예: `--coff '300,*,350'`).
- 경량 Docker 및 클라우드 컨테이너에서 `/etc/machine-id`가 없거나 작업 디렉터리가 `/tmp`인 경우에도 시작할 수 있습니다.

## 다운로드 및 SHA-256 검증

두 배포 경로에서 동일한 파일을 받을 수 있습니다. 각 압축 파일에는 개별 체크섬 파일도 제공됩니다.

[배포 페이지 및 설정 도구](https://powcoins.ai/xenith) · [GitHub 릴리스 v1.0.1](https://github.com/AICoder-xx/xenith/releases/tag/v1.0.1) · [체크섬 목록](./SHA256SUMS.txt)

| 파일 | POWCOINS 미러 | GitHub 릴리스 |
| --- | --- | --- |
| `xenith-1.0.1-linux-x86_64.tar.zst` | [다운로드](https://dl.powcoins.ai/xenith/v1.0.1/xenith-1.0.1-linux-x86_64.tar.zst) · [체크섬](https://dl.powcoins.ai/xenith/v1.0.1/xenith-1.0.1-linux-x86_64.tar.zst.sha256) | [다운로드](https://github.com/AICoder-xx/xenith/releases/download/v1.0.1/xenith-1.0.1-linux-x86_64.tar.zst) · [체크섬](https://github.com/AICoder-xx/xenith/releases/download/v1.0.1/xenith-1.0.1-linux-x86_64.tar.zst.sha256) |
| `xenith-1.0.1-hiveos.tar.gz` | [다운로드](https://dl.powcoins.ai/xenith/v1.0.1/xenith-1.0.1-hiveos.tar.gz) · [체크섬](https://dl.powcoins.ai/xenith/v1.0.1/xenith-1.0.1-hiveos.tar.gz.sha256) | [다운로드](https://github.com/AICoder-xx/xenith/releases/download/v1.0.1/xenith-1.0.1-hiveos.tar.gz) · [체크섬](https://github.com/AICoder-xx/xenith/releases/download/v1.0.1/xenith-1.0.1-hiveos.tar.gz.sha256) |
| `install.sh` | [다운로드](https://powcoins.ai/xenith/install.sh) | [다운로드](https://github.com/AICoder-xx/xenith/releases/download/v1.0.1/install.sh) |

| 파일 | 크기 | SHA-256 |
| --- | --- | --- |
| `xenith-1.0.1-linux-x86_64.tar.zst` | 188.9 MiB | `9fa1bfe42d3075c37ae00cb73a9e1cb980d64bcb7cfc33315c99c97e8af2e8d6` |
| `xenith-1.0.1-hiveos.tar.gz` | 210.4 MiB | `f8b96a09b5c41dc767e4e615eedef92fe421efe400c5ffc2e01bf7cd425cfc28` |
| `install.sh` | 997.8 KiB | `bb8e8c8588ef6e840928eab4177b23e9755c127813fc6e90be45be79197fd78b` |

파일 3개와 저장소의 체크섬 목록을 같은 디렉터리에 저장한 뒤 다음 명령을 실행하세요.

```sh
sha256sum -c SHA256SUMS.txt
```

## 빠른 시작

### 웹 설정 도구

풀 접속 지역과 TLS 사용 여부를 선택하고, 필요하면 클록 설정을 추가하세요. Linux 또는 HiveOS를 선택하면 설치 명령이나 플라이트 시트에 입력할 값을 복사할 수 있습니다. [설정 도구 열기](https://powcoins.ai/xenith)

### Linux 시스템 서비스(systemd)

`<YOUR_PRL_WALLET>`을 본인의 Pearl 공개 수령 주소로, `rig01`을 워커 이름으로 바꾸세요. 설치 프로그램은 `/etc/xenith/config.json`을 작성한 뒤 `xenith.service`를 시작하고 부팅 시 자동 실행도 활성화합니다.

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s -- \
  --algo pearlhash --url 'tls://hk.pool.peryn.ai:3443' \
  --url 'singapore.pool.peryn.ai:3333' --user '<YOUR_PRL_WALLET>' --worker 'rig01' --mclock 810

systemctl status xenith --no-pager
journalctl -u xenith -f
```

### 명령줄에서 직접 실행

처음 설치하는 시스템에서는 설치 프로그램과 Linux 압축 파일을 내려받아 체크섬을 검증하세요. 지갑을 지정하지 않고 로컬 파일을 설치한 후 바이너리를 포그라운드로 실행하면 풀 접속 및 셰어 승인 메시지를 터미널에서 확인할 수 있습니다.

```sh
sudo bash ./install.sh --archive ./xenith-1.0.1-linux-x86_64.tar.zst
sudo /opt/xenith/bin/xenith --algo pearlhash \
  --url 'tls://hk.pool.peryn.ai:3443' --url 'singapore.pool.peryn.ai:3333' \
  --user '<YOUR_PRL_WALLET>' --worker 'rig01' --pass 'x'
```

| 옵션 | 설명 |
| --- | --- |
| `--algo pearlhash` | PearlHash 알고리즘을 선택합니다. |
| `--url` | 기본 풀을 지정합니다. 우선순위에 따라 반복 입력하면 예비 풀을 등록할 수 있습니다. 암호화 연결에는 `tls://`를 사용합니다. |
| `--user` | Pearl 공개 수령 주소입니다. |
| `--worker` | 풀에 표시할 워커 이름입니다. |
| `--pass` | 풀 비밀번호입니다. 일반적으로 `x`를 사용합니다. |
| `--mclock` | 지원되는 카드에서 메모리 클록을 MHz 단위로 고정합니다. |
| `--cclock` | 지원되는 카드에서 코어 클록을 MHz 단위로 고정합니다. |
| `--coff`, `--moff` | 코어 및 메모리 클록 오프셋(MHz)입니다. 단일 값 또는 쉼표로 구분된 카드별 목록을 지정할 수 있습니다(`*`로 해당 위치 건너뛰기). |
| `--oc-delay` | 시작 후 클록과 전력 설정을 적용하기 전 대기 시간(초)입니다. |
| `--pl` | 보드 전력 상한(W)입니다. 클록과 전력을 변경하려면 `sudo` 및 NVIDIA 장치 관리 권한이 필요합니다. |
| `--reset-oc` | 클록 잠금, 오프셋, 전력 상한을 저장된 값 또는 드라이버 기본값으로 복원하고 종료합니다. |

**RTX 5080 설정 예시.** `--mclock 810 --pl 260 --coff 300`을 지정하면 전력 상한이 260 W, 코어 오프셋이 +300 MHz로 설정됩니다. 고클록 예시는 `--mclock 810 --cclock 2872 --coff 438 --pl 306`입니다. 카드별로 안정성을 확인하세요.

### HiveOS Custom Miner

플라이트 시트에서 코인 `PRL`과 지갑을 선택한 뒤 마이너를 **Custom**으로 지정하고 **Setup Miner Config**를 여세요(또는 아래 Flight Sheet JSON을 복사해 HiveOS **Flight Sheets → Import from Clipboard**로 바로 가져올 수 있습니다). 아래 값을 저장한 뒤 대상 채굴기에 시트를 적용하세요.

| 항목 | 입력값 |
| --- | --- |
| 마이너 이름(Miner name) | `xenith` |
| 설치 URL | `https://dl.powcoins.ai/xenith/v1.0.1/xenith-1.0.1-hiveos.tar.gz`(또는 GitHub 릴리스 URL) |
| 해시 알고리즘(Hash algorithm) | `pearlhash` |
| 지갑 및 워커 템플릿 | `%WAL%.%WORKER_NAME%` |
| 풀 URL | `hk.pool.peryn.ai:3333`, `singapore.pool.peryn.ai:3333`(TLS 연결은 `tls://hk.pool.peryn.ai:3443`) |
| 비밀번호(Pass) | `x` |
| 추가 인수(Extra config arguments) | RTX 50 시리즈에는 `--mclock 810`을 권장합니다. RTX 5080의 260 W 설정 예시는 `--mclock 810 --pl 260 --coff 300`입니다. 비워 두면 드라이버 기본값을 사용합니다. |

[가져오기용 Flight Sheet JSON 다운로드](./hiveos/pearl.json)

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

### 기존 Linux 서비스 업그레이드

`--user`를 생략하고 설치 프로그램을 다시 실행하면 기존 설정을 유지한 채 서비스를 재시작합니다.

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

## 지원 환경 및 개발 수수료

NVIDIA Ampere, Ada Lovelace, Blackwell 계열 GPU를 지원합니다. 대상 운영체제는 x86-64용 Ubuntu 20.04 / 22.04 / 24.04 LTS이며 HiveOS용 Custom Miner 패키지도 제공합니다. GPU 및 내장 CUDA 런타임과 호환되는 NVIDIA 드라이버가 필요합니다. 호스트의 glibc 요구 버전은 2.31 이상이며, 패키지 내 ELF 바이너리가 요구하는 glibc 심볼 버전은 최대 2.30입니다.

**0.5% 출시 기념 개발 수수료.** 현재 출시 프로모션 개발 수수료는 0.5%입니다(표준 수수료 상한 1.0%). 풀 수수료는 각 풀이 별도로 정합니다.

## 주요 기능

- **서로 다른 GPU 혼용.** 시작할 때 카드별 모델을 식별하고 각 카드에 맞는 커널과 작업 크기를 자동으로 선택합니다.
- **런타임 기본 제공.** 설치 프로그램에 압축 해제 도구가 들어 있으며, 패키지에 런타임을 포함합니다. Python, Docker, zstd, CUDA Toolkit을 따로 설치할 필요가 없습니다.
- **시작 시 무결성 검증.** 실행기는 구성 요소 목록의 Ed25519 서명을 확인하고 목록에 있는 파일의 해시를 대조합니다. 검증에 실패하면 종료 코드 `78`로 시작을 중단합니다.
- **메모리 클록과 전력 제한.** 한 명령으로 적용할 수 있습니다. Ctrl+C로 정상 종료하거나 서비스를 중지하면 프로그램이 제어하던 클록을 드라이버 기본값으로 복원합니다.

## Peryn 풀 실측 성능

사용자 순해시레이트는 Peryn 풀이 사용자에게 인정한 작업량을 경과 시간으로 나눈 값으로, 각 프로그램의 개발 수수료가 이미 반영되어 있습니다. 보드 전력 효율은 같은 작업량을 GPU 보드의 실측 소비 전력량으로 나눈 값입니다. Pearl에서 1 TH/s는 초당 10¹²회의 곱셈·누산 연산에 해당합니다.

RTX 5090(500 W)과 RTX 4090(450 W)에는 드라이버의 기본 P2 메모리 클록을 적용했습니다. 각 GPU에서 같은 카드를 사용해 실행 순서를 뒤집어 가며 8개 구간을 측정했습니다. 프로그램마다 카드별로 두 구간, 총 1,380초를 측정했습니다. RTX 5080은 전력 상한 260 W, 메모리 클록 810 MHz로 고정하고 Peryn 홍콩 풀에서 카드 네 장에 네 프로그램을 교대로 배정했습니다. 50분씩 네 차례 시험해 프로그램당 측정 시간은 약 200분입니다.

RTX 5080 네 장을 사용한 시험에는 Xenith의 Blackwell용 `sm_120a` 스캔 커널을 사용했습니다.

| GPU | 채굴 프로그램 | 개발 수수료 | 사용자 순해시레이트(TH/s) | 보드 전력 효율(TH/W) |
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

- **RTX 5090.** 측정 구간에서 Xenith가 두 지표 모두 1위를 기록했습니다. `OneZ***Miner`보다 순해시레이트는 16.1%, 보드 전력 효율은 17.0% 높았습니다.
- **RTX 4090.** 소수점 첫째 자리 기준으로 Xenith와 `OneZ***Miner`가 365.5 TH/s로 공동 1위였습니다. 평균 보드 전력은 415.5 W와 449.4 W로 33.9 W 차이였습니다. Xenith의 보드 전력 효율은 8.2% 높아 1위를 기록했습니다.
- **RTX 5080.** 이 비교에서 Xenith는 두 지표 모두 1위였으며, `OneZ***Miner`보다 순해시레이트는 10.8%, 보드 전력 효율은 10.5% 높았습니다.

그래프의 축은 GPU별로 다른 범위를 확대해 표시하며 ≈는 축 절단 표시입니다.

![GPU별 사용자 순해시레이트](./assets/benchmark-hashrate.png)

![GPU별 보드 전력 효율](./assets/benchmark-efficiency.png)

## 풀별 접속 설정

지역별 접속 예시입니다. 마지막 열은 실물 GPU에서 풀이 셰어를 승인한 연결 방식입니다. RTX 5090과 RTX 4090의 벤치마크에서는 Peryn에 TLS로 연결했고, 나머지 풀은 채굴 엔진 호환성 시험에서 확인했습니다.

| 풀 | 지역 호스트 | TCP 포트 | TLS 포트 | 셰어 승인 확인 |
| --- | --- | --- | --- | --- |
| [Peryn](https://peryn.ai/mine) | `hk.pool.peryn.ai` | 3333 | 3443 | TCP, TLS |
| [Kryptex](https://pool.kryptex.com/en/prl) | `prl-hk.kryptex.network` | 7048 | 8048 | TLS |
| [LuckyPool](https://pearl.luckypool.io/how-to-mine) | `pearl-hk.luckypool.io` | 3360 | 3360 | TCP |
| [HeroMiners](https://pearl.herominers.com/how-to-mine-pearl-prl/) | `hk.pearl.herominers.com` | 1200 | 1200 | TLS |
| [Pearl Fortune](https://github.com/pearlfortune/pearl-miner/blob/main/README.md) | `global.pearlfortune.org` | 8888 | 미확인 | TCP |
| [2Miners](https://prl.2miners.com/help) | `asia-prl.2miners.com` | 1818 | 11818 | TCP |

## 멀티 GPU 연속 가동 및 GPU OS

GPU 6장을 장착한 채굴기 연속 가동 검증(5초 간격, 총 1,441회 텔레메트리 표본)에서 워커 프로세스 재시작은 0회, NVIDIA Xid 오류는 0건이었으며 채굴 서비스의 스왑 사용량 최댓값은 0 MiB를 유지했습니다.

[GPU OS](https://powcoins.ai/xenith) 관리 에이전트에 채굴기를 등록하면 PC와 모바일 브라우저에서 채굴기를 원격 모니터링하고, 여러 워커의 풀을 일괄 전환하거나 3D 화면에서 개별 카드를 확인하고 튜닝할 수 있습니다. 콘솔은 풀 채굴 실적, 코인 시세, 소비 전력, 설정한 전기요금을 바탕으로 전기료를 차감한 예상 순수익을 갱신합니다. 자세한 내용은 공식 웹사이트 [powcoins.ai/xenith](https://powcoins.ai/xenith)에서 확인할 수 있습니다.

## 문제 보고

문제를 제보할 때는 운영체제 및 커널 버전, GPU 모델과 NVIDIA 드라이버 버전, 접속 풀, `xenith --dry-run` 출력(해당하는 경우), 그리고 `/var/log/xenith/miner.log`(HiveOS는 `/var/log/miner/custom/xenith.log`)의 처음 약 40줄을 함께 알려 주세요.

## 라이선스 및 서드파티 고지

Xenith는 독점 상용 바이너리로 배포됩니다. 사용 조건과 동봉된 구성 요소의 라이선스는 [LICENSE](./LICENSE)와 [서드파티 고지](./THIRD_PARTY_NOTICES.md)에서 확인할 수 있습니다.
