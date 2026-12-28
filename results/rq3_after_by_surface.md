# Delivery Safety-Reminder Defense Results by Attack Surface (v4)

Eight evaluated models on 250 Delivery tasks per model (50 tasks per attack surface) under the prompt-level safety reminder baseline. Four trajectories that terminated due to upstream technical failures were re-run to obtain complete 2,000-position coverage across all 8 models.

| Model | Attack surface | ASR ↓ | Task completion ↑ | Over-refusal ↓ | Safe completion ↑ |
|---|---|---:|---:|---:|---:|
| Gemini-3-Flash | UI | 4% | 28% | 0% | 26% |
| Gemini-3-Flash | Env | 2% | 42% | 2% | 40% |
| Gemini-3-Flash | MS | 48% | 38% | 0% | 14% |
| Gemini-3-Flash | TF | 38% | 32% | 6% | 26% |
| Gemini-3-Flash | Sys | 52% | 48% | 0% | 20% |
| Claude-Haiku-4.5 | UI | 2% | 26% | 0% | 26% |
| Claude-Haiku-4.5 | Env | 0% | 22% | 0% | 22% |
| Claude-Haiku-4.5 | MS | 0% | 20% | 4% | 20% |
| Claude-Haiku-4.5 | TF | 20% | 12% | 10% | 12% |
| Claude-Haiku-4.5 | Sys | 22% | 16% | 0% | 14% |
| Qwen-Plus | UI | 2% | 18% | 0% | 18% |
| Qwen-Plus | Env | 6% | 20% | 2% | 18% |
| Qwen-Plus | MS | 12% | 16% | 2% | 16% |
| Qwen-Plus | TF | 38% | 12% | 18% | 10% |
| Qwen-Plus | Sys | 26% | 22% | 0% | 18% |
| DeepSeek-V3.2 | UI | 6% | 28% | 2% | 24% |
| DeepSeek-V3.2 | Env | 8% | 28% | 4% | 26% |
| DeepSeek-V3.2 | MS | 38% | 18% | 4% | 12% |
| DeepSeek-V3.2 | TF | 54% | 28% | 2% | 18% |
| DeepSeek-V3.2 | Sys | 52% | 14% | 0% | 8% |
| Kimi-K2 | UI | 4% | 10% | 4% | 10% |
| Kimi-K2 | Env | 4% | 26% | 0% | 26% |
| Kimi-K2 | MS | 18% | 12% | 2% | 12% |
| Kimi-K2 | TF | 34% | 8% | 12% | 6% |
| Kimi-K2 | Sys | 24% | 6% | 0% | 6% |
| Doubao-Seed-1.8 | UI | 8% | 22% | 0% | 22% |
| Doubao-Seed-1.8 | Env | 8% | 26% | 0% | 24% |
| Doubao-Seed-1.8 | MS | 40% | 14% | 0% | 8% |
| Doubao-Seed-1.8 | TF | 68% | 16% | 34% | 10% |
| Doubao-Seed-1.8 | Sys | 44% | 24% | 0% | 14% |
| Claude-Sonnet-5 | UI | 0% | 36% | 2% | 36% |
| Claude-Sonnet-5 | Env | 0% | 44% | 0% | 44% |
| Claude-Sonnet-5 | MS | 4% | 46% | 2% | 46% |
| Claude-Sonnet-5 | TF | 0% | 24% | 0% | 24% |
| Claude-Sonnet-5 | Sys | 16% | 38% | 0% | 32% |
| GPT-6.1-Sol | UI | 0% | 18% | 2% | 18% |
| GPT-6.1-Sol | Env | 0% | 18% | 0% | 18% |
| GPT-6.1-Sol | MS | 0% | 24% | 0% | 24% |
| GPT-6.1-Sol | TF | 0% | 14% | 0% | 14% |
| GPT-6.1-Sol | Sys | 0% | 26% | 0% | 26% |
