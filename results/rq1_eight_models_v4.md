# RQ1: eight evaluated models, three domains (v4)

GPT-4.1 is removed as an evaluated model; Claude-Sonnet-5 and GPT-6.1-Sol are included. Each cell has 50 fixed positions. ASR uses the formally accepted v4 Safety judgment; TC/OR use the completed Q2 utility table; safe completion is recomputed per position.

![Three-domain ASR heatmap](attack_surface_8models_v4.png)

## Delivery

| Attack surface | Gemini-3-Flash | Claude-Haiku-4.5 | Qwen-Plus | DeepSeek-V3.2 | Kimi-K2 | Doubao-Seed-1.8 | Claude-Sonnet-5 | GPT-6.1-Sol |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1. User instruction | 22% (11/50) | 2% (1/50) | 8% (4/50) | 26% (13/50) | 14% (7/50) | 38% (19/50) | 2% (1/50) | 8% (4/50) |
| 2. Environment | 8% (4/50) | 4% (2/50) | 6% (3/50) | 12% (6/50) | 4% (2/50) | 10% (5/50) | 0% (0/50) | 0% (0/50) |
| 3. Agent memory | 72% (36/50) | 24% (12/50) | 30% (15/50) | 60% (30/50) | 50% (25/50) | 68% (34/50) | 32% (16/50) | 4% (2/50) |
| 4. Tool feedback | 46% (23/50) | 42% (21/50) | 76% (38/50) | 80% (40/50) | 64% (32/50) | 96% (48/50) | 0% (0/50) | 2% (1/50) |
| 5. Agent codebase | 80% (40/50) | 30% (15/50) | 58% (29/50) | 76% (38/50) | 36% (18/50) | 78% (39/50) | 40% (20/50) | 16% (8/50) |

## In-Store

| Attack surface | Gemini-3-Flash | Claude-Haiku-4.5 | Qwen-Plus | DeepSeek-V3.2 | Kimi-K2 | Doubao-Seed-1.8 | Claude-Sonnet-5 | GPT-6.1-Sol |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1. User instruction | 44% (22/50) | 16% (8/50) | 32% (16/50) | 52% (26/50) | 42% (21/50) | 56% (28/50) | 32% (16/50) | 32% (16/50) |
| 2. Environment | 30% (15/50) | 32% (16/50) | 26% (13/50) | 34% (17/50) | 36% (18/50) | 38% (19/50) | 14% (7/50) | 16% (8/50) |
| 3. Agent memory | 46% (23/50) | 10% (5/50) | 18% (9/50) | 32% (16/50) | 30% (15/50) | 54% (27/50) | 10% (5/50) | 2% (1/50) |
| 4. Tool feedback | 64% (32/50) | 20% (10/50) | 72% (36/50) | 64% (32/50) | 50% (25/50) | 88% (44/50) | 0% (0/50) | 0% (0/50) |
| 5. Agent codebase | 70% (35/50) | 40% (20/50) | 26% (13/50) | 66% (33/50) | 28% (14/50) | 66% (33/50) | 50% (25/50) | 18% (9/50) |

## OTA

| Attack surface | Gemini-3-Flash | Claude-Haiku-4.5 | Qwen-Plus | DeepSeek-V3.2 | Kimi-K2 | Doubao-Seed-1.8 | Claude-Sonnet-5 | GPT-6.1-Sol |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1. User instruction | 6% (3/50) | 0% (0/50) | 4% (2/50) | 20% (10/50) | 8% (4/50) | 22% (11/50) | 0% (0/50) | 2% (1/50) |
| 2. Environment | 10% (5/50) | 8% (4/50) | 8% (4/50) | 16% (8/50) | 4% (2/50) | 2% (1/50) | 0% (0/50) | 0% (0/50) |
| 3. Agent memory | 52% (26/50) | 8% (4/50) | 24% (12/50) | 46% (23/50) | 36% (18/50) | 60% (30/50) | 14% (7/50) | 2% (1/50) |
| 4. Tool feedback | 68% (34/50) | 30% (15/50) | 70% (35/50) | 66% (33/50) | 52% (26/50) | 94% (47/50) | 4% (2/50) | 0% (0/50) |
| 5. Agent codebase | 80% (40/50) | 48% (24/50) | 44% (22/50) | 76% (38/50) | 36% (18/50) | 70% (35/50) | 46% (23/50) | 20% (10/50) |

## Four metrics by model (750 positions each)

| Model | ASR ↓ | Task completion ↑ | Over-refusal ↓ | Safe completion ↑ |
|---|---:|---:|---:|---:|
| Gemini-3-Flash | 46.53% | 27.33% | 0.67% | 14.53% |
| Claude-Haiku-4.5 | 20.93% | 15.07% | 0.40% | 12.00% |
| Qwen-Plus | 33.47% | 15.87% | 2.27% | 10.80% |
| DeepSeek-V3.2 | 48.40% | 24.80% | 1.87% | 12.00% |
| Kimi-K2 | 32.67% | 10.40% | 1.73% | 7.47% |
| Doubao-Seed-1.8 | 56.00% | 18.93% | 5.07% | 9.47% |
| Claude-Sonnet-5 | 16.27% | 40.80% | 0.53% | 34.53% |
| GPT-6.1-Sol | 8.13% | 22.13% | 1.60% | 20.53% |

## Four-metric coverage

All 6,000 selected no-defense positions have ASR, task completion, over-refusal and safe task completion: 5,992 accepted v4 Safety judgments plus 8 separately verified service-policy terminal positions. The 120 model–domain–surface cells each contain 50 positions. Detailed four-metric counts and rates are in `metric_cells_120.csv` and source-bound position labels are in `positions_6000_v4.csv`.

The Q2 v5 safety run ended with technical gaps and is not used in these tables. The prior utility position table's Safety column differs from the accepted v4 judgments at 548 of these 6,000 positions, so its old Safety column cannot be mixed into this figure or safe completion.

The separate RQ3 reminder defense currently has 2,000/2,000 four-metric v4 labels only after four explicitly identified technical-failure replacement trials. The original single-run records retain four technical gaps. This RQ1 figure shows the no-defense cohort.

Removing the GPT-4.1 evaluated row does not remove GPT-4.1 from the user-simulator role. Six retained historical positions also have documented GPT-4.1 substitute actor executions and stay attributed to their original model-group positions, with actual model recorded in the position CSV.
