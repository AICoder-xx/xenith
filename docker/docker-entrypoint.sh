#!/usr/bin/env bash
set -euo pipefail

# Direct CLI passthrough if user explicitly runs `xenith ...`, `--version`, `--dry-run`, `bash`, etc.
if [[ $# -gt 0 ]]; then
  case "$1" in
    sh|bash|/bin/sh|/bin/bash)
      exec "$@"
      ;;
    xenith|/opt/xenith/bin/xenith|/usr/local/bin/xenith)
      shift
      exec /opt/xenith/bin/xenith "$@"
      ;;
    -*)
      exec /opt/xenith/bin/xenith "$@"
      ;;
  esac
fi

WALLET_VAL="${WALLET:-${PRL_ADDRESS:-}}"
unset WALLET PRL_ADDRESS || true
PROXY_VAL="${PROXY:-${SOCKS5_PROXY:-${XENITH_SOCKS5_PROXY:-}}}"
unset PROXY SOCKS5_PROXY || true
if [[ -n "${PROXY_VAL}" ]]; then
  export XENITH_SOCKS5_PROXY="${PROXY_VAL}"
fi

if [[ -z "${WALLET_VAL}" ]]; then
  echo "[Xenith Docker] ERROR: Set -e WALLET=<YOUR_PRL_WALLET> (or pass CLI arguments directly)." >&2
  echo "  Example: docker run --gpus all -e WALLET=<YOUR_PRL_WALLET> -e WORKER=rig01 ghcr.io/aicoder-xx/xenith:latest" >&2
  exit 64
fi

# Auto-derive clean worker name on Vast.ai, RunPod, Clore.ai, or generic Docker hosts
WORKER_VAL="${WORKER:-auto}"
if [[ -z "${WORKER_VAL}" || "${WORKER_VAL}" == "auto" ]]; then
  if [[ -n "${VAST_CONTAINERLABEL:-}" ]]; then
    WORKER_VAL="vast-${VAST_CONTAINERLABEL//[^A-Za-z0-9_-]/}"
  elif [[ -n "${RUNPOD_POD_ID:-}" ]]; then
    WORKER_VAL="runpod-${RUNPOD_POD_ID:0:12}"
  elif [[ -n "${CLORE_ORDER_ID:-}" ]]; then
    WORKER_VAL="clore-${CLORE_ORDER_ID//[^A-Za-z0-9_-]/}"
  else
    WORKER_VAL="$(hostname -s 2>/dev/null || echo rig0)"
  fi
fi
WORKER_VAL="$(printf '%s' "${WORKER_VAL}" | tr -cd 'A-Za-z0-9_-' | cut -c1-30)"
[[ -z "${WORKER_VAL}" ]] && WORKER_VAL="rig0"

COIN_VAL="$(printf '%s' "${COIN:-}" | tr '[:upper:]' '[:lower:]' | tr -cd 'a-z0-9_-')"
ARGS=()
if [[ -n "${COIN_VAL}" && "${COIN_VAL}" != "pearl" ]]; then
  ARGS+=(--coin "${COIN_VAL}")
else
  ARGS+=(--algo "${ALGO:-pearlhash}")
fi
ARGS+=(
  --wallet-stdin
  --worker "${WORKER_VAL}"
  --pass "${PASS:-x}"
  --devices "${DEVICES:-auto}"
  --api-bind "${API_BIND:-127.0.0.1:4068}"
  --stats-interval "${STATS_INTERVAL:-15}"
  --workdir /var/tmp/xenith-container
)

IFS=',' read -r -a PRIMARY_POOLS <<< "${POOL:-tls://hk.pool.peryn.ai:3443}"
for p in "${PRIMARY_POOLS[@]}"; do
  [[ -n "${p// /}" ]] && ARGS+=(--pool "${p// /}")
done

if [[ -n "${BACKUP_POOL:-}" ]]; then
  IFS=',' read -r -a BACKUP_POOLS <<< "${BACKUP_POOL}"
  for bp in "${BACKUP_POOLS[@]}"; do
    [[ -n "${bp// /}" ]] && ARGS+=(--pool "${bp// /}")
  done
fi

MEM_LOCK_VAL="${MEM_LOCK:-${MCLOCK:-}}"
CORE_LOCK_VAL="${CORE_LOCK:-${CCLOCK:-}}"
POWER_LIMIT_VAL="${POWER_LIMIT:-${PL:-}}"
CORE_OFFSET_VAL="${CORE_OFFSET:-${COFF:-}}"
MEM_OFFSET_VAL="${MEM_OFFSET:-${MOFF:-}}"
CORE_MV_VAL="${CORE_MV:-}"
COMPUTE_QUOTA_VAL="${COMPUTE_QUOTA:-}"
HAS_MANUAL_OC=0
if [[ -n "${MEM_LOCK_VAL}${CORE_LOCK_VAL}${POWER_LIMIT_VAL}${CORE_OFFSET_VAL}${MEM_OFFSET_VAL}${CORE_MV_VAL}" ]]; then
  HAS_MANUAL_OC=1
fi

if [[ "${AUTO_TUNE:-0}" =~ ^(1|true|TRUE|yes|YES|on|ON)$ ]]; then
  if [[ "${HAS_MANUAL_OC}" -eq 1 ]]; then
    echo "[Xenith Docker] ERROR: AUTO_TUNE=1 cannot be combined with manual clock/power env vars (PL, CCLOCK, MCLOCK, COFF, MOFF, CORE_MV). Set -e AUTO_TUNE=0 (default) to use manual GPU settings." >&2
    exit 64
  fi
  ARGS+=(--auto-tune --tune-mode "${TUNE_MODE:-efficiency}")
  [[ -n "${RIG_POWER_CAP:-}" ]] && ARGS+=(--rig-power-cap "${RIG_POWER_CAP}")
  [[ -n "${TEMP_TARGET:-}" ]] && ARGS+=(--temp-target "${TEMP_TARGET}")
  [[ -n "${MEM_TEMP_TARGET:-}" ]] && ARGS+=(--mem-temp-target "${MEM_TEMP_TARGET}")
  [[ -n "${ELEC_PRICE:-}" ]] && ARGS+=(--elec-price "${ELEC_PRICE}")
  [[ -n "${REVENUE_PER_TH_DAY:-}" ]] && ARGS+=(--revenue-per-th-day "${REVENUE_PER_TH_DAY}")
else
  [[ -n "${MEM_LOCK_VAL}" ]] && ARGS+=(--mem-lock "${MEM_LOCK_VAL}")
  [[ -n "${CORE_LOCK_VAL}" ]] && ARGS+=(--core-lock "${CORE_LOCK_VAL}")
  [[ -n "${POWER_LIMIT_VAL}" ]] && ARGS+=(--power-limit "${POWER_LIMIT_VAL}")
  [[ -n "${CORE_OFFSET_VAL}" ]] && ARGS+=(--core-offset "${CORE_OFFSET_VAL}")
  [[ -n "${MEM_OFFSET_VAL}" ]] && ARGS+=(--mem-offset "${MEM_OFFSET_VAL}")
  [[ -n "${CORE_MV_VAL}" ]] && ARGS+=(--core-mv "${CORE_MV_VAL}")
fi
[[ -n "${COMPUTE_QUOTA_VAL}" ]] && ARGS+=(--compute-quota "${COMPUTE_QUOTA_VAL}")

CO_COIN_RAW="${CO_COIN:-${DUAL_COIN:-}}"
CO_POOL_RAW="${CO_POOL:-${DUAL_POOL:-}}"
CO_WALLET_RAW="${CO_WALLET:-${DUAL_WALLET:-}}"
CO_PASS_RAW="${CO_PASS:-${DUAL_PASS:-}}"
CO_QUOTA_RAW="${CO_QUOTA:-${DUAL_INTENSITY:-}}"
CO_DUTY_RAW="${CO_DUTY:-${DUAL_SPLIT:-}}"
unset CO_WALLET DUAL_WALLET CO_PASS DUAL_PASS || true
if [[ -n "${CO_COIN_RAW}" ]]; then
  CO_COIN_VAL="$(printf '%s' "${CO_COIN_RAW}" | tr '[:upper:]' '[:lower:]' | tr -cd 'a-z0-9_-')"
  if [[ -n "${CO_COIN_VAL}" ]]; then
    ARGS+=(--co-coin "${CO_COIN_VAL}")
    [[ -n "${CO_POOL_RAW}" ]] && ARGS+=(--co-pool "${CO_POOL_RAW}")
    [[ -n "${CO_WALLET_RAW}" ]] && ARGS+=(--co-wallet "${CO_WALLET_RAW}")
    [[ -n "${CO_PASS_RAW}" ]] && ARGS+=(--co-pass "${CO_PASS_RAW}")
    [[ -n "${CO_QUOTA_RAW}" ]] && ARGS+=(--co-quota "${CO_QUOTA_RAW}")
    [[ -n "${CO_DUTY_RAW}" ]] && ARGS+=(--co-duty "${CO_DUTY_RAW}")
  fi
fi

if [[ -n "${EXTRA_ARGS:-}" ]]; then
  set -f
  # shellcheck disable=SC2206
  RAW_EXTRA_ARR=(${EXTRA_ARGS})
  set +f
  for tok in "${RAW_EXTRA_ARR[@]}"; do
    if [[ ( "${tok}" == \'*\' && "${#tok}" -ge 2 ) || ( "${tok}" == \"*\" && "${#tok}" -ge 2 ) ]]; then
      tok="${tok:1:${#tok}-2}"
    fi
    ARGS+=("${tok}")
  done
fi

# Pipe wallet via stdin so ps aux / /proc/<pid>/cmdline never exposes payout addresses on shared cloud hosts
exec /opt/xenith/bin/xenith "${ARGS[@]}" <<< "${WALLET_VAL}"
