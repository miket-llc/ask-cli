# Configuration Matrix

| Setting | Env Var | Flag | Default |
| --- | --- | --- | --- |
| Base URL | `ASK_BASE_URL` | `-u`, `--base-url` | `http://localhost:4000` |
| Model | `ASK_MODEL` | `-m`, `--model` | `gpt-4o-mini` |
| Timeout (secs) | `ASK_TIMEOUT_SECS` | `--timeout` | `60` |
| Max tokens | `ASK_MAX_TOKENS` | `--max-tokens` | `512` |
| Temperature | `ASK_TEMPERATURE` | `--temperature` | `0.2` |
| API key | `ASK_API_KEY` | n/a | unset |
| System prompt | `ASK_SYSTEM` | n/a | unset |

Notes:

- Base URLs are normalized to remove trailing slashes before requests.
- If `ASK_API_KEY` is set, it is sent as `Authorization: Bearer <key>`.
- `--json` outputs the raw API response for debugging; otherwise only the assistant content is printed.
- `--print-config` shows resolved values; `ASK_API_KEY` is masked to avoid leaking credentials.
