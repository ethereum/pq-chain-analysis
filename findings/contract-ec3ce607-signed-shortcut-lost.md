---
id: contract-ec3ce607-signed-shortcut-lost
format: 2
title: Rook token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Holders whose accounts take real code lose permit and delegateBySig; approve and delegate by direct
  call remain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec3ce6070e9bc92c1943700beb5ee8936184df22'
  code: bytecode
  code_url: https://etherscan.io/address/0xec3ce6070e9bc92c1943700beb5ee8936184df22#code
  proxy_of: '0x2860f1c1284fa5db24d38d322db394884a7c2605'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call approve and delegate directly once your account takes real code; permit and delegateBySig stop working
  for it.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xec3ce6070e9bc92c1943700beb5ee8936184df22'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x2860f1c1284fa5db24d38d322db394884a7c2605'
  says: the proxy runs the implementation 0x2860f1c1
  for:
  - notes
- id: name
  call: '0xec3ce6070e9bc92c1943700beb5ee8936184df22'
  fn: name()(string)
  is: Rook
  says: the token at this address is named Rook
  for:
  - what
- id: supply
  call: '0xec3ce6070e9bc92c1943700beb5ee8936184df22'
  fn: totalSupply()(uint256)
  is: '50000000000000000000000000'
  says: the proxy carries a supply of 50,000,000 ROOK
  for:
  - notes
- id: paused
  call: '0xec3ce6070e9bc92c1943700beb5ee8936184df22'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - notes
- id: selpermit
  selector: '0x2860f1c1284fa5db24d38d322db394884a7c2605'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit
  for:
  - what
- id: seldbs
  selector: '0x2860f1c1284fa5db24d38d322db394884a7c2605'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has delegateBySig
  for:
  - what
- id: no1271
  selector: '0x2860f1c1284fa5db24d38d322db394884a7c2605'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: permitbad
  call: '0xec3ce6070e9bc92c1943700beb5ee8936184df22'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b937acc3b3d1e0dfb833d0f93e0d84033228e092246c5d8ecc3ee31422d64b106653212a76d772cc11d6d9af6ea35a9a9b83d56cf37f27f5f9f74bbf88b04203a'
  reverts_with: 'ERC20Permit: invalid signature'
  says: permit recovers an ECDSA signature and rejects one that is not the owner's
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbsbad
  call: '0xec3ce6070e9bc92c1943700beb5ee8936184df22'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - 0
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'ECDSA: invalid signature'
  says: delegateBySig recovers the delegator from an ECDSA signature
  for:
  - justification
  - what
- id: approve
  call: '0xec3ce6070e9bc92c1943700beb5ee8936184df22'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder can approve a spender by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  call: '0xec3ce6070e9bc92c1943700beb5ee8936184df22'
  data: '0x5c19a95c0000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a holder can delegate its votes by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit1271
  call: '0xec3ce6070e9bc92c1943700beb5ee8936184df22'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b937acc3b3d1e0dfb833d0f93e0d84033228e092246c5d8ecc3ee31422d64b106653212a76d772cc11d6d9af6ea35a9a9b83d56cf37f27f5f9f74bbf88b04203a'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'an owner given code accepting any ERC-1271 signature still gets ERC20Permit invalid signature: it is never
    asked'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs1271
  call: '0xec3ce6070e9bc92c1943700beb5ee8936184df22'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xc3cda52000000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'ECDSA: invalid signature'
  says: delegateBySig sent by a holder whose code accepts any ERC-1271 signature still fails on ECDSA recovery
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ec3ce607b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled again after the card check rejected it as unproven: the reader had the ERC-1271 claim backed
    by a call that gives the holder code answering ERC-1271 and shows permit (and delegateBySig on ROOK) still reverts,
    plus reads for unbacked notes; Backed bIB01 now states its path is live for the whitelisted burner. Finding
    and rating unchanged.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitbad/permit1271 and dbsbad/dbs1271 reverts, approve and delegate succeeding by direct call, and paused() false with permit reaching the signature check (path live) settle every claim"
  claims: "e49d134e9325469a8b8ea8063a5583e18fae25bf6559c1fdd72472130ea5871d"
related: []
---

## What happens

The Rook (ROOK) token lets a holder approve a spender by permit and delegate votes by delegateBySig, both checked with ECDSA. A holder whose account takes real code loses both; approve and delegate by direct call keep working, and an EIP-7702 delegation still signs.

## Evidence

- [permit](https://etherscan.io/address/0xec3ce6070e9bc92c1943700beb5ee8936184df22) rejects a signature from another key with "ERC20Permit: invalid signature"; the code has no ERC-1271 path.
- [approve and delegate](https://etherscan.io/address/0xec3ce6070e9bc92c1943700beb5ee8936184df22) succeed when the holder calls them directly, without a signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot names the unverified implementation 0x2860f1c1, an OpenZeppelin-style upgradeable ERC20 with Permit, Votes, Snapshot, AccessControl, Pausable and UUPS (its revert strings and selectors). permit (0xd505accf) recovers the owner's ECDSA signature and reverts with 'ERC20Permit: invalid signature' when the recovered address is not the owner; a call with a valid signature from another key shows that. delegateBySig (0xc3cda520) recovers the delegator from an ECDSA signature ('ECDSA: invalid signature' on a malformed one) and delegates its votes. The implementation has no ERC-1271 selector. With the owner's address given code that accepts any ERC-1271 signature, a permit whose signature does not recover to it still reverts with 'ERC20Permit: invalid signature', and delegateBySig sent by that holder with a signature that does not recover still reverts with 'ECDSA: invalid signature': neither asks the account. approve (0x095ea7b3) and delegate (0x5c19a95c) called by the holder succeed. paused() is false at the block. The proxy carries the 50,000,000 ROOK supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the implementation's code, and permit and delegateBySig still revert on the signature for a holder whose code accepts any ERC-1271 signature.
- Ruled out: a closed path: paused() is false and permit reaches the signature check (it reverts with the signature reason, not a pause).
- Ruled out: the address unused: totalSupply is 50,000,000 ROOK here; the implementation 0x2860f1c1 has zero supply and its own row was removed; no other runner of this code is listed in the study's copies table.
- Ruled out: a rated issue: permit and delegateBySig recover through the precompile with all gas (OpenZeppelin ECDSA), and the signer acts for itself, so nothing breaks unless a holder moves to real code.
- Ruled out: who can upgrade (UUPS, AccessControl roles) is not read: role holders need logs, and the notice does not depend on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
