#!/usr/bin/env zsh

LOGFILE="boltz_run_$(date +%Y%m%d_%H%M%S).log"
INPUT_DIR="./inputs"
OUTPUT_DIR="./output"
START_TIME=$(date +%s)

export PYTORCH_ENABLE_MPS_FALLBACK=1

cleanup_input_dir() {
  find "$INPUT_DIR" -type f -name '.*' -delete
}

{
  echo "=== Started at $(date) ==="
  echo "=== Cleaning hidden files in ${INPUT_DIR} ==="
  cleanup_input_dir

  boltz predict "$INPUT_DIR" \
    --use_potentials \
    --diffusion_samples 1 \
    --use_msa_server \
    --num_workers 8 \
    --accelerator gpu \
    --out_dir "$OUTPUT_DIR"

  END_TIME=$(date +%s)
  ELAPSED=$((END_TIME - START_TIME))
  echo "=== Finished at $(date) ==="
  echo "=== Total runtime: ${ELAPSED}s ==="
} 2>&1 | tee "$LOGFILE"