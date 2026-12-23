---
id: liquidlanelifiexecutor-066e3f58-rotate-signer-before-migrating
format: 2
title: "LiquidLane executor registrations stop if a caller key's account takes real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Registration signatures verify against the stored caller list; only the owner replaces callers."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x066e3f586407abca6d1810b5f5657fc66cf02857"
  name: "LiquidLaneLifiExecutor"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x066e3f586407abca6d1810b5f5657fc66cf02857#code
  proxy_of: "0xdf41155626a9e858ee0e5df29c9e11b82c10634c"
  copies: 1
  family: "0xe4136ec8beebc795ca36b182cb4963387e5707fd2a41d32280d5a3cccfa2b093"
  upgradeable: "yes"
  admin: "0x306d482f2e7c114b0bb9fa7913fbd453e79814a6"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Replace a caller key whose account will take real code through setCallers before it does."
evidence_level: "source"
checks:
- id: owner
  call: "0x066e3f586407abca6d1810b5f5657fc66cf02857"
  fn: owner()(address)
  is: "0x93b5f704151cf2a690f8f6f9d3843ccccae47251"
  says: one owner manages the caller list
  for: [justification, action]
- id: recover
  source: "0xdf41155626a9e858ee0e5df29c9e11b82c10634c"
  file: src/lifi/LiquidLaneLifiExecutor.sol
  lines: [144, 148]
  has: "function isValidSignature(bytes32 hash, bytes calldata signature) external view returns (bytes4) {"
  says: registration signatures must come from the stored caller list
  for: [what, evidence-1]
- id: setcallers
  source: "0xdf41155626a9e858ee0e5df29c9e11b82c10634c"
  file: src/lifi/LiquidLaneLifiExecutor.sol
  line: 129
  has: "function setCallers(address[] calldata newCallers) external onlyOwner {"
  says: only the owner replaces the caller list
  for: [justification, action, evidence-2]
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
  claims: "87a94ad1a2369c9f3652080246c9f8ad8c1cacd50a37b119a439df3ed10dbeb2"
---

## What happens

This solver executor answers ERC-1271 registration checks only for signatures from its stored caller list, which only the owner replaces. A caller key whose account takes real code without an ERC-1271 answer stops signing; the owner can replace the list.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xdf41155626a9e858ee0e5df29c9e11b82c10634c#code) accepts registration signatures only from the stored callers.
- [setCallers](https://etherscan.io/address/0xdf41155626a9e858ee0e5df29c9e11b82c10634c#code) is owner-only.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of LiquidLaneLifiExecutor, a LI.FI solver executor. Its ERC-1271 isValidSignature (LiquidLaneLifiExecutor.sol, line 144) accepts a registration signature from any address in the stored callers list, checked by SignatureChecker (line 146), which asks a code-bearing signer by ERC-1271 first and otherwise recovers with ecrecover. setCallers is onlyOwner (line 129). Under EIP-8151 a caller key whose account takes real code without an ERC-1271 answer stops signing; the owner can replace the list, so the executor's fills pause until then.

### Checks

- Header facts at block 26,590,000; row 214 of the post-snapshot proxy rows (#524, task #559), family `0xe4136ec8`, 1 address of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #559).