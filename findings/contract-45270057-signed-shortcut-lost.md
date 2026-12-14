---
id: contract-45270057-signed-shortcut-lost
format: 2
title: Anima token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code loses the signed permit; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45270057a438770a39253f49014671a410c5a59c'
  code: bytecode
  code_url: https://etherscan.io/address/0x45270057a438770a39253f49014671a410c5a59c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, before moving your account to real
  code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x45270057a438770a39253f49014671a410c5a59c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ERC-2612 permit function
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  selector: '0x45270057a438770a39253f49014671a410c5a59c'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - justification
  - what
- id: ecrecover
  bytecode: '0x45270057a438770a39253f49014671a410c5a59c'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code has the half-order signature bound of standard ECDSA recovery, which feeds the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x45270057a438770a39253f49014671a410c5a59c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0x45270057a438770a39253f49014671a410c5a59c'
  fn: name()(string)
  is: Anima
  says: the token's name is Anima
  for:
  - what
- id: symbol
  call: '0x45270057a438770a39253f49014671a410c5a59c'
  fn: symbol()(string)
  is: ANIMA
  says: the token's symbol is ANIMA
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-45270057, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Anima token holders whose accounts take real code lose permit. A signed shortcut (permit or signed
    relay) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19 INFORMATIONAL (a migration
    notice), was LOW. Filed as candidate. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit, approve, ecrecover bound, no ERC-1271 selector, name Anima and symbol ANIMA all pass at block 26438999; no other card; fits PQ-19 (direct approve remains)."
  claims: "e3fe20e744f5aea5389deb0e9d6196d3d092986438301b8fa25755f06840087e"
related: []
---

## What happens

The Anima token (ANIMA) lets a holder approve a spender by permit signature. Permit needs the recovered signer to equal the owner; it never asks an owner with code via ERC-1271. A holder whose account takes real code loses permit; an EIP-7702 delegation still works, and direct approve stays open.

## Evidence

- [Contract bytecode](https://etherscan.io/address/0x45270057a438770a39253f49014671a410c5a59c#code) holds the permit function and the ecrecover precompile call, with no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code (read from bytecode). permit (0xd505accf) rejects an expired deadline, builds the EIP-712 digest with the standard Permit typehash, recovers with the ecrecover precompile and reverts (0x25c00723, ERC2612InvalidSigner) unless the signer equals owner; then it approves. No ERC-1271 selector in the code. approve (0x095ea7b3) is present.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the precompile gets all remaining gas (GAS before STATICCALL), so not PQ-14.
- Ruled out: owner() reverts: no owner function; holdings and sweep paths were not claimed in the card.
- Ruled out: state: the permit guard is only the deadline; a pause or other switch was not read, none is claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
