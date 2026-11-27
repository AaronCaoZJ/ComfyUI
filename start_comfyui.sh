#!/usr/bin/env bash
# 启动本地 ComfyUI（Apple Silicon / MPS）
# 用法: ./start_comfyui.sh [额外参数]，例如 ./start_comfyui.sh --force-upcast-attention
cd "$(dirname "$0")"
export PYTORCH_ENABLE_MPS_FALLBACK=1   # MPS 不支持的算子回退到 CPU，避免报错
exec .venv/bin/python main.py --enable-manager --listen 127.0.0.1 --port 8188 "$@"
