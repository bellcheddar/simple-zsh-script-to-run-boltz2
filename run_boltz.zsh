#!/usr/bin/env zsh

LOGFILE="boltz_run_$(date +%Y%m%d_%H%M%S).log"

export PYTORCH_ENABLE_MPS_FALLBACK=1

{
  echo "=== Started at $(date) ==="

  boltz predict ./inputs \
    --use_potentials \
    --diffusion_samples 1 \
    --use_msa_server \
    --num_workers 8 \
    --accelerator gpu \
    --out_dir ./output

  echo "=== Finished at $(date) ==="
} 2>&1 | tee "$LOGFILE"
