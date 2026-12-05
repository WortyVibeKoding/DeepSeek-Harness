# DeepSeek Harness

A Windows launcher that prepares a local DeepSeek Coder model and starts OpenCode through Ollama.

## Requirements

- Windows 10/11
- Internet connection for the initial installation and model download
- `winget` (Windows App Installer)

## Start

1. Download `DeepSeekHarness.bat` from this repository.
2. Double-click it.
3. Wait for Node.js, Ollama, OpenCode, and `deepseek-coder:6.7b` to be installed or checked.
4. The script starts OpenCode using Ollama's integration.

The model runs locally after download. Model performance depends on your computer's RAM/VRAM.

## Manual launch

```powershell
ollama launch opencode --model deepseek-coder:6.7b
```

## Notes

- The first setup requires an internet connection.
- This project uses OpenCode, not the OpenAI Codex CLI.
- If a command is not found immediately after installation, restart the terminal or Windows and run the launcher again.
