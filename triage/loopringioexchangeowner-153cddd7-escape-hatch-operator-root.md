---
id: loopringioexchangeowner-153cddd7-escape-hatch-operator-root
format: 2
title:
status: candidate
severity:
justification:
category:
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
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdd2a08a1c1a28c1a571e098914ca10f2877d9c97"
value:
  usd: 14
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level:
sources:
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

TODO: what this contract does, where it trusts the signature, what goes wrong.

## Evidence

TODO: one fact that shows the problem, with a link.

## Reviewer notes

### Mechanism

TODO: the path through the code, for this contract.

### Checks

- eth_getCode at block 26,646,000: 9,915 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,646,000: 0xdd2a08a1c1a28c1a571e098914ca10f2877d9c97
- Sourcify/Blockscout/Routescan for 0x153cddd727e407cb951f728f24beb9a5faaa8512: verified, name LoopringIOExchangeOwner
- value at block 26,646,000: 0.01 ETH + 0 priced tokens = $14

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26646000.
