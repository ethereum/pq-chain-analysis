---
id: contract-b7193af1-signed-shortcut-lost
format: 2
title: SuiGeneris token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7193af1d702fb3bf6821af102a9172b01c10d3c'
  code: bytecode
  code_url: https://etherscan.io/address/0xb7193af1d702fb3bf6821af102a9172b01c10d3c#code
  copies: 181
  family: 208160ab1b27016a167e7428e2b7d5f7
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0xb7193af1d702fb3bf6821af102a9172b01c10d3c'
  fn: symbol()(string)
  is: SGRS
  says: the token's symbol is SGRS
  for:
  - what
- id: permit-fn
  selector: '0xb7193af1d702fb3bf6821af102a9172b01c10d3c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xb7193af1d702fb3bf6821af102a9172b01c10d3c'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: permit-ok
  call: '0xb7193af1d702fb3bf6821af102a9172b01c10d3c'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000001c2c722a2a8f2f95ab8a58c4dff42aad9843d720eb72d10a326ae907d5a93c600771f2277d986a64246f5619d7361915078d431564f70acb9a5026016f43557fca'
  is: ''
  says: a permit signed with ECDSA by the holder it names (the key 1 account) is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-wrong
  call: '0xb7193af1d702fb3bf6821af102a9172b01c10d3c'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000001c2c722a2a8f2f95ab8a58c4dff42aad9843d720eb72d10a326ae907d5a93c600771f2277d986a64246f5619d7361915078d431564f70acb9a5026016f43557fca'
  reverts_with: '0x4b800e46'
  says: 'the same signature naming another holder reverts with ERC2612InvalidSigner: the recovered address must
    be the holder'
  for:
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0xb7193af1d702fb3bf6821af102a9172b01c10d3c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x000000000000000000000000000000000000beef'
  is: true
  says: any holder can set its allowance by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb7193af1d702fb3bf6821af102a9172b01c10d3c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb7193af1d702fb3bf6821af102a9172b01c10d3c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: all-gas
  bytecode: '0xb7193af1d702fb3bf6821af102a9172b01c10d3c'
  has: 5afa
  says: the recovery call forwards all remaining gas (GAS then STATICCALL)
  for:
  - notes
- id: name-sg
  call: '0xb7193af1d702fb3bf6821af102a9172b01c10d3c'
  fn: name()(string)
  is: SuiGeneris
  says: the token is named SuiGeneris
  for:
  - what
- id: supply-now
  call: '0xb7193af1d702fb3bf6821af102a9172b01c10d3c'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: supply at the block
  for:
  - what
- id: supply-earlier
  call: '0xb7193af1d702fb3bf6821af102a9172b01c10d3c'
  fn: totalSupply()(uint256)
  at: 24000000
  is: '10000000000000000000000'
  says: 'same supply at an earlier block: idle'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b7193af1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: state: the card must say the token is idle: totalSupply unchanged 1e22 at blocks 24,000,000 and
    26,438,999, 0 calls in 90 days; contract name: chain name() is SuiGeneris, not unnamed (the card was edited
    after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter''s two objections resolved: the card now names the token from name() (name-sg) and says
    its supply is unchanged since block 24,000,000 (supply-now, supply-earlier). Card re-checked with the node and
    accepted by a reviewer model.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-wrong show permit needs the holder's own ECDSA signature, no ERC-1271 selector is present, and approve-ok shows the direct approve survives: PQ-19 fits."
  claims: "27e2caf9290a1660e5748e510a114a41ab4e23edd5384fe606a381cd959e385e"
related: []
---

## What happens

This token lets a holder approve by an ECDSA permit or a direct approve. Permit accepts only a signature that recovers to the holder, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working. Its supply is unchanged since block 24,000,000.

## Evidence

- [permit](https://etherscan.io/address/0xb7193af1d702fb3bf6821af102a9172b01c10d3c#code) rejects a valid signature when the holder named is not its signer, and never asks the holder's account.
- [approve](https://etherscan.io/address/0xb7193af1d702fb3bf6821af102a9172b01c10d3c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code is unverified; its selectors match an OpenZeppelin 5 ERC20Permit token (name SuiGeneris, symbol SGRS, eip712Domain, nonces, permit, fixed supply, no owner or mint selector). permit (0xd505accf) recovers through one STATICCALL to ecrecover that forwards all remaining gas and reverts with ERC2612InvalidSigner (0x4b800e46) unless the recovered address equals the holder. Executed at the block: a permit signed by the key-1 account for itself succeeds; the same signature naming another holder reverts. Neither ERC-1271 selector is in the code. Under EIP-8151 recovery returns nothing for a holder with real code, so permit fails for it; approve (0x095ea7b3) still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 181 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: a fixed gas amount to the precompile: the STATICCALL is preceded by GAS, so all remaining gas is forwarded; no rated gas finding.
- Ruled out: a bare implementation: it has its own state (symbol SGRS, supply set, initializer slot zero, not a proxy).
- Ruled out: the dossier records no call in the 90 days before the block although the old row counted 40; activity is not claimed. The name Booky is the family's source name; this address's token name is SuiGeneris.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
