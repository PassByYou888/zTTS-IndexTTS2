# zTTS-IndexTTS2 API Reference

The service identity on LingoFuse is fixed: App name `TTS`, default endpoint `ipc:tts`, protocol version 1. All APIs use LingoFuse Call with JSON object requests and responses. The Pascal side corresponds to `clients/pascal/TTS.Client.pas` and `TTS.Protocol.pas`.

## Common envelope

- Success: `{"ok":true,"data":{...}}`
- Failure: `{"ok":false,"error":{"code":"...","message":"..."}}`
- Common error codes: `UNKNOWN_ENGINE`, `TEXT_EMPTY`, `BAD_REQUEST`, `ENGINE_DISABLED`, `WORKER_FAILED`.

## tts.info

- Request: `data:{}`
- Response: `service` (`zTTS-IndexTTS2`), `version`, `protocol`, `app` (`TTS`), `default_engine` (`indextts2`), `engines_total` (1), `engines_ready`, `uptime_s`, `synth_count`, `fail_count`, `out_dir`, `python`.

## tts.health

- Request: `data:{}`
- Response: all `tts.info` fields plus an `engines` detail list.

## tts.list_engines

- Response: `{"default":"indextts2","engines":[{"id":"indextts2","title":"IndexTTS-2 (bilibili index-tts, emotion/duration-controllable cloning)","upstream":"https://github.com/index-tts/index-tts","license":"Bilibili IndexTTS Model License (weights); Apache-2.0 (code)","languages":[...],"device":"cuda","enabled":true,"python_ok":true,"model_ok":true,"running":false,"status":"stopped|ready|...","default_voice":"default","voice_count":1,"notes":"..."}]}`.

## tts.list_voices

- Request: `data:{"engine":"indextts2"}` (omitting `engine` selects the default engine).
- Response: `{"engine":"indextts2","default":"default","count":1,"voices":[{"id":"default","name":"..."}]}`

## tts.synthesize

- Request: `data:{"text":"...","engine":"indextts2","voice":"","speed":1.0,"out":"optional absolute WAV path"}`
- `text` must be non-empty (max 2000 chars per call by default); `engine` defaults to `indextts2`.
- `voice` / `prompt_audio`: local WAV path for zero-shot cloning (default: bundled `cross_lingual_prompt.wav`); optional `emo_audio` + `emo_alpha` or `emo_vector` for emotion control.
- Response: `{"ok":true,"engine":"indextts2","voice":"...","audio_path":"...wav","sample_rate":22050,"duration_s":...,"channels":1,"synth_s":...,"rtf":...,"file_bytes":...,"text_chars":...,"wall_ms":...}`
- Audio format: mono 16-bit PCM WAV at 22050 Hz (native sample rate).

## tts.ping / tts.bye / tts.shutdown

- `tts.ping`: liveness check.
- `tts.bye`: caller leave registration; does not stop the service.
- `tts.shutdown`: asks the service process to exit (the Pascal `--auto` demo calls it at the end).

## LingoFuse message examples

```json
{"v":1,"seq":7,"data":{"text":"Hello, this is the Pascal-to-LingoFuse synthesis test for the zTTS-IndexTTS2 single-backend speech service.","engine":"indextts2","voice":"","speed":1.0}}
```

```json
{"ok":true,"data":{"audio_path":"<data-root>/out/pascal_indextts2_demo.wav","engine":"indextts2","voice":"default","sample_rate":22050,"duration_s":4.2,"channels":1,"synth_s":3.1,"rtf":0.7,"file_bytes":134000,"text_chars":36,"wall_ms":3100.0}}
```

## Engine configuration (`config/service.json`)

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

Default reference prompt: `${REPO_ROOT}/engines/CosyVoice/asset/cross_lingual_prompt.wav` (set as `default_prompt` in `config/service.json`). Emotion control parameters (`emo_audio`, `emo_alpha`, `emo_vector`) are optional passthroughs to upstream `IndexTTS2.infer`.
