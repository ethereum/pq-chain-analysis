---
id: tremor-79109d86-signed-shortcut-lost
format: 2
title: TREM holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79109d865cd8c2b19a842689f146e9b04b15ca34'
  name: Tremor
  code: verified
  code_url: https://etherscan.io/address/0x79109d865cd8c2b19a842689f146e9b04b15ca34#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  keep working.
evidence_level: source
checks:
- id: permit-body
  source: '0x79109d865cd8c2b19a842689f146e9b04b15ca34'
  file: Tremor.sol
  line: 411
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x79109d865cd8c2b19a842689f146e9b04b15ca34'
  file: Tremor.sol
  line: 423
  has: address signer = _recover(_typed(message), v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x79109d865cd8c2b19a842689f146e9b04b15ca34'
  file: Tremor.sol
  line: 424
  has: if (signer == address(0) || signer != owner) revert malformed();
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x79109d865cd8c2b19a842689f146e9b04b15ca34'
  file: Tremor.sol
  lines:
  - 172
  - 174
  has: return ecrecover(digest, v, r, s);
  says: the recovery is the ecrecover precompile with all the gas, after low-s and v checks
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x79109d865cd8c2b19a842689f146e9b04b15ca34'
  file: Tremor.sol
  lines:
  - 302
  - 305
  has: _consent(msg.sender, spender, value, true);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-body
  source: '0x79109d865cd8c2b19a842689f146e9b04b15ca34'
  file: Tremor.sol
  line: 483
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0x79109d865cd8c2b19a842689f146e9b04b15ca34'
  file: Tremor.sol
  line: 493
  has: address signer = _recover(_typed(message), v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x79109d865cd8c2b19a842689f146e9b04b15ca34'
  file: Tremor.sol
  lines:
  - 494
  - 495
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0x79109d865cd8c2b19a842689f146e9b04b15ca34'
  file: Tremor.sol
  lines:
  - 479
  - 481
  has: _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: symbol
  source: '0x79109d865cd8c2b19a842689f146e9b04b15ca34'
  file: Tremor.sol
  lines:
  - 618
  - 624
  has: return "TREM";
  says: the token is named Tremor with symbol TREM
  for:
  - what
- id: no-1271
  bytecode: '0x79109d865cd8c2b19a842689f146e9b04b15ca34'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x79109d865cd8c2b19a842689f146e9b04b15ca34'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x79109d865cd8c2b19a842689f146e9b04b15ca34'
  fn: totalSupply()(uint256)
  is: 4059000000000000000000000
  says: the token has a supply at this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-79109d86, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tremor (TREM): permit and delegateBySig recover with ECDSA only, beside approve and delegate
    for the caller; the token has a supply, and its transfer screening lets accounts with code through. Re-rated
    from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed after two reads of the
    screening contract; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA only, no ERC-1271 (recover, match, bysig-recover, no-1271); approve and delegate act for the caller (approve-body, delegate-body)"
  claims: "5ded5e19484fd45626427c10abd6aed8fb17d6ba42b044413a86082aa9492c4f"
related: []
---

## What happens

The Tremor token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit or delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x79109d865cd8c2b19a842689f146e9b04b15ca34#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x79109d865cd8c2b19a842689f146e9b04b15ca34#code) recovers the signer with ECDSA and delegates that signer's votes.
- [approve and delegate](https://etherscan.io/address/0x79109d865cd8c2b19a842689f146e9b04b15ca34#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (line 411) checks the deadline, builds the EIP-712 digest with the holder's nonce, and recovers the signer through _recover (line 423), which calls signaturework.recover: low-s and v checks, then the ecrecover precompile with all the gas (line 174); a zero result reverts. Line 424 requires the signer to equal the holder before the nonce moves and _consent sets the allowance. delegateBySig (line 483) checks the expiry, recovers the signer the same way (line 493), consumes the signer's nonce and delegates the signer's votes (lines 494-495). approve (lines 302-305) and delegate (lines 479-481) do the same for msg.sender with no signature. Under EIP-8151 the recovery returns no address for an account with real code, so _recover reverts and the signed path is refused; a delegated account still recovers. Neither path reads any stored flag, pause or role: the only stateful guard is the per-holder nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit and delegateBySig (lines 411-427, 483-496) have no such branch.
- Ruled out: a fixed gas amount for the recovery: line 174 uses Solidity's ecrecover, which forwards all the gas.
- Ruled out: the address-screening contract as a guard on the signed path: it is asked only in _shift (lines 627-628), on transfers, burns and mints; _consent and _delegate never call it, so it guards neither permit nor delegateBySig nor their direct counterparts.
- Ruled out: a pause, owner or role that could switch the signed path off or on: the source has none; the supply is minted once in the constructor (line 615).
- Ruled out: another signed function: only permit and delegateBySig recover a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
