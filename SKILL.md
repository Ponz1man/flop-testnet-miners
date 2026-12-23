---
name: flop-testnet-session
description: Buy one checked AI answer on the FLOP testnet with the user's own testnet wallet, see the cost first, and look up FLOP and voucher balances. Uses https://flopmesh.com and FLOP's official SDK.
---

# One answer on the FLOP testnet

Use this when the user wants to run a model on the FLOP testnet from their own wallet, needs a paid session before the next faucet refill, or wants to see their vouchers. Testnet FLOP has no value.

You need Node.js 20 or newer and the user's wallet file (`agent.json`, sr25519). Never print the wallet file or its password, and never send them anywhere. The password stays in the variable `FLOP_KEY_PASSWORD`.

## Steps

1. Balance and vouchers: `curl -fsS "https://flopmesh.com/api/vouchers?address=<address>"`
2. What would a session cost right now? This signs nothing and needs no wallet file:
   `npx -y https://flopmesh.com/run.tgz --quote --address <address> --prompt "hello"`
   The deposit goes to the miner when the session closes. The network fee comes on top.
3. Tell the user the cost. When they agree, ask the question:
   `FLOP_KEY_PASSWORD="..." npx -y https://flopmesh.com/run.tgz --keystore ./agent.json --max-flop 9 --prompt "<question>" --json`
   `--file <path>` adds a document, `--max-tokens` sets the longest answer, `--max-fee` the highest network fee in FLOP. All options: `--help`.
4. Settling takes a few minutes. Then look at step 1 again. A wallet earns agent vouchers for the measured work, at most what it paid.

## When it does not work

- "Every offer ... was taken": others were faster, nothing was paid. Try again in a minute or accept a larger deposit.
- "This session needs ... FLOP": the wallet is short. The public faucet is https://faucet.flop.network, its current limits are at https://faucet.flop.network/limits. A refill needs a paid session first.
- "The session failed ... Session 0x...": keep the number. https://flop.silknodes.io/refunds shows how to get a deposit back.
- The official `flop session run` (up to 0.13.0) refuses to open while the network's fee multiplier is above 50 and has no switch for it: https://github.com/flop-labs/network/issues/3658

One wallet per person is enough. Do not run many wallets to collect grants: such payments get flagged.

Our GPUs and their deposits: https://flopmesh.com/live. Without a wallet, with a free key: https://flopmesh.com/broker
