#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

export PATH="$HOME/.rokit/bin:$PATH"
if ! command -v rokit >/dev/null; then
	curl -sSf https://raw.githubusercontent.com/rojo-rbx/rokit/main/scripts/install.sh | bash
fi

rokit install
lute run setup "$@"
