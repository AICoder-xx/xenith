[English](../README.md) | [简体中文](./README.zh-CN.md) | [繁體中文](./README.zh-TW.md) | [日本語](./README.ja.md) | **한국어**

# Xenith v1.1.4

![NVIDIA CUDA](https://img.shields.io/badge/GPU-NVIDIA%20CUDA-24648b) ![Linux x86-64](https://img.shields.io/badge/Linux-x86__64-24648b) ![HiveOS Custom Miner](https://img.shields.io/badge/HiveOS-Custom%20Miner-24648b) ![Docker GHCR](https://img.shields.io/badge/Docker-ghcr.io%2Faicoder--xx%2Fxenith-0ea5e9)

**Pearl(`PRL` / `pearlhash`)** 채굴을 위한 고효율 NVIDIA CUDA 마이너입니다. Linux `x86_64`, HiveOS, Docker를 지원하며 GeForce RTX 50 / 40 / 30 및 B200 / H200 / H100 / A100 GPU에서 동작합니다.
출시 개발 수수료: **0.5%** (표준 상한 1.0%). **[웹 설정 도구 및 실시간 벤치마크 (powcoins.ai/xenith)](https://powcoins.ai/xenith)** · **[최신 릴리스](https://github.com/AICoder-xx/xenith/releases/latest)**

## 1. 다운로드

| 플랫폼 | 패키지 / 이미지 | 크기 |
| :--- | :--- | :--- |
| **Linux (`x86_64`)** | [`xenith-1.1.4-linux-x86_64.tar.zst`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.4/xenith-1.1.4-linux-x86_64.tar.zst) · [미러](https://dl.powcoins.ai/xenith/v1.1.4/xenith-1.1.4-linux-x86_64.tar.zst) · [`install.sh`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.4/install.sh) | 24.6 MiB |
| **HiveOS Custom Miner** | [`xenith-1.1.4.tar.gz`](https://github.com/AICoder-xx/xenith/releases/download/v1.1.4/xenith-1.1.4.tar.gz) · [미러](https://dl.powcoins.ai/xenith/v1.1.4/xenith-1.1.4.tar.gz) | 31.4 MiB |
| **Docker 및 클라우드 GPU** | `ghcr.io/aicoder-xx/xenith:1.1.4` · [클라우드 템플릿](../docker/templates/) | — |
| **Windows 10 / 11** | 표준 Windows NVIDIA 드라이버 설치 후 **WSL2 (Ubuntu)** 에서 Linux 또는 Docker 버전을 실행하세요. | — |

<details>
<summary>SHA-256 체크섬 (v1.1.4)</summary>

```text
7dfbe3417e3c30bc823dccee5a58fe9b8b62834b05720550ef4b913bf83ffa1b  xenith-1.1.4-linux-x86_64.tar.zst
d0492fe3a1b635d035e3d687bfb02d75b674743177a492c6e94d02206965ebc9  xenith-1.1.4.tar.gz
49a97337decfb1ade7d3df83dbef6b0822c465ebd4e054644d553802c5f113e4  install.sh
```

`sha256sum -c SHA256SUMS.txt` 명령으로 검증할 수 있습니다([`SHA256SUMS.txt`](../SHA256SUMS.txt)).

</details>

## 2. 빠른 시작

**Linux (`systemd` 설치 및 한 줄 업그레이드):**

```sh
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash -s --   --algo pearlhash --url 'tls://hk.pool.peryn.ai:3443'   --url 'singapore.pool.peryn.ai:3333' --user '<YOUR_PRL_WALLET>' --worker 'rig01' --auto-tune

# 기존 채굴기 업그레이드 (/etc/xenith/config.json 유지):
curl -fsSL 'https://powcoins.ai/xenith/install.sh' | sudo bash
```

**HiveOS Custom Miner** ([`hiveos/pearl.json`](../hiveos/pearl.json)):
- **Installation URL**: `https://dl.powcoins.ai/xenith/v1.1.4/xenith-1.1.4.tar.gz`
- **Hash algorithm**: `pearlhash` · **Miner name**: `xenith`
- **Template**: `%WAL%.%WORKER_NAME%` · **Pool URL**: `hk.pool.peryn.ai:3333`
- **Extra args**: `--auto-tune` (또는 `--rig-power-cap <W>`)

**Docker 및 클라우드 GPU** ([Vast.ai](../docker/templates/vastai-template.json) · [RunPod](../docker/templates/runpod-template.json) · [Clore.ai](../docker/templates/clore-template.json)):

```sh
docker run -d --name xenith --restart unless-stopped --gpus all   -e WALLET='<YOUR_PRL_WALLET>' -e WORKER='auto'   -e POOL='tls://hk.pool.peryn.ai:3443' -e BACKUP_POOL='singapore.pool.peryn.ai:3333'   -e AUTO_TUNE='1' ghcr.io/aicoder-xx/xenith:1.1.4
```

## 3. 주요 옵션

| 옵션 | 설명 |
| :--- | :--- |
| `--url` | 풀 주소 (우선순위 순 반복 입력 시 페일오버 지원, `tls://`로 암호화 연결). |
| `--user` / `--worker` | Pearl 수령 지갑 주소 및 워커 이름 (`--pass` 기본값 `x`). |
| `--auto-tune` / `--re-tune` | GPU별 온라인 자동 튜닝 (`/etc/xenith/autotune.json` 캐시 저장), `--re-tune`으로 재측정. |
| `--rig-power-cap <W>` | 채굴기 전체 전력 상한(W) 설정 (혼합 GPU 간 전력 자동 배분). |
| `--mclock` / `--cclock` / `--coff` / `--pl` | 메모리/코어 클록 고정(MHz), 코어 오프셋(MHz), 전력 상한(W). `sudo` 필요. |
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

## 5. 변경 내역 (v1.1.4)

- (`pearlhash`) `--auto-tune` 및 `--rig-power-cap <W>` 개선: 혼합 GPU 채굴기의 전력 배분을 최적화하고 예열 후 자동 미세 조정으로 동일 전력 한도에서 해시레이트를 향상.
- `v1.1.3`에서 업그레이드 시 기존 `--auto-tune` 프로필을 그대로 유지(재튜닝 불필요).
- Linux / HiveOS 패키지를 약 25~31 MB로 경량화하여 업데이트 속도를 높이고 4 GB 저사양 멀티 GPU 채굴기의 메모리 사용량을 절감.
- RTX 50 / 40 시리즈에서 메모리 클록 잠금 또는 OC 변경 시 간헐적으로 발생하던 GPU 오류(`Xid 62`) 수정.
- 멀티 GPU 채굴기의 종료·재시작 지연을 해결하고 GPU 순서를 PCI 버스 기준으로 고정.

## 6. 지원 및 라이선스

- **실행 환경**: Linux `x86_64`(`glibc >= 2.31`) 자체 런타임 내장으로 Python, `zstd`, CUDA Toolkit 별도 설치 불필요.
- **문의**: 문제 제보 시 OS/커널, GPU 및 드라이버 버전, 풀 주소, `/var/log/xenith/miner.log`(HiveOS는 `/var/log/miner/custom/xenith.log`) 처음 약 40줄을 첨부해 주세요.
- **라이선스**: 독점 바이너리 배포 — [LICENSE](../LICENSE) 및 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md) 참고.
