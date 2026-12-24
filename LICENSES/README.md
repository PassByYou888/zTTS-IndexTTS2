# Third-Party License Texts (LICENSES/)

- `zTTS-IndexTTS2-Apache-2.0.txt`: Apache-2.0 text for this project's own code and documentation (identical to the repository root `LICENSE`).
- `index-tts-bilibili-Model-Use-License.txt` / `...-ZH.txt`: the upstream bilibili Model Use License Agreement for IndexTTS-2 code and weights (not an OSI license; includes commercial thresholds).
- `CosyVoice-Apache-2.0.txt`: prompt-audio files under `engines/CosyVoice/asset/` originate from FunAudioLLM/CosyVoice (Apache-2.0).
- `lingofuse-MIT.txt`: MIT license text for LingoFuse (Python and Pascal bindings), Copyright (c) 2026 Lao Zhang.

Model weights and the LingoFuse native DLLs are not distributed in Git. Models come from ModelScope `PassByYou888/tts-lf-indextts2`; DLLs are copied from a local LingoFuse distribution by `scripts/fetch_runtime.ps1`. See `THIRD_PARTY_NOTICES.md`.
