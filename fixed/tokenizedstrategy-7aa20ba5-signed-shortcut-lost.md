---
id: tokenizedstrategy-7aa20ba5-signed-shortcut-lost
format: 2
title: Yearn v3 vault holders lose permit if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The permit path stops for a holder whose account takes real code; approve and transfer stay direct.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7aa20ba54988d2a51046f35d261006fbf2dc56b1"
  name: "TokenizedStrategy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7aa20ba54988d2a51046f35d261006fbf2dc56b1#code
  proxy_of: "0x310f5db015e9d6e542fd41bd4542640790791e76"
  copies: 3
  family: "0xeeac59408774487f10a4b7a253b03b9307dd50c835f9e56f64e64b21f3b812b4"
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders the permit path stops when their account takes code; approve and transfer stay direct.
evidence_level: source
checks:
- id: permit-head
  source: "0x310f5db015e9d6e542fd41bd4542640790791e76"
  file: src/TokenizedStrategy.sol
  line: 2291
  has: "function permit("
  says: the strategy's permit takes an EIP-2612 signature from the owner
  for: [what, evidence-1, justification]
- id: permit-recover
  source: "0x310f5db015e9d6e542fd41bd4542640790791e76"
  file: src/TokenizedStrategy.sol
  lines: [2305, 2333]
  has: address recoveredAddress = ecrecover(
  says: permit recovers the owner by ecrecover and requires it to equal the named owner, with no ERC-1271 fallback
  for: [what, evidence-1, justification]
- id: direct-paths
  source: "0x310f5db015e9d6e542fd41bd4542640790791e76"
  file: src/TokenizedStrategy.sol
  lines: [2015, 2070]
  has: "function transfer(address to, uint256 amount) external returns (bool)"
  says: transfer and approve are direct calls, no signature
  for: [justification, action, evidence-2]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: permit recovers the owner by ecrecover with no ERC-1271 fallback (permit-head, permit-recover); transfer and approve stay direct (direct-paths)"
  claims: "db1b6084c4154f7f9a415776ed0e5155f6c30ec44d871d51fc5d2cda93361654"
related: []
---

## What happens

This USDCToUSDS vault (a Yearn v3 strategy over a TokenizedStrategy proxy) lets a holder set a share allowance with an EIP-2612 permit. A holder whose account takes real code stops recovering in permit; transfer and approve stay direct.

## Evidence

- [permit](https://etherscan.io/address/0x310f5db015e9d6e542fd41bd4542640790791e76#code) recovers the owner by ecrecover and requires it to equal the named owner.
- [transfer and approve](https://etherscan.io/address/0x310f5db015e9d6e542fd41bd4542640790791e76#code) are direct calls, no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation slot holds TokenizedStrategy 0x310f5db015e9d6e542fd41bd4542640790791e76; its own verified source (USDCToUSDS, a BaseHealthCheck strategy) overrides strategy behaviour only, so every ERC-20 call falls through to the implementation. permit (src/TokenizedStrategy.sol lines 2291-2334) recovers the owner with ecrecover and writes the signed allowance; there is no ERC-1271 fallback on that path. transfer (line 2015) and approve (line 2070) do the same acts by direct call. A holder whose account takes real code loses the signed path and keeps the direct one; nothing is locked.

### Checks

- Header facts: the family counts 3 addresses running this implementation at block 26,590,000; this one is the first row in file order and holds nothing (the other two hold nothing either).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
