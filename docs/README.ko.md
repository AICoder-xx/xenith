[English](../README.md) | [简体中文](./README.zh-CN.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | **한국어**

# Xenith v2.4.1

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

**38종 GPU PoW 코인**(**Pearl `PRL` / `pearlhash`** 포함) 및 단일 GPU 동시 듀얼 채굴(`--co-coin`)을 지원하는 고효율 NVIDIA CUDA 마이너입니다. Linux `x86_64`, HiveOS, Docker 및 Windows 10 / 11(`POWCOINS Desktop 2.4.1`)을 지원하며 GeForce RTX 50 / 40 / 30 및 B200 / H200 / H100 / A100 GPU에서 동작합니다.
개발자 수수료: Pearl(`PRL`) **0.5%**, 지원 멀티체인 알트코인 **2.0%**. **[웹 설정 도구 및 실시간 벤치마크 (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[최신 릴리스](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. 다운로드

| 플랫폼 | 패키지 / 이미지 | 크기 |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-2.4.1-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/xenith-2.4.1-linux-x86_64.tar.zst) · [미러](https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/install.sh) | 56.2 MiB |
| **HiveOS Custom Miner** | [`xenith-2.4.1.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.4.1/xenith-2.4.1.tar.gz) · [미러](https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1.tar.gz) | 62.5 MiB |
| **Docker 및 클라우드 GPU** | `ghcr.io/aicoder-xx/xenith:2.4.1` · [클라우드 템플릿](../docker/templates/) | — |
| **Windows 10 / 11** | **POWCOINS Desktop 2.4.1 (`win64`)** 설치 파일 및 포터블 ZIP ([GitHub Releases](https://github.com/AICoder-xx/xenith/releases/tag/v2.4.1) / [powcoins.ai/xenith](https://powcoins.ai/xenith)). | — |

<details>
<summary>SHA-256 체크섬 (v2.4.1)</summary>

```text
0fffdc9b3f1555395d90b0e3954511c12fe3e6f76375961493f30e5f5dfdc19f  xenith-2.4.1-linux-x86_64.tar.zst
8b10929dba94af887ed708b51a57fefcfce7df9aaaabc84daf4d91ac49e98009  xenith-2.4.1.tar.gz
0a334c8a12f553a676027796586dc7f6c77cae3ed5fe2b8118e609ad1595ec89  install.sh
```

`sha256sum -c SHA256SUMS.txt` 명령으로 검증할 수 있습니다([`SHA256SUMS.txt`](../SHA256SUMS.txt)).

</details>

## 2. 빠른 시작

**Linux (`systemd` 설치 및 한 줄 업그레이드):**

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s --   --algo pearlhash --pool 'tls://hk.pool.peryn.ai:3443'   --pool 'singapore.pool.peryn.ai:3333' --wallet '<YOUR_PRL_WALLET>' --worker 'rig01' --auto-tune

# 기존 채굴기 업그레이드 (/etc/xenith/config.json 유지):
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

**HiveOS Custom Miner** ([`hiveos/pearl.json`](../hiveos/pearl.json)):
- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.4.1/xenith-2.4.1.tar.gz`
- **Hash algorithm**: `pearlhash` · **Miner name**: `xenith`
- **Template**: `%WAL%.%WORKER_NAME%` · **Pool URL**: `hk.pool.peryn.ai:3333`
- **Extra args**: `--auto-tune` (또는 `--rig-power-cap <W>`)

**Docker 및 클라우드 GPU** ([Vast.ai](../docker/templates/vastai-template.json) · [RunPod](../docker/templates/runpod-template.json) · [Clore.ai](../docker/templates/clore-template.json)):

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:2.4.1
```

## 3. 주요 옵션

| 옵션 | 설명 |
| :--- | :--- |
| `--pool` | 풀 주소 (우선순위 순 반복 입력 시 페일오버 지원, `tls://`로 암호화 연결). |
| `--wallet` / `--worker` | Pearl 수령 지갑 주소 및 워커 이름 (`--pass` 기본값 `x`). |
| `--auto-tune` / `--re-tune` | GPU별 온라인 자동 튜닝 (`/etc/xenith/autotune.json` 캐시 저장), `--re-tune`으로 재측정. |
| `--rig-power-cap <W>` | 채굴기 전체 전력 상한(W) 설정 (혼합 GPU 간 전력 자동 배분). |
| `--mem-lock` / `--core-lock` / `--core-offset` / `--power-limit` | 메모리/코어 클록 고정(MHz), 코어 오프셋(MHz), 전력 상한(W). `sudo` 필요. |
| `--temp-target` / `--mem-temp-target` | 코어(`°C`, 기본 `83`) 및 VRAM(`°C`, 기본 `95`) 온도 상한. |
| `-x` / `--proxy` | Stratum 및 상태 점검용 SOCKS5 프록시 (`socks5://host:1080`, RFC 1929 인증, 폴백 차단). |

## 4. 벤치마크 (RTX 50 / 40 / 30 실기 순해시레이트)

`0.5%` 개발 수수료 차감 후 실기 검증된 순해시레이트 및 보드 전력 효율입니다(`1 TH/s` = `10^12` MAC/s):

| GPU (아키텍처) | 프로필 | Xenith v2.4.1 순수치 (TH/s) | 보드 전력 (W) | 보드 효율 (TH/W) | 순정 / OC 범위 (TH/s) |
| :--- | :--- | :---: | :---: | :---: | :---: |
| **RTX 5090** (`sm_120`) | `810 MHz` / Peryn `500 W` | **451.9** (Peryn 443.8) | 460 W (496 W) | **0.983** (0.894) | 순정 452.3 / OC **479.8** |
| **RTX 5080** (`sm_120`) | `810 MHz` (`260–288 W`) | **246.6** (Peryn 227.8) | 260 W (258 W) | **0.948** (0.884) | 순정 237.4 / OC **261.6** |
| **RTX 5070 Ti** (`sm_120`) | `810 MHz` (`250 W`) | **211.1** | 250 W | **0.844** | 순정 198.8 / OC **214.3** |
| **RTX 4090** (`sm_89`) | `810 MHz` (`360 W`) | **345.8** | 359 W | **0.963** | 순정 340.4 / OC **369.9** |
| **RTX 4060 Ti** (`sm_89`) | `810 MHz` (`132 W`) | **101.3** | 132 W | **0.769** | 순정 96.6 / OC **104.3** |
| **RTX 3060 12GB** (`sm_86`) | `810 MHz` (`136 W`) | **54.4** | 136 W | **0.401** | 순정 50.3 / OC **56.3** |

![GPU별 사용자 순해시레이트](./assets/benchmark-hashrate.png)

![GPU별 보드 전력 효율](./assets/benchmark-efficiency.png)

전체 41개 GPU 벤치마크와 실시간 풀 프리셋은 **[powcoins.ai/xenith](https://powcoins.ai/xenith)** 에서 확인하세요.

## 5. 변경 내역 (v2.4.1)

- **Linux / HiveOS 실행 오류 긴급 핫픽스 · 멀티코인 실전 안정화 · DoH 페일오버 & POWCOINS Desktop 2.4.1 (`v2.4.1`)**: `v2.4.0` Linux / HiveOS 패키지에서 표준 `asyncio` 런타임이 누락되어 시작 시 `ModuleNotFoundError`가 발생하던 문제를 즉시 수정하고, 빌드 및 릴리스 검증 게이트에 패키징 바이너리 기동·프록시·멀티코인 드라이런 검증을 추가했습니다. **Tenrai(`TRAI`)**·**QUBIQOIN(`QBQ`)**·**PowMachina(`POWM`)** 실채굴 크래시 수정, **Quantus(`QNT`)** CUDA 12.3+ 조건부 그래프 제어 및 비정상 작업 복구, `--doh auto|on` 암호화 DNS 해석 및 프록시 SSRF 방어, Pearl `pps:` / `+nock` 병합 지갑 지원, `--power-profile perf-watt`, Blackwell `405 -> 810 MHz` 보호, 38종 코인 로그 프라이버시 마스킹 및 **POWCOINS Desktop 2.4.1** 동기화 업데이트가 포함됩니다.
- **38종 GPU PoW 코인(`TRAI` / `QBQ` / `POWM` 추가) · AMD / Intel 멀티벤더 · LAN 프록시 · Pearl `B02+` / V4 FP8 & POWCOINS Desktop 2.4.0 함대 관제 센터(`v2.4.0`)**: 지원 코인을 **38종**으로 확장하며 **Tenrai(`TRAI`)**, **QUBIQOIN(`QBQ`)**, **PowMachina(`POWM` `0.8268 MH/s`)**를 추가하고 ForgeMiner v2.3.0 호스트 기능(`--cclk-mode`, `--dag-reset-mclock`, Tenrai TLS 풀, NEB 별칭), **AMD Radeon(ROCm HIP / OpenCL)** 및 **Intel Arc(OpenCL)** 백엔드와 LAN Stratum/TLS 프록시를 탑재했습니다. **Nebius(`NEB` / `neb_v2`)** 스크리닝 속도를 **+36.8%** 높이고 **7세대 전체 429개 네이티브 CUDA 커널 레지스터 스필 0 B**를 달성했으며, RTX 20 / CMP 30HX–170HX, H100 / B200 / GB10, 4세대 Pearl V4 FP8 커널(RTX 4080 Laptop 실기 검증)과 Pearl `B02+` 파이프라인(**RTX 5080** 순수치 `244.5 TH/s` @ `288 W` / OC `261.2 TH/s`, 소비전력 `3.4 W` 절감; **RTX 3060** 순수치 `54.6 TH/s` @ `135 W` / OC `57.0 TH/s`, 효율 `+0.79%`)을 적용했습니다. `405 MHz` 메모리 보호 및 GPU별 독립 클록 롤백과 함께 Windows **POWCOINS Desktop 2.4.0** LAN 다중 채굴기 관제, 4점 팬 커브, 풀 지연 순위, 읽기 전용 지갑 잔액 조회, 5개 언어 UI, 3단계 `810 MHz` 프리셋, 파레토 자동 듀얼 배분 및 게임/AI 자동 양보를 제공합니다.
- **RTX 50 / 40 / 30 / 20 시리즈 16종 추가 실기 벤치마크 검증, 35종 코인(`BC3` 추가), Quantus 제로스필 및 Proxima `5.38 GH/s` 커널 가속(`v2.3.5`)**: 실물 GPU 16종의 `0.5%` 수수료 차감 후 순해시레이트와 `12`종 내장 3단계 `810 MHz` 프리셋을 추가 검증(**RTX 5070** `136.8 TH/s` @ `180 W`, **RTX 5060 Ti 16GB** `109.6 TH/s` @ `142 W`, **RTX 5060** `85.7 TH/s` @ `113 W`, **RTX 4080 SUPER** `223.9 TH/s` @ `296 W`, **RTX 4080** `210.1 TH/s` @ `269 W`, **RTX 4070 Ti SUPER** `185.8 TH/s` @ `282 W`, **RTX 4070 Ti** `166.7 TH/s` @ `260 W`, **RTX 4070 SUPER** `153.0 TH/s` @ `220 W`, **RTX 4070** `126.1 TH/s` @ `180 W`, **RTX 3090** `146.0 TH/s` @ `348 W`, **RTX 3080** `133.3 TH/s` @ `378 W`, **RTX 3080 Ti** `121.7 TH/s` @ `259 W`, **RTX 3070 Ti** `97.6 TH/s` @ `308 W`, **RTX 3070** `86.7 TH/s` @ `191 W`, **RTX 3060 Ti** `67.8 TH/s` @ `187 W`, **RTX 2080 Ti** `55.0 TH/s` @ `248 W`). 35번째 GPU PoW 코인 **Bitcoin III(`BC3` / `bc3hash`)**(Linux 및 Windows Desktop 지원), **Quantus(`QNT`)** 21라운드 제로스필 커널 및 비동기 페일오버, **Proxima(`PROX`)** `5.38 GH/s` 커널, Windows Pearl PIP-3 FP8(`cert_version=4`) 핫스위치, `danusha v0.2.9` / `kobold v1.2.1` 프로토콜 업그레이드, 고정밀 `--dual-factor auto` 듀얼 자동 배분 및 `--benchmark <SEC> --tidal-standby-coin` 슬롯 전환 벤치마크 검증, 멀티 GPU 개별 장애 격리, `40`자 워커 이름 및 Windows `POWCOINS Desktop 2.4.0` Stale/Rejected 셰어 분리 통계를 지원합니다.
- **Parano1d(`NOID` / Poseidon2b) `+3.39%` 커널 가속 및 Epic Cash(`EPIC`) Stratum 호환성 강화**: Poseidon2b GPU 해시레이트를 향상하고 공식 `EpicCash/epic` Stratum 규격(`pre_pow` 해싱, 63비트 멀티 GPU 논스 분할, `Epicbox` `address@domain#worker` 로그인, 유휴 `keepalive`)을 완벽 지원하며, 호스트-디바이스 연산 무결성 검증과 `4096`자 양자내성 지갑 주소 검증을 추가했습니다.
- **무외부 의존성 웹 콘솔(`--ui-console`) 및 전력 프로필(`--power-profile quiet|balanced|turbo`)**: `:4068/dashboard` 실시간 텔레메트리·라이브 튜닝(`--live-apply`) 및 `--re-tune` / `--profit-scan` 재실행 방지 캐시(`--bypass-tune-cache`로 강제 재측정) 추가.
- **전기요금 차감 순수익 스캔(`--profit-scan [fast|deep]`, `--apply-scan`)**: 중단 복구형 그리드 탐색 및 주기적 재평가(`--reprice-interval`) 지원.
- **코어 전압·패브릭·온도 팬 커브 제어**: `--core-mv`, `--undervolt-seek`, `--fabric-scale`, `--fabric-floor-mv`, `--fabric-cap-mhz`, `--sram-floor-mv`, `--thermal-fan 60C@25-75`, `--fan-response`, `--fault-trace` 장애 추적 추가.
- **데스크톱 공존 및 리전 RTT 기반 페일오버**: `--desktop-yield`, `--compute-quota`, `--vram-cap`, `--hold-mem-lock` 및 `--region-rtt-rank`, `--primary-hold-sec`, `--cert-pin-first`, `--cert-pubkey-sha256` 지원.
- **38종 GPU PoW 코인 · 동시 협동 채굴(`--co-coin`) & `POWCOINS Desktop 2.4.0`(`win64`)**: Pearl(`PRL`) 0.5% · 알트코인 2.0% 수수료 유지, 기존 `/etc/xenith/config.json` 및 이전 CLI 플래그 완벽 하위 호환 ([PARAMETERS.md](./PARAMETERS.md) 참고).

## 6. 지원 및 라이선스

- **실행 환경**: Linux `x86_64`(`glibc >= 2.30`) 자체 런타임 내장으로 Python, `zstd`, CUDA Toolkit 별도 설치 불필요.
- **문의**: 문제 제보 시 OS/커널, GPU 및 드라이버 버전, 풀 주소, `/var/log/xenith/miner.log`(HiveOS는 `/var/log/miner/custom/xenith.log`) 처음 약 40줄을 첨부해 주세요.
- **라이선스**: 독점 바이너리 배포 — [LICENSE](../LICENSE) 및 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md) 참고.
