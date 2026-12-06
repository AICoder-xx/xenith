[English](./README.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v1.1.1

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

**Pearl(`PRL` / `pearlhash`)** 채굴을 위한 고효율 NVIDIA CUDA 마이너입니다. **Linux `x86_64`**, **HiveOS**, **Docker** 환경을 지원하며 **GeForce RTX 50 / 40 / 30** 및 **B200 / H200 / H100 / A100** GPU에서 동작합니다.

> **웹 설정 도구:** **[powcoins.ai/xenith](https://powcoins.ai/xenith)** 에서 풀과 튜닝 옵션을 선택해 Linux, HiveOS, Docker 실행 명령을 바로 생성할 수 있습니다.

## 1. 다운로드 (운영체제별 선택)

| 플랫폼 / 환경 | 다운로드 파일 / 이미지 | 크기 | SHA-256 |
| :--- | :--- | :--- | :--- |
| **Linux (`x86_64`)**<br>Ubuntu 20.04+ / Debian | [`xenith-1.1.1-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.1/xenith-1.1.1-linux-x86_64.tar.zst) · [미러](https://dl.powcoins.ai/xenith/v1.1.1/xenith-1.1.1-linux-x86_64.tar.zst) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.1/xenith-1.1.1-linux-x86_64.tar.zst.sha256)<br>자동 설치 스크립트: [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.1/install.sh) · [미러](https://powcoins.ai/xenith/install.sh) | 175.2 MiB<br>999.7 KiB | `7f034868629d91c90314ad73fb6c7d8746d0b2820279719e18659def5490d7e3`<br>`ef84f1eb1b8215e349a16b3285991fe631b9480187570fb000b3718e9e86e6da` |
| **HiveOS**<br>Custom Miner | [`xenith-1.1.1.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.1/xenith-1.1.1.tar.gz) · [미러](https://dl.powcoins.ai/xenith/v1.1.1/xenith-1.1.1.tar.gz) · [`.sha256`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.1/xenith-1.1.1.tar.gz.sha256)<br>*(HiveOS `custom-get` 규격에 맞춘 `xenith-1.1.1.tar.gz` 파일명)* | 197.6 MiB | `48d2bab94727735292c15bfae03b8dcba9316c41be1b44b624e6b99f7af215a2` |
| **Docker 및 클라우드 GPU**<br>Vast.ai / RunPod / Clore | `ghcr.io/aicoder-xx/xenith:1.1.1` · [클라우드 템플릿](./docker/templates/) | — | `ca55a9276b7308e86410d1211e10d1c607c26aac546e8282aa0dc652de0c095e` |
| **Windows 10 / 11** | 단독 `.exe` 미제공 — 기본 Windows NVIDIA 드라이버 설치 후 **WSL2 (Ubuntu)** 또는 Docker Desktop에서 Linux 버전을 실행하세요. | — | — |

체크섬 검증([SHA256SUMS.txt](./SHA256SUMS.txt)): `sha256sum -c SHA256SUMS.txt`

## 2. 빠른 시작

### Linux 시스템 서비스 (`systemd`)

`<YOUR_PRL_WALLET>`을 Pearl 수령 주소로, `rig01`을 워커 이름으로 바꿔 실행하세요:

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s -- \
  --algo pearlhash --url 'tls://hk.pool.peryn.ai:3443' \
  --url 'singapore.pool.peryn.ai:3333' --user '<YOUR_PRL_WALLET>' --worker 'rig01' \
  --auto-tune

systemctl status xenith --no-pager
journalctl -u xenith -f
```

**기존 Linux 서비스 업그레이드** (`/etc/xenith/config.json` 유지):

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

### HiveOS Custom Miner

**Flight Sheets → Custom → Setup Miner Config**를 열거나 [hiveos/pearl.json](./hiveos/pearl.json)을 클립보드에서 가져오세요:

| 항목 | 입력값 |
| :--- | :--- |
| **Miner name** | `xenith` |
| **Installation URL** | `https://dl.powcoins.ai/xenith/v1.1.1/xenith-1.1.1.tar.gz` (또는 GitHub 릴리스 URL) |
| **Hash algorithm** | `pearlhash` |
| **Wallet & worker template** | `%WAL%.%WORKER_NAME%` |
| **Pool URL** | `hk.pool.peryn.ai:3333`, `singapore.pool.peryn.ai:3333` (TLS는 `tls://hk.pool.peryn.ai:3443`) |
| **Pass** | `x` |
| **Extra config arguments** | `--auto-tune` (수동 예시: `--mclock 810 --pl 260 --coff 300`) |

<details>
<summary><b>클릭하여 가져오기용 HiveOS Flight Sheet JSON 펼치기</b></summary>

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
        "install_url": "https://dl.powcoins.ai/xenith/v1.1.1/xenith-1.1.1.tar.gz",
        "user_config": "--mclock 810"
      },
      "pool_geo": []
    }
  ]
}
```

</details>

### Docker 및 클라우드 GPU (Vast.ai / RunPod / Clore)

```sh
docker run -d --name xenith --restart unless-stopped --gpus all \
  -e WALLET='<YOUR_PRL_WALLET>' \
  -e WORKER='auto' \
  -e POOL='tls://hk.pool.peryn.ai:3443' \
  -e BACKUP_POOL='singapore.pool.peryn.ai:3333' \
  -e AUTO_TUNE='1' \
  ghcr.io/aicoder-xx/xenith:1.1.1
```

원클릭 템플릿: [Vast.ai](./docker/templates/vastai-template.json) · [RunPod](./docker/templates/runpod-template.json) · [Clore.ai](./docker/templates/clore-template.json)

### 명령줄 직접 실행 및 주요 옵션

```sh
sudo bash ./install.sh --archive ./xenith-1.1.1-linux-x86_64.tar.zst
sudo /opt/xenith/bin/xenith --algo pearlhash \
  --url 'tls://hk.pool.peryn.ai:3443' --url 'singapore.pool.peryn.ai:3333' \
  --user '<YOUR_PRL_WALLET>' --worker 'rig01' --pass 'x' --auto-tune
```

| 옵션 | 설명 |
| :--- | :--- |
| `--url` | 풀 주소 (반복 입력 시 예비 풀 등록, `tls://`로 암호화 연결). |
| `--user` / `--worker` / `--pass` | Pearl 수령 주소, 워커 이름, 풀 비밀번호 (기본값 `x`). |
| `--auto-tune` / `--re-tune` | 카드별 실리콘 자동 튜닝 (`/etc/xenith/autotune.json` 캐시 저장); `--re-tune`으로 재보정. |
| `--tune-mode` | `efficiency`(기본값), `cap`(`--rig-power-cap <W>` 함께 사용), 또는 `profit`(`--elec-price`, `--revenue-per-th-day` 함께 사용). |
| `--temp-target` / `--mem-temp-target` | 코어 상한 온도(`°C`, 기본 `83`) 및 GDDR6X/GDDR7 메모리 상한 온도(`°C`, 기본 `95`). |
| `--mclock` / `--cclock` | 메모리·코어 클록 고정 (MHz, RTX 50은 `--mclock 810` 권장). |
| `--coff` / `--moff` / `--pl` | 코어/메모리 오프셋(MHz, `*`로 카드 건너뛰기) 및 전력 상한(W). `sudo` 필요. |
| `--oc-delay` / `--reset-oc` | 시작 후 적용 대기 시간(초), 또는 클록·전력 상한 초기화 후 종료. |

## 3. 벤치마크

### Peryn 풀 실측 비교

각 마이너의 개발 수수료가 반영된 Peryn 풀 인정 해시레이트 및 보드 전력 효율입니다:

| GPU | 채굴 프로그램 | 개발 수수료 | 사용자 순해시레이트(TH/s) | 보드 전력 효율(TH/W) |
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

![GPU별 사용자 순해시레이트](./assets/benchmark-hashrate.png)

![GPU별 보드 전력 효율](./assets/benchmark-efficiency.png)

<details>
<summary><b>클릭하여 전체 38개 GPU 실측 벤치마크 표 펼치기 (B200 / H200 / H100 / RTX 50·40·30)</b></summary>

| GPU 모델 | 순정 기준치 | `--auto-tune` / Tensor 엔진 | 최고 전성비 | 피크 출력(`v1.1.1`) |
| :--- | :--- | :--- | :---: | :---: |
| **NVIDIA B200 (180GB)** | `863.4–872.4 TH/s @ 984 W` | 5세대 `tcgen05`(`+138%`) | `0.887 TH/W` | **`872.4 TH/s`** |
| **NVIDIA H100 SXM** | `539.7–544.3 TH/s @ 699 W` | `wgmma` + TMA(`+59%`) | `0.778 TH/W` | **`544.3 TH/s`** |
| **NVIDIA H200 SXM** | `508.0–535.2 TH/s @ 696 W` | `wgmma` + TMA(`+61%`) | `0.769 TH/W` | **`535.2 TH/s`** |
| **RTX PRO 6000 Blackwell** | `510.6 TH/s @ 600 W` | — | `0.900 TH/W` | **`510.6 TH/s`** |
| **GeForce RTX 5090** | `465.8 TH/s @ 569 W` | `376.1 TH/s @ 351 W`(최대 `-52.7%` 절감) | **`1.142 TH/W`** | **`469.6 TH/s`** |
| **NVIDIA H200 NVL / H100 NVL** | `303.9–426.3 TH/s @ 399–597 W` | `wgmma` + TMA | `0.713–0.806 TH/W` | **`322.0–426.3 TH/s`** |
| **L40S / RTX 6000 Ada** | `301.4–310.2 TH/s @ 300–350 W` | `268.4 TH/s @ 260 W` | `1.033 TH/W` | **`302.9–312.2 TH/s`** |
| **GeForce RTX 4090** | `288.8–316.5 TH/s @ 349–446 W` | `272.8 TH/s @ 240 W`(최대 `-50.2%` 절감) | **`1.229 TH/W`** | **`323.7 TH/s`** |
| **GeForce RTX 5080** | `224–232 TH/s @ 320–355 W` | `198–212 TH/s @ 162–186 W`(`-51.2%` 절감) | **`1.186 TH/W`** | **`267.1 TH/s`** |
| **GeForce RTX 5070 Ti** | `200.4 TH/s @ 263 W` | `153.9 TH/s @ 118 W`(`-55.1%` 절감) | **`1.322 TH/W`** | **`219.3 TH/s`** |
| **NVIDIA A100 SXM4 / PCIe** | `185.5–193.0 TH/s @ 234–252 W` | SMEM `b8a3` Tensor | `0.793 TH/W` | **`193.0 TH/s`** |
| **RTX 4080 SUPER / 4070 Ti S** | `167.1–197.9 TH/s @ 257–296 W` | `136.0 TH/s @ 137 W` | `0.992 TH/W` | **`174.1–197.9 TH/s`** |
| **RTX 5070 / 5060 Ti / 5060** | `82.4–142.0 TH/s @ 136–228 W` | `81.7–118.7 TH/s @ 66–105 W` | **`1.360 TH/W`** | **`110.0–148.4 TH/s`** |
| **RTX 3090 / 3080 Ti / 3080** | `112.1–132.8 TH/s @ 245–349 W` | `93.4–111.5 TH/s @ 143–156 W` | `0.714 TH/W` | **`121.5–135.2 TH/s`** |
| **RTX 3070 Ti / 3070 / 3060 Ti** | `49.1–85.7 TH/s @ 162–263 W` | `37.2–53.8 TH/s @ 53–67 W` | `0.827 TH/W` | **`53.9–86.3 TH/s`** |

</details>

## 4. 풀 접속 주소

| 풀 | 지역 호스트 | TCP 포트 | TLS 포트 | 셰어 승인 확인 |
| :--- | :--- | :---: | :---: | :---: |
| [Peryn](https://peryn.ai/mine) | `hk.pool.peryn.ai` | 3333 | 3443 | TCP, TLS |
| [Kryptex](https://pool.kryptex.com/en/prl) | `prl-hk.kryptex.network` | 7048 | 8048 | TLS |
| [LuckyPool](https://pearl.luckypool.io/how-to-mine) | `pearl-hk.luckypool.io` | 3360 | 3360 | TCP |
| [HeroMiners](https://pearl.herominers.com/how-to-mine-pearl-prl/) | `hk.pearl.herominers.com` | 1200 | 1200 | TLS |
| [Pearl Fortune](https://github.com/pearlfortune/pearl-miner/blob/main/README.md) | `global.pearlfortune.org` | 8888 | 미확인 | TCP |
| [2Miners](https://prl.2miners.com/help) | `asia-prl.2miners.com` | 1818 | 11818 | TCP |

## 5. v1.1.1 주요 변경 사항

- **공식 Docker 이미지 및 클라우드 템플릿**: `ghcr.io/aicoder-xx/xenith:1.1.1` 및 [Vast.ai / RunPod / Clore 템플릿](./docker/templates/) 배포(자동 워커 명명 및 지갑 주소 보호 지원).
- **HiveOS 패키지 파일명 표준화**: HiveOS `custom-get` 버전 인식을 위해 `xenith-1.1.1.tar.gz` 형식으로 통일.
- **상주 NVML 전환 및 메모리 온도 보호(`--mem-temp-target`)**: `nvidia-smi` 폴링을 제거하고 HiveOS `mtemp` 출력 및 GDDR6X/GDDR7 상한 온도(기본 `95°C`) 보호 지원.
- **TUI 풀 해시레이트 표시 및 제출 검증**: `POOL HR (1h / 6h / 24h)` 표시, 제출 전 압축 복원 검증 및 `certificate-v4`(`--enable-cert-v4`) 예비 지원.

## 6. 지원 환경, 수수료, GPU OS 및 라이선스

- **지원 환경**: x86-64 Ubuntu 20.04 / 22.04 / 24.04+ LTS(`glibc >= 2.31`), HiveOS, NVIDIA Docker 컨테이너, Windows 10/11(WSL2 경유). 자체 런타임 내장으로 Linux에 Python, Docker, `zstd`, CUDA Toolkit 별도 설치 불필요.
- **개발 수수료**: 출시 프로모션 개발 수수료 **0.5%** (표준 수수료 상한 1.0%). 풀 수수료는 각 풀이 별도로 정합니다.
- **채굴기 통합 관리([GPU OS](https://powcoins.ai/xenith))**: 에이전트 연동으로 원격 모니터링, 풀 일괄 전환, 3D 카드 튜닝 및 순수익 계산을 지원합니다([powcoins.ai/xenith](https://powcoins.ai/xenith)).
- **문의 및 라이선스**: 문제 제보 시 OS/커널, GPU 및 드라이버 버전, 풀 주소와 `/var/log/xenith/miner.log`(HiveOS는 `/var/log/miner/custom/xenith.log`) 처음 약 40줄을 첨부해 주세요. 사용 조건은 [LICENSE](./LICENSE) 및 [서드파티 고지](./THIRD_PARTY_NOTICES.md)를 참고하세요.
