# Third-Party Notices

Original code and documentation in zTTS-IndexTTS2 (`tts_lf_service.py`, `src/ttslf/`, `clients/pascal/TTS.*.pas`, `demos/pascal/`, `scripts/`, `docs/`) are released under Apache-2.0; see `LICENSE`. The repository was derived from the single-backend (indextts2) runtime portion of TTS-LF 0.1.0; the Pascal demo pattern comes from the author's `TTSPascal_Demo` and was adapted to a single backend.

## 1. Third-party source included in the repository

- **IndexTTS-2 (bilibili index-tts, emotion/duration-controllable cloning) upstream source `engines/index-tts/` (321 files):** from https://github.com/index-tts/index-tts , license: Bilibili IndexTTS Model License (weights); Apache-2.0 (code). Vendored exactly as shipped in TTS-LF for this engine; the worker imports it from this local tree only (sys.path insert, offline HF lookups). License text: `LICENSES/index-tts-bilibili-Model-Use-License.txt`.
- **LingoFuse Python binding `vendor/lingofuse/`:** MIT license, Copyright (c) 2026 Lao Zhang. Unmodified Python sources so the service can call the LingoFuse native DLLs. License text: `LICENSES/lingofuse-MIT.txt`.
- **LingoFuse Pascal bindings `clients/pascal/lingofuse_import.pas`, `clients/pascal/lingofuse_helper.pas`:** same MIT license and origin.
- **Pascal client units `clients/pascal/TTS.*.pas` and demo `demos/pascal/_1529_ZTTS_IndexTTS2_CLI/ztTTS_IndexTTS2_demo_cli.lpr`:** from TTS-LF / TTSPascal_Demo (Apache-2.0, author), adapted to the single-backend indextts2 project (the multi-engine assertions were replaced by 10 single-backend checks; demo number 1529).

## 2. Binaries and models not distributed in the repository

- **LingoFuse native runtime:** `LingoFuse64.dll`, `z_ipc_64.dll`, `mimalloc64.dll`, `mimalloc-redirect.dll`; copy them with `scripts/fetch_runtime.ps1`; never committed. LingoFuse is MIT; mimalloc is MIT (https://github.com/microsoft/mimalloc).
- **Model weights:** `indextts2` group (22 files, 6.1 GB); `w2v-bert-2.0` group (3 files, 2.2 GB) from https://github.com/index-tts/index-tts (Bilibili IndexTTS Model License (weights); Apache-2.0 (code)), mirrored in ModelScope `PassByYou888/tts-lf-indextts2`. Optional groups mirrored in the same repository: `indextts-1.5`, `indextts-2.5`, `indextts-1`.
- **Default download source:** dedicated ModelScope repository `PassByYou888/tts-lf-indextts2` (https://www.modelscope.cn/models/PassByYou888/tts-lf-indextts2 ), a collected mirror; no new copyright is claimed over third-party weights. Redistributions must keep the upstream licenses and attribution.
- **Model downloader:** `download_models.py` / `scripts/download_models.py` use only the Python standard library; `config/models.json` records byte size and SHA256 of every file.
## 3. IndexTTS-specific weight terms (summary)

- `indextts2` group (22 files, about 6.1 GB): `gpt.pth`, `s2mel.pth`, `bpe.model`, `config.yaml` and `hf_cache/` (MaskGCT `semantic_codec_model.safetensors` CC-BY-NC-4.0; CAMPPlus `campplus_cn_common.bin` Apache-2.0; BigVGAN `bigvgan/config.json` + `bigvgan_generator.pt` MIT), from `index-tts/index-tts` / `bilibili` (bilibili Model Use License).
- `w2v-bert-2.0` group (3 files, about 2.2 GB): from `facebook/w2v-bert-2.0`, MIT.
- Optional groups `indextts-1.5` (IndexTeam/IndexTTS-1.5, Apache-2.0 per its model card), `indextts-2.5` and `indextts-1` (IndexTeam/Index-TTS) are mirrored only.
- The upstream LICENSE files are kept verbatim: `LICENSES/index-tts-bilibili-Model-Use-License.txt`, `LICENSES/index-tts-bilibili-Model-Use-License-ZH.txt`.


## 3. Third-party runtime dependencies (not distributed)

- PyTorch 2.6.0 / torchaudio 2.6.0 (BSD-3-Clause, https://github.com/pytorch/pytorch ) and the packages pinned in `requirements/engine-indextts2-py311.txt`; each stays under its own license.
- Python, Lazarus/FPC and the Z core library follow their respective upstream licenses; the complete Z core source copy is bundled in demos\pascal\zcore; this repository does not distribute the FPC compiler.

## 4. Notes

- Review the upstream indextts2 license and the model card before commercial use, redistribution, or deployment: **Read before use:** the upstream `index-tts` LICENSE is the *bilibili Model Use License Agreement* (model weights and downstream use, with a MAU/annual-revenue threshold for commercial licensing). `hf_cache/semantic_codec_model.safetensors` (MaskGCT) is CC-BY-NC-4.0 (non-commercial only); CAMPPlus is Apache-2.0; BigVGAN is MIT; w2v-BERT 2.0 is MIT. Full upstream text: `LICENSES/index-tts-bilibili-Model-Use-License.txt` (and the Chinese original `...-ZH.txt`).
