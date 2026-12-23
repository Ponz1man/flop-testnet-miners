#!/usr/bin/env bash
# One paid session a day on the FLOP testnet, from one wallet. Shows the cost in the log before it pays.
#   FLOP_KEY_PASSWORD=...  password of the wallet file        KEYSTORE_FILE=./agent.json   the wallet file
#   MAX_FLOP=9             highest deposit you accept          QUESTION_FILE=...            your own question or document (recommended)
# What it runs: https://flopmesh.com/run.mjs, about 100 lines on FLOP's official SDK. Your key never leaves this computer.
set -euo pipefail
KEYSTORE_FILE="${KEYSTORE_FILE:-./agent.json}"; MAX_FLOP="${MAX_FLOP:-9}"
[ -f "$KEYSTORE_FILE" ] || { echo "No wallet file at $KEYSTORE_FILE" >&2; exit 1; }
[ -n "${FLOP_KEY_PASSWORD:-}" ] || { echo "Set FLOP_KEY_PASSWORD, the password of the wallet file" >&2; exit 1; }
echo "[$(date -u +%FT%TZ)] asking the faucet for today's grant"
npx -y @flop-labs/cli@0.13.0 --network testnet --keystore "$KEYSTORE_FILE" --password-env FLOP_KEY_PASSWORD faucet request || echo "no grant right now, going on with what is in the wallet"
sleep 20
if [ -n "${QUESTION_FILE:-}" ]; then ASK=(--file "$QUESTION_FILE"); else ASK=(--prompt "Explain one idea from distributed systems that is often misunderstood, with a worked example and a short test for the reader. Today's topic number: $(date -u +%j)."); fi
echo "[$(date -u +%FT%TZ)] opening the session"
exec npx -y https://flopmesh.com/run.tgz --keystore "$KEYSTORE_FILE" --max-flop "$MAX_FLOP" "${ASK[@]}"
