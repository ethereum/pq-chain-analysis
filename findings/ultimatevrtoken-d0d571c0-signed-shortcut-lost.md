---
id: ultimatevrtoken-d0d571c0-signed-shortcut-lost
format: 2
title: UVRT permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0d571c08445e761fb64ca1eb0be252b8023705c'
  name: UltimateVRToken
  code: verified
  code_url: https://etherscan.io/address/0xd0d571c08445e761fb64ca1eb0be252b8023705c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6a2d47bbf745d51cf5a5d1a18541535a63f3feb8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xd0d571c08445e761fb64ca1eb0be252b8023705c'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xd0d571c08445e761fb64ca1eb0be252b8023705c'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 66
  has: _approve(owner, spender, value);
  says: a valid permit sets the allowance on the signing holder's own tokens
  for:
  - evidence-1
  - what
  - whose
- id: zero-revert
  source: '0xd0d571c08445e761fb64ca1eb0be252b8023705c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero ecrecover result becomes an InvalidSignature error
  for:
  - what
- id: zero-error
  source: '0xd0d571c08445e761fb64ca1eb0be252b8023705c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on that error
  for:
  - what
- id: approve
  source: '0xd0d571c08445e761fb64ca1eb0be252b8023705c'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 126
  - 130
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xd0d571c08445e761fb64ca1eb0be252b8023705c'
  file: src/UltimateVRToken.sol
  lines:
  - 27
  - 29
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: the owner mints tokens to any address
  for:
  - what
  - whose
- id: pause-scope
  source: '0xd0d571c08445e761fb64ca1eb0be252b8023705c'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Pausable.sol
  line: 30
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: pause gates balance updates, not approvals
  for:
  - notes
- id: domain-name
  source: '0xd0d571c08445e761fb64ca1eb0be252b8023705c'
  file: src/UltimateVRToken.sol
  line: 16
  has: ERC20Permit("MyToken")
  says: the permit domain is named MyToken
  for:
  - notes
- id: paused
  call: '0xd0d571c08445e761fb64ca1eb0be252b8023705c'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: name
  call: '0xd0d571c08445e761fb64ca1eb0be252b8023705c'
  fn: name()(string)
  is: Ultimate VR Token
  says: the token's name is Ultimate VR Token
  for:
  - what
- id: symbol
  call: '0xd0d571c08445e761fb64ca1eb0be252b8023705c'
  fn: symbol()(string)
  is: UVRT
  says: its symbol is UVRT
  for:
  - what
- id: supply
  call: '0xd0d571c08445e761fb64ca1eb0be252b8023705c'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist
  for:
  - what
- id: cap
  call: '0xd0d571c08445e761fb64ca1eb0be252b8023705c'
  fn: cap()(uint256)
  is: '21000000000000000000000000'
  says: the cap is 21,000,000 tokens of 18 decimals
  for:
  - what
- id: decimals
  call: '0xd0d571c08445e761fb64ca1eb0be252b8023705c'
  fn: decimals()(uint8)
  is: '18'
  says: the token has 18 decimals
  for:
  - what
- id: owner
  call: '0xd0d571c08445e761fb64ca1eb0be252b8023705c'
  fn: owner()(address)
  is: '0x6A2d47bBf745d51CF5A5D1a18541535A63f3fEB8'
  says: the owner is 0x6a2d...feb8
  for:
  - what
- id: owner-code
  code: '0x6a2d47bbf745d51cf5a5d1a18541535a63f3feb8'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: owner-nonce
  nonce: '0x6a2d47bbf745d51cf5a5d1a18541535a63f3feb8'
  is: 5
  says: the owner has sent 5 transactions, so its key is live
  for:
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
- who: r-d0d571c0, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ultimate VR Token (UVRT): permit recovers only the named owner with ECDSA (OpenZeppelin 5; a
    zero recovery reverts ECDSAInvalidSignature); approve stays open, and pause does not block approvals. The signed
    path is live, but the token is dormant: supply 0 against a 21M cap; the owner (no code, nonce 5) can mint. LOW
    -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and direct approve establish PQ-19; pinned checks confirm zero supply, live mint authority and an open permit path; no duplicate is listed."
  claims: "0ce508b8ffcf369a0fb2f29dc897b0b7244739321e8f0e1031ba6b69c0339bdd"
related: []
---

## What happens

Ultimate VR Token (UVRT) lets holders approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No tokens exist yet; the owner can mint up to 21 million.

## Evidence

- [permit](https://etherscan.io/address/0xd0d571c08445e761fb64ca1eb0be252b8023705c#code) accepts a signature only when ECDSA recovery returns the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 44-67) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover and reverts with ERC2612InvalidSigner unless it equals owner, then sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover (ECDSA, lines 148-150) turns a zero result into InvalidSignature and recover reverts with ECDSAInvalidSignature() (line 173) before the owner comparison. There is no ERC-1271 branch. approve (ERC20, lines 126-130) sets the caller's own allowance with no signature, so the act stays open by a direct call. Guards at the block: permit checks only the deadline and the nonce; pause gates _update (ERC20Pausable, line 30), not approvals, and paused() is false. totalSupply is 0 against a cap of 21,000,000 tokens (18 decimals); mint (lines 27-29) is owner-only, and the owner is an account with no code and nonce 5, so it can mint. The signed path is live, but the token is dormant: no holder has a balance to approve. The permit domain uses the name MyToken (line 16), not the token's name.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit lines 44-67).
- Ruled out: a rated issue: ECDSA.recover calls ecrecover with all gas (ECDSA line 148), and the permit signature is checked in the same call that uses it; nothing breaks with nobody migrating.
- Ruled out: a closed path: pause does not gate permit and is off at the block, and the live owner can mint, so holders can appear.
- Ruled out: an unused implementation: the address is not a proxy and its constructor sets name, cap and owner; no copies or proxies are listed in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
