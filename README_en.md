# zTTS-IndexTTS2 — IndexTTS-2 (bilibili index-tts, emotion/duration-controllable cloning) single-backend TTS service over LingoFuse

> **Z-series open-source navigation**: this project is part of the Z-series open-source ecosystem. Project entry [zpascal.net/capabilities.html?cat=voice](https://zpascal.net/capabilities.html?cat=voice) · Capability and download overview [zpascal.net](https://zpascal.net/) · Desktop workbench [Z-Studio](https://zpascal.net/zstudio.html) · GitHub [@PassByYou888](https://github.com/PassByYou888) · Feedback [Issues](https://github.com/PassByYou888/zTTS-IndexTTS2/issues)

> Chinese version: [README.md](README.md) | English version: [README_en.md](README_en.md)

`zTTS-IndexTTS2` is the eighth project in the zTTS series — the stand-alone, single-backend project for **IndexTTS-2 (bilibili index-tts, emotion/duration-controllable cloning)** (Bilibili IndexTTS Model License (weights); Apache-2.0 (code)), exposed through the same LingoFuse contract as every other zTTS project: App `TTS`, endpoint `ipc:tts`, protocol version 1, eight JSON APIs.

It was split out of the multi-engine `TTS-LF` bundle so that one backend = one repository: one engine source tree, one worker virtual environment, one model set, one downloader, and one native client. The original `TTS-LF` repository is unchanged; this project is the stripped-out single-backend form.

## At a glance

- **Project:** `zTTS-IndexTTS2` (engine id `indextts2`, adapter `src/ttslf/workers/indextts.py`)
- **Upstream project:** https://github.com/index-tts/index-tts (license: Bilibili IndexTTS Model License (weights); Apache-2.0 (code))
- **Protocol:** LingoFuse App `TTS`, endpoint `ipc:tts`, protocol v1
- **APIs:** `tts.info`, `tts.health`, `tts.list_engines`, `tts.list_voices`, `tts.synthesize`, `tts.ping`, `tts.bye`, `tts.shutdown`
- **Languages:** 2: zh, en
- **Voices:** `default` (built-in reference prompt; cloning via a WAV path passed as `voice` / `prompt_audio`)
- **Audio:** 22050 Hz, mono 16-bit PCM WAV
- **Runtime model groups:** indextts2 (22 files, 6.1 GB); w2v-bert-2.0 (3 files, 2.2 GB)
- **Worker environment:** Python 3.11 (`envs/indextts/Scripts/python.exe`), pins in `requirements/engine-indextts2-py311.txt`
- **Default device:** `cuda`
- **Pascal client:** `clients/pascal/` (TTS.Types / TTS.Json / TTS.Protocol / TTS.Client / TTS.Service.Manager / TTS.Facade)
- **CLI demo:** `demos/pascal/_1529_ZTTS_IndexTTS2_CLI/ztTTS_IndexTTS2_demo_cli.lpr` (10-check `--auto` self test)
- **Service version:** 0.1.0

## What is inside

- `tts_lf_service.py` — service entry point: `--engines`, `--selftest --engine indextts2`, `--endpoint ipc:tts` (resident LingoFuse server).
- `src/ttslf/` — configuration, engine registry, LingoFuse transport, protocol helpers, and the single worker adapter `workers/indextts.py`.
- `engines/CosyVoice/, engines/index-tts/` — vendored upstream engine source that actually runs (no network clone at runtime).
- `config/service.json` — single engine `indextts2`; `config/models.json` — runtime and optional model groups with byte sizes and SHA256.
- `requirements/engine-indextts2-py311.txt` — pinned worker packages (PyTorch wheels are installed separately, see `docs/DEPENDENCIES.md`).
- `scripts/download_models.py`, `download_models.py` — standard-library model downloader / verifier for ModelScope `PassByYou888/tts-lf-indextts2`.
- `clients/pascal/` — Object Pascal client library for the `TTS` app (the native Pascal client for this project).
- `demos/pascal/_1529_ZTTS_IndexTTS2_CLI/` — Pascal CLI demo (`_1529_ZTTS_IndexTTS2_CLI.exe --auto`, 10 checks).
- `docs/` — API reference, build and run guide, dependency/CPU-GPU guide, model guide, demo overview.
- `vendor/lingofuse/` — vendored LingoFuse Python binding used by the control process.

## Quick start (Windows x64)

```powershell
git clone https://github.com/PassByYou888/zTTS-IndexTTS2.git
cd zTTS-IndexTTS2
$env:TTS_LAB_ROOT = (Join-Path (Get-Location) 'data')

# 1. Models (25 files, about 8.3 GB) from ModelScope PassByYou888/tts-lf-indextts2
python scripts\download_models.py --hash
python scripts\download_models.py --check --hash

# 2. Worker virtual environment (Python 3.11) + pinned packages
<Python311>\python.exe -m venv "%TTS_LAB_ROOT%\envs\indextts"
& "%TTS_LAB_ROOT%\envs/indextts/Scripts/python.exe" -m pip install torch==2.6.0 torchaudio==2.6.0 --index-url https://download.pytorch.org/whl/cu124
& "%TTS_LAB_ROOT%\envs/indextts/Scripts/python.exe" -m pip install -r requirements/engine-indextts2-py311.txt

# 3. Service self test
python -X utf8 tts_lf_service.py --engines
python -X utf8 tts_lf_service.py --selftest --engine indextts2 --text "Hello, this is the zTTS-IndexTTS2 single-backend speech service self-test."

# 4. LingoFuse native DLLs + Pascal CLI demo (FPC 3.2.2)
powershell -ExecutionPolicy Bypass -File scripts\fetch_runtime.ps1 -Source <lingofuse-root>\Binary
powershell -ExecutionPolicy Bypass -File scripts\build_pascal_demo.ps1
$env:TTS_LF_PYTHON = '<Python310+>\python.exe'
.\demos\pascal\Binary\_1529_ZTTS_IndexTTS2_CLI.exe --auto
```

`--auto` starts the service, runs 10 checks (service ready, connect, `tts.info`, `tts.list_engines`, `tts.list_voices`, synthesis + RIFF/WAVE validation, unknown-engine error, empty-text error, worker ready, stop) and exits 0 on `10/10 PASS`. Results land in `demos\pascal\Binary\_1529_ZTTS_IndexTTS2_CLI_result.json` and `_run.log`; recorded evidence lives in `source-data/demo/`.

## Engine behaviour over the protocol

- `voice` (or `prompt_audio`) selects the speaker reference: a local WAV path for zero-shot cloning; otherwise the default prompt applies — `engines/CosyVoice/asset/cross_lingual_prompt.wav` (`default_prompt` in `config/service.json`). The bundled `zero_shot_prompt.wav` is the second fallback.
- The default prompt is only the built-in reference; for a real cloned voice pass `prompt_audio` (or `voice`) as an absolute WAV path.
- Optional emotion control: `emo_audio` (absolute WAV path for an emotion prompt), `emo_alpha` (float weight) or `emo_vector` (8 floats).
- The worker links the separately downloaded `w2v-bert-2.0` group into `models/indextts2/hf_cache/w2v-bert-2.0` on first start (hardlinks when possible) so the upstream `IndexTTS2` constructor stays offline.
- Output is a 22.05 kHz, mono, 16-bit PCM WAV (native sample rate written by upstream).

## Documentation map

- `docs/API.md` — LingoFuse API reference and message examples
- `docs/BUILD_AND_RUN.md` — fresh-machine setup, run commands, Pascal build/run
- `docs/DEPENDENCIES.md` — three Python layers, CPU/GPU notes, troubleshooting
- `docs/MODELS.md` — ModelScope repository, groups, files, SHA256, offline layout
- `docs/DEMOS.md` — demo overview and architecture
- `demos/pascal/README.md` — CLI demo usage and build notes
- `PLATFORM_COMPATIBILITY.md` — verified environments and boundaries
- `THIRD_PARTY_NOTICES.md` — third-party source, weights and runtime licenses
- `llms.txt` — one-page digest for agents

## Verified in this repository

- `tts_lf_service.py --engines` lists exactly one engine, `indextts2`, with `python_ok=true` and `model_ok=true`.
- `tts_lf_service.py --selftest --engine indextts2` returns `"ok": true` and writes a 22050 Hz mono WAV (GPU worker, CUDA-capable Windows x64 machine).
- FPC 3.2.2 compiles the Pascal CLI demo with exit code 0; `_1529_ZTTS_IndexTTS2_CLI.exe --auto` reports `10/10 PASS`, exit 0.
- Evidence: `source-data/demo/` (result JSON, run log, selftest JSON, WAV).

## Limits

- Windows x64 only is verified; Linux, macOS, ARM and Delphi are not verified.
- One backend only (`indextts2`); other TTS backends are separate zTTS repositories.
- Model weights, virtual environments and the LingoFuse native DLLs are not stored in Git.
- **License limits:** weights under the bilibili Model Use License; MaskGCT semantic codec is CC-BY-NC-4.0 (non-commercial).

## Lazarus GUI demos (8, distinct showcase themes)

Besides the CLI self-test, this repository ships eight Lazarus + FPC (LCL) native Windows GUI demos under the **IndexTTS2 Emotion Studio** theme, all using the same LingoFuse `TTS` / `ipc:tts` endpoint:

- `_1635_ZTTS_IndexTTS2_Studio` (Emotion Dubbing Desk): Single-sentence voice workbench
- `_1636_ZTTS_IndexTTS2_Presets` (Mood Cards): Scene preset deck
- `_1637_ZTTS_IndexTTS2_Batch` (Series Queue): Batch reading queue
- `_1638_ZTTS_IndexTTS2_Voices` (Voice Palette): Voice audition room
- `_1639_ZTTS_IndexTTS2_Diag` (Emotion Engine Health): Engine health station
- `_1661_ZTTS_IndexTTS2_Duel` (Mood Duel): A/B voice duel
- `_1662_ZTTS_IndexTTS2_Teleprompter` (Dubbing Prompter): Cue prompter
- `_1663_ZTTS_IndexTTS2_ScriptMaker` (Mood Script Maker): Script builder

Every form is a real `.lfm` design file paired with `.pas` event/business code (no batch creation of standard controls in code), body text >= 12pt, and purpose plus click path are printed at the top of each window. Each program supports `--auto` and `--shot`. See `demos/pascal/README.md` for click paths, run/build commands and `demos/pascal/LEDGER.md` for the id ledger.

## License

Own code and documentation: Apache-2.0 (`LICENSE`). Engine source keeps its own license (Bilibili IndexTTS Model License (weights); Apache-2.0 (code)); see `LICENSES/` and `THIRD_PARTY_NOTICES.md`.

## Related

- Upstream engine: https://github.com/index-tts/index-tts
- ModelScope models: https://www.modelscope.cn/models/PassByYou888/tts-lf-indextts2
- Multi-engine bundle (unchanged): https://github.com/PassByYou888/TTS-LF (mirror: https://gitee.com/passbyyou888/TTS-LF)
- Repository: https://github.com/PassByYou888/zTTS-IndexTTS2 (mirror: https://gitee.com/passbyyou888/zTTS-IndexTTS2)

---

## Dependencies

- This repository is a standalone project and declares no mandatory dependency on other repositories in the family; toolchains, third-party components, models and other build/runtime requirements are described in the corresponding sections above.

---

## Technology Systems

Classified by source files:

- Audio Codec & Speech (S16)
- Cross-Language RPC & Distributed Systems (S07)
- AI (S17)

---

## Code Statistics

- Code lines (non-empty, non-comment): 86,786
- Physical lines: 109,168
- Code files: 351
- Language breakdown: Python 80,449 (92.7%); Pascal 5,583 (6.4%); Shell/Bat/PS 510 (0.6%); C/C++ 244 (0.3%)
- Counting rules: code lines are non-empty, non-comment lines; binaries and form/project descriptor files are excluded.

---

## Hypothetical AI Regeneration Cost Estimate

> Note: This repository was not necessarily written entirely by AI; much of the code may be human-written. The figures below are only a hypothetical budget for regenerating the entire codebase with AI from scratch, not actual expenses. Based on December 2026 API list prices (1 USD ≈ 7.1 CNY), assuming daytime work (no DeepSeek off-peak discount) and, based on statistical estimates, an average of 3 or more failed attempts per project; here we conservatively assume 3 failures (1 success + 3 failed retries = 4 attempts in total), with 5x source tokens for input and 2x for output per attempt, excluding caching and Batch discounts.
>
> No project is conjured out of thin air: every project is built through repeated failures, setbacks, and retries, which is the normal way an AI agent develops software. Before agents and the AI era became mainstream, the author also frequently overturned his own designs and architectures; each overturn was a step forward, and each overturn meant starting over from scratch. Traces of this evolution can be seen in projects such as ZServer4D and in the path from ZNet to ZNetV2.

- Source size: about 1,297,136 tokens (estimated at 3.34 characters/token)
- Estimated token consumption: about 25,942,720 input tokens, about 10,377,088 output tokens
- DeepSeek (deepseek-v4-pro daytime): about ¥514 ($72.35)
- Claude (Claude Sonnet 5.5/5.6): about ¥1,105 ($155.66)
- GPT (GPT-6.2 Sol): about ¥1,105 ($155.66)

---

## About the author

**Lao Zhang (QQ: 600585)** — independent developer (PassByYou888), maintaining the Z-family open-source projects. Projects and feedback: <https://github.com/PassByYou888>.

<!-- ZMODELS:START -->
## Available Models (ModelScope PassByYou888)

The local models used by this project are hosted by [PassByYou888](https://www.modelscope.cn/organization/PassByYou888) on ModelScope (4 applicable models). See [MODELS.md](MODELS.md) for each model's role in this project, upstream origin, license and download command. Web archive: [zpascal.net/models.html](https://zpascal.net/models.html).

Applicable models: `moss-tts-nano-100m`, `vibevoice-1.5b`, `moss-ttsd-v0.5`, `step-audio-tts-3b`
<!-- ZMODELS:END -->
