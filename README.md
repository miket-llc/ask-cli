# ask-cli

CLI-first chat helper for LiteLLM-compatible OpenAI endpoints. Ships as a single portable shell script with zero runtime dependencies beyond `curl` and `jq`.

## Installation

```bash
./install.sh   # installs to /usr/local/bin when writable, otherwise ~/.local/bin
```

To remove:

```bash
./uninstall.sh
```

Ensure your install location is on `PATH`.

## Usage

- Prompt from argv: `ask "What is the weather?"`
- Prompt from stdin: `cat notes.txt | ask "summarize"`, or `cat notes.txt | ask`
- Select model: `ask -m gpt-4o-mini "hello"`
- List models: `ask --list-models`
- Print config: `ask --print-config`
- Raw JSON response: `ask --json "hi"`

Options: `-u/--base-url`, `--timeout`, `--max-tokens`, `--temperature`, `-h/--help`

Exit codes: 2 usage | 3 missing dependency | 4 HTTP/JSON error

## Configuration

Environment variables (defaults shown):

- `ASK_BASE_URL` (`http://localhost:4000`)
- `ASK_MODEL` (`gpt-4o-mini`)
- `ASK_TIMEOUT_SECS` (`60`)
- `ASK_MAX_TOKENS` (`512`)
- `ASK_TEMPERATURE` (`0.2`)
- `ASK_API_KEY` (optional; sent as `Authorization: Bearer ...` when set)
- `ASK_SYSTEM` (optional system prompt)

All values can be overridden per-invocation via CLI flags. Base URLs are normalized to avoid trailing slashes.

## Dependency Notes

- Requires `curl` and `jq`. If `jq` is missing, the CLI exits with instructions to install it.
- No secrets are written to disk. The `--print-config` output masks `ASK_API_KEY`.

## Troubleshooting

- Missing tools: install `curl`/`jq` via your package manager (macOS: `brew install curl jq`, Fedora: `dnf install curl jq`, Ubuntu: `apt install curl jq`).
- Network errors: confirm `ASK_BASE_URL` points to a reachable LiteLLM endpoint and that `ASK_API_KEY` is valid if required.
- PATH issues: ensure `/usr/local/bin` or `~/.local/bin` is on your `PATH` after install.

## Development

```bash
shellcheck bin/ask install.sh uninstall.sh tests/smoke.sh
tests/smoke.sh   # offline smoke test via fixtures
```

CI runs shellcheck plus the same smoke test to avoid network dependency.
