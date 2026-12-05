[English](./README.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v1.0.0

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b)

Pearl(PRL)의 `pearlhash` 알고리즘에 맞춰 설계한 고효율 NVIDIA CUDA 채굴 프로그램입니다.

## v1.0.0 릴리스 주요 변경 사항

- `pearlhash` 전용 CUDA Tensor Core 엔진 탑재(Blackwell `sm_120a` 기준 Tensor 활성 사이클 약 99.5%), Ada Lovelace 및 Ampere 아키텍처 네이티브 커널 포함
- Peryn 풀 실측 사용자 순해시레이트(0.5% 출시 수수료 차감 후): RTX 5090 **443.8 TH/s**(0.894 TH/W), RTX 4090 **365.5 TH/s**(평균 415.5 W 기준 0.880 TH/W), RTX 5080 **227.8 TH/s**(260 W / 810 MHz 기준 0.884 TH/W)
- `--mclock`, `--cclock`, `--pl`은 변경 전 GPU 상태를 디스크에 기록하고 하드웨어 `[min, max]` 범위로 전력 제한을 안전하게 보정하며, `SIGINT` / `SIGTERM` 종료나 재시작 복구 시 드라이버 기본 클록으로 복원
- 서로 다른 GPU를 혼용한 채굴기에서도 시작 시 카드별 최적 커널과 배치 크기를 자동 배정하여 단일 데몬 및 `:4068` 텔레메트리 포트로 통합 운영(제외된 카드는 시작 로그에 표시)
- 자체 포함된 Linux x86-64 및 HiveOS 런타임(`glibc >= 2.31`, ELF 심볼 `<= 2.30`)으로 Python, Docker, `zstd`, CUDA Toolkit 별도 설치 없이 바로 실행
- 시작 시 Ed25519 서명 매니페스트와 번들 구성 요소를 검증하며 변조 감지 시 종료 코드 `78`로 즉시 중단
- Peryn, Kryptex, LuckyPool, HeroMiners, Pearl Fortune, 2Miners에서 Stratum TCP/TLS 셰어 승인 및 주·예비 풀 자동 페일오버 실기 검증 완료
- 출시 기념 개발 수수료 **0.5%**(서명 스케줄을 통해 `0.25%–1.0%` 범위로 제한)

## 지원 환경 및 개발 수수료

NVIDIA Ampere, Ada Lovelace, Blackwell 계열 GPU를 지원합니다. 대상 운영체제는 x86-64용 Ubuntu 20.04 / 22.04 / 24.04 LTS이며 HiveOS용 Custom Miner 패키지도 제공합니다. GPU 및 내장 CUDA 런타임과 호환되는 NVIDIA 드라이버가 필요합니다. 호스트의 glibc 요구 버전은 2.31 이상이며, 패키지 내 ELF 바이너리가 요구하는 glibc 심볼 버전은 최대 2.30입니다.

**0.5% 출시 기념 프로모션 수수료.** 기본 수수료 일정에 따라 프로모션이 끝나면 표준 개발 수수료 1.0%가 적용됩니다. 클라이언트는 수수료 설정을 갱신할 때 서명을 검증하며, 허용 범위는 0.25%~1.0%입니다. 풀 수수료는 각 풀이 별도로 정합니다.

## 주요 기능

- **서로 다른 GPU 혼용.** 시작할 때 카드별 모델을 식별하고 각 카드에 맞는 커널과 작업 크기를 자동으로 선택합니다.
- **런타임 기본 제공.** 설치 프로그램에 압축 해제 도구가 들어 있으며, 패키지에 런타임을 포함합니다. Python, Docker, zstd, CUDA Toolkit을 따로 설치할 필요가 없습니다.
- **시작 시 무결성 검증.** 실행기는 구성 요소 목록의 Ed25519 서명을 확인하고 목록에 있는 파일의 해시를 대조합니다. 검증에 실패하면 종료 코드 `78`로 시작을 중단합니다.
- **메모리 클록과 전력 제한.** 한 명령으로 적용할 수 있습니다. Ctrl+C로 정상 종료하거나 서비스를 중지하면 프로그램이 제어하던 클록을 드라이버 기본값으로 복원합니다.

## Peryn 풀 실측 성능

사용자 순해시레이트는 Peryn 풀이 사용자에게 인정한 작업량을 경과 시간으로 나눈 값으로, 각 프로그램의 개발 수수료가 이미 반영되어 있습니다. 보드 전력 효율은 같은 작업량을 GPU 보드의 실측 소비 전력량으로 나눈 값입니다. Pearl에서 1 TH/s는 초당 10¹²회의 곱셈·누산 연산에 해당합니다.

RTX 5090(500 W)과 RTX 4090(450 W)에는 드라이버의 기본 P2 메모리 클록을 적용했습니다. 각 GPU에서 같은 카드를 사용해 실행 순서를 뒤집어 가며 8개 구간을 측정했습니다. 프로그램마다 카드별로 두 구간, 총 1,380초를 측정했습니다. RTX 5080은 전력 상한 260 W, 메모리 클록 810 MHz로 고정하고 Peryn 홍콩 풀에서 카드 네 장에 네 프로그램을 교대로 배정했습니다. 50분씩 네 차례 시험해 프로그램당 측정 시간은 약 200분입니다.

RTX 5080 네 장을 사용한 시험에는 Xenith 1.0.0과 동일한 `sm_120a` 스캔 커널을 사용했습니다. 최종 서명 배포 패키지는 이 설정에서 별도로 재측정하지 않았습니다.

| GPU | 채굴 프로그램 | 개발 수수료 | 사용자 순해시레이트(TH/s) | 보드 전력 효율(TH/W) |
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

- **RTX 5090.** 측정 구간에서 Xenith가 두 지표 모두 1위를 기록했습니다. `OneZ***Miner`보다 순해시레이트는 16.1%, 보드 전력 효율은 17.0% 높았습니다.
- **RTX 4090.** 소수점 첫째 자리 기준으로 Xenith와 `OneZ***Miner`가 365.5 TH/s로 공동 1위였습니다. 평균 보드 전력은 415.5 W와 449.4 W로 33.9 W 차이였습니다. Xenith의 보드 전력 효율은 8.2% 높아 1위를 기록했습니다.
- **RTX 5080.** 이 비교에서 Xenith는 두 지표 모두 1위였으며, `OneZ***Miner`보다 순해시레이트는 10.8%, 보드 전력 효율은 10.5% 높았습니다.

그래프의 축은 GPU별로 다른 범위를 확대해 표시하며 ≈는 축 절단 표시입니다.

![GPU별 사용자 순해시레이트](./assets/benchmark-hashrate.png)

![GPU별 보드 전력 효율](./assets/benchmark-efficiency.png)

## 다운로드 및 SHA-256 검증

두 배포 경로에서 동일한 파일을 받을 수 있습니다. 각 압축 파일에는 개별 체크섬 파일도 제공됩니다.

[배포 페이지 및 설정 도구](https://powcoins.ai/xenith) · [GitHub 릴리스 v1.0.0](https://github.com/AICoder-xx/xenith/releases/tag/v1.0.0) · [체크섬 목록](./SHA256SUMS.txt)

| 파일 | POWCOINS 미러 | GitHub 릴리스 |
| --- | --- | --- |
| `xenith-1.0.0-linux-x86_64.tar.zst` | [다운로드](https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-linux-x86_64.tar.zst) · [체크섬](https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-linux-x86_64.tar.zst.sha256) | [다운로드](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-linux-x86_64.tar.zst) · [체크섬](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-linux-x86_64.tar.zst.sha256) |
| `xenith-1.0.0-hiveos.tar.gz` | [다운로드](https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-hiveos.tar.gz) · [체크섬](https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-hiveos.tar.gz.sha256) | [다운로드](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-hiveos.tar.gz) · [체크섬](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/xenith-1.0.0-hiveos.tar.gz.sha256) |
| `install.sh` | [다운로드](https://powcoins.ai/xenith/install.sh) | [다운로드](https://github.com/AICoder-xx/xenith/releases/download/v1.0.0/install.sh) |

| 파일 | SHA-256 |
| --- | --- |
| `xenith-1.0.0-linux-x86_64.tar.zst` | `056fe2be81b6656fd46ae857c826d7897a3f00a1deca0077573869f442e1e5b0` |
| `xenith-1.0.0-hiveos.tar.gz` | `0aa50fe913f03ab9f097b9a1091c3d17a061e3e336e62ce5fc342818b40515bc` |
| `install.sh` | `cddcb097d4e068b952cf2c383922c7c80ea5b6a70be788db7671eecee8d2626f` |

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

### HiveOS Custom Miner

플라이트 시트에서 코인 `PRL`과 지갑을 선택한 뒤 마이너를 **Custom**으로 지정하고 **Setup Miner Config**를 여세요(또는 아래 Flight Sheet JSON을 복사해 HiveOS **Flight Sheets → Import from Clipboard**로 바로 가져올 수 있습니다). 아래 값을 저장한 뒤 대상 채굴기에 시트를 적용하세요.

| 항목 | 입력값 |
| --- | --- |
| 마이너 이름(Miner name) | `xenith` |
| 설치 URL | `https://dl.powcoins.ai/xenith/v1.0.0/xenith-1.0.0-hiveos.tar.gz` |
| 해시 알고리즘(Hash algorithm) | `pearlhash` |
| 지갑 및 워커 템플릿 | `%WAL%.%WORKER_NAME%` |
| 풀 URL | `tls://hk.pool.peryn.ai:3443` |
| 비밀번호(Pass) | `x` |
| 추가 인수(Extra config arguments) | 발열과 유휴 전력을 줄이기 위해 RTX 30/40/50 공통으로 `--mclock 810`을 권장합니다(RTX 5080 고효율 설정은 `--mclock 810 --pl 260`, 비워 두면 드라이버 기본값 사용). |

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

### 명령줄에서 직접 실행

처음 설치하는 시스템에서는 설치 프로그램과 Linux 압축 파일을 내려받아 체크섬을 검증하세요. 지갑을 지정하지 않고 로컬 파일을 설치한 후 바이너리를 포그라운드로 실행하면 풀 접속 및 셰어 승인 메시지를 터미널에서 확인할 수 있습니다.

```sh
sudo bash ./install.sh --archive ./xenith-1.0.0-linux-x86_64.tar.zst
/opt/xenith/bin/xenith --algo pearlhash \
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
| `--pl` | 보드 전력 상한(W)입니다. 클록과 전력을 변경하려면 NVIDIA 장치 관리 권한이 필요합니다. |

## 풀별 접속 설정

지역별 접속 예시입니다. 마지막 열은 실물 GPU에서 풀이 셰어를 승인한 연결 방식입니다. RTX 5090과 RTX 4090의 v1.0.0 벤치마크에서는 Peryn에 TLS로 연결했고, 나머지 풀은 채굴 엔진 호환성 시험에서 확인했습니다.

| 풀 | 지역 호스트 | TCP 포트 | TLS 포트 | 셰어 승인 확인 |
| --- | --- | --- | --- | --- |
| [Peryn](https://peryn.ai/mine) | `hk.pool.peryn.ai` | 3333 | 3443 | TCP, TLS |
| [Kryptex](https://pool.kryptex.com/en/prl) | `prl-hk.kryptex.network` | 7048 | 8048 | TLS |
| [LuckyPool](https://pearl.luckypool.io/how-to-mine) | `pearl-hk.luckypool.io` | 3360 | 3360 | TCP |
| [HeroMiners](https://pearl.herominers.com/how-to-mine-pearl-prl/) | `hk.pearl.gfwroute.com` | 1200 | 1200 | TLS |
| [Pearl Fortune](https://github.com/pearlfortune/pearl-miner/blob/main/README.md) | `global.pearlfortune.org` | 8888 | 미확인 | TCP |
| [2Miners](https://prl.2miners.com/help) | `asia-prl.2miners.com` | 1818 | 11818 | TCP |

## GPU 6장 연속 가동 시험과 GPU OS

GPU 6장을 장착한 채굴기 한 대에서 채굴 엔진을 2시간 연속 가동했습니다. 워커 프로세스 재시작은 0회, NVIDIA Xid 오류는 0건이었습니다. 5초 간격으로 수집한 1,441개 표본에서 채굴 서비스의 스왑 사용량 최댓값은 0 MiB였습니다.

GPU OS 관리 에이전트에 채굴기를 등록하면 PC와 모바일 브라우저에서 채굴기를 원격 모니터링하고, 여러 워커의 풀을 일괄 전환하거나 3D 화면에서 개별 카드를 확인하고 튜닝할 수 있습니다. 콘솔은 풀 채굴 실적, 코인 시세, 소비 전력, 설정한 전기요금을 바탕으로 전기료를 차감한 예상 순수익을 갱신합니다.

## 문제 보고

문제를 제보할 때는 운영체제 및 커널 버전, GPU 모델과 NVIDIA 드라이버 버전, 접속 풀, `xenith --dry-run` 출력(해당하는 경우), 그리고 `/var/log/xenith/miner.log`(HiveOS는 `/var/log/miner/custom/xenith.log`)의 처음 약 40줄을 함께 알려 주세요.

## 라이선스 및 서드파티 고지

Xenith는 독점 상용 바이너리로 배포됩니다. 사용 조건과 동봉된 구성 요소의 라이선스는 [LICENSE](./LICENSE)와 [서드파티 고지](./THIRD_PARTY_NOTICES.md)에서 확인할 수 있습니다.
