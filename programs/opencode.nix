{ ... }:
{
  # OpenCode config managed by Home Manager.
  # Local Nemotron via Ollama (OpenAI-compatible endpoint).
  xdg.configFile."opencode/opencode.jsonc".text = builtins.toJSON {
    "$schema" = "https://opencode.ai/config.json";
    model = "ollama/nemotron-3-nano:4b";
    small_model = "ollama/nemotron-3-nano:4b";
    provider = {
      ollama = {
        npm = "@ai-sdk/openai-compatible";
        name = "Ollama (local)";
        options = {
          baseURL = "http://127.0.0.1:11434/v1";
        };
        models = {
          "nemotron-3-nano:4b" = {
            name = "Nemotron 3 Nano 4B (local, best for 8GB VRAM)";
            limit = {
              context = 32768;
              output = 8192;
            };
          };
          "nemotron-3-nano:30b" = {
            name = "Nemotron 3 Nano 30B (local, needs CPU offload on 8GB VRAM)";
            limit = {
              context = 32768;
              output = 8192;
            };
          };
        };
      };
    };
  };
}
