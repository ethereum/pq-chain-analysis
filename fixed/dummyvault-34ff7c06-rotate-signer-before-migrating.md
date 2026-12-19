---
id: dummyvault-34ff7c06-rotate-signer-before-migrating
format: 2
title: Test vault owner must hand over ownership before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Order signing stops only if the owner's account moves to real code; the owner can hand over ownership
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34ff7c06a9a946f98c285c2cf5730c7afe4496ef'
  name: DummyVault
  code: verified
  code_url: https://etherscan.io/address/0x34ff7c06a9a946f98c285c2cf5730c7afe4496ef#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfc8702dd0d6d72070946adac005520169788c6e3'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: mock
  source: '0x34ff7c06a9a946f98c285c2cf5730c7afe4496ef'
  file: DummyVault.sol
  lines:
  - 17
  - 18
  has: Minimal angstrom-vault stand-in for end-to-end testing
  says: the source describes the contract as a test stand-in for the CoW Swap ERC-1271 flow
  for:
  - what
- id: recover
  source: '0x34ff7c06a9a946f98c285c2cf5730c7afe4496ef'
  file: DummyVault.sol
  line: 145
  has: address signer = _recover(compounded, ecdsaSig);
  says: isValidSignature recovers the signer of the order digest
  for:
  - evidence-1
  - what
- id: compare
  source: '0x34ff7c06a9a946f98c285c2cf5730c7afe4496ef'
  file: DummyVault.sol
  line: 146
  has: 'return signer == owner ? MAGIC_VALUE_ERC1271 : INVALID_SIGNATURE_ERC1271;'
  says: the signature counts only if the recovered address is the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x34ff7c06a9a946f98c285c2cf5730c7afe4496ef'
  file: DummyVault.sol
  line: 190
  has: return ecrecover(hash, v, r, s);
  says: _recover uses the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x34ff7c06a9a946f98c285c2cf5730c7afe4496ef'
  file: DummyVault.sol
  lines:
  - 80
  - 83
  has: owner = newOwner;
  says: transferOwnership replaces the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x34ff7c06a9a946f98c285c2cf5730c7afe4496ef'
  file: DummyVault.sol
  line: 49
  has: if (msg.sender != owner) revert NotOwner();
  says: owner-only functions are checked against the caller, not a signature
  for:
  - action
  - evidence-2
  - what
  - whose
- id: withdraw
  source: '0x34ff7c06a9a946f98c285c2cf5730c7afe4496ef'
  file: DummyVault.sol
  line: 160
  has: function withdraw(IERC20 token, uint256 amount, address to) external onlyOwner nonReentrant {
  says: only the owner withdraws tokens, by direct call
  for:
  - what
  - whose
- id: ownercall
  call: '0x34ff7c06a9a946f98c285c2cf5730c7afe4496ef'
  fn: owner()(address)
  args: []
  is: '0xfc8702dd0d6d72070946adac005520169788c6e3'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0xfc8702dd0d6d72070946adac005520169788c6e3'
  is: empty
  says: the owner is a plain account with no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xfc8702dd0d6d72070946adac005520169788c6e3'
  is: 42
  says: the owner key has sent transactions and is live
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-34ff7c06, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL (migration notice): DummyVault''s ERC-1271 isValidSignature accepts only
    an ECDSA signature from the stored owner, who can transferOwnership first. Refuter agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: isValidSignature returns magic only if ecrecover result == stored owner (DummyVault.sol:145-146); transferOwnership (80-83) rotates it; owner() has no code, nonce 42; no pause, no 1271 path."
  claims: "ce3238ff350245df0c81fbfa198c6f1258bc6b4a5eb282cb2641fc0196fed2cf"
related: []
---

## What happens

This test vault approves CoW Swap orders through ERC-1271 when the ECDSA signature recovers to its stored owner. If the owner's account takes real code, its orders stop validating; an EIP-7702 delegation keeps working. The owner can still withdraw and hand over ownership by direct call.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x34ff7c06a9a946f98c285c2cf5730c7afe4496ef#code) recovers the signature with ecrecover and accepts it only if it is the stored owner.
- [transferOwnership](https://etherscan.io/address/0x34ff7c06a9a946f98c285c2cf5730c7afe4496ef#code) lets the owner, a plain account, name a new owner.

## Reviewer notes

### Mechanism

GPv2Settlement calls isValidSignature (DummyVault.sol, lines 128-147) for an order whose owner is the vault. It decodes the order fields and a 65-byte ECDSA signature, hashes the compounded digest, recovers it with _recover (lines 171-191, plain ecrecover with high-s and v checks) and returns the ERC-1271 magic value only when the recovered address equals the stored owner (line 146). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so every order fails validation. owner is set in the constructor and replaced by transferOwnership (lines 80-83, onlyOwner, non-zero). The owner at the block is an account with no code and nonce 42. withdraw (lines 160-163) and cancelIntentsOrder are owner-only direct calls and need no signature. The source says it is a test stand-in for an angstrom vault (lines 16-27).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: isValidSignature compares only the ecrecover result with owner (line 146).
- Ruled out: a direct path to place orders: the vault has no function that calls GPv2Settlement.setPreSignature, so orders rest on the owner's signature; withdraw and transferOwnership are direct calls.
- Ruled out: a gas limit on the recovery: ecrecover is called with all gas (line 190), no fixed amount.
- Ruled out: an owner that already has code: owner() is an account with empty code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
