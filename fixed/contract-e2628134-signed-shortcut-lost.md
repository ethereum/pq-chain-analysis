---
id: contract-e2628134-signed-shortcut-lost
format: 2
title: "Tenka permits stop for holders whose accounts take real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if a holder's account takes real code; that holder can still approve directly."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe26281346f208bd7acead4d10d7a623d2d7e72b3"
  name: tkUSD
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe26281346f208bd7acead4d10d7a623d2d7e72b3#code
  proxy_of: "0xb3c7856ee81498d8312ffc47e9141057dba05883"
  copies: 1
  family: "0xa195214f4e8cbcf9c45c94e5d03e5d86dba9000a9e62aac67868adaf9c04f3d5"
  upgradeable: "yes"
  admin: "0x571a67603d66254ae5a60114cdb3c2b9552843d0"
value:
  usd: 1
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Holders whose accounts take real code approve with a direct call instead of a permit signature."
evidence_level: "bytecode"
checks:
- id: permit-foreign
  call: "0xe26281346f208bd7acead4d10d7a623d2d7e72b3"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000773593ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xf645eedf"
  says: a permit with a foreign signature is refused
  for: [what, justification]
- id: approve
  call: "0xe26281346f208bd7acead4d10d7a623d2d7e72b3"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, action]
- id: no-1271
  bytecode: "0xb3c7856ee81498d8312ffc47e9141057dba05883"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
  for: [what]
- id: name
  call: "0xe26281346f208bd7acead4d10d7a623d2d7e72b3"
  fn: "symbol()(string)"
  is: "tkUSD"
  says: the token's symbol, which names it on chain
  for: [name, evidence-1]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-7e03-75cb-81d4-1962b0139171"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the checks re-run at block 26590000 agree with the card and the header facts match the node"
  claims: "a5c22e18b675a0907568d3e749c32277113f03ab723c932181f90e7beb580c72"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the permit refuses a foreign signature while approve sets the same allowance without one, the code holds no ERC-1271 selector, and the header facts re-read at block 26590000 match the card"
  claims: "75733e846fbca6a2941bd180bee8e8640a4eb1c040e04fe55bd49fb4dd58b223"
---

## What happens

This token's permit lets a holder approve a spender with an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0xb3c7856ee81498d8312ffc47e9141057dba05883#code) recovers the holder's signature with ecrecover; the code has no ERC-1271 check.
- [The proxy](https://etherscan.io/address/0xe26281346f208bd7acead4d10d7a623d2d7e72b3#code) at the block: a permit with a foreign signature reverts; approve from any address returns true.

## Reviewer notes

### Mechanism

The address is a proxy of an unverified ERC-20 whose permit recovers the holder's signature with the ecrecover precompile and requires it to be the holder named in the call; approve sets the caller's own allowance directly. Under EIP-8151 a holder whose account takes real code is not recovered, so only its permits stop; transfers take no signature.

### Checks

- Header facts at block 26,590,000; row 281 of the post-snapshot proxy rows (#524, task #559), family `0xa195214f`, 1 address of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #559).