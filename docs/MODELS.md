# Model Repository and Download Guide

## 1. Where the models come from

Model weights are **not** in the Git repository. They are downloaded from the author's dedicated ModelScope repository:

- ModelScope repository: https://www.modelscope.cn/models/PassByYou888/tts-lf-indextts2
- File URL template: `https://www.modelscope.cn/models/PassByYou888/tts-lf-indextts2/resolve/master/<file path>`
- Repository total: 5 groups, 25 runtime files, about 8.3 GB
- Upstream source: https://github.com/index-tts/index-tts ; license: Bilibili IndexTTS Model License (weights); Apache-2.0 (code)

## 2. Model groups in `config/models.json`

### Runtime groups (required)

- ``indextts2` — 22 files, 6.1 GB, dest `models/indextts2`, ModelScope `PassByYou888/tts-lf-indextts2`
- `w2v-bert-2.0` — 3 files, 2.2 GB, dest `models/w2v-bert-2.0`, ModelScope `PassByYou888/tts-lf-indextts2``

### Optional groups (not required by the default configuration)

- `indextts-1.5` — 7 files, 3.4 GB, prefix `indextts-1.5`
- `indextts-2.5` — 19 files, 5.1 GB, prefix `indextts-2.5`
- `indextts-1` — 7 files, 2.9 GB, prefix `indextts-1`

- Optional groups are never downloaded by the default command; add `--group <name>` to fetch one. `models.json` remains the single source of truth for their titles, file lists and SHA256 values.

Runtime groups: `indextts2` (22 files, about 6.1 GB: `gpt.pth`, `s2mel.pth`, `bpe.model`, `config.yaml`, `hf_cache/` semantic codec, CAMPPlus and BigVGAN) and `w2v-bert-2.0` (3 files, about 2.2 GB, unpacked to `models/w2v-bert-2.0`). The worker links `w2v-bert-2.0` into `models/indextts2/hf_cache/w2v-bert-2.0` at startup.

Optional groups `indextts-1.5`, `indextts-2.5`, `indextts-1` mirror other IndexTTS generations for comparison; they are not used by this worker and are never downloaded by default.

Prompt audio: `engines/CosyVoice/asset/cross_lingual_prompt.wav` (default) and `zero_shot_prompt.wav` ship inside the repository; no `repos/CosyVoice` download is needed.

## 3. Files in the runtime groups

### `indextts2` — IndexTTS-2（bilibili index-tts）

Group total: 22 files, 6.1 GB.

- `bpe.model` — 475997 bytes, SHA256 `b2a5ce8090d32da3642cc4f81fdc996376bc6dd3f4cd5e3d165f71120d9f2bc8`
- `config.yaml` — 2882 bytes, SHA256 `ea9c2815ecc3874577c7ac158b97248c027250e5b05972fbbb1216b6d6539081`
- `feat1.pt` — 57170 bytes, SHA256 `f219cb447d80216ba615666da2ff8d63ac544eee26657f3a7b278692bf7a67c4`
- `feat2.pt` — 374866 bytes, SHA256 `9c4292e96dee535aea9a6206e9a0c856dd578dde9212acdb16dd3ada4d12bf80`
- `gpt.pth` — 3484663079 bytes, SHA256 `baaaeb8b56328da81731dc540a85a7dee32eca9da28f174b05757cb651c602a4`
- `hf_cache/bigvgan/bigvgan_generator.pt` — 449228171 bytes, SHA256 `e95ba25972d3de0628d99cd156e9315a9c018899bf739988959ebe3544080ced`
- `hf_cache/bigvgan/config.json` — 1405 bytes, SHA256 `88a1f47acf747db0b21e97a389d838566147f7a5464583ff5c8d819d870f03ee`
- `hf_cache/campplus_cn_common.bin` — 28036335 bytes, SHA256 `3388cf5fd3493c9ac9c69851d8e7a8badcfb4f3dc631020c4961371646d5ada8`
- `hf_cache/semantic_codec_model.safetensors` — 177183712 bytes, SHA256 `ec947271175d8cad75ec37e83aa487e27c97a0f72a303393772da5ffa84bddf2`
- `qwen0.6bemo4-merge/Modelfile` — 360 bytes, SHA256 `986c18655a26bbbdeb486a9478c8653925c7db7111d6cf20c9991b348853cb95`
- `qwen0.6bemo4-merge/added_tokens.json` — 707 bytes, SHA256 `c0284b582e14987fbd3d5a2cb2bd139084371ed9acbae488829a1c900833c680`
- `qwen0.6bemo4-merge/chat_template.jinja` — 550 bytes, SHA256 `a13337ea164ac47b2c1e644b6338d5e7e91cdcb58218511899c083112472730c`
- `qwen0.6bemo4-merge/config.json` — 727 bytes, SHA256 `2e04bc223dfb548dde52faebe2a819964523ff749cbe26467c49380aa371594f`
- `qwen0.6bemo4-merge/generation_config.json` — 117 bytes, SHA256 `6453260cdb41552215d87400ab399a760f25509ec2860ceb07817b195651626d`
- `qwen0.6bemo4-merge/merges.txt` — 1671853 bytes, SHA256 `8831e4f1a044471340f7c0a83d7bd71306a5b867e95fd870f74d0c5308a904d5`
- `qwen0.6bemo4-merge/model.safetensors` — 1192135096 bytes, SHA256 `11293257a8df593c154a8ecd5fc039f3076de35411e35f06d41b471e136f6641`
- `qwen0.6bemo4-merge/special_tokens_map.json` — 616 bytes, SHA256 `6676f091c8bc4d1b50146427cfde92073402866b87b6e39223227931b70083e9`
- `qwen0.6bemo4-merge/tokenizer.json` — 11422654 bytes, SHA256 `aeb13307a71acd8fe81861d94ad54ab689df773318809eed3cbe794b4492dae4`
- `qwen0.6bemo4-merge/tokenizer_config.json` — 5433 bytes, SHA256 `147bae7844ddfb8767c1f9cc0f505d4a26839bd6fbb0656d6d6bc17c82e9108a`
- `qwen0.6bemo4-merge/vocab.json` — 2776833 bytes, SHA256 `ca10d7e9fb3ed18575dd1e277a2579c16d108e32f27439684afa0e10b1440910`
- `s2mel.pth` — 1202198223 bytes, SHA256 `aae1bb12017cbb47e7a5ce537fc82f40b6b1deb71acdb9b8f25686f32714b636`
- `wav2vec2bert_stats.pt` — 9343 bytes, SHA256 `c9c176c2b8850ab2e3ba828bbfa969deaf4566ce55db5f2687b8430b87526ad2`

### `w2v-bert-2.0` — w2v-BERT 2.0 (IndexTTS-2 acoustic encoder dependency)

Group total: 3 files, 2.2 GB.

- `config.json` — 1874 bytes, SHA256 `f5572bd5998b68182e9c328a43127ed21fed687f6910497136b91a4e3b0e3675`
- `model.safetensors` — 2322063736 bytes, SHA256 `eb890c9660ed6e3414b6812e27257b8ce5454365d5490d3ad581ea60b93be043`
- `preprocessor_config.json` — 275 bytes, SHA256 `8e6281aad64f97e40534135a59dcc5d33571efae376f2a25adf5551951897ab4`


## 4. Download and verify

```powershell
$env:TTS_LAB_ROOT = (Join-Path (Get-Location) 'data')

# Download all groups listed in config/models.json
python scripts\download_models.py --hash

# Check local completeness only (size + SHA256)
python scripts\download_models.py --check --hash

# Only the runtime groups, or one group
python scripts\download_models.py --hash --runtime-only
python scripts\download_models.py --hash --group indextts2
```

- Files are written as `<name>.part` and renamed after the size check; interrupted downloads resume when the server supports Range.
- `--hash` verifies SHA256 and removes/re-downloads abnormal files.
- Point an existing data root: `python scripts\download_models.py --dest <data-root> --check --hash`.

## 5. How the service references the models

Engine `indextts2` in `config/service.json`:

```json
{
  "engines": {
    "indextts2": {
      "title": "IndexTTS-2 (bilibili index-tts, emotion/duration-controllable cloning)",
      "upstream": "https://github.com/index-tts/index-tts",
      "license": "Bilibili IndexTTS Model License (weights); Apache-2.0 (code)",
      "adapter": "indextts",
      "enabled": true,
      "python": "${TTS_LAB_ROOT}/envs/indextts/Scripts/python.exe",
      "repo_dir": "${TTS_LAB_ROOT}/repos/index-tts",
      "model_dir": "${TTS_LAB_ROOT}/models/indextts2",
      "required_files": [
        "gpt.pth",
        "s2mel.pth",
        "bpe.model",
        "hf_cache/semantic_codec_model.safetensors",
        "hf_cache/campplus_cn_common.bin",
        "hf_cache/bigvgan/config.json",
        "hf_cache/bigvgan/bigvgan_generator.pt"
      ],
      "languages": [
        "zh",
        "en"
      ],
      "notes": "Tested locally on GPU (CUDA GPU, torch 2.6.0+cu124): selftest and LingoFuse smoke pass; weights under Bilibili IndexTTS Model License",
      "device": "cuda",
      "use_fp16": false,
      "default_prompt": "${REPO_ROOT}/engines/CosyVoice/asset/cross_lingual_prompt.wav",
      "default_voice": "default",
      "voices": [
        {
          "id": "default",
          "name": "Default reference voice"
        }
      ],
      "call_timeout_s": 900
    }
  }
}
```

If you move the models, update `TTS_LAB_ROOT` (or those paths) and run `python -X utf8 tts_lf_service.py --engines` to confirm `model_ok=true`.

## 6. Licenses

- `engines/index-tts/` source and weights: bilibili Model Use License Agreement (`LICENSES/index-tts-bilibili-Model-Use-License.txt`, Chinese original `...-ZH.txt`) — not an OSI license; commercial thresholds apply.
- `hf_cache/semantic_codec_model.safetensors` (MaskGCT, amphion/MaskGCT): **CC-BY-NC-4.0 — NON-COMMERCIAL ONLY**; CAMPPlus: Apache-2.0; BigVGAN: MIT; `w2v-bert-2.0`: MIT.
- Prompt audio in `engines/CosyVoice/asset/`: from FunAudioLLM/CosyVoice (Apache-2.0, `LICENSES/CosyVoice-Apache-2.0.txt`).
