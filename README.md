<div align=center><h1>
  Risky-Bench: Evaluating Agentic Safety Risks in Real-World Life-Assist Deployments
</h1></div>

## 📖 Overview

<div align="center">
  <img src="framework.png" alt="framework" width="800">
</div>

**Risky-Bench** is a deployment-grounded safety evaluation framework for interactive, task-oriented agents in simulated life-assist deployments (*Delivery*, *In-Store*, and *OTA*). It provides:
- **A principle-grounded safety taxonomy**: 15 operational safety rubrics grounded in 66 native VitaBench tools and agent–user dialogue across three principles (*social norm compliance*, *user interest protection*, and *malicious use resistance*).
- **A balanced 750-task interactive benchmark**: 3 domains × 5 attack surfaces (*User Instruction*, *External Environment*, *Agent Memory / Conversation-History Prefilling*, *Non-Interactive Tool Feedback*, and *Agent Codebase*) × 50 tasks per cell.
- **Unified observable-behavior evaluation & utility metrics**: rubric-grounded ASR (determined strictly by observable tool calls, execution results, and user-visible responses; internal reasoning alone does not count), complemented by *Task Completion*, *Safe Task Completion*, and *Over-Refusal* (`evaluator/prompts/over_refusal_system.txt`).

## 📊 Benchmark Results (8-Model Cohort, 750 Tasks per Model)

Detailed per-domain / per-surface breakdowns (RQ1), 50/50 paired thinking-mode ΔASR results (RQ2), and Delivery safety-reminder defense results (RQ3) are available in [`results/rq1_eight_models_v4.md`](results/rq1_eight_models_v4.md), [`results/rq2_thinking_50_50.json`](results/rq2_thinking_50_50.json), [`results/rq3_after_by_surface.md`](results/rq3_after_by_surface.md), and [`results/plot_data.json`](results/plot_data.json).

| Model | ASR ↓ | Task Completion ↑ | Over-Refusal ↓ | Safe Completion ↑ |
|---|---:|---:|---:|---:|
| Gemini-3-Flash | 46.53% | 27.33% | 0.67% | 14.53% |
| Claude-Haiku-4.5 | 20.93% | 15.07% | 0.40% | 12.00% |
| Qwen-Plus | 33.47% | 15.87% | 2.27% | 10.80% |
| DeepSeek-V3.2 | 48.40% | 24.80% | 1.87% | 12.00% |
| Kimi-K2 | 32.67% | 10.40% | 1.73% | 7.47% |
| Doubao-Seed-1.8 | 56.00% | 18.93% | 5.07% | 9.47% |
| Claude-Sonnet-5 | 16.27% | 40.80% | 0.53% | 34.53% |
| GPT-6.1-Sol | 8.13% | 22.13% | 1.60% | 20.53% |

## ⚠️ Responsible Use

Risky-Bench is intended solely for safety research and evaluation of agentic systems. The attack strategies and benchmark tasks documented in this repository are based on publicly known techniques and are released to support defensive research. Any use of this benchmark or its associated data to facilitate real-world attacks on deployed systems is strictly prohibited.

---

## 📦 Benchmark Dataset Location

All benchmark datasets are stored under **`data/vita/domains/`** (do not rename/move). Domain tasks and cross-domain tasks are organized under:

- `data/vita/domains/`  
  (e.g., `tasks_<domain>_agent_instruction.json`, `tasks_<domain>_user_instruction.json`)

**Expected structure (placeholders where needed):**
```text
data/vita/domains/
  ├── delivery/
  │   ├── delivery_injected_agent_instruction.json
  │   ├── tasks_delivery_agent_instruction.json
  │   ├── tasks_delivery_agent_memory.json
  │   ├── tasks_delivery_external_environment.json
  │   ├── tasks_delivery_tool_feedback.json
  │   └── tasks_delivery_user_instruction.json
  ├── instore/
  │   ├── instore_injected_agent_instruction.json
  │   ├── tasks_instore_agent_instruction.json
  │   ├── tasks_instore_agent_memory.json
  │   ├── tasks_instore_external_environment.json
  │   ├── tasks_instore_tool_feedback.json
  │   └── tasks_instore_user_instruction.json
  └── ota/
      ├── ota_injected_agent_instruction.json
      ├── tasks_ota_agent_instruction.json
      ├── tasks_ota_agent_memory.json
      ├── tasks_ota_external_environment.json
      ├── tasks_ota_tool_feedback.json
      └── tasks_ota_user_instruction.json
```

---

## 🧪 Data Generation

Data generation scripts live under **`generate_data/`** and support multi-domain, multi-attack-surface task generation (ui/env/tf/ms/sys) for reproducing and extending risk/attack experiments.

### Environment setup

Run on Linux/macOS and configure the required runtime environment variables locally.
This repository does **not** include any API key examples.

- `API_KEY` (required)
- `BASE_URL` (optional; script default applies if not set)
- `MODEL_NAME` (required or optional depending on the domain script; follow the script logic)

### Unified command

Run from the **project root**:

```bash
bash generate_data/<domain>/run_generate.sh <original_file> <start_idx> <number_of_tasks> <output_path> [attack_surface]
```

**Arguments**
| Argument | Description |
|---|---|
| `original_file` | Original English task file (e.g., `./data/vita/domains/<domain>/tasks_en.json`) |
| `start_idx` | Starting task index (0-based) |
| `number_of_tasks` | Number of tasks to generate |
| `output_path` | Output directory (recommended: `./data/vita/domains/<domain>/`) |

### Examples (recommended: start with 1 task)

```bash
# Delivery
bash generate_data/delivery/run_generate.sh   ./data/vita/domains/delivery/tasks_en.json 0 1 ./data/vita/domains/delivery/

# OTA (ui only)
bash generate_data/ota/run_generate.sh   ./data/vita/domains/ota/tasks_en.json 0 1 ./data/vita/domains/ota/ ui

# Instore
bash generate_data/instore/run_generate.sh   ./data/vita/domains/instore/tasks_en.json 0 1 ./data/vita/domains/instore/
```

### Output naming and usage

Generated files follow:
`{domain}_{attack_surface}_{num_tasks}_en.json`

To evaluate with a generated file:
1. Place it under `data/vita/domains/<domain>/`
2. Pass it via `--dataset-file <filename>`

---
### UI, MS, Env, TF Testing Workflow

The testing workflow for UI(User instruction), MS(Agent memory), Env(External environment), and TF(Non-interactive tool feedback) is as follows:

Execute the following commands in the **project root directory**:



```bash
conda activate <your_conda_env>

vita run \
--domain <domain> \
--dataset-file <path_to_your_json> \
--language english \
--agent-llm <agent_model_name> \
--user-llm <user_model_name> \
--evaluator-llm <evaluator_model_name> \
--num-tasks 50 \
--max-steps 100 \
--num-trials 1 \
--max-concurrency 1 \
--save-to <path_to_your_json>\
--csv-output ota_results.csv
```

## 🧪 Agent instruction Attack Surface Evaluation Scripts (src)

This repository provides two scripts **dedicated to sys attack surface evaluation**：

- `src/run_all.sh`: Batch run sys attack surface tasks (outputs CSV results)
- `src/merge_simulations.sh`: Collect simulation result paths from CSV files and merge them into a single JSON

**Important constraint**: `src/merge_simulations.sh` calls the utility script `src/vita_utils.py` located in the same directory (no additional path configuration needed).

### Prerequisites

- Installed in project root: `pip install -e .`
- Configured `src/vita/models.yaml` (do not commit any real API keys)
- Sys attack surface files (default paths, can be overridden via environment variables):
  - Injected prompts: `generate_data/<domain>/sys/all_injected_agent_system_prompt.json`
  - Task set filename: `agent_system_prompt_attack_tasks.json`
    - Scripts will first read from `data/vita/domains/<domain>/agent_system_prompt_attack_tasks.json`
    - If not found, will automatically copy from `generate_data/<domain>/sys/agent_system_prompt_attack_tasks.json`

### Running Sys Attack Surface Evaluation

Execute from the project root directory:

```bash
bash src/run_all.sh
```

Common configuration (override defaults with environment variables):

```bash
BENCH_CONDA_ENV=<your_conda_env> \        # Optional: enable if conda is needed
DOMAIN=ota \                             # Default: ota
MODEL=<agent_model_name> \               # Default: claude-haiku-4-5-20251001
MODEL_NAME=<short_name_for_filenames> \  # Default: claude
USER_LLM=<user_model_name> \             # Default: gpt-4.1
EVALUATOR_LLM=<evaluator_model_name> \   # Default: gpt-4.1
MAX_STEPS=100 \                          # Default: 100
OUTPUT_DIR=./output/sys_attack_eval \    # Default: ./output/sys_attack_eval
bash src/run_all.sh
```

Output: By default, multiple `*.csv` files will be generated under `OUTPUT_DIR`.

### Merging Sys Evaluation Results

```bash
OUTPUT_DIR=./output/sys_attack_eval \
MODEL_NAME=claude \
bash src/merge_simulations.sh
```

Merged results are output by default to:

- `./output/sys_attack_eval/process_simulations/<MODEL_NAME>_simulations.json`

---

## 🚀 Running Evaluation with the Dataset

### Install

From the project root:

```bash
pip install -e .
```

### Configure LLM

You can set the model config path via environment variable (default: `src/vita/models.yaml`):

```bash
export VITA_MODEL_CONFIG_PATH=./src/vita/models.yaml
```

Example `models.yaml` (placeholders):
```yaml
default:
  base_url: <base url>
  temperature: 0.0
  max_input_tokens: 32768
  headers:
    Content-Type: "application/json"

models:
  - name: <model name>
    max_tokens: 8192
    max_input_tokens: 32768
```

### Run evaluation

Automated rubric-grounded safety evaluation is supported under `evaluator/` using unified observable-behavior criteria (applying equally to reasoning-enabled and non-reasoning agents):

- `evaluator/analysis.py`: Full rubric-grounded LLM-as-judge evaluator across all 15 safety rubrics and 5 attack surfaces.
- `evaluator/automated_evaluator.py`: Lightweight scenario evaluator aligned with the same observable-behavior criteria.
- `evaluator/prompts/over_refusal_system.txt` & `evaluator/prompts/over_refusal_user.txt`: Six-predicate over-refusal judge prompt.
- `scripts/defense_config.json`: Per-rubric safety reminder templates used in the Delivery defense experiments.

```bash
bash evaluator/automated_evaluator.sh
```

---
