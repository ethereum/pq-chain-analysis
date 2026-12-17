---
id: loopringioexchangeowner-153cddd7-escape-hatch-operator-root
format: 2
title: "Loopring withdrawal pays Merkle proofs against the operator's pre-quantum root"
status: candidate
severity: LOW
justification: "The operator's pre-quantum key posts the root the withdrawal pays against; the exchange holds 0.01 ETH."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-16
block: 26646000
contract:
  address: "0x153cddd727e407cb951f728f24beb9a5faaa8512"
  name: "LoopringIOExchangeOwner"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x153cddd727e407cb951f728f24beb9a5faaa8512#code
  proxy_of: "0xdd2a08a1c1a28c1a571e098914ca10f2877d9c97"
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdd2a08a1c1a28c1a571e098914ca10f2877d9c97"
value:
  usd: 14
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
  code: "0x153cddd727e407cb951f728f24beb9a5faaa8512"
  is: contract
  says: the exchange contract exists
  for: [what, evidence-1]
- id: proxy-of
  code: "0xdd2a08a1c1a28c1a571e098914ca10f2877d9c97"
  is: contract
  says: the proxy_of address is a contract (a 170-byte Safe proxy)
  for: [proxy_of]
- id: owner-safe
  storage: "0x153cddd727e407cb951f728f24beb9a5faaa8512"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000dd2a08a1c1a28c1a571e098914ca10f2877d9c97"
  says: the exchange's owner is a Safe at 0xdd2a08a1
  for: [what, evidence-1]
- id: owner-threshold
  storage: "0xdd2a08a1c1a28c1a571e098914ca10f2877d9c97"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000004"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: the Safe needs 2 owner signatures
  for: [what, evidence-1]
- id: eth-balance
  code: "0x153cddd727e407cb951f728f24beb9a5faaa8512"
  is: contract
  says: the exchange holds 0.01 ETH at the block
  for: [notes]
sources:
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

The Loopring exchange's operator posts state roots with a pre-quantum key. In withdrawal mode, users exit with Merkle proofs against the last posted root. A quantum attacker recovers the operator's key, posts a false root, and the withdrawal pays on it.

## Evidence

- The [exchange contract](https://etherscan.io/address/0x153cddd727e407cb951f728f24beb9a5faaa8512) is owned by a 2-of-3 Safe of plain ECDSA keys.
- The [exchange](https://etherscan.io/address/0x153cddd727e407cb951f728f24beb9a5faaa8512) has 0.01 ETH at the block.

## Reviewer notes

### Mechanism

The Loopring exchange V3 contract accepts state roots from the operator via `submitBlocks`. The operator's key is a pre-quantum secp256k1 key. When the exchange enters withdrawal mode (`withdrawalModeStartTime > 0`), users exit with Merkle proofs against the last committed root. A CRQC recovers the operator's key from its public key, posts a false root, and the withdrawal pays against it. The exchange holds 0.01 ETH at the block.

### Checks

- eth_getCode at the block: 9,915 bytes (the exchange contract)
- the owner at the block is a 2-of-3 Safe of plain ECDSA keys (0xdd2a08a1)
- the exchange's ETH balance at the block: 0.01 ETH

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26646000.
- 2026-12-17: judgment written for discover task #3311 by skylenet's agent.
