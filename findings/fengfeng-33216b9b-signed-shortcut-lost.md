---
id: fengfeng-33216b9b-signed-shortcut-lost
format: 2
title: FengFeng holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approving by a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33216b9bb0f2d03083a721ce603ec34741b9555c'
  name: FengFeng
  code: verified
  code_url: https://etherscan.io/address/0x33216b9bb0f2d03083a721ce603ec34741b9555c#code
  copies: 1
  admin: '0x96c022dacfabff81de9eb4fa365d383e221d53d4'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Approve spenders with a direct approve call instead of a permit signature once your account runs real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x33216b9bb0f2d03083a721ce603ec34741b9555c'
  file: contracts/ERC404.sol
  line: 407
  has: if (recoveredAddress == address(0) || recoveredAddress != owner_) {
  says: permit reverts unless the ECDSA-recovered address equals the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: allowance
  source: '0x33216b9bb0f2d03083a721ce603ec34741b9555c'
  file: contracts/ERC404.sol
  line: 411
  has: allowance[recoveredAddress][spender_] = value_;
  says: a permit sets the signing holder's own allowance over its own tokens
  for:
  - what
  - whose
- id: approve
  source: '0x33216b9bb0f2d03083a721ce603ec34741b9555c'
  file: contracts/ERC404.sol
  line: 203
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x33216b9bb0f2d03083a721ce603ec34741b9555c'
  file: contracts/ERC404.sol
  lines:
  - 370
  - 372
  has: if (deadline_ < block.timestamp) {
  says: permit's guards are the signature's own deadline, value range and spender, with no pause
  for:
  - what
- id: permit-tx
  tx: '0x74e04c0ef8ab573b38df33bb997caa8d797b74ae46772fe2679726a2c4f2c007'
  to: '0x33216b9bb0f2d03083a721ce603ec34741b9555c'
  ok: true
  says: a permit call to the token succeeded at block 19,549,922 (2024-03-30)
  for:
  - evidence-2
  - what
- id: no-proxy
  storage: '0x33216b9bb0f2d03083a721ce603ec34741b9555c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33216b9b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or delegateBySig with no ERC-1271 path, direct
    approve or delegate open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "020ace775258d2b01d949ab348e42d41216250a7314add46e4b215738201613f"
related: []
---

## What happens

FengFeng's permit sets a holder's allowance when an ECDSA signature recovers to that holder. The permit is live, with no pause; its latest use on record was in March 2024. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x33216b9bb0f2d03083a721ce603ec34741b9555c#code) requires the ECDSA-recovered address to equal the owner; erc20Approve sets the caller's allowance directly.
- A [permit](https://etherscan.io/tx/0x74e04c0ef8ab573b38df33bb997caa8d797b74ae46772fe2679726a2c4f2c007) by a holder succeeded in March 2024.

## Reviewer notes

### Mechanism

permit (ERC404.sol, lines 361-414) checks the deadline, the value range and a non-zero spender, then recovers the EIP-712 Permit digest with ecrecover and reverts unless the recovered address is non-zero and equals owner_ (line 407); it then writes allowance[owner_][spender] (line 411). There is no ERC-1271 branch. Under EIP-8151 an owner whose account has real code recovers nothing, so permit reverts for it. erc20Approve (lines 193-207), reached through approve, writes allowance[msg.sender][spender] with no signature, so the same act stays open by a direct call. FengFeng.sol adds only owner setters for the base URI and the ERC-721 transfer exemption; neither touches permit, and nothing pauses it. Use: the public table of recoveries up to block 24,700,000 holds one permit (block 19,549,922); later blocks were not covered.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 383-409).
- Ruled out: a fixed gas amount: the recovery uses the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the code hash read at the block matches the dossier's.
- Ruled out: a signature held by another party and checked later: permit only sets the signer's own allowance at once.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
