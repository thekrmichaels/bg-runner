# BG Runner — Modularization of the Shared Version

This directory separates the previously shared `bg.sh` implementation into modules loaded using `source`.

## Structure

- `bg.sh`: entry point.
- `core/config.sh`: configuration and persistent data directory.
- `core/jobs.sh`: JSON field updates.
- `core/worker.sh`: background execution.
- `core/router.sh`: command handling and routing.
- `adapters/cactus.sh`: Cactus detection and execution.

## Data Directory

By default, BG Runner uses `~/.bg-runner`, matching the original implementation:

- `~/.bg-runner/jobs/`
- `~/.bg-runner/tools.json`
- `~/.bg-runner/needle3.cact`

The directory can be changed using `BG_RUNNER_HOME=/path`.

The code resolves module paths relative to `bg.sh`, so modules do not depend on the current working directory.

## Preserved Dependencies

This version still requires `jq`, `awk`, `tail`, `mktemp`, `date`, `bc`, and standard Bash utilities.

No dependency installer is included.

## Important: Inherited Issues and Pending Work

This is a modularization of the shared implementation, not a security review or a complete adaptation to the current tool schema.

1. `worker.sh` retains the original `eval "$cmd"` implementation. It must not be used with commands constructed from untrusted text or model-provided arguments without redesigning this execution boundary.
2. The router retains the legacy mappings `migrate_table` and `sync_backup`. The latest test `tools.json` contains `create_incident` and `restart_service`, so those names are not yet connected to executable operations.
3. Cactus invocation was updated to use `--model`, `--tools`, and `--prompt`, and to read `.function_calls[0].name` and `.arguments`, based on the observed output.
4. The confidence threshold remains at `0.85`, along with the `bc` dependency. The latest test returned `0.3520`, so the request would be rejected by the current threshold.
5. Job numbering and error handling remain largely unchanged and still need hardening.

## Running

Make `bg.sh` executable and run it directly or through Bash.

To invoke it from any working directory, add the installation directory to `PATH` or create a launcher command pointing to this file.
