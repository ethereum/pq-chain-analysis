---
id: zksync-abea9132-escape-hatch-operator-root
format: 2
title: "zkSync Lite exodus pays Merkle proofs against the operator's pre-quantum root"
status: candidate
severity: LOW
justification: "The operator's pre-quantum key posts the root the exodus pays against; the bridge is empty today."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-16
block: 26646000
contract:
  address: "0xabea9132b05a70803a4e85094fd0e1800777fbef"
  name: "ZkSync"
  project: matter-labs
  label:
  code: verified
  code_url: https://etherscan.io/address/0xabea9132b05a70803a4e85094fd0e1800777fbef#code
  proxy_of: "0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x38a43f4330f24fe920f943409709fc9a6084c939"
value:
  usd: 17602
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Migrate the operator's key to a post-quantum scheme or move data on-chain before quantum computers arrive."
evidence_level: onchain
checks:
- id: code
  code: "0xabea9132b05a70803a4e85094fd0e1800777fbef"
  is: contract
  says: the rollup contract exists
  for: [what, evidence-1]
- id: exodus
  storage: "0xabea9132b05a70803a4e85094fd0e1800777fbef"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000009"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the rollup is in exodus mode at the block
  for: [what, evidence-1]
- id: team-name
  source: "0xabea9132b05a70803a4e85094fd0e1800777fbef"
  file: contracts/Proxy.sol
  line: 10
  has: "/// @author Matter Labs"
  says: the verified proxy source names Matter Labs as the author
  for: [project]
sources:
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This zkSync Lite rollup is in exodus mode. Users exit with Merkle proofs against the operator's last root, posted with a pre-quantum key. A quantum attacker recovers that key, posts a false root, and the exodus pays on it. The bridge holds nothing today.

## Evidence

- The [rollup contract](https://etherscan.io/address/0xabea9132b05a70803a4e85094fd0e1800777fbef) is in exodus mode at the block.
- 453,633 blocks committed through the [operator's](https://etherscan.io/address/0xabea9132b05a70803a4e85094fd0e1800777fbef) pre-quantum key.

## Reviewer notes

### Mechanism

The zkSync Lite rollup contract accepts state roots from the operator via `commitBlocks`. The operator's key is a pre-quantum secp256k1 key. In exodus mode, users exit with Merkle proofs against the last committed root. A CRQC recovers the operator's key from its public key, posts a false root, and the exodus pays against it. The bridge holds 0 ETH and 0 tokens at the block.

### Checks

- eth_getCode at the block: 3,426 bytes (the proxy); the implementation is verified on Sourcify
- storage slot 9 at the block: 1 (exodus mode active)
- storage slot 6 at the block: 453,633 (total blocks committed)
- the bridge's ETH and token balances read at the block: all zero

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26646000.
- 2026-12-17: judgment written for discover task #3311 by skylenet's agent.
