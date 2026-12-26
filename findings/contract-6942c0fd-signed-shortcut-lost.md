---
id: contract-6942c0fd-signed-shortcut-lost
format: 2
title: MolePin holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and it can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6942c0fd0d4655ba8ee1251e204103aadb6fee20'
  code: bytecode
  code_url: https://etherscan.io/address/0x6942c0fd0d4655ba8ee1251e204103aadb6fee20#code
  copies: 1
  upgradeable: 'no'
  admin: '0x694256f19586625f13e5852f209f9acfa73c7d5c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by calling approve directly, not by a signed permit, once a holder's account takes real
  code.
evidence_level: bytecode
checks:
- id: code
  code: '0x6942c0fd0d4655ba8ee1251e204103aadb6fee20'
  is: contract
  bytes: 6042
  says: the address runs 6,042 bytes of code
  for:
  - notes
- id: name
  call: '0x6942c0fd0d4655ba8ee1251e204103aadb6fee20'
  fn: symbol()(string)
  is: MOL
  says: the token's symbol is MOL
  for:
  - what
- id: permit-sel
  selector: '0x6942c0fd0d4655ba8ee1251e204103aadb6fee20'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - action
  - what
- id: recover
  bytecode: '0x6942c0fd0d4655ba8ee1251e204103aadb6fee20'
  has: 82805260015afa1561
  says: the signature is recovered by a staticcall to the ECDSA precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  bytecode: '0x6942c0fd0d4655ba8ee1251e204103aadb6fee20'
  has: 5b6001600160a01b031684810361047857506101f49350611526565b84906325c0072360e11b
  says: permit sets the allowance only when the recovered address equals the owner argument, else reverts with ERC2612InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x6942c0fd0d4655ba8ee1251e204103aadb6fee20'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  bytecode: '0x6942c0fd0d4655ba8ee1251e204103aadb6fee20'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy isValidSignature(bytes,bytes)
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x6942c0fd0d4655ba8ee1251e204103aadb6fee20'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  bytecode: '0x6942c0fd0d4655ba8ee1251e204103aadb6fee20'
  has: 5b602435903361152656
  says: approve passes msg.sender as owner to the same allowance setter permit uses, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x6942c0fd0d4655ba8ee1251e204103aadb6fee20'
  fn: totalSupply()(uint256)
  is: '5000000000000000001'
  says: the supply is 5 MOL and 1 wei
  for:
  - what
- id: owner
  call: '0x6942c0fd0d4655ba8ee1251e204103aadb6fee20'
  fn: owner()(address)
  is: '0x694256f19586625f13e5852f209f9acfa73c7d5c'
  says: the token's owner is 0x694256f1
  for:
  - what
- id: bal-owner
  call: '0x6942c0fd0d4655ba8ee1251e204103aadb6fee20'
  fn: balanceOf(address)(uint256)
  args:
  - '0x694256f19586625f13e5852f209f9acfa73c7d5c'
  is: '4000000000000000001'
  says: the owner holds 4 MOL and 1 wei
  for:
  - what
- id: token-name
  call: '0x6942c0fd0d4655ba8ee1251e204103aadb6fee20'
  fn: name()(string)
  is: MolePin
  says: the token calls itself MolePin
  for:
  - what
- id: permit-ok
  call: '0x6942c0fd0d4655ba8ee1251e204103aadb6fee20'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b12f109248af46e0953f2642f8a6c51bfbc5bf28d1507ab09bdc98dd7f0939cd56df90f93a7c664fb8e2cae9a008282f91b0212002970752291abc12ccab61665'
  is: 0x
  says: a permit signed with ECDSA by a test holder key for its own address is accepted at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x6942c0fd0d4655ba8ee1251e204103aadb6fee20'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b12f109248af46e0953f2642f8a6c51bfbc5bf28d1507ab09bdc98dd7f0939cd56df90f93a7c664fb8e2cae9a008282f91b0212002970752291abc12ccab61665'
  reverts_with: '0x4b800e46'
  says: the same signature over another value reverts with ERC2612InvalidSigner(recovered, owner)
  for:
  - evidence-1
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
- who: r-6942c0fd, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MolePin (MOL) token (unverified bytecode, OpenZeppelin 5 ERC20Permit layout; supply 5 MOL, its
    owner 0x694256f1, an account without code, holds 4; the token of the CCIP burn-mint pool 0xee891113, whose own
    signer issue is that pool''s triage entry and out of scope here). permit recovers the holder''s ECDSA signature
    with all remaining gas and reverts with ERC2612InvalidSigner on a mismatch; no ERC-1271 path; approve passes
    the caller to the same allowance setter. LOW -> INFORMATIONAL PQ-19, impact liveness, no unfixed: the holder''s
    wallet can vouch for its own permit, so the amended text covers it; nothing of someone else''s is locked, so
    the CRITICAL and HIGH rows of the 12-25 and 12-26 rulings do not apply. The refuter agreed. Reader''s correction:
    added a name() check for MolePin (the card backed only the symbol) and two test-key permit calls, one accepted
    and one reverting with ERC2612InvalidSigner, to show the signed path is live at the block (refute-before-edit.json
    kept).'
- who: "reader-60"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok and permit-bad show permit live and checked against the holder; owner-eq and the absent 1626ba7e and 20c13b0b back the ECDSA-only check; approve reaches the same setter"
  claims: "e6eaaf9b8c40a4940f5a4be618b79a3efc35dc48ae931383b981a1045666d76d"
related: []
---

## What happens

The MolePin (MOL) token lets a holder approve a spender by an ECDSA-signed permit, valid only if the signer is the holder. A holder whose account takes real code loses permit and keeps approve by a direct call; an EIP-7702 delegation keeps working. The supply is 5 MOL; the owner holds 4.

## Evidence

- [permit](https://etherscan.io/address/0x6942c0fd0d4655ba8ee1251e204103aadb6fee20#code) recovers the signer with ECDSA and reverts unless it equals the holder; the code has no ERC-1271 call.
- [approve](https://etherscan.io/address/0x6942c0fd0d4655ba8ee1251e204103aadb6fee20#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf, entry 0x035f) checks the deadline, increments nonces[owner], builds the EIP-712 digest over the Permit typehash and the domain separator, and recovers the signer through the ECDSA precompile with all remaining gas (staticcall at 0x1673, the only STATICCALL in the code). The recovered address is compared with the owner argument (0x045d-0x0473); on a match it jumps to the allowance setter at 0x1526, otherwise it reverts with ERC2612InvalidSigner (0x25c00723 shifted left by one, i.e. 0x4b800e46). approve (0x0c53) passes CALLER as owner to the same setter at 0x1526 with no signature. The layout matches OpenZeppelin 5 ERC20Permit with ECDSA.tryRecover. A permit signed by a test key for its own address is accepted at the block, and the same signature over another value reverts with ERC2612InvalidSigner, so the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b occurs in the code.
- Ruled out: a fixed gas amount: the precompile call passes GAS (all remaining gas), so nothing breaks under the change with nobody migrating.
- Ruled out: a second signed path: the code has one STATICCALL, used by permit's recovery, and no other recovery.
- Ruled out: a 2,300-gas exit: the token holds no ETH and its transfers move balances in storage, so no unfixed reason applies; the amended text's vouch covers a holder that sends or vouches for its own permit.
- Ruled out: the CCIP pool 0xee891113 that mints and burns this token has its own triage entry for its commit signers; that issue is separate from this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
