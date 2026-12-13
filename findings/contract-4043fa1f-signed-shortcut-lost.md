---
id: contract-4043fa1f-signed-shortcut-lost
format: 2
title: Permit Token holders lose gasless approvals if their account takes real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4043fa1fb57b9e87bfb7fc34254456d1813531e4'
  code: bytecode
  code_url: https://etherscan.io/address/0x4043fa1fb57b9e87bfb7fc34254456d1813531e4#code
  copies: 2
  family: 7e56f9540863c82502e760e8a0fa61aa
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 35
impact: liveness
action: Approve spenders by a direct approve call before moving the account to real code; EIP-7702 delegation keeps
  permit working.
evidence_level: bytecode
checks:
- id: name
  call: '0x4043fa1fb57b9e87bfb7fc34254456d1813531e4'
  fn: name()(string)
  is: Permit Token
  says: the token is named Permit Token
  for:
  - what
- id: permit
  selector: '0x4043fa1fb57b9e87bfb7fc34254456d1813531e4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x4043fa1fb57b9e87bfb7fc34254456d1813531e4'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x4043fa1fb57b9e87bfb7fc34254456d1813531e4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x4043fa1fb57b9e87bfb7fc34254456d1813531e4'
  has: 5afa
  says: the code calls a precompile with all gas (ecrecover)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4043fa1f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree (no objection); the card checked with the node and accepted by a separate
    reviewer model (verify_card).'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit 0xd505accf and approve 0x095ea7b3 present, 0x1626ba7e absent, ecrecover STATICCALL present: fits PQ-19 (signed permit lost, direct approve remains); no other card."
  claims: "cef4ff94823cf2b70867a836a7afb3beff63cbad0af701a0958d56cff85fb27e"
related: []
---

## What happens

Permit Token is an ERC-20 whose permit accepts an ECDSA signature from the owner. It never asks the owner's account through ERC-1271, so an owner whose account takes real code loses permit. The owner can still approve by a direct call.

## Evidence

- [Contract code](https://etherscan.io/address/0x4043fa1fb57b9e87bfb7fc34254456d1813531e4#code) is unverified; its bytecode has permit and approve but no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified bytecode. The dispatcher has permit (0xd505accf), approve (0x095ea7b3) and eip712Domain. Its only STATICCALL (offset 0xb11) targets precompile 1 (ecrecover) with all gas; no ERC-1271 selector appears. Judged from the disassembly, so the compare of recovered address to owner is not read line by line.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 path: selectors 0x1626ba7e and 0x20c13b0b are absent from the code.
- Ruled out: Fixed gas: the call forwards GAS, not a constant.
- Ruled out: Holds no ETH; owner() reverts, no admin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
