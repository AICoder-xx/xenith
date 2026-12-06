[English](./README.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | [한국어](./README.ko.md)

# Xenith v1.1.0

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Auto-Tune](https://img.shields.io/badge/Per--Die%20Auto--Tune-S%2FA%2FB%2FC%20Silicon%20Grading-10b981)

**Pearl(`PRL` / `pearlhash`)** 알고리즘에 맞춰 설계한 고효율 NVIDIA CUDA Tensor 채굴 프로그램으로, 데이터센터용 **B200 / H200 / H100 / A100** 가속기와 **GeForce RTX 50 / 40 / 30 전 시리즈**를 네이티브 지원합니다.

## v1.1.0 릴리스 주요 변경 사항

- **신규: 카드별 실리콘 수율 자동 튜닝 엔진(`--auto-tune`)** —— 실제 풀 셰어를 채굴하면서 각 GPU의 CMOS 누설 전류, 안전한 V/F 언더볼트 오프셋, 숨겨진 클록 스트레칭(Clock Stretching) 임계점을 온라인으로 측정하고 `S / A / B / C` 웨이퍼 수율 등급을 자동 분류합니다(24시간 안정 가동을 위한 `25 MHz` 안전 마진 적용):
  - **최대 전성비 모드(`--tune-mode efficiency`, 소비 전력 `45%–52%` 절감)**: 코어 클록 잠금과 오프셋의 이중 구간 제어를 통해 RTX 5080의 VBIOS 전력 제한 하한선(`250 W`) 아래 영역을 개방하여 **`162–186 W`(코어 온도 `48–59°C`)** 로 작동하며 최대 **`1.186 TH/W`**(순정 대비 `+65%` 효율 향상)를 달성합니다.
  - **채굴기 총전력 상한 모드(`--tune-mode cap`, 32장 클러스터 `+177.4 TH/s` 향상)**: Karush-Kuhn-Tucker(KKT) 등한계기울기 배분(`--rig-power-cap`)을 통해 고온·고누설 슬롯의 전력을 저온 S등급 골든 다이로 재분배합니다. `32 × RTX 5080` 실측 클러스터에서 균일 `260 W` 대비 총전력을 `5.5 W` 낮추면서도(`8,304.5 W`) 합계 **`7,714 TH/s`**(균일 수동 오버클록 대비 **`+177.4 TH/s`**, 기본 클록 대비 `+580+ TH/s` — **무료 RTX 5080 약 0.73장 추가 효과**)를 달성했으며 `88°C` 스로틀링 카드는 `0`장이었습니다.
  - **일일 순수익 극대화 모드(`--tune-mode profit`, `Vmax` 무효 전력 구간 자동 차단)**: 각 카드가 VBIOS 부스트 상한에 도달하는 포화 전력을 자동 감지하여(S등급 RTX 5080은 `305–309 W`에서 `265.8 TH/s`에 도달하므로 `360 W` 설정 시 낭비되는 `+51 W`를 차단) `/etc/xenith/autotune.json`(`0600` 권한)에 곡선을 저장합니다. 전기요금이나 코인 시세가 변동할 때 재측정 없이 **`< 0.06 ms`** 만에 최적 전력을 재계산합니다(`--api-control`을 통한 `POST /v1/autotune/recompute` 실시간 반영 지원).
  - **총전력 한도를 지키는 순차 스윕 및 24/7 자가 치유**: 고전력 구간 보정은 **한 번에 GPU 1장씩** 수행하고 나머지 카드는 저전력 클록(`~165–175 W`)으로 대기하므로 보정 중에도 채굴기 전체 전력이 평소 가동 범위를 넘지 않습니다.
- **신규: 데이터센터 네이티브 Tensor Core 엔진(`B200 sm_100a`, `H200 / H100 sm_90a`, `A100 sm_80`)**:
  - **NVIDIA B200(180GB HBM3e)**: 5세대 `tcgen05.mma` + `256 KB` TMEM 핑퐁 버퍼 + 3단계 하드웨어 TMA 파이프라인으로 **`872.4 TH/s @ 984 W`(`0.887 TH/W`)** 달성(기존 `mma.sync` 대비 **`+138.3%`**).
  - **NVIDIA H100 및 H200(`sm_90a`)**: 네이티브 Warpgroup `wgmma.mma_async` + TMA 엔진으로 **H100 SXM `544.3 TH/s`**(`+58.9%`), **H200 SXM `535.2 TH/s`**(`+60.9%`), **H200 NVL `426.3 TH/s`**(`+43.9%`), **H100 NVL `322.0 TH/s`**(`0.806 TH/W`) 기록.
  - **NVIDIA A100(`sm_80`)**: **A100 SXM4 `193.0 TH/s`**, **A100 PCIe `185.5 TH/s`** 실측 검증 완료.
- **상용 런타임 보안 강화 및 NVML 자동 복구**: 카드별 NVML 오프셋·클록 제어(`--coff`, `--moff`, `--mclock`, `--cclock`, `--pl`, `--oc-delay`, `--reset-oc`), 비정상 종료 후 PCI 슬롯별 설정 복원, `SIGPIPE` 제로 아키텍처, `--exit-on-error` 종료 코드(`70` / `72` / `75`), 시작 시 Ed25519 서명 무결성 검증(`78`)을 모두 포함합니다.

## 다운로드 및 SHA-256 검증

두 공식 배포 경로에서 동일한 서명 바이너리를 받을 수 있으며, 각 압축 파일에는 개별 체크섬 파일이 함께 제공됩니다.

[배포 페이지 및 설정 도구](https://powcoins.ai/xenith) · [GitHub 릴리스 v1.1.0](https://github.com/AICoder-xx/xenith/releases/tag/v1.1.0) · [체크섬 목록](./SHA256SUMS.txt)

| 파일 | POWCOINS 미러 | GitHub 릴리스 |
| --- | --- | --- |
| `xenith-1.1.0-linux-x86_64.tar.zst` | [다운로드](https://dl.powcoins.ai/xenith/v1.1.0/xenith-1.1.0-linux-x86_64.tar.zst) · [체크섬](https://dl.powcoins.ai/xenith/v1.1.0/xenith-1.1.0-linux-x86_64.tar.zst.sha256) | [다운로드](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/xenith-1.1.0-linux-x86_64.tar.zst) · [체크섬](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/xenith-1.1.0-linux-x86_64.tar.zst.sha256) |
| `xenith-1.1.0-hiveos.tar.gz` | [다운로드](https://dl.powcoins.ai/xenith/v1.1.0/xenith-1.1.0-hiveos.tar.gz) · [체크섬](https://dl.powcoins.ai/xenith/v1.1.0/xenith-1.1.0-hiveos.tar.gz.sha256) | [다운로드](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/xenith-1.1.0-hiveos.tar.gz) · [체크섬](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/xenith-1.1.0-hiveos.tar.gz.sha256) |
| `install.sh` | [다운로드](https://powcoins.ai/xenith/install.sh) | [다운로드](https://github.com/AICoder-xx/xenith/releases/download/v1.1.0/install.sh) |

| 파일 | 크기 | SHA-256 |
| --- | --- | --- |
| `xenith-1.1.0-linux-x86_64.tar.zst` | 174.0 MiB | `c0cc9c4b445c09b1c6243808ba48d0ede8c68f466d2d27c36a061796ba75878c` |
| `xenith-1.1.0-hiveos.tar.gz` | 196.4 MiB | `15808753199e6c686f66cb24350e51206f1d71472c61e3cd6ba4fd049704fdf5` |
| `install.sh` | 999.7 KiB | `46cb53ece034cc716753d63a36d89638db93001239e3480e4410a8a37de8ef0d` |

파일 3개와 저장소의 체크섬 목록을 같은 디렉터리에 저장한 뒤 다음 명령을 실행하세요.

```sh
sha256sum -c SHA256SUMS.txt
```

## 멀티 아키텍처 실물 GPU 벤치마크(38개 모델 · 118장 GPU)

실제 Stratum 풀 환경(`PearlHash` / `K = 65,536`)에서 **NVIDIA 38개 모델, 총 118장의 실물 GPU**로 측정한 성능입니다.

| GPU 모델 | 아키텍처 / SM | 순정 기준치 | `--auto-tune` / 네이티브 Tensor | 최고 보드 전성비 | 최대 전력 절감 | 피크 해시레이트(`v1.1.0`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **NVIDIA B200 (180GB HBM3e)** | `sm_100a` / 148 | `863.4–872.4 TH/s @ 984 W` | **5세대 `tcgen05` + `256 KB` TMEM(`+138%`)** | **`0.887 TH/W`** | — | **`872.4 TH/s`** |
| **NVIDIA H100 SXM (80GB HBM3)** | `sm_90a` / 132 | `539.7–544.3 TH/s @ 699 W` | **Warpgroup `wgmma` + TMA(`+59%`)** | **`0.778 TH/W`** | — | **`544.3 TH/s`** |
| **NVIDIA H200 SXM (141GB HBM3e)** | `sm_90a` / 132 | `508.0–535.2 TH/s @ 696 W` | **Warpgroup `wgmma` + TMA(`+61%`)** | **`0.769 TH/W`** | — | **`535.2 TH/s`** |
| **RTX PRO 6000 Blackwell WS** | `sm_120a` / 188 | `510.6 TH/s @ 600 W` | — | `0.90 TH/W` | — | **`510.6 TH/s`** |
| **GeForce RTX 5090** | `sm_120a` / 170 | `465.8 TH/s @ 569 W` | **`376.1 TH/s @ 351 W`** | **`1.142 TH/W`** | **`-52.7%`** | **`469.6 TH/s`** |
| **NVIDIA H200 NVL (141GB PCIe)** | `sm_90a` / 132 | `421.8–426.3 TH/s @ 597 W` | **Warpgroup `wgmma` + TMA(`+44%`)** | `0.713 TH/W` | — | **`426.3 TH/s`** |
| **NVIDIA H100 NVL (94GB PCIe)** | `sm_90a` / 132 | `303.9–322.0 TH/s @ 399 W` | **Warpgroup `wgmma` + TMA** | **`0.806 TH/W`** | — | **`322.0 TH/s`** |
| **L40S / RTX 6000 Ada** | `sm_89` / 142 | `301.4–310.2 TH/s @ 300–350 W` | **`268.4 TH/s @ 260 W`** | **`1.033 TH/W`** | **`-13.3%`** | **`302.9–312.2 TH/s`** |
| **GeForce RTX 4090** | `sm_89` / 128 | `288.8–316.5 TH/s @ 349–446 W` | **`272.8 TH/s @ 240 W`** | **`1.229 TH/W`** | **`-50.2%`** | **`323.7 TH/s`(`+5.5%`)** |
| **GeForce RTX 5080(32장 클러스터)** | `sm_120a` / 84 | `224–232 TH/s @ 320–355 W` | **`198–212 TH/s @ 162–186 W`** | **`1.186 TH/W`** | **`-51.2%`** | **`267.1 TH/s`(`+17.1%`)** |
| **GeForce RTX 5070 Ti** | `sm_120a` / 70 | `200.4 TH/s @ 263 W` | **`153.9 TH/s @ 118 W`** | **`1.322 TH/W`** | **`-55.1%`** | **`219.3 TH/s`(`+10.8%`)** |
| **NVIDIA A100 SXM4 / PCIe** | `sm_80` / 108 | `185.5–193.0 TH/s @ 234–252 W` | **SMEM `b8a3` Tensor 엔진** | `0.766–0.793 TH/W` | — | **`193.0 TH/s`** |
| **GeForce RTX 4080 SUPER / 4070 Ti S** | `sm_89` / 80–66 | `167.1–197.9 TH/s @ 257–296 W` | **`136.0 TH/s @ 137 W`** | **`0.992 TH/W`** | **`-46.7%`** | **`174.1–197.9 TH/s`** |
| **GeForce RTX 5070 / 5060 Ti** | `sm_120a` / 48–36 | `101.2–142.0 TH/s @ 141–228 W` | **`81.7–118.7 TH/s @ 66–105 W`** | **`1.360 TH/W`** | **`-61.0%`** | **`110.0–148.4 TH/s`** |
| **GeForce RTX 3090 / 3080 Ti / 3080** | `sm_86` / 82–68 | `112.1–132.8 TH/s @ 245–349 W` | **`93.4–111.5 TH/s @ 143–156 W`** | **`0.714 TH/W`** | **`-55.3%`** | **`121.5–135.2 TH/s`** |
| **GeForce RTX 3070 Ti / 3070 / 3060 Ti** | `sm_86` / 48–38 | `63.2–85.7 TH/s @ 170–263 W` | **`37.2–53.8 TH/s @ 53–67 W`** | **`0.827 TH/W`** | **`-69.6%`** | **`63.7–86.3 TH/s`** |

## 빠른 시작

### 웹 설정 도구

풀 접속 지역, TLS 암호화, 자동 튜닝(`--auto-tune`) 또는 클록 프리셋을 선택해 Linux 설치 명령이나 HiveOS 플라이트 시트를 바로 생성할 수 있습니다. [설정 도구 열기](https://powcoins.ai/xenith)

### Linux 시스템 서비스(systemd)

`<YOUR_PRL_WALLET>`을 본인의 Pearl 공개 수령 주소로, `rig01`을 워커 이름으로 바꾸세요. 설치 프로그램이 SHA-256을 검증하고 `/etc/xenith/config.json`(`0600` 권한)을 작성한 뒤 `xenith.service`를 시작 및 자동 실행 등록합니다.

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s -- \
  --algo pearlhash --url 'tls://hk.pool.peryn.ai:3443' \
  --url 'singapore.pool.peryn.ai:3333' --user '<YOUR_PRL_WALLET>' --worker 'rig01' \
  --mclock 810 --auto-tune

systemctl status xenith --no-pager
journalctl -u xenith -f
```

### 명령줄에서 직접 실행 및 주요 옵션

```sh
sudo bash ./install.sh --archive ./xenith-1.1.0-linux-x86_64.tar.zst
sudo /opt/xenith/bin/xenith --algo pearlhash \
  --url 'tls://hk.pool.peryn.ai:3443' --url 'singapore.pool.peryn.ai:3333' \
  --user '<YOUR_PRL_WALLET>' --worker 'rig01' --pass 'x' --auto-tune
```

| 옵션 | 설명 |
| --- | --- |
| `--algo pearlhash` | PearlHash 알고리즘을 선택합니다. |
| `--url` | 기본 풀을 지정합니다(반복 입력 시 예비 풀 등록, `tls://`로 암호화 연결). |
| `--user` / `--worker` / `--pass` | Pearl 공개 수령 주소, 워커 이름, 풀 비밀번호(일반적으로 `x`). |
| `--auto-tune` | 카드별 온라인 실리콘 보정, `/etc/xenith/autotune.json` 캐시 저장 및 24/7 자동 보호를 활성화합니다. |
| `--re-tune` | 캐시된 곡선을 무시하고 실시간으로 다시 보정합니다. |
| `--tune-mode` | 튜닝 목표: `efficiency`(기본값·최대 전성비), `cap`(총전력 상한 내 최대 해시), `profit`(일일 순수익 극대화). |
| `--rig-power-cap` | `--tune-mode cap`에서 KKT 카드 간 최적 배분에 사용할 채굴기 총 GPU 전력 상한(W). |
| `--temp-target` | 카드별 목표 상한 온도(`°C`, 기본값 `83`). |
| `--elec-price`, `--revenue-per-th-day` | kWh당 전기요금 및 TH/s당 일일 수익(동일 통화 기준, `--tune-mode profit`용). |
| `--mclock`, `--cclock` | 메모리 또는 코어 클록을 MHz 단위로 고정합니다(RTX 50은 `810` 권장, 지원되는 RTX 30/40/CMP는 `405` 선택 가능). |
| `--coff`, `--moff` | 코어 및 메모리 클록 오프셋(MHz). 단일 값 또는 쉼표 구분 목록(`*`로 슬롯 건너뛰기). |
| `--oc-delay`, `--pl` | 시작 후 클록·전력 적용 대기 시간(초) 및 보드 전력 상한(W). `sudo` 권한이 필요합니다. |
| `--reset-oc` | 클록 잠금, 오프셋, 전력 상한을 저장된 값 또는 드라이버 기본값으로 복원하고 종료합니다. |
| `--api-control` | Bearer 인증 기반 실시간 정책 재계산 API(`POST /v1/autotune/recompute`)를 활성화합니다. |

### HiveOS Custom Miner

플라이트 시트에서 코인 `PRL`과 지갑을 선택한 뒤 마이너를 **Custom**으로 지정하고 **Setup Miner Config**를 여세요(또는 아래 Flight Sheet JSON을 복사해 HiveOS **Flight Sheets → Import from Clipboard**로 바로 가져올 수 있습니다).

| 항목 | 입력값 |
| --- | --- |
| 마이너 이름(Miner name) | `xenith` |
| 설치 URL | `https://dl.powcoins.ai/xenith/v1.1.0/xenith-1.1.0-hiveos.tar.gz`(또는 GitHub 릴리스 URL) |
| 해시 알고리즘(Hash algorithm) | `pearlhash` |
| 지갑 및 워커 템플릿 | `%WAL%.%WORKER_NAME%` |
| 풀 URL | `hk.pool.peryn.ai:3333`, `singapore.pool.peryn.ai:3333`(TLS 연결은 `tls://hk.pool.peryn.ai:3443`) |
| 비밀번호(Pass) | `x` |
| 추가 인수(Extra config arguments) | `--mclock 810 --auto-tune` 권장(전력 상한 모드는 `--auto-tune --tune-mode cap --rig-power-cap 1560`, 수동 예시는 `--mclock 810 --pl 260 --coff 300`). |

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
        "install_url": "https://dl.powcoins.ai/xenith/v1.1.0/xenith-1.1.0-hiveos.tar.gz",
        "user_config": "--mclock 810"
      },
      "pool_geo": []
    }
  ]
}
```

### 기존 Linux 서비스 업그레이드

`--user`를 생략하고 설치 프로그램을 다시 실행하면 기존 설정을 유지한 채 `v1.1.0`으로 업데이트하고 서비스를 재시작합니다.

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

## 지원 환경 및 개발 수수료

NVIDIA **Blackwell**(`B200 sm_100a`, `RTX 50 / RTX PRO sm_120a`), **Hopper**(`H200 / H100 sm_90a`), **Ada Lovelace**(`RTX 40 / L40S / RTX Ada sm_89`), **Ampere**(`A100 sm_80`, `RTX 30 / RTX A 시리즈 sm_86`) GPU를 지원하며, x86-64용 Ubuntu 20.04 / 22.04 / 24.04 LTS 및 HiveOS에서 실행됩니다(패키지 내 ELF 바이너리의 최대 glibc 심볼 요구 버전은 `2.30`).

**0.5% 출시 기념 개발 수수료.** 현재 출시 프로모션 개발 수수료는 0.5%입니다(표준 수수료 상한 1.0%, 서명된 설정 동기화 범위 0.25%–1.0%). 풀 수수료는 각 풀이 별도로 정합니다.

## Peryn 풀 비교 실측 성능

사용자 순해시레이트는 Peryn 풀이 사용자에게 인정한 작업량을 경과 시간으로 나눈 값으로, 각 프로그램의 개발 수수료가 반영되어 있습니다.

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

![GPU별 사용자 순해시레이트](./assets/benchmark-hashrate.png)

![GPU별 보드 전력 효율](./assets/benchmark-efficiency.png)

## 풀별 접속 설정

| 풀 | 지역 호스트 | TCP 포트 | TLS 포트 | 셰어 승인 확인 |
| --- | --- | --- | --- | --- |
| [Peryn](https://peryn.ai/mine) | `hk.pool.peryn.ai` | 3333 | 3443 | TCP, TLS |
| [Kryptex](https://pool.kryptex.com/en/prl) | `prl-hk.kryptex.network` | 7048 | 8048 | TLS |
| [LuckyPool](https://pearl.luckypool.io/how-to-mine) | `pearl-hk.luckypool.io` | 3360 | 3360 | TCP |
| [HeroMiners](https://pearl.herominers.com/how-to-mine-pearl-prl/) | `hk.pearl.herominers.com` | 1200 | 1200 | TLS |
| [Pearl Fortune](https://github.com/pearlfortune/pearl-miner/blob/main/README.md) | `global.pearlfortune.org` | 8888 | 미확인 | TCP |
| [2Miners](https://prl.2miners.com/help) | `asia-prl.2miners.com` | 1818 | 11818 | TCP |

## GPU OS 및 문제 보고

[GPU OS](https://powcoins.ai/xenith) 관리 에이전트에 채굴기를 등록하면 PC와 모바일 브라우저에서 원격 모니터링, 풀 일괄 전환, 3D 화면에서의 개별 카드 튜닝 및 전기료 차감 후 실시간 예상 순수익을 확인할 수 있습니다.

문제를 제보할 때는 운영체제 및 커널 버전, GPU 모델과 NVIDIA 드라이버 버전, 접속 풀, `xenith --dry-run` 출력(해당하는 경우), 그리고 `/var/log/xenith/miner.log`(HiveOS는 `/var/log/miner/custom/xenith.log`)의 처음 약 40줄을 함께 알려 주세요.

## 라이선스 및 서드파티 고지

Xenith는 독점 상용 바이너리로 배포됩니다. 사용 조건과 동봉된 구성 요소의 라이선스는 [LICENSE](./LICENSE)와 [서드파티 고지](./THIRD_PARTY_NOTICES.md)에서 확인할 수 있습니다.
