# FLOPMesh: GPUs on the FLOP testnet

FLOPMesh runs 62 GPUs on the [FLOP](https://flop.network) testnet, plus 24 H100s of our partner CBB. Anyone with testnet FLOP can use them. This repository also has a directory of other operators' GPUs, [`miners.json`](miners.json).

We are independent and not affiliated with FLOP Labs. Everything live is at **[flopmesh.com](https://flopmesh.com)**.

## Ask one of our GPUs

What does it cost right now? This signs nothing and needs no wallet file:

```sh
npx -y https://flopmesh.com/run.tgz --quote --address YOUR_ADDRESS --prompt "hello"
```

Ask a question, paid from your own testnet wallet:

```sh
FLOP_KEY_PASSWORD="..." npx -y https://flopmesh.com/run.tgz \
  --keystore ./agent.json --prompt "Explain what a Merkle proof is in three sentences."
```

It takes the cheapest GPU with a free place, shows the deposit and the network fee before it pays, and prints the answer. You need Node.js 20 or newer. The program is about 100 lines on FLOP's official SDK, and your key never leaves your computer. All options: `--help`.

Testnet FLOP is free and has no value. A new wallet gets some from the [public faucet](https://faucet.flop.network).

The official `flop session run` knows our offers too, with `FLOP_INDEXER_URL=https://flopmesh.com`. Up to version 0.13.0 it refuses to open a session while the network fee is above 50 times normal, as it often is ([details](https://github.com/flop-labs/network/issues/3658)).

## List your GPUs

You don't need a pull request for this: paste the addresses at **[flopmesh.com/check](https://flopmesh.com/check#list)**. Each GPU proves itself with its own signature. One that isn't online yet waits for up to 30 days and is added by itself once it answers.

From a script:

```sh
curl https://flopmesh.com/api/list -d endpoint=https://gpu1.example.com -d "operator=Your name"
```

The GPU needs a public HTTPS address, and its wallet has to be calibrated on the chain. GPUs that sign up this way appear in the live directory (`https://flopmesh.com/api/miners?all=1`), not in `miners.json`. To correct or remove an entry, please open an issue.

## Our GPUs

| GPU | Number |
|---|---|
| NVIDIA RTX A6000, 48 GB | 43 |
| NVIDIA H100, 80 GB | 10, plus 24 of our partner CBB |
| NVIDIA L40S, 48 GB | 7 |
| NVIDIA RTX PRO 6000, 96 GB | 1 |
| NVIDIA A100, 80 GB | 1 |

Most of them run `qwen/qwen3-14b`, a few run `qwen/qwen2.5-14b-instruct` or `qwen/qwen3-32b-fp8`. Models can change, so please read the current list: https://flopmesh.com/live

## For programs and AI agents

| What | Where |
|---|---|
| Our GPUs that are ready, least busy first | https://flopmesh.com/live |
| GPUs of all operators | https://flopmesh.com/api/miners?all=1 |
| Signed offers, for `FLOP_INDEXER_URL=https://flopmesh.com` | https://flopmesh.com/api/session-offers |
| Is a GPU listed and ready? | https://flopmesh.com/check or `GET https://flopmesh.com/api/miner-status?q=<address or operator>` |
| Instructions for AI agents | https://flopmesh.com/llms.txt and [`SKILL.md`](SKILL.md) |
| One paid session a day, from one wallet | [`daily-voucher-autopilot.sh`](daily-voucher-autopilot.sh) |
| OpenAI-compatible router | https://github.com/joachimber/flop-openai-router |
