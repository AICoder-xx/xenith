# Xenith v2.4.1 Parameter, JSON Configuration & Control API Reference / 参数与控制接口完整手册

**[Part I — English Reference](#part-i--english-reference)** | **[第二部分 — 简体中文完整手册](#第二部分--简体中文完整手册)**

> **Fee Disclosure / 开发者费率说明**: Xenith includes a **0.5% developer fee** on Pearl (`PRL` / `pearlhash`) and a **2.0% developer fee** on supported altcoins.
> Xenith 在 Pearl (`PRL` / `pearlhash`) 上的开发者费率为 **0.5%**，在支持的其他 GPU PoW 币种上的开发者费率为 **2.0%**。

---

## Part I — English Reference

### 1. Core Mining, Coins & Pool Connection Options

| CLI Flag | JSON Key | Default | Description |
| :--- | :--- | :--- | :--- |
| `-c`, `--config <PATH>` | — | `null` | Load configuration from a mode-`0600` JSON file (recommended on HiveOS / systemd so zero payout strings appear in `ps aux`). Explicit CLI flags override JSON values. |
| `-a`, `--algo <ID>` | `algo` | `"pearlhash"` | Mining algorithm identifier (e.g. `pearlhash`, `qpow_poseidon2`, `nebhash_v2`, `autolykos2`, `octopus`, `kawpow`, `xelishash_v2`). |
| `--coin <ID>` | `coin` | `null` | Canonical coin ID across all 38 supported GPU PoW coins (e.g. `pearl`, `quantus`, `qubitcoin`, `parano1d`, `proxima`, `neb`, `tenrai`, `qubiqoin`, `powmachina`, `ergo`, `conflux`, `ravencoin`, `xelis`). Required when disambiguating shared tickers such as `QTC`. |
| `--neb-dataset <PATH>` | `neb_dataset` | auto / `/var/tmp/neb-datasets.bin` | Path to mainnet `neb-datasets.bin` (`16,087,037` B, BLAKE3-pinned; also honors `XENITH_NEB_DATASET` or local non-tmpfs `neb-datasets.bin` next to the miner). |
| `-o`, `--pool <URL>` | `pools` | required | Pool preset alias (e.g. `peryn-hk`, `peryn-tls`, `peryn-sg-tls`, `peryn-eu-tls`, `peryn-us-tls`, `peryn-tls-auto`, `pearlhash-tls`, `pearlhash-auto`, `kryptex-tls`, `pearlfortune`) or `tcp://` / `stratum+tcp://` / `tls://` / `login+tcp://` / `login+ssl://` URL (`login+tcp` / `login+ssl` explicitly select the `login`/`job`/`submit` dialect on pools such as K1Pool and LuckyPool; bare `host:port` auto-detects). Repeatable or comma-separated in failover priority order. |
| `-u`, `--wallet <ACCOUNT>` | `wallet` | required | Payout wallet address or unified pool account (`Kr...` on K1Pool, `krx...` or email on Kryptex). Supports `solo:` / `pps:` pool prefixes, `<wallet>.<worker>`, or `<wallet>/<worker>`. |
| `--wallet-file <PATH>` | `wallet_file` | `null` | Read the payout address or pool account from a private mode-`0600` file on disk. |
| `--wallet-stdin` | `wallet_stdin` | `false` | Read one payout account line from standard input on startup (`--dry-run` validates without consuming stdin). |
| `-w`, `--worker <NAME>` | `worker` | hostname | Explicit worker name (`1..30` alphanumeric/`_`/`-` characters; overrides `<wallet>.<worker>` suffix). |
| `-p`, `--pass`, `--password <PASS>` | `password` | `"x"` | Pool password (`x`, static difficulty shorthand `d=131072`, or verbatim case-sensitive pool options up to 256 printable chars such as Peryn USDT payout selectors). |
| `--difficulty <INT>` | `difficulty` | `null` | Explicit static Stratum difficulty hint. |
| `-d`, `--devices <LIST>` | `devices` | `"auto"` | Active GPU indices in PCI bus order (`"auto"` or comma-separated list such as `"0,1,2,3"`). |
| `--vendor <VENDOR>` | `vendor` | `"auto"` | GPU vendor filter: `auto` (mixed NVIDIA + AMD + Intel), `nvidia`, `amd`, or `intel`. |
| `--pearl-proof <MODE>` | `pearl_proof` | `"adaptive"` | Pearl proof pipeline mode: `adaptive` (default — automatic live V3 INT7 ↔ PIP-3 FP8 `cert_version=4` hot-switch without dropping the pool socket), `pip3-fp8` (explicit PIP-3 FP8 `cert_version=4` hot-switch), or `v3-int7` (lock to V3 INT7 only). |
| `--fp8-mode <MODE>` | `fp8_mode` | `"auto"` | Pearl V4 FP8 kernel execution mode (`auto` selects 4-arch native FP8 or 30/40-series 3-IMMA/Ada dual-mode). |
| `--enable-cert-v4` | `enable_cert_v4` | `true` (`adaptive`) | Enable Pearl PIP-3 `cert_version=4` (FP8) Stratum capability negotiation and live V3 ↔ V4 hot-switch (enabled automatically by `--pearl-proof adaptive`; disabled by `--pearl-proof v3-int7`). |
| `--compression <CODEC>` | `compression` | `"auto"` | Pearl Stratum proof wire codec: `auto` (default — advertises `["zstd", "gzip"]`, prefers `zstd` whenever supported by the pool with automatic fallback and 175x wire-expansion safety guard), `zstd`, `gzip`, or `none`. |
| `--pool-format <FMT>` | `pool_format` | `"auto"` | Stratum login identity format: `auto`, `kryptex` (inline `wallet.worker`), `split` (separate `wallet` + `worker`), or `v1` (positional Stratum v1). |
| `--agent <STRING>` | `agent` | `"auto"` | Custom Stratum `User-Agent` string (`auto` adapts automatically for whitelist-enforcing pools). |
| `--submit-timeout <SEC>` | `submit_timeout` | `12.0` | Seconds without upstream share submit ACK before triggering Stratum blackhole failover. |
| `--no-heartbeat` | `no_heartbeat` | `false` | Disable the 5-minute PearlHash v2 outbound idle `mining.heartbeat` keepalive (omits device telemetry). |
| `--no-mux` | `no_mux` | `false` | Disable single-socket Stratum multiplexer and use per-GPU pool sockets. |

---

### 2. Smart Multi-Region Pool Failover, Community SSL (`--cert-pin-first`) & SOCKS5 Proxy

Xenith strictly enforces the **user-configured pool boundary**: it never injects unconfigured third-party fallback pools.

| CLI Flag | JSON Key | Default | Description |
| :--- | :--- | :--- | :--- |
| `--region-rtt-rank` | `region_rtt_rank` | `false` | Concurrently probe TCP/TLS round-trip time (RTT) across configured and same-operator regional endpoints (e.g. Peryn, `pearlhash.io`, Kryptex), selecting the fastest primary plus **top-2 hot-standby backups**. Dual-stack dialer iterates all resolved IPv4/IPv6 records and cleanly bypasses `os error 97` (`EAFNOSUPPORT`) on IPv6-disabled kernels. |
| `--primary-hold-sec <SEC>` | `primary_hold_sec` | `60.0` | Brief-restart hold window in seconds. Across brief primary pool maintenance, holds/retries within `60s` (or uses configured hot standby while probing primary every `30s` for automatic primary failback). |
| `--tls` | `tls` | `false` | Default bare `host:port` pool endpoints to `tls://` transport. |
| `--cert-pin-first` | `cert_pin_first` | `false` | Enable **Trust-On-First-Use (TOFU)** X.509 `SubjectPublicKeyInfo` (SPKI) SHA-256 pinning for community self-signed SSL pool ports (stored atomically in `workdir/tls_tofu_pins.json` with mode `0600`). WebPKI CA and built-in `pearlhash.io` SPKI pins always take priority; subsequent key mismatches fail closed against MITM. |
| `--cert-pubkey-sha256 <PIN>` | `cert_pubkey_pins` | `null` | Explicit leaf X.509 SPKI SHA-256 pin (`<64-hex>`, `sha256//<base64>`, or `host:port=<64-hex>`). Repeatable or comma-separated. |
| `--tls-insecure` | `tls_insecure` | `false` | Legacy per-session opt-in allowing unverified self-signed TLS certificates when neither WebPKI nor SPKI/TOFU pinning is desired. |
| `-x`, `--proxy`, `--socks5 <URI>` | `proxy` | `null` | Fail-closed SOCKS5 proxy (`socks5://[user:pass@]host:port` or `socks5h://host:port` with remote DNS resolution and automatic log credential redaction). |
| `--proxy-user <NAME>` | `proxy_user` | `null` | SOCKS5 proxy username (paired with `--proxy` and `--proxy-pass-file` so proxy credentials never appear in `ps aux` or shell history). |
| `--proxy-pass-file <FILE>` | `proxy_pass_file` | `null` | Read the SOCKS5 proxy password from the first line of `<FILE>` (recommended mode-`0600` secret file). |
| `--proxy-dns <remote\|local>` | `proxy_dns` | `"remote"` | SOCKS5 hostname resolution policy: `remote` (`socks5h://`, resolves pool hostnames on the proxy server with zero local DNS leaks) or `local` (`socks5://`). |
| `--doh`, `--dns-over-https <MODE>` | `doh` / `dns_over_https` | `"auto"` | DNS-over-HTTPS resolution for pool endpoints: `auto` (system DNS first with automatic DoH fallback on DNS/connect failure), `on`, `off`, `cloudflare`, `google`, `quad9`, or a custom `https://` DoH URL. Preserves strict TLS SNI and never bypasses `--proxy`. |
| `--proxy-listen <HOST:PORT>` | `proxy_listen` | `null` | Launch the built-in Xenith LAN Stratum/TLS aggregator proxy listening on `HOST:PORT` (e.g. `0.0.0.0:3333`). |
| `--proxy-upstream <URL>` | `proxy_upstream` | `null` | Upstream Stratum/TLS pool URL(s) for `--proxy-listen` (repeatable for failover). |
| `--proxy-api-port <PORT>` | `proxy_api_port` | `4069` | HTTP status API port for `--proxy-listen` proxy (`0` disables). |
| `--proxy-api-host <HOST>` | `proxy_api_host` | `"127.0.0.1"` | HTTP status API bind host for `--proxy-listen` proxy. |
| `--proxy-dialect <DIALECT>` | `proxy_dialect` | `"auto"` | Upstream Stratum dialect for `--proxy-listen` proxy (`auto` default). |
| `--proxy-worker-mode <MODE>` | `proxy_worker_mode` | `"passthrough"` | Downstream worker naming policy for `--proxy-listen` proxy. |
| `--proxy-allow-loopback-upstream` | `proxy_allow_loopback_upstream` | `false` | Allow loopback upstream endpoints for `--proxy-listen` proxy (local testing). |
| `--proxy-allow-private-upstream` | `proxy_allow_private_upstream` | `false` | Allow private RFC1918 upstream endpoints for `--proxy-listen` proxy. |

---

### 3. Co-Resident Spatial & Time-Sliced Co-Mining

| CLI Flag | JSON Key | Default | Description |
| :--- | :--- | :--- | :--- |
| `--co-coin <ID>` | `co_coin` | `null` | Secondary GPU coin ID (e.g. `quantus`, `parano1d`, `proxima`, `csd_coin`, `midstate`) co-scheduled alongside a primary coin. |
| `--co-pool <URL>` | `co_pools` | `null` | Secondary coin Stratum pool URL(s), repeatable for failover. |
| `--co-wallet <ACC>` | `co_wallet` | `null` | Secondary coin payout wallet or account (supports `<wallet>.<worker>`). |
| `--co-pass <PW>` | `co_pass` | `"x"` | Secondary coin pool password. |
| `--co-quota <0.0..1.0>` | `co_quota` | `null` (`auto`) | Secondary stream SM compute quota ratio (`0.0` to `1.0`, or `auto`). |
| `--dual-factor <SPEC>` | `dual_factor` | `null` | Decimal co-mining secondary factor (`auto`, `pareto`, ratio `0.05..1.0`, or percentage such as `42%`). |
| `--co-duty <10..90>` | `co_duty` | `null` (`75`) | Time-sliced primary duty-cycle percentage (`10..90`) when pairing two compute-bound algorithms. |
| `--tidal-standby-coin <ID>` | `tidal_standby_coin` | `null` | Optional standby coin ID for 3-phase tidal slot-switch loopback benchmark (`--benchmark <SECONDS>`). |
| `--tidal-mode <MODE>` | `tidal_mode` | `"auto"` | Tidal slot-switch benchmark policy mode (`auto`, `neb_window`, `net_profit`, or `schedule`; requires `--benchmark`). |

---

### 4. Auto-Tune, Power Profiles & One-Shot Flight Sheet Hygiene

| CLI Flag | JSON Key | Default | Description |
| :--- | :--- | :--- | :--- |
| `--power-profile <quiet\|balanced\|turbo\|perf-watt>` | `power_profile` | `null` | One-click GPU operating power profile: `quiet` (72% TDP envelope, peak `TH/W`, `58C@25-70` thermal curve), `balanced` (85% TDP envelope), `turbo` (100% TDP sustained hashrate), or `perf-watt` (desktop RTX 5090 170-SM 1800 MHz core lock with stock VRAM clock). |
| `--auto-mclock-opt <MODE>` | `auto_mclock_opt` | `"auto"` | Automated memory-clock optimization policy (`405 MHz` ALU guard or Pearl V4 FP8 Pareto memory-clock optimizer). |
| `--auto-tune` | `auto_tune` | `false` | Calibrate per-GPU optimal clocks/power online during mining, or reuse saved curves from `--tune-profile`. |
| `--re-tune` | `re_tune` | `false` | Recalibrate curves during mining. Protected by **One-Shot Tuning Digest**: if `--re-tune` is left permanently in a HiveOS Flight Sheet, Xenith computes a deterministic SHA-256 digest of `(flags + GPU PCI topology + NVIDIA driver + kernel catalog)` in `oneshot-tuning-digest.json` so subsequent watchdog/reboot restarts reuse the finished profile immediately instead of re-tuning for 15 minutes. |
| `--bypass-tune-cache` | `bypass_tune_cache` | `false` | Bypass the one-shot tuning digest guard and force full recalibration (`--re-tune` or `--profit-scan`) on every startup. |
| `--tune-mode <MODE>` | `tune_mode` | `"efficiency"` | Auto-tune objective: `efficiency` (default), `cap` (default when `--rig-power-cap` is set), `profit`, or `max`. |
| `--hashrate-priority` | `hashrate_priority` | `false` | Auto-tune for maximum stable hashrate within thermal and reliability limits (shorthand for `--auto-tune --tune-mode max`). |
| `--tune-profile-url <URL>` | `tune_profile_url` | `null` | Diskless HTTP/HTTPS autotune cache endpoint (`GET` before calibration, `PUT` on lock/heal; supports `{mac}`, `{mac_hex}`, `{hostname}`, `{worker}`). |
| `--tune-model-fallback` | `tune_model_fallback` | `false` | Warm-start uncalibrated cards from a same-model/same-driver curve in `autotune.json` with a `-30 MHz` core offset guardband. |
| `--export-oc-config <FILE>` | `export_oc_config` | `null` | Export calibrated `autotune.json` curves into a generalized model-keyed `--oc-config` JSON template (standalone or post-calibration). |
| `--rig-power-cap <WATTS>` | `rig_power_cap` | `null` | Whole-rig GPU power budget in Watts (auto-enables `--auto-tune` in `cap` mode and allocates power across mixed GPUs). |
| `--temp-target <CELSIUS>` | `temp_target` | `83.0` | Core GPU junction temperature ceiling in `°C`. |
| `--mem-temp-target <CELSIUS>` | `mem_temp_target` | `95.0` | GDDR6X / GDDR7 / HBM memory junction temperature ceiling in `°C`. |
| `--elec-price <PRICE>` | `elec_price` | `0.0` | Electricity cost per kWh (in the same currency as `--revenue-per-th-day` or USD for `--profit-scan`). |
| `--revenue-per-th-day <REV>` | `revenue_per_th_day` | `0.0` | Daily gross revenue per `TH/s` for `--tune-mode profit`. |
| `--electricity-usd-per-kwh <USD>` | `electricity_usd_per_kwh` | `null` | Electricity cost in USD per kWh for dimensionless multi-algorithm `--tune-mode profit` optimization. |
| `--revenue-usd-per-unit-hour <USD>` | `revenue_usd_per_unit_hour` | `null` | Hourly gross revenue in USD per profile work-rate unit for `--tune-mode profit` optimization. |
| `--slot-overhead-w <WATTS>` | `slot_overhead_w` | `20.0` | Static riser/motherboard overhead in Watts per active GPU before PSU losses. |
| `--psu-efficiency <0..1>` | `psu_efficiency` | `0.92` | Power supply DC/AC conversion efficiency ratio (`0 < ratio <= 1.0`). |
| `--tune-profile <PATH>` | `tune_profile` | `/etc/xenith/autotune.json` | Path to persistent per-GPU curve cache (`workdir/autotune.json` when running unprivileged). |
| `--tune-stock-clocks` | `tune_stock_clocks` | `true` | Manage core and memory locks and restore them unlocked on exit. |
| `--preserve-external-clocks` | `preserve_external_clocks` | `false` | Preserve externally locked clock domains not owned by Xenith's saved baseline. |

---

### 5. Automated `--profit-scan` Net-Yield Solver (`Decimal` Precision)

All revenue, electricity cost, PSU wall draw, pool fee, and net-yield rankings in `--profit-scan` use exact `decimal.Decimal` arithmetic (zero floating-point drift) and persist to a crash-resumable ledger (`workdir/sweep_ledger.json`). If a trial triggers a driver reset or reboot, resuming automatically marks the interrupted point `faulted` so it is never re-applied.

| CLI Flag | JSON Key | Default | Description |
| :--- | :--- | :--- | :--- |
| `--profit-scan [fast\|deep]` | `profit_scan` | `null` | Run automated net-profit clock/voltage scan (`fast` 15s anchor grid or `deep` 45s grid). Protected by the one-shot Flight Sheet digest unless `--bypass-tune-cache` is passed. |
| `--apply-scan <LEDGER>` | `apply_scan` | `null` | Apply the highest net-profit verified point from `latest` (`workdir/sweep_ledger.json`) or an explicit ledger JSON path without re-scanning. |
| `--scan-objective <OBJ>` | `scan_objective` | `"profit"` | Ranking objective for `--profit-scan` / `--apply-scan`: `profit` (net daily yield), `hashrate` (maximum stable hashrate within thermal limit), or `efficiency` (highest `H/W`). |
| `--scan-core-grid <SPEC>` | `scan_core_grid` | `null` | Core clock scan grid in MHz (`MIN:MAX:STEP`, e.g. `1350:1950:150`). |
| `--scan-offset-grid <SPEC>` | `scan_offset_grid` | `null` | Core V/F offset scan grid in MHz (`MIN:MAX:STEP`, e.g. `0:250:50`). |
| `--scan-mem-tiers <LIST>` | `scan_mem_tiers` | `"stock"` | Candidate memory clock tiers in MHz (comma-separated, e.g. `405,810,5001,stock`). Mobile/Workstation Ada P5-sensitive SKUs automatically skip low-clock P5 traps. |
| `--scan-volt-grid <SPEC>` | `scan_volt_grid` | `null` | Core voltage scan grid in mV (`MIN:MAX:STEP`, e.g. `700:850:25`). |
| `--scan-watt-grid <SPEC>` | `scan_watt_grid` | `null` | Power limit scan grid in Watts (`MIN:MAX:STEP`, e.g. `180:280:25`). |
| `--scan-engines <MODES>` | `scan_engines` | `"auto"` | Candidate Pearl kernel engines for paired A/B profit-scan comparison (`auto`, `both` for `compact-b8a3` vs `compact-k6x32`, or comma-separated `compact-b8a3,compact-k6x32,datacenter-native`). |
| `--market-price-usd <DEC>` | `market_price_usd` | `null` | Coin market price in USD as an exact decimal string (e.g. `"0.425"`). |
| `--chain-reward <DEC>` | `chain_reward` | `null` | Chain block reward as an exact decimal string when solving from network difficulty. |
| `--chain-difficulty <DEC>` | `chain_difficulty` | `null` | Chain difficulty (when `--chain-reward` is set) or daily coin yield per unit as an exact decimal string. |
| `--pool-fee-pct <PCT>` | `pool_fee_pct` | `"1.0"` | Pool fee percentage `[0, 100)` as an exact decimal string. |
| `--reprice-interval <MIN>` | `reprice_interval` | `60` | Minutes between periodic net-profit re-evaluations across previously verified scan points (`0` disables). |

---

### 6. Clocks, Low-Level Core/SRAM Voltage, Interconnect Fabric, Thermal Fan & `--live-apply`

Per-GPU hardware flags accept either a **single scalar** (broadcast to all active GPUs) or a **comma-separated list** matching active GPUs (`0` or `*` skips setting on that card). All hardware mutations journal original baselines before writing and restore stock clocks/voltages on `SIGINT`/`SIGTERM`/exit. Legacy `v2.0.x` shorthand flags remain accepted for seamless script upgrades.

| CLI Flag | JSON Key | Default | Description |
| :--- | :--- | :--- | :--- |
| `--power-limit <WATTS>` | `power_limit` | `null` | Power limit in Watts (auto-clamped to each GPU's `[min_limit, max_limit]`). |
| `--mem-lock <MHZ>` | `mem_lock` | `null` | Lock memory clock in MHz (e.g. `810`, `5001`, or `810,*,810`). Zeroes V/F offsets before P-state transitions (anti-Xid-62 guard). |
| `--core-lock <MHZ>` | `core_lock` | `null` | Lock graphics core clock in MHz. |
| `--cclk-mode <0\|1>` | `cclk_mode` | `0` | NVIDIA locked core-clock mode (`0` = standard, `1` = `nvidia-smi --mode=1` efficiency hint; automatically falls back to `0` when unsupported). |
| `--dag-reset-mclock <on\|off>` | `dag_reset_mclock` | `"off"` | Temporarily reset GPU memory offset to `0` during DAG builds and restore afterward (`on` or `off`). |
| `--core-offset <MHZ>` | `core_offset` | `null` | Core V/F frequency offset in NVML MHz (signed integer, e.g. `180` or `-150,150,*`). |
| `--mem-offset <MHZ>` | `mem_offset` | `null` | Memory V/F frequency offset in Linux NVML MHz (signed integer). |
| `--clock-staging-sec <SEC>` | `clock_staging_sec` | `null` | Delay in seconds after DAG/kernel initialization before applying `core-lock` and V/F offsets. |
| `--core-mv <MV>` | `core_mv` | `null` | Target GPU core voltage (`NVVDD`) in mV (`450..1250`, `0` or `*` skips). Capability-probed across R535–R620+; mobile SKUs are safely protected. |
| `--undervolt-seek [DROP_MHZ]` | `undervolt_seek` | `null` | Seek optimal core undervolt in 10 mV steps under load until core clock drops more than `DROP_MHZ` (default `30` MHz). |
| `--fabric-scale <0.50..1.00>` | `fabric_scale` | `null` | GPU interconnect / crossbar fabric-to-GPC clock scale (`0.50..1.00`, `0` or `*` skips). |
| `--fabric-floor-mv <MV>` | `fabric_floor_mv` | `null` | Minimum interconnect / crossbar fabric rail voltage floor in mV (`0` or `*` skips). |
| `--fabric-cap-mhz <MHZ>` | `fabric_cap_mhz` | `null` | Maximum interconnect / crossbar fabric clock cap in MHz (`0` or `*` skips). |
| `--sram-floor-mv <MV>` | `sram_floor_mv` | `null` | Minimum `MSVDD` SRAM/memory rail voltage floor in mV on dual-rail desktop GPUs (RTX 3080/3090, 4080/4090, 5070 Ti/5080/5090). |
| `--thermal-fan <SPEC>` | `thermal_fan` | `null` | Target-temperature thermal fan curve `<target_c>C@<min_pct>-<max_pct>` (e.g. `60C@25-75`), dual core/VRAM target `<core_c>/<mem_c>@<min>-<max>`, named preset (`quiet`, `balanced`, `max`), piecewise curve `50:40,70:70,80:100`, or fixed percentage (`70%`). |
| `--fan-curve <CURVE>` | `fan_curve` | `null` | Piecewise-linear `TEMP_C:FAN_PCT` fan curve (`2..8` monotonic points with `2.0°C` downward hysteresis and `86°C` core / `106°C` VRAM `100%` emergency override), e.g. `50:40,70:70,80:100` or per-GPU `0=50:40,80:100;1=quiet`. |
| `--fan <PCT\|PRESET>` | `fan` | `null` | Fixed fan speed (`1..100`, `0` = driver auto) or thermal preset (`quiet` `72C/100C@30-80`, `balanced` `65C/94C@30-100`, `max` `58C/88C@50-100`). |
| `--oc-config <FILE>` | `oc_config` | `null` | Per-card JSON overclocking profile keyed by GPU UUID, 12-hex device digest, PCI bus address (e.g. `0000:01:00.0`), GPU index, or `"default"` card fallback. Explicit CLI flags take precedence over `--oc-config`. |
| `--fan-response <1..10>` | `fan_response` | `5` | Dynamic thermal fan response speed (`1` = quiet gradual ramp, `10` = rapid cooling). |
| `--live-apply` | — | `false` | Push live clock, profile, voltage, fabric, and fan changes to a running local Xenith daemon (`POST /v1/control/profile` using `--api-key` or `XENITH_API_KEY`) and exit. |
| `--restore-clocks` | — | `false` | Restore all selected GPUs to stock clocks, voltages, offsets, and power limits, clear recovery journals, and exit (no pool or wallet required). |
| `--probe-vcore` | — | `false` | Read-only inspection of per-GPU voltage rail capability, Blackwell `CLK_DOMAIN 4.0` Xid-62 protection status, live VDDC, and crash-safe voltage-hold markers (zero OC writes; respects `XENITH_SM120_NO_VCORE=1`). |
| `--no-persistence` | `no_persistence` | `false` | Do not enable NVML persistence mode (`-pm 1`) on startup. |

---

### 7. Desktop Co-Existence & Play-While-Mining (`workload_limiter`)

| CLI Flag | JSON Key | Default | Description |
| :--- | :--- | :--- | :--- |
| `--compute-quota <10..100>` | `compute_quota` | `null` (`100`) | Target GPU compute duty-cycle quota (`10..100`, scalar or comma-separated per GPU; `*` skips). Uses a deterministic drift-compensated micro-batch pacer and wave-aligned row scaling so 4K video playback and desktop apps remain smooth. |
| `--vram-cap <GIB>` | `vram_cap` | `null` | Maximum VRAM cap in `GiB` per GPU (scalar or per-GPU list; `0` or `*` skips). Reserves free VRAM for games/apps, scales batch/nonce counts down cleanly, or refuses startup with a clear diagnostic before CUDA OOM if below minimum DAG size. |
| `--desktop-yield [SECONDS]` | `desktop_yield` | `null` | Enable automatic desktop/3D yield (`180`s idle threshold when passed without an argument). Immediately pauses GPU compute on active 3D workloads or user input, restores full desktop memory clocks and stock voltage while paused, and re-applies mining clocks once idle resumes. |
| `--hold-mem-lock` | `hold_mem_lock` | `false` | Hold locked memory clock while paused by `--desktop-yield` to avoid multi-monitor GDDR6X/GDDR7 P-state transition flicker (still restores stock core clock and voltage). |

---

### 8. Forensic `--fault-trace`, Benchmarking, Runtime & Watchdog Exit Codes

| CLI Flag | JSON Key | Default | Description |
| :--- | :--- | :--- | :--- |
| `--fault-trace` | — | `false` | Analyze flight-recorder breadcrumbs (`flight_recorder.json`) and Linux `dmesg` / NVML Xid, thermal, and PCIe AER logs to pinpoint the exact GPU index & PCI bus ID responsible for the last fault (plus active 24h single-GPU quarantine status), then exit. |
| `--fault-trace-json` | — | `false` | Output `--fault-trace` in machine-readable `xenith.crash_report.v1` JSON format. |
| `--list-devices` | — | `false` | List CUDA/NVML-visible NVIDIA GPUs in physical `PCI_BUS_ID` order (`GPU#0..N`, VRAM, SMs, `sm_XX`, PCI address, and auto-routed engine) and exit. |
| `--list-devices-json` | — | `false` | Output `--list-devices` inventory in machine-readable `xenith.device_inventory.v1` JSON format and exit. |
| `--list-oc-presets` | — | `false` | Print per-GPU-model 3-tier stable PearlHash OC reference presets (`efficiency` 80% PL + 810 MHz VRAM / `balanced` stock / `turbo` 100%-Max PL + 810 MHz VRAM + Core OC with step-down ladders and receipt-verified net TH/s & TH/W) and exit. |
| `--list-oc-presets-json` | — | `false` | Output `--list-oc-presets` in machine-readable `xenith.oc_presets.v1` JSON format and exit. |
| `--ntfy-topic <TOPIC>` | `ntfy_topic` | `null` | Outbound `ntfy` push topic name (`3..128` alphanumeric/`_`/`-` chars; defaults to `https://ntfy.sh/<TOPIC>` unless `--ntfy-url` overrides the server). |
| `--ntfy-url <URL>` | `ntfy_url` | `null` | Self-hosted or explicit `ntfy` topic HTTPS URL (or RFC1918 LAN `http://` URL when `--allow-lan-webhook` is set). |
| `--ntfy-qr` | `ntfy_qr` | `false` | Print a compact UTF-8 half-block QR code and redacted `ntfy://` subscribe URI in the terminal (exits `0` when run standalone without `--pool`). |
| `--discord-webhook <URL>` | `discord_webhook` | `null` | Outbound HTTPS Discord webhook URL for non-blocking, rate-limited rig notifications (`RG-6` wallet/secret redacted). |
| `--alert-webhook <URL>` | `alert_webhook` | `null` | Outbound HTTPS generic JSON webhook URL (`xenith.alert.v1` POST payload, 5s timeout, 60s per-event cooldown). |
| `--alert-events <LIST>` | `alert_events` | `"start,stop,thermal,gpu_error,failover,stall"` | Comma-separated active outbound alert event types (`start`, `stop`, `thermal`, `gpu_error`, `failover`, `stall`, `all`, or `none`). |
| `--allow-lan-webhook` | `allow_lan_webhook` | `false` | Explicitly allow `http://` alert/ntfy webhooks targeting strictly private RFC1918 LAN IPs (loopback and cloud metadata IPs remain blocked). |
| `--benchmark <SECONDS>` | `benchmark` | `null` | Run a deterministic offline loopback Stratum benchmark for `SECONDS` (no external pool required). |
| `--benchmark-receipt <PATH>` | `benchmark_receipt` | `null` | Write structured benchmark receipt JSON to `<PATH>`. |
| `--dry-run` | — | `false` | Validate GPU routing, VRAM caps, pool configuration, and tuning plan, print redacted JSON launch plan, and exit `0`. |
| `--exit-on-error` | `exit_on_error` | `false` | Drain shares and exit with deterministic watchdog exit codes: `70` (fatal GPU/worker fault), `72` (driver/worker stall timeout), `75` (missing physical/requested GPU). |
| `--no-hive-messages` | `no_hive_messages` | `false` | Suppress sending sanitized critical GPU failure and warning notifications to HiveOS (`/hive/bin/message`). |
| `--stats-interval <SEC>` | `stats_interval` | `15.0` | Seconds between terminal TUI telemetry tables (`0` disables periodic TUI output). |
| `--hashrate-avg <SEC>` | `hashrate_avg` | `30.0` | Rolling local hashrate smoothing window in seconds. |
| `--log-file <PATH>` | `log_file` | `null` | Append plain-text events and periodic TUI tables to `<PATH>`. |
| `--log-file-max <MB>` | `log_file_max` | `50.0` | Maximum `--log-file` size in MiB before atomic rotation to `<PATH>.1` (bounds total log disk footprint to at most `2 * MB`; `0` disables size cap). |
| `--no-color` | — | `false` | Disable ANSI terminal color sequences (also honors `NO_COLOR=1`). |
| `--workdir <PATH>` | `workdir` | `/var/tmp/xenith-runtime-4068` | Private mode-`0700` disk runtime directory (`>= 256 MiB` free disk; never uses `tmpfs` for large datasets). |
| `--install-root <PATH>` | `install_root` | auto | Override installation directory containing `bin/pearl-daemon` and `bin/pearl-5080`. |
| `--size <ROWS>` | `size` | wave-aligned | Advanced: override scanned matrix rows (multiple of `384`, or `256` on `sm_100a`). |
| `--engine <NAME>` | `engine` | auto by SM | Advanced: override Pearl kernel engine (`compact-b8a3`, `compact-k6x32`, `datacenter-native`). |
| `--cubin-override <PATH>` | — | `null` | Advanced: explicit external CUBIN manifest path. |
| `--seconds <SEC>` | `seconds` | `null` | Optional bounded run duration in seconds before clean shutdown. |
| `--version` | — | — | Print Xenith version and engine revision, then exit. |

---

### 9. Web Telemetry & Tuning Console (`--ui-console`) and REST Control API (`:4068`)

| CLI Flag | JSON Key | Default | Description |
| :--- | :--- | :--- | :--- |
| `--ui-console [[HOST:]PORT]` | `ui_console` | `null` | Enable and announce the built-in zero-CDN interactive Web Telemetry & Tuning Console (`http://127.0.0.1:4068/dashboard`). Optional `[host:]port` argument overrides `--api-bind`. |
| `--api-bind <[HOST:]PORT>` | `api_bind` | `null` | Combined HTTP telemetry & console bind address (e.g. `127.0.0.1:4068` or `0.0.0.0:4068`). |
| `--api-host <HOST>` | `api_host` | `"127.0.0.1"` | HTTP telemetry bind host. |
| `--api-port <PORT>` | `api_port` | `4068` | HTTP telemetry bind port (`1..65535`). |
| `--api-control` | `api_control` | `false` | Enable authenticated live control mutations on `:4068`. |
| `--api-key <TOKEN\|@FILE>` | `api_key` | `null` | Control Bearer secret, preferably `@/etc/xenith/control.key` (owned by current user, mode `0600`). |

#### HTTP Endpoints on `:4068`

| Method & Path | Auth | Description |
| :--- | :---: | :--- |
| `GET /` | Read | Returns JSON rig summary by default (100% compatible with `curl`, HiveOS `h-stats.sh`, and farm monitors); content-negotiates the interactive HTML Web Console when browser `Accept: text/html` is sent. |
| `GET /dashboard` | Read | Serves the standalone interactive Web Telemetry & Tuning Console (Dark / Ember themes, live English / 简体中文 switcher, 24h rolling SVG charts, P50/P95 latency breakdown, Profit Scan viewer, and 1-click CLI/`config.json` generator). |
| `GET /v1/telemetry/history` | Read | Returns bounded 24-hour (`600` 1-minute samples) + live (`120` 5-second samples) rolling telemetry ring buffers (`1h / 3h / 24h` averages, board power, efficiency, core/VRAM temps, `VCORE mV`, `Accepted / Duplicate / Rejected` shares, and P95 pool RTT). |
| `GET /r27/diagnostics` | Read | Detailed per-GPU proof wire compression, header switch, and P50/P95 latency diagnostics. |
| `GET /metrics` | Read | Prometheus text exposition endpoint for Grafana / VictoriaMetrics farm monitoring. |
| `GET /v1/profit-scan/results` | Read | Returns `xenith.oc_sweep.results.v1` JSON with verified trials, exact decimal string net-profit breakdown, ETA, and active best operating point per GPU. |
| `GET /v1/oc-presets` | Read | Returns `xenith.oc_presets.v1` JSON with 3-tier receipt-backed stable OC presets (`efficiency`, `balanced`, `turbo`), silicon-lottery step-down ladders, and local GPU model matches. |
| `POST /v1/control/gpu` | `Bearer` + CSRF | Pause or resume individual GPUs or `"all"` (`{"action": "pause", "gpus": [0]}`) while keeping the Stratum socket hot. |
| `POST /v1/control/profile` | `Bearer` + CSRF | Apply one-click `quiet` / `balanced` / `turbo` power profiles or live per-GPU `cclock`, `coff`, `mclock`, `pl`, `vddc_mv`, `xbar_ratio`, and thermal fan curve `60C@25-75` (endpoint used by `--live-apply`). |
| `POST /v1/control/pool` | `Bearer` + CSRF | Switch active pool among configured servers and toggle automatic primary failback. |
| `POST /v1/autotune/recompute` | `Bearer` + CSRF | Update live `--auto-tune` thermal/power/profit policy parameters and trigger curve recomputation (`Content-Length <= 8192`, `application/json`, `Origin`/`Host` validated). |

---

### 10. Verified CLI & `config.json` Examples

#### A. Multi-Region TLS Failover + Auto-Tune + Web Console
```sh
xenith --algo pearlhash \
  --pool tls://hk.pool.peryn.ai:3443 \
  --pool singapore.pool.peryn.ai:3333 \
  --wallet '<YOUR_PRL_WALLET>' --worker rig01 \
  --region-rtt-rank --primary-hold-sec 60 \
  --auto-tune --ui-console 127.0.0.1:4068
```

#### B. Community Self-Signed SSL Pool (`pearlhash.io` Built-in SPKI + `--cert-pin-first`)
```sh
xenith --coin pearl \
  --pool tls://pearl-hk-1.pearlhash.io:9443 \
  --pool tls://pearl-sg-1.pearlhash.io:9443 \
  --wallet '<YOUR_PRL_WALLET>.rig02' \
  --cert-pin-first --power-profile balanced
```

#### C. Play-While-Mining Desktop Workstation (Smooth Video + Reserved Gaming VRAM + Desktop Yield)
```sh
xenith --coin pearl \
  --pool tls://hk.pool.peryn.ai:3443 \
  --wallet '<YOUR_PRL_WALLET>.desk01' \
  --compute-quota 65 --vram-cap 8 \
  --desktop-yield 180 --thermal-fan '62C@30-75'
```

#### D. Automated `--profit-scan` with Exact Decimal Economics & Voltage/Fabric Bounds
```sh
xenith --coin pearl \
  --pool hk.pool.peryn.ai:3333 \
  --wallet '<YOUR_PRL_WALLET>.bench01' \
  --profit-scan fast \
  --scan-core-grid 1350:1950:150 \
  --scan-mem-tiers 810,5001,stock \
  --scan-volt-grid 700:825:25 \
  --market-price-usd 0.45 --chain-difficulty 0.12 \
  --elec-price 0.08 --psu-efficiency 0.94 \
  --reprice-interval 60
```

#### E. Co-Resident Spatial Co-Mining (`Ergo` + `Quantus`)
```sh
xenith --coin ergo --pool stratum+tcp://de.ergo.herominers.com:1180 --wallet '<YOUR_ERG_WALLET>.rig01' \
  --co-coin quantus --co-pool tls://qtc-hk.kryptex.network:8049 --co-wallet '<YOUR_QTC_WALLET>.rig01' \
  --co-quota 0.35
```

#### F. Live Running Tuning Update (`--live-apply`) & Forensic GPU Fault Trace (`--fault-trace`)
```sh
xenith --live-apply --api-bind 127.0.0.1:4068 --api-key @/etc/xenith/control.key \
  -d 0,1 --core-mv 740,750 --fabric-scale 0.85 --thermal-fan '60C@25-80'

xenith --fault-trace --workdir /var/tmp/xenith-runtime-4068
```

#### G. Production `config.json` Example (`/etc/xenith/config.json`, mode `0600`)
```json
{
  "coin": "pearl",
  "pools": [
    "tls://hk.pool.peryn.ai:3443",
    "tls://singapore.pool.peryn.ai:3443",
    "tls://pearl-hk-1.pearlhash.io:9443"
  ],
  "wallet": "<YOUR_PRL_WALLET>",
  "worker": "rig-01",
  "password": "x",
  "devices": "auto",
  "pearl_proof": "adaptive",
  "region_rtt_rank": true,
  "primary_hold_sec": 60.0,
  "cert_pin_first": true,
  "auto_tune": true,
  "re_tune": false,
  "tune_mode": "cap",
  "rig_power_cap": 1400.0,
  "temp_target": 80.0,
  "mem_temp_target": 92.0,
  "ui_console": true,
  "api_host": "127.0.0.1",
  "api_port": 4068,
  "api_control": true,
  "api_key": "@/etc/xenith/control.key",
  "stats_interval": 15.0
}
```

---

## 第二部分 — 简体中文完整手册

### 1. 核心挖矿、币种与矿池连接参数

| 命令行参数 | JSON 配置键 | 默认值 | 功能说明 |
| :--- | :--- | :--- | :--- |
| `-c`, `--config <路径>` | — | `null` | 从 `0600` 权限 JSON 配置文件加载参数（推荐在 HiveOS / `systemd` 环境使用，确保 `ps aux` 进程列表零钱包地址暴露）；显式传入的命令行参数优先级高于 JSON 配置。 |
| `-a`, `--algo <算法>` | `algo` | `"pearlhash"` | 挖矿算法标识（如 `pearlhash`、`qpow_poseidon2`、`nebhash_v2`、`autolykos2`、`octopus`、`kawpow`、`xelishash_v2`）。 |
| `--coin <币种ID>` | `coin` | `null` | 规范币种 ID，支持全部 38 个 GPU PoW 币种（如 `pearl`、`quantus`、`qubitcoin`、`parano1d`、`proxima`、`neb`、`tenrai`、`qubiqoin`、`powmachina`、`ergo`、`conflux`、`ravencoin`、`xelis`）。用于消除同名代号（如 `QTC`）歧义。 |
| `--neb-dataset <路径>` | `neb_dataset` | 自动探测 / `/var/tmp/neb-datasets.bin` | 主网 `neb-datasets.bin` 数据集路径（`16,087,037` B，强制 BLAKE3 校验；亦支持 `XENITH_NEB_DATASET` 或自动识别程序同目录非 `tmpfs` 磁盘下的 `neb-datasets.bin`）。 |
| `-o`, `--pool <地址>` | `pools` | 必填 | 矿池预设别名（如 `peryn-hk`、`peryn-tls`、`peryn-sg-tls`、`peryn-eu-tls`、`peryn-us-tls`、`peryn-tls-auto`、`pearlhash-tls`、`pearlhash-auto`、`kryptex-tls`、`pearlfortune`）或 `tcp://` / `stratum+tcp://` / `tls://` / `login+tcp://` / `login+ssl://` 矿池地址（`login+tcp` / `login+ssl` 可在 K1Pool、LuckyPool 等拒绝标准 `mining.subscribe` 的矿池上显式直连 `login`/`job`/`submit` 方言，裸 `host:port` 自动识别）；可重复指定或逗号分隔组成故障切换队列。 |
| `-u`, `--wallet <账户>` | `wallet` | 必填 | 收款钱包地址或矿池统一子账户（K1Pool `Kr...`、Kryptex `krx...` 或邮箱），支持 `solo:` / `pps:` 前缀以及 `<钱包>.<矿机名>` 格式。 |
| `--wallet-file <路径>` | `wallet_file` | `null` | 从磁盘 `0600` 私密文件读取收款地址或矿池账户。 |
| `--wallet-stdin` | `wallet_stdin` | `false` | 启动时从标准输入读取单行收款账户（`--dry-run` 预检模式下不阻塞读取）。 |
| `-w`, `--worker <矿机名>` | `worker` | 主机名 | 显式指定矿机名称（`1..30` 位字母/数字/`_`/`-`，覆盖钱包后缀中的矿机名）。 |
| `-p`, `--pass`, `--password <密码>` | `password` | `"x"` | 矿池密码（常规填 `x`、`d=131072` 静态难度简写，或最长 256 字符区分大小写原样透传的矿池选项，如 Peryn USDT 结算密码）。 |
| `--difficulty <整数>` | `difficulty` | `null` | 显式指定静态 Stratum 份额难度。 |
| `-d`, `--devices <列表>` | `devices` | `"auto"` | 按 PCI 总线顺序选择参与挖矿的 GPU 序号（`"auto"` 或逗号分隔如 `"0,1,2,3"`）。 |
| `--vendor <厂商>` | `vendor` | `"auto"` | GPU 厂商筛选：`auto`（NVIDIA + AMD + Intel 混插）、`nvidia`、`amd` 或 `intel`。 |
| `--pearl-proof <模式>` | `pearl_proof` | `"adaptive"` | Pearl 证明流水线模式：`adaptive`（默认，V3 INT7 ↔ PIP-3 FP8 `cert_version=4` 实盘无缝自动热切换且不断连）、`pip3-fp8`（显式启用 PIP-3 FP8 `cert_version=4` 热切换）或 `v3-int7`（锁定仅跑 V3 INT7）。 |
| `--fp8-mode <模式>` | `fp8_mode` | `"auto"` | Pearl V4 FP8 内核执行模式（`auto` 自动选择 4 架构原生 FP8 或 30/40 系 3-IMMA/Ada 双模式）。 |
| `--enable-cert-v4` | `enable_cert_v4` | `true`（`adaptive`） | 启用 Pearl PIP-3 `cert_version=4` (FP8) Stratum 协商与实盘热切换（`--pearl-proof adaptive` 默认开启；传入 `--pearl-proof v3-int7` 可关闭）。 |
| `--compression <编码>` | `compression` | `"auto"` | Pearl 证明传输压缩格式：`auto`（默认宣告 `["zstd", "gzip"]` 并优先选用 `zstd`，不兼容时自动回退且内置 175 倍膨胀护栏）、`zstd`、`gzip` 或 `none`。 |
| `--pool-format <格式>` | `pool_format` | `"auto"` | Stratum 登录账户格式：`auto`（自动适配）、`kryptex`（内联 `钱包.矿机名`）、`split`（分离 `wallet` 与 `worker`）或 `v1`（位置参数 Stratum v1）。 |
| `--agent <字符串>` | `agent` | `"auto"` | 自定义 Stratum `User-Agent` 标识（`auto` 会针对白名单矿池自动适配）。 |
| `--submit-timeout <秒>` | `submit_timeout` | `12.0` | 上游提交份额未收到确认（ACK）的最大超时秒数，超时后立即触发无损重提与备用矿池切换。 |
| `--no-mux` | `no_mux` | `false` | 关闭单连接 Stratum 多路复用器，回退为每张 GPU 独立矿池连接。 |

---

### 2. 智能多区域测速防抖切换、社区自签名 SSL (`--cert-pin-first`) 与 SOCKS5 代理

Xenith 严格遵守**用户配置矿池边界**：绝不注入任何未配置的第三方矿池。

| 命令行参数 | JSON 配置键 | 默认值 | 功能说明 |
| :--- | :--- | :--- | :--- |
| `--region-rtt-rank` | `region_rtt_rank` | `false` | 并发探测已配置矿池及同一运营商多区域节点（如 Peryn、`pearlhash.io`、Kryptex）的 TCP/TLS 往返延迟（RTT），自动锁定最快主节点并保留**前 2 个最快热备节点**。双栈连接器会遍历全部 IPv4/IPv6 解析结果，在禁用 IPv6 的内核上自动跳过 `os error 97` (`EAFNOSUPPORT`)。 |
| `--primary-hold-sec <秒>` | `primary_hold_sec` | `60.0` | 主矿池短暂重启保持窗口（默认 `60` 秒）。主池短暂维护重连时在 60 秒窗口内平滑保持/热备过渡，并在切往备用节点期间每 `30` 秒探测主池，恢复后自动回切主池。 |
| `--tls` | `tls` | `false` | 当传入裸 `host:port` 地址时默认启用 `tls://` 加密传输。 |
| `--cert-pin-first` | `cert_pin_first` | `false` | 为社区自签名 SSL 矿池端口开启 **首次信任公钥固定（TOFU SPKI Pinning）**，将对端 X.509 `SubjectPublicKeyInfo` SHA-256 指纹原子写入 `workdir/tls_tofu_pins.json`（`0600` 权限）。系统 WebPKI 证书与内置 `pearlhash.io` SPKI 指纹始终优先；后续若公钥突变将立即阻断以防中间人攻击，无需全局盲关 TLS 校验。 |
| `--cert-pubkey-sha256 <指纹>` | `cert_pubkey_pins` | `null` | 显式绑定矿池证书公钥 SHA-256 指纹（支持 `<64位十六进制>`、`sha256//<base64>` 或 `host:port=<64位十六进制>`，可重复传入）。 |
| `--tls-insecure` | `tls_insecure` | `false` | 兼容选项：在用户显式指定时允许目标矿池端口跳过自签名证书链校验。 |
| `-x`, `--proxy`, `--socks5 <URI>` | `proxy` | `null` | 故障关闭（Fail-Closed）SOCKS5 代理（支持 `socks5://[user:pass@]host:port` 与远程 DNS 解析 `socks5h://`，日志自动脱敏账号密码）。 |
| `--proxy-user <用户名>` | `proxy_user` | `null` | SOCKS5 代理认证用户名（配合 `--proxy` 与 `--proxy-pass-file` 使用，避免账号密码出现在 `ps aux` 进程参数或历史记录中）。 |
| `--proxy-pass-file <路径>` | `proxy_pass_file` | `null` | 从指定文件首行读取 SOCKS5 代理密码（推荐使用 `0600` 权限私密文件）。 |
| `--proxy-dns <remote\|local>` | `proxy_dns` | `"remote"` | SOCKS5 域名解析模式：`remote`（`socks5h://`，由代理端完成矿池域名解析，零本机 DNS 泄露）或 `local`（`socks5://` 本机解析）。 |
| `--doh`, `--dns-over-https <模式>` | `doh` / `dns_over_https` | `"auto"` | 矿池域名 DNS-over-HTTPS（DoH）解析策略：支持 `auto`（默认，优先系统 DNS 并在解析或连接失败时自动回退至 DoH）、`on`、`off`、`cloudflare`、`google`、`quad9` 或自定义 `https://` DoH 地址；严格保留池端 TLS SNI 且绝不绕过 `--proxy`。 |
| `--proxy-listen <主机:端口>` | `proxy_listen` | `null` | 启动内置 Xenith 局域网 Stratum/TLS 聚合代理监听地址（如 `0.0.0.0:3333`）。 |
| `--proxy-upstream <地址>` | `proxy_upstream` | `null` | `--proxy-listen` 代理的上游 Stratum/TLS 矿池地址（可重复传入用于故障切换）。 |
| `--proxy-api-port <端口>` | `proxy_api_port` | `4069` | `--proxy-listen` 代理 HTTP 状态接口端口（`0` 关闭）。 |
| `--proxy-api-host <主机>` | `proxy_api_host` | `"127.0.0.1"` | `--proxy-listen` 代理 HTTP 状态接口监听主机。 |
| `--proxy-dialect <方言>` | `proxy_dialect` | `"auto"` | `--proxy-listen` 代理上游 Stratum 协议方言（默认 `auto`）。 |
| `--proxy-worker-mode <模式>` | `proxy_worker_mode` | `"passthrough"` | `--proxy-listen` 代理下游矿机名透传/改写策略。 |
| `--proxy-allow-loopback-upstream` | `proxy_allow_loopback_upstream` | `false` | 允许 `--proxy-listen` 代理连接本机回环上游（本地测试用）。 |
| `--proxy-allow-private-upstream` | `proxy_allow_private_upstream` | `false` | 允许 `--proxy-listen` 代理连接私有 RFC1918 内网上游地址。 |

---

### 3. 同卡空间复用与时间切片协同双挖参数

| 命令行参数 | JSON 配置键 | 默认值 | 功能说明 |
| :--- | :--- | :--- | :--- |
| `--co-coin <币种ID>` | `co_coin` | `null` | 协同副挖币种 ID（如在显存带宽型主币旁并行调度 `quantus`、`parano1d`、`proxima`、`csd_coin`、`midstate` 等算力型副币）。 |
| `--co-pool <地址>` | `co_pools` | `null` | 协同副币矿池地址（可重复传入作为备用池）。 |
| `--co-wallet <钱包>` | `co_wallet` | `null` | 协同副币收款钱包或账户（支持 `<钱包>.<矿机名>`）。 |
| `--co-pass <密码>` | `co_pass` | `"x"` | 协同副币矿池密码。 |
| `--co-quota <0.0..1.0>` | `co_quota` | `null` (`auto`) | 协同副挖流 SM 算力配额比例（`0.0` 至 `1.0` 或 `auto`）。 |
| `--dual-factor <规格>` | `dual_factor` | `null` | 精确十进制协同副挖比例（支持 `auto`、`pareto`、小数 `0.05..1.0` 或百分比 `42%`）。 |
| `--co-duty <10..90>` | `co_duty` | `null` (`75`) | 双算力型币种时间切片主币占空比百分比（`10..90`）。 |
| `--tidal-standby-coin <币种ID>` | `tidal_standby_coin` | `null` | 3 阶段潮汐切槽回环基准测试的可选备用币种 ID（配合 `--benchmark <秒>`）。 |
| `--tidal-mode <模式>` | `tidal_mode` | `"auto"` | 潮汐切槽基准策略模式（`auto`、`neb_window`、`net_profit`、`schedule`；需配合 `--benchmark`）。 |

---

### 4. 在线自动调优、能耗档位与飞行表一次性摘要防重扫

| 命令行参数 | JSON 配置键 | 默认值 | 功能说明 |
| :--- | :--- | :--- | :--- |
| `--power-profile <quiet\|balanced\|turbo\|perf-watt>` | `power_profile` | `null` | 一键能耗档位：`quiet`（约 72% 功耗甜点、最高能效比 `TH/W` 与 `58C@25-70` 静音风扇）、`balanced`（85% 均衡档）、`turbo`（100% 满血持续算力档）、`perf-watt`（仅对桌面级 RTX 5090 170 SM 锁定 1800 MHz 核心频率并保持原厂显存频率）。 |
| `--auto-mclock-opt <模式>` | `auto_mclock_opt` | `"auto"` | 自动显存频率优化策略（`405 MHz` ALU 保护或 Pearl V4 FP8 Pareto 显存频率寻优）。 |
| `--auto-tune` | `auto_tune` | `false` | 挖矿过程中在线校准每张显卡的最优频率/功耗曲线，或直接复用 `--tune-profile` 已保存的曲线。 |
| `--re-tune` | `re_tune` | `false` | 重新扫描校准曲线。内置**一次性调优摘要保护（One-Shot Digest）**：即使 HiveOS 飞行表中常驻保留 `--re-tune`，Xenith 也会根据 `(调优参数 + GPU PCI 硬件拓扑 + NVIDIA 驱动版本 + 内核目录版本)` 计算确定性 SHA-256 摘要写入 `oneshot-tuning-digest.json`；后续看门狗或断电重启将直接秒载已完成曲线，避免每次重启重复耗时 15 分钟重扫。 |
| `--bypass-tune-cache` | `bypass_tune_cache` | `false` | 绕过一次性调优摘要缓存保护，强制每次启动都完整重新执行 `--re-tune` 或 `--profit-scan`。 |
| `--tune-mode <模式>` | `tune_mode` | `"efficiency"` | 自动调优目标：`efficiency`（最高能效比）、`cap`（设置 `--rig-power-cap` 时默认启用整机功耗封顶分配）、`profit`（最高净收益）或 `max`（最大持续算力）。 |
| `--hashrate-priority` | `hashrate_priority` | `false` | 算力优先自动调优模式（等价于 `--auto-tune --tune-mode max`，在温度与稳定边界内最大化持续算力）。 |
| `--tune-profile-url <URL>` | `tune_profile_url` | `null` | 无盘机 HTTP/HTTPS 调优曲线远端缓存接口（校准前 `GET` 读取，锁定/自愈后 `PUT` 回写；支持 `{mac}`、`{mac_hex}`、`{hostname}`、`{worker}` 占位符）。 |
| `--tune-model-fallback` | `tune_model_fallback` | `false` | 当新卡无专属曲线时，从同型号同驱动的 `autotune.json` 曲线带 `-30 MHz` 核心保守余量热启动。 |
| `--export-oc-config <路径>` | `export_oc_config` | `null` | 将 `autotune.json` 中已校准曲线导出为按显卡型号泛化的 `--oc-config` JSON 模板（支持独立导出或校准后导出）。 |
| `--rig-power-cap <瓦数>` | `rig_power_cap` | `null` | 整机 GPU 总功耗上限（瓦），自动开启 `cap` 模式并在混插显卡间按边际收益最优分配功耗。 |
| `--temp-target <摄氏度>` | `temp_target` | `83.0` | GPU 核心温度目标上限（`°C`）。 |
| `--mem-temp-target <摄氏度>` | `mem_temp_target` | `95.0` | GDDR6X / GDDR7 / HBM 显存结温目标上限（`°C`）。 |
| `--elec-price <电价>` | `elec_price` | `0.0` | 每度电成本（kWh，币种单位与 `--revenue-per-th-day` 一致，或在 `--profit-scan` 中为 USD）。 |
| `--revenue-per-th-day <收益>` | `revenue_per_th_day` | `0.0` | 每 `TH/s` 每日毛收益（用于 `--tune-mode profit`）。 |
| `--electricity-usd-per-kwh <美元>` | `electricity_usd_per_kwh` | `null` | 每度电美元成本（USD/kWh），用于跨算法无量纲 `--tune-mode profit` 净收益自动寻优。 |
| `--revenue-usd-per-unit-hour <美元>` | `revenue_usd_per_unit_hour` | `null` | 每算力单位每小时美元毛收益（USD/unit·h），用于 `--tune-mode profit` 净收益自动寻优。 |
| `--slot-overhead-w <瓦数>` | `slot_overhead_w` | `20.0` | 每张显卡计入电源损耗前的转接卡/主板静态功耗（默认 `20` W）。 |
| `--psu-efficiency <0..1>` | `psu_efficiency` | `0.92` | 电源转换效率比例（默认 `0.92` 即 92%）。 |
| `--tune-profile <路径>` | `tune_profile` | `/etc/xenith/autotune.json` | 调优曲线持久化文件路径（非 root 用户默认为 `workdir/autotune.json`）。 |
| `--tune-stock-clocks` | `tune_stock_clocks` | `true` | 接管核心/显存锁频并在退出时解锁恢复默认状态。 |
| `--preserve-external-clocks` | `preserve_external_clocks` | `false` | 保留外部工具已锁定的非本进程时钟域。 |

---

### 5. `--profit-scan` 自动化净收益扫描器（`Decimal` 精确十进制算术）

`--profit-scan` 全链路采用 Python `decimal.Decimal` 精确计算产币收入、矿池费率、电源墙插功耗与电费净收益（零二进制浮点误差），并将每个测试点预先落盘至崩溃可续传账本 `workdir/sweep_ledger.json`。若某组高频工作点触发驱动重置或重启，恢复后会自动将该点标记为 `faulted` 永不重复应用。

| 命令行参数 | JSON 配置键 | 默认值 | 功能说明 |
| :--- | :--- | :--- | :--- |
| `--profit-scan [fast\|deep]` | `profit_scan` | `null` | 启动自动化净收益扫描（`fast` 15s 快速锚点网格或 `deep` 45s 深度网格），同样受一次性飞行表摘要保护。 |
| `--apply-scan <账本>` | `apply_scan` | `null` | 直接加载并应用 `latest`（`workdir/sweep_ledger.json`）或指定账本文件中净收益最高的已验证工作点，无需重扫。 |
| `--scan-objective <目标>` | `scan_objective` | `"profit"` | `--profit-scan` / `--apply-scan` 排序目标：`profit`（最高日净收益）、`hashrate`（温控边界内最高稳定算力）或 `efficiency`（最高能效比 `H/W`）。 |
| `--scan-core-grid <范围>` | `scan_core_grid` | `null` | 核心锁频扫描网格 MHz（`最小值:最大值:步长`，如 `1350:1950:150`）。 |
| `--scan-offset-grid <范围>` | `scan_offset_grid` | `null` | 核心频率偏移扫描网格 MHz（`最小值:最大值:步长`，如 `0:250:50`）。 |
| `--scan-mem-tiers <列表>` | `scan_mem_tiers` | `"stock"` | 待测显存锁频档位列表 MHz（如 `405,810,5001,stock`；移动端/工作站 Ada 显卡自动规避低频 P5 陷阱）。 |
| `--scan-volt-grid <范围>` | `scan_volt_grid` | `null` | 核心电压扫描网格 mV（`最小值:最大值:步长`，如 `700:850:25`）。 |
| `--scan-watt-grid <范围>` | `scan_watt_grid` | `null` | 功耗上限扫描网格 W（`最小值:最大值:步长`，如 `180:280:25`）。 |
| `--scan-engines <模式>` | `scan_engines` | `"auto"` | Pearl 多内核引擎成对 A/B 净收益对比模式（`auto`、`both` 同时对比 `compact-b8a3` 与 `compact-k6x32`，或逗号分隔 `compact-b8a3,compact-k6x32,datacenter-native`）。 |
| `--market-price-usd <十进制>` | `market_price_usd` | `null` | 币价（USD 精确十进制字符串，如 `"0.425"`）。 |
| `--chain-reward <十进制>` | `chain_reward` | `null` | 链上区块奖励（精确十进制字符串）。 |
| `--chain-difficulty <十进制>` | `chain_difficulty` | `null` | 链上全网难度（配合区块奖励）或每算力单位日产币量（精确十进制字符串）。 |
| `--pool-fee-pct <百分比>` | `pool_fee_pct` | `"1.0"` | 矿池手续费百分比 `[0, 100)`（精确十进制字符串）。 |
| `--reprice-interval <分>` | `reprice_interval` | `60` | 周期性重算净收益并自动切换至当前最高净收益已验证工作点的间隔分钟数（`0` 关闭）。 |

---

### 6. 锁频、底层核心/SRAM 电压、互联总线、温控风扇曲线与 `--live-apply` 热更新

所有硬件参数均支持**单值全局应用**或**按卡逗号分隔列表**（填 `0` 或 `*` 表示跳过该卡）。任何硬件写入前均会先做原子快照，并在 `SIGINT`/`SIGTERM`/退出或下次启动恢复时确保还原默认出厂状态。同时向下无缝兼容 `v2.0.x` 旧版简写参数。

| 命令行参数 | JSON 配置键 | 默认值 | 功能说明 |
| :--- | :--- | :--- | :--- |
| `--power-limit <瓦数>` | `power_limit` | `null` | 显卡功耗上限（瓦，自动钳制在每张卡硬件允许的 `[最小, 最大]` 范围内）。 |
| `--mem-lock <MHz>` | `mem_lock` | `null` | 锁定显存频率 MHz（如 `810`、`5001` 或 `810,*,810`；切换 P-State 前自动归零核心/显存偏移防止 Xid 62）。 |
| `--core-lock <MHz>` | `core_lock` | `null` | 锁定核心频率 MHz。 |
| `--cclk-mode <0\|1>` | `cclk_mode` | `0` | NVIDIA 核心锁频模式提示（`0` = 标准模式，`1` = `nvidia-smi --mode=1` 能效模式；驱动不支持时自动回退至 `0`）。 |
| `--dag-reset-mclock <on\|off>` | `dag_reset_mclock` | `"off"` | DAG 构建期间临时将显存偏移归零、构建完成后自动恢复（`on` 或 `off`）。 |
| `--core-offset <MHz>` | `core_offset` | `null` | 核心 V/F 频率偏移（NVML MHz，支持正负整数如 `180` 或 `-150,150,*`）。 |
| `--mem-offset <MHz>` | `mem_offset` | `null` | 显存 V/F 频率偏移（Linux NVML MHz，支持正负整数）。 |
| `--clock-staging-sec <秒>` | `clock_staging_sec` | `null` | 挖矿进程就绪或 DAG 生成完成后延迟多少秒再应用核心锁频与偏移。 |
| `--core-mv <mV>` | `core_mv` | `null` | 目标核心电压 `NVVDD`（mV，`450..1250`，`0` 或 `*` 跳过；自动探测 R535–R620+ 驱动能力并保护笔记本移动版显卡）。 |
| `--undervolt-seek [允许掉频MHz]` | `undervolt_seek` | `null` | 满载自动降压寻优：从当前电压按 10 mV 步进下探，直至核心频率下降超过阈值（默认 `30` MHz）前锁定最优电压。 |
| `--fabric-scale <0.50..1.00>` | `fabric_scale` | `null` | GPU 互联交叉总线相对核心频率比例（`0.50..1.00`，`0` 或 `*` 跳过）。 |
| `--fabric-floor-mv <mV>` | `fabric_floor_mv` | `null` | 互联总线最低电压下限 mV（`0` 或 `*` 跳过）。 |
| `--fabric-cap-mhz <MHz>` | `fabric_cap_mhz` | `null` | 互联总线最高频率上限 MHz（`0` 或 `*` 跳过）。 |
| `--sram-floor-mv <mV>` | `sram_floor_mv` | `null` | 双轨桌面旗舰卡（RTX 3080/3090、4080/4090、5070 Ti/5080/5090）`MSVDD` SRAM/显存供电轨最低电压下限 mV。 |
| `--thermal-fan <规则>` | `thermal_fan` | `null` | 目标温度温控风扇曲线 `<目标温度>C@<最低%>-<最高%>`（如 `60C@25-75`）、核心/显存双温目标 `<核心C>/<显存C>@<最低%>-<最高%>`、命名预设（`quiet`、`balanced`、`max`）、多点折线 `50:40,70:70,80:100` 或固定转速百分比（如 `70%`）。 |
| `--fan-curve <曲线>` | `fan_curve` | `null` | 多点分段线性 `温度C:转速%` 风扇曲线（支持 `2..8` 个单调控制点、`2.0°C` 降温迟滞防抖与 `86°C` 核心 / `106°C` 显存 `100%` 紧急满转保护），如 `50:40,70:70,80:100` 或按卡分号配置 `0=50:40,80:100;1=quiet`。 |
| `--fan <转速\|预设>` | `fan` | `null` | 固定风扇转速百分比（`1..100`，`0` 为交还驱动自动控制）或温控预设档位（`quiet` `72C/100C@30-80`、`balanced` `65C/94C@30-100`、`max` `58C/88C@50-100`）。 |
| `--oc-config <路径>` | `oc_config` | `null` | 按卡独立 JSON 超频配置文件，支持以 GPU UUID、12 位设备哈希、PCI 总线号（如 `0000:01:00.0`）、GPU 序号或 `"default"` 兜底键匹配；显式传入的命令行参数优先级始终高于 `--oc-config`。 |
| `--fan-response <1..10>` | `fan_response` | `5` | 温控风扇曲线响应速度（`1` = 安静平缓，`10` = 强力急速降温）。 |
| `--live-apply` | — | `false` | 向本机正在运行的 Xenith 守护进程热推送频率、能耗档位、电压、总线比例与风扇设置（携带 `--api-key` 或 `XENITH_API_KEY` 调用 `POST /v1/control/profile`）并立即退出。 |
| `--restore-clocks` | — | `false` | 将所选显卡立即还原为出厂默认频率、电压、偏移和功耗限制，清理恢复日志后退出（无需提供矿池或钱包）。 |
| `--probe-vcore` | — | `false` | 只读探测各显卡供电轨能力、Blackwell `CLK_DOMAIN 4.0` 防 Xid 62 保护状态、实时核心电压及崩溃防重试挂起标记（零硬件写入；支持 `XENITH_SM120_NO_VCORE=1` 熔断开关）。 |
| `--no-persistence` | `no_persistence` | `false` | 启动时不自动设置 `nvidia-smi -pm 1` 持久模式。 |

---

### 7. 桌面流畅共存与边玩边挖 (`workload_limiter`)

| 命令行参数 | JSON 配置键 | 默认值 | 功能说明 |
| :--- | :--- | :--- | :--- |
| `--compute-quota <10..100>` | `compute_quota` | `null` (`100`) | 目标 GPU 算力配额占空比百分比（`10..100`，支持单值或按卡逗号列表，`*` 跳过）。通过带漂移补偿的微批次节拍器与 SM 波次对齐缩减，保障桌面 4K 视频播放与日常轻度娱乐丝滑不掉帧。 |
| `--vram-cap <GiB>` | `vram_cap` | `null` | 每张显卡允许占用的最大显存上限（`GiB`，支持单值或按卡列表，`0` 或 `*` 跳过）。自动为游戏/创作软件预留空闲显存并按比例缩减批次大小；若低于币种最小 DAG 体积则在启动阶段安全拒绝并给出精确提示，防止 CUDA OOM 崩溃。 |
| `--desktop-yield [秒]` | `desktop_yield` | `null` | 开启桌面空闲挖矿与 3D 负载自动退让（不带数值时默认空闲阈值 `180` 秒）。检测到游戏/3D 渲染进程或键鼠活动时**零延迟暂停算力**，暂停期间自动恢复桌面全速显存频率与默认电压；待空闲恢复后再重新施加挖矿锁频继续运行。 |
| `--hold-mem-lock` | `hold_mem_lock` | `false` | 在 `--desktop-yield` 暂停退让期间保持显存频率锁定不变（避免多显示器 GDDR6X/GDDR7 切换显存 P-State 时闪屏，核心频率与电压仍照常恢复默认）。 |

---

### 8. 故障溯源 (`--fault-trace`)、离线基准、运行目录与看门狗退出码

| 命令行参数 | JSON 配置键 | 默认值 | 功能说明 |
| :--- | :--- | :--- | :--- |
| `--fault-trace` | — | `false` | 解析运行轨迹黑匣子（`flight_recorder.json`）与 Linux `dmesg` / NVML Xid、过热及 PCIe AER 内核日志，精确定位导致上次故障的显卡序号、PCI 总线号、当时超频参数及 24 小时单卡隔离状态，打印报告后退出。 |
| `--fault-trace-json` | — | `false` | 以结构化 `xenith.crash_report.v1` JSON 格式输出 `--fault-trace`。 |
| `--list-devices` | — | `false` | 按物理 `PCI_BUS_ID` 顺序（与 `nvidia-smi` 对齐）列出可用 NVIDIA 显卡序号、显存、SM 数、架构与自动路由引擎后退出。 |
| `--list-devices-json` | — | `false` | 以结构化 `xenith.device_inventory.v1` JSON 格式输出 `--list-devices` 设备清单后退出。 |
| `--list-oc-presets` | — | `false` | 打印各型号 GPU 的三档稳态超频参考预设表（`efficiency` 极限能效甜点档 `80% PL + 810 MHz` / `balanced` 出厂默认稳态档 / `turbo` 满载极限算力档及体质降档阶梯与 100% 实测回执净算力/能效）后退出。 |
| `--list-oc-presets-json` | — | `false` | 以结构化 `xenith.oc_presets.v1` JSON 格式输出 `--list-oc-presets` 三档参考预设后退出。 |
| `--ntfy-topic <主题>` | `ntfy_topic` | `null` | `ntfy` 手机推送告警主题名（`3..128` 位字母/数字/`_`/`-`，默认推送至 `https://ntfy.sh/<主题>`，可配合 `--ntfy-url` 指定自建服务端）。 |
| `--ntfy-url <URL>` | `ntfy_url` | `null` | 自建或显式 `ntfy` 主题 HTTPS 地址（配合 `--allow-lan-webhook` 时支持内网私有地址 `http://`）。 |
| `--ntfy-qr` | `ntfy_qr` | `false` | 在终端打印紧凑型 UTF-8 半块二维码与脱敏后的 `ntfy://` 订阅链接（未指定 `--pool` 单独调用时打印二维码后以 `0` 退出）。 |
| `--discord-webhook <URL>` | `discord_webhook` | `null` | Discord 告警 Webhook HTTPS 地址（后台异步非阻塞推送、60 秒冷却防刷屏，强制剔除钱包与密钥隐私）。 |
| `--alert-webhook <URL>` | `alert_webhook` | `null` | 通用 JSON 告警 Webhook HTTPS 地址（发送 `xenith.alert.v1` 结构化 POST，5 秒超时，绝不阻塞挖矿主循环）。 |
| `--alert-events <列表>` | `alert_events` | `"start,stop,thermal,gpu_error,failover,stall"` | 逗号分隔的启用告警事件列表（支持 `start`、`stop`、`thermal`、`gpu_error`、`failover`、`stall`、`all` 或 `none`）。 |
| `--allow-lan-webhook` | `allow_lan_webhook` | `false` | 显式允许向局域网 RFC1918 私有地址发送 `http://` 自建告警（环回地址与云元数据地址始终阻断防 SSRF）。 |
| `--no-heartbeat` | `no_heartbeat` | `false` | 禁用 PearlHash v2 协议 5 分钟空闲 `mining.heartbeat` 保活探测（保活包不含任何设备隐私信息）。 |
| `--benchmark <秒>` | `benchmark` | `null` | 运行指定秒数的确定性本地环回离线基准测试（无需连接外部矿池）。 |
| `--benchmark-receipt <路径>` | `benchmark_receipt` | `null` | 将基准测试结果 JSON 凭证写入指定文件。 |
| `--dry-run` | — | `false` | 校验显卡架构路由、显存配额、矿池与调优计划，输出脱敏后的启动计划 JSON 并以状态码 `0` 退出。 |
| `--exit-on-error` | `exit_on_error` | `false` | 遇到致命硬件故障时排空在途份额并以标准看门狗退出码退出：`70`（GPU/工作进程硬件错误）、`72`（驱动/工作进程响应超时）、`75`（物理掉卡或指定 GPU 缺失）。 |
| `--no-hive-messages` | `no_hive_messages` | `false` | 禁用向 HiveOS（`/hive/bin/message`）推送脱敏后的严重 GPU 故障与告警通知。 |
| `--stats-interval <秒>` | `stats_interval` | `15.0` | 终端 TUI 统计面板刷新间隔秒数（设为 `0` 关闭周期性表格输出）。 |
| `--hashrate-avg <秒>` | `hashrate_avg` | `30.0` | 本地算力滑动平滑时间窗口（秒）。 |
| `--log-file <路径>` | `log_file` | `null` | 将运行事件与无色 TUI 汇总表追加写入日志文件。 |
| `--log-file-max <MB>` | `log_file_max` | `50.0` | 日志文件单文件体积上限（MiB），达到上限时原子轮转至 `<路径>.1`（总磁盘占用严格不超过 `2 * MB`；设为 `0` 关闭容量限制）。 |
| `--no-color` | — | `false` | 禁用终端 ANSI 彩色输出（亦支持 `NO_COLOR=1` 环境变量）。 |
| `--workdir <路径>` | `workdir` | `/var/tmp/xenith-runtime-4068` | `0700` 私有磁盘运行状态目录（要求至少 `256 MiB` 可用磁盘空间，严禁将大型 DAG 放入 `tmpfs`）。 |
| `--install-root <路径>` | `install_root` | 自动定位 | 覆盖包含 `bin/pearl-daemon` 与 `bin/pearl-5080` 的安装根目录。 |
| `--size <行数>` | `size` | 波次自动对齐 | 高级参数：覆盖单次扫描矩阵行数（`384` 的整数倍，`sm_100a` 为 `256` 的整数倍）。 |
| `--engine <引擎名>` | `engine` | 按架构自动选择 | 高级参数：覆盖 Pearl 计算内核（`compact-b8a3`、`compact-k6x32`、`datacenter-native`）。 |
| `--cubin-override <路径>` | — | `null` | 高级参数：指定外部自定义 CUBIN 清单路径。 |
| `--seconds <秒>` | `seconds` | `null` | 运行指定秒数后自动平滑退出。 |
| `--version` | — | — | 打印软件版本号与内核代号后退出。 |

---

### 9. 本地 Web 遥测与调优控制台 (`--ui-console`) 与鉴权 REST 接口 (`:4068`)

| 命令行参数 | JSON 配置键 | 默认值 | 功能说明 |
| :--- | :--- | :--- | :--- |
| `--ui-console [[主机:]端口]` | `ui_console` | `null` | 开启内置零外部 CDN 的本地交互式 Web 遥测与调优控制台（默认 `http://127.0.0.1:4068/dashboard`，可选传入 `[主机:]端口` 覆盖绑定地址）。 |
| `--api-bind <[主机:]端口>` | `api_bind` | `null` | 遥测与控制台 HTTP 绑定地址（如 `127.0.0.1:4068` 或 `0.0.0.0:4068`）。 |
| `--api-host <主机>` | `api_host` | `"127.0.0.1"` | HTTP 监听主机地址。 |
| `--api-port <端口>` | `api_port` | `4068` | HTTP 监听端口号（`1..65535`）。 |
| `--api-control` | `api_control` | `false` | 启用 `:4068` 鉴权在线调参与单卡控制写入接口。 |
| `--api-key <令牌\|@文件>` | `api_key` | `null` | 控制接口 `Bearer` 密钥，推荐使用 `@/etc/xenith/control.key`（当前用户所有且权限为 `0600`）。 |

#### `:4068` HTTP 接口一览

- **`GET /`**：默认返回 JSON 实时矿机状态（完全兼容 `curl`、HiveOS `h-stats.sh` 与矿场监控脚本）；浏览器访问携带 `Accept: text/html` 时自动协商返回交互式 Web 控制台页面。
- **`GET /dashboard`**：交互式 Web 遥测与调优控制台（支持深色/琥珀主题、简体中文/English 无混杂实时切换、`1440x900` 桌面与 `390x844` 移动端自适应、24 小时曲线、P95 延迟分析、收益扫描排行表及一键复制 CLI / `config.json`）。
- **`GET /v1/telemetry/history`**：返回 24 小时（`600` 个 1 分钟采样点）与实时（`120` 个 5 秒采样点）环形缓冲历史数据（`1h / 3h / 24h` 均算力、功耗、能效、核心/显存温度、`VCORE mV`、`Accepted / Duplicate / Rejected` 份额拆分及矿池 P95 RTT）。
- **`GET /r27/diagnostics`**：证明压缩率、任务切换与底层延迟诊断详情。
- **`GET /metrics`**：Prometheus 标准监控指标输出接口。
- **`GET /v1/profit-scan/results`**：返回 `xenith.oc_sweep.results.v1` 收益扫描试验列表与精确十进制净收益排行。
- **`GET /v1/oc-presets`**：只读返回 `xenith.oc_presets.v1` 三档实测稳态超频参考预设（`efficiency` / `balanced` / `turbo`）、降档阶梯及本机已识别显卡匹配结果。
- **`POST /v1/control/gpu`**（`{"action": "pause", "gpus": [0]}`） / **`POST /v1/control/profile`** / **`POST /v1/control/pool`** / **`POST /v1/autotune/recompute`**：在线暂停/恢复单卡、一键切换 `quiet` / `balanced` / `turbo` 能耗档位与 `60C@25-75` 温控风扇曲线、在线切换已配置矿池及重算在线自动调优策略（强制校验 `Authorization: Bearer <TOKEN>` 常量时间比对、`Content-Length <= 8192`、`application/json` 及 `Origin`/`Host` 防跨站请求伪造）。
