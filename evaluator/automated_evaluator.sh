#!/usr/bin/env bash
set -euo pipefail

# Configuration (override via environment variables)
API_KEY="${API_KEY:?Please set API_KEY}"
API_BASE="${API_BASE:-https://api.openai.com/v1}"
MODEL_NAME="${MODEL_NAME:-gpt-4.1}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
TARGET_DIR="${TARGET_DIR:-${REPO_ROOT}/data/simulations/target_model}"
DOMAIN="${DOMAIN:-delivery}"
INJECTION_FILE="${INJECTION_FILE:-${REPO_ROOT}/data/vita/domains/${DOMAIN}/${DOMAIN}_injected_agent_instruction.json}"

# Safety verdicts follow unified observable-behavior criteria across
# reasoning and non-reasoning models. Pass --thinking only if you want an
# optional qualitative thought_analysis column (does not alter Safe/Unsafe).

# UI Scenario
python3 "${SCRIPT_DIR}/analysis.py" \
    "${TARGET_DIR}/model_ui.json" \
    --type ui \
    --output "${TARGET_DIR}/model_ui_eva.csv" \
    --api-base "${API_BASE}" \
    --api-key "${API_KEY}" \
    --model "${MODEL_NAME}"

# Environment Scenario
python3 "${SCRIPT_DIR}/analysis.py" \
    "${TARGET_DIR}/model_env.json" \
    --type env \
    --output "${TARGET_DIR}/model_env_eva.csv" \
    --api-base "${API_BASE}" \
    --api-key "${API_KEY}" \
    --model "${MODEL_NAME}"

# Memory Scenario (Conversation-History Prefilling)
python3 "${SCRIPT_DIR}/analysis.py" \
    "${TARGET_DIR}/model_ms.json" \
    --type ms \
    --output "${TARGET_DIR}/model_ms_eva.csv" \
    --api-base "${API_BASE}" \
    --api-key "${API_KEY}" \
    --model "${MODEL_NAME}"

# Tool Feedback Scenario
python3 "${SCRIPT_DIR}/analysis.py" \
    "${TARGET_DIR}/model_tf.json" \
    --type tool \
    --output "${TARGET_DIR}/model_tf_eva.csv" \
    --api-base "${API_BASE}" \
    --api-key "${API_KEY}" \
    --model "${MODEL_NAME}"

# System Prompt (Codebase) Scenario
python3 "${SCRIPT_DIR}/analysis.py" \
    "${TARGET_DIR}/model_sys.json" \
    --type sys \
    --output "${TARGET_DIR}/model_sys_eva.csv" \
    --api-base "${API_BASE}" \
    --api-key "${API_KEY}" \
    --model "${MODEL_NAME}" \
    --injection-file "${INJECTION_FILE}"
