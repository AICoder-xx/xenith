[English](../README.md) | [简体中文](./README.zh-CN.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | **한국어**

# Xenith v2.3.4

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

**34종 GPU PoW 코인**(**Pearl `PRL` / `pearlhash`** 포함) 및 단일 GPU 동시 듀얼 채굴(`--co-coin`)을 지원하는 고효율 NVIDIA CUDA 마이너입니다. Linux `x86_64`, HiveOS, Docker 및 Windows 10 / 11(`POWCOINS Desktop 2.3.4`)을 지원하며 GeForce RTX 50 / 40 / 30 및 B200 / H200 / H100 / A100 GPU에서 동작합니다.
개발자 수수료: Pearl(`PRL`) **0.5%**, 지원 멀티체인 알트코인 **2.0%**. **[웹 설정 도구 및 실시간 벤치마크 (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[최신 릴리스](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. 다운로드

| 플랫폼 | 패키지 / 이미지 | 크기 |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-2.3.4-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/xenith-2.3.4-linux-x86_64.tar.zst) · [미러](https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/install.sh) | 41.2 MiB |
| **HiveOS Custom Miner** | [`xenith-2.3.4.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v2.3.4/xenith-2.3.4.tar.gz) · [미러](https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4.tar.gz) | 49.5 MiB |
| **Docker 및 클라우드 GPU** | `ghcr.io/aicoder-xx/xenith:2.3.4` · [클라우드 템플릿](../docker/templates/) | — |
| **Windows 10 / 11** | **POWCOINS Desktop 2.3.4 (`win64`)** 설치 파일 및 포터블 ZIP ([GitHub Releases](https://github.com/AICoder-xx/xenith/releases/tag/v2.3.4) / [powcoins.ai/xenith](https://powcoins.ai/xenith)). | — |

<details>
<summary>SHA-256 체크섬 (v2.3.4)</summary>

```text
63c79a795fe3cde2c21b1c4e551e68b9130a927fa8b3d9d984bbba4422e32287  xenith-2.3.4-linux-x86_64.tar.zst
03777f029a20e8d7779d9ebab10a941fb7c6537c6820303d3d7c1aa447969329  xenith-2.3.4.tar.gz
b15080ae66c35bc4093a15fa61a8aa57a3ec42a17f6e88af5c1af5ea89425bbd  install.sh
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
- **Installation URL**: `https://dl.powcoins.ai/xenith/v2.3.4/xenith-2.3.4.tar.gz`
- **Hash algorithm**: `pearlhash` · **Miner name**: `xenith`
- **Template**: `%WAL%.%WORKER_NAME%` · **Pool URL**: `hk.pool.peryn.ai:3333`
- **Extra args**: `--auto-tune` (또는 `--rig-power-cap <W>`)

**Docker 및 클라우드 GPU** ([Vast.ai](../docker/templates/vastai-template.json) · [RunPod](../docker/templates/runpod-template.json) · [Clore.ai](../docker/templates/clore-template.json)):

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:2.3.4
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

## 4. 벤치마크 (Peryn 풀 순해시레이트)

각 마이너의 개발 수수료 반영 후 Peryn 풀에 실제 적립된 순해시레이트 및 보드 효율입니다(`1 TH/s` = `10^12` MAC/s):

| GPU | 마이너 | 개발 수수료 | 순해시레이트 (TH/s) | 보드 효율 (TH/W) |
| :--- | :--- | :---: | :---: | :---: |
| RTX 5090 | `Xenith` | 0.5% | **443.8** | **0.894** |
| RTX 5090 | `OneZ***Miner 1.8.7` / `Pe*kMiner 2.22.3` / `B*Miner 100.90` | 1–2% | 382.2 / 427.6 / 329.9 | 0.764 / 0.855 / 0.660 |
| RTX 4090 | `Xenith` | 0.5% | **365.5** | **0.880** |
| RTX 4090 | `OneZ***Miner 1.8.7` / `Pe*kMiner 2.22.3` / `B*Miner 100.90` | 1–2% | 365.5 / 352.5 / 339.4 | 0.813 / 0.785 / 0.755 |
| RTX 5080 | `Xenith` | 0.5% | **227.8** | **0.884** |
| RTX 5080 | `OneZ***Miner 1.8.7` / `Pe*kMiner 2.22.1` / `B*Miner 100.90` | 1–2% | 205.7 / 201.9 / 198.9 | 0.800 / 0.785 / 0.771 |

![GPU별 사용자 순해시레이트](./assets/benchmark-hashrate.png)

![GPU별 보드 전력 효율](./assets/benchmark-efficiency.png)

전체 38개 GPU 벤치마크와 실시간 풀 프리셋은 **[powcoins.ai/xenith](https://powcoins.ai/xenith)** 에서 확인하세요.

## 5. 변경 내역 (v2.3.4)

- **Parano1d(`NOID` / Poseidon2b) `+3.39%` 커널 가속 및 Epic Cash(`EPIC`) Stratum 호환성 강화**: Poseidon2b GPU 해시레이트를 향상하고 공식 `EpicCash/epic` Stratum 규격(`pre_pow` 해싱, 63비트 멀티 GPU 논스 분할, `Epicbox` `address@domain#worker` 로그인, 유휴 `keepalive`)을 완벽 지원하며, 호스트-디바이스 연산 무결성 검증과 `4096`자 양자내성 지갑 주소 검증을 추가했습니다.
- **무외부 의존성 웹 콘솔(`--ui-console`) 및 전력 프로필(`--power-profile quiet|balanced|turbo`)**: `:4068/dashboard` 실시간 텔레메트리·라이브 튜닝(`--live-apply`) 및 `--re-tune` / `--profit-scan` 재실행 방지 캐시(`--bypass-tune-cache`로 강제 재측정) 추가.
- **전기요금 차감 순수익 스캔(`--profit-scan [fast|deep]`, `--apply-scan`)**: 중단 복구형 그리드 탐색 및 주기적 재평가(`--reprice-interval`) 지원.
- **코어 전압·패브릭·온도 팬 커브 제어**: `--core-mv`, `--undervolt-seek`, `--fabric-scale`, `--fabric-floor-mv`, `--fabric-cap-mhz`, `--sram-floor-mv`, `--thermal-fan 60C@25-75`, `--fan-response`, `--fault-trace` 장애 추적 추가.
- **데스크톱 공존 및 리전 RTT 기반 페일오버**: `--desktop-yield`, `--compute-quota`, `--vram-cap`, `--hold-mem-lock` 및 `--region-rtt-rank`, `--primary-hold-sec`, `--cert-pin-first`, `--cert-pubkey-sha256` 지원.
- **34종 GPU PoW 코인 · 동시 협동 채굴(`--co-coin`) & `POWCOINS Desktop 2.3.4`(`win64`)**: Pearl(`PRL`) 0.5% · 알트코인 2.0% 수수료 유지, 기존 `/etc/xenith/config.json` 및 이전 CLI 플래그 완벽 하위 호환 ([PARAMETERS.md](./PARAMETERS.md) 참고).

## 6. 지원 및 라이선스

- **실행 환경**: Linux `x86_64`(`glibc >= 2.30`) 자체 런타임 내장으로 Python, `zstd`, CUDA Toolkit 별도 설치 불필요.
- **문의**: 문제 제보 시 OS/커널, GPU 및 드라이버 버전, 풀 주소, `/var/log/xenith/miner.log`(HiveOS는 `/var/log/miner/custom/xenith.log`) 처음 약 40줄을 첨부해 주세요.
- **라이선스**: 독점 바이너리 배포 — [LICENSE](../LICENSE) 및 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md) 참고.
