---
id: bchshifter-e0926b2f-rotate-signer-before-migrating
format: 2
title: zBCH minting stops if its mint authority moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the mint authority's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0926b2f1b37c2dae0c5682f5fd75adf83cfe771'
  name: BCHShifter
  code: verified
  code_url: https://etherscan.io/address/0xe0926b2f1b37c2dae0c5682f5fd75adf83cfe771#code
  copies: 3
  family: e1b4fa72f69a21da3d2fbd384382f3ad
  admin: '0xfe45ab17919759cfa2ce35215ead5ca4d1fc73c7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the mint authority with updateMintAuthority before that key's account moves to real code.
evidence_level: source
checks:
- id: shiftin
  source: '0xe0926b2f1b37c2dae0c5682f5fd75adf83cfe771'
  file: BCHShifter.sol
  line: 890
  has: function shiftIn(bytes32 _pHash, uint256 _amount, bytes32 _nHash, bytes memory _sig) public returns (uint256)
    {
  says: shiftIn takes a signature and mints on it
  for:
  - evidence-1
  - what
- id: verify
  source: '0xe0926b2f1b37c2dae0c5682f5fd75adf83cfe771'
  file: BCHShifter.sol
  line: 952
  has: return mintAuthority == ECDSA.recover(_signedMessageHash, _sig);
  says: the signature counts only if ECDSA recovers the stored mintAuthority
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xe0926b2f1b37c2dae0c5682f5fd75adf83cfe771'
  file: BCHShifter.sol
  line: 260
  has: return ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: mintcall
  source: '0xe0926b2f1b37c2dae0c5682f5fd75adf83cfe771'
  file: BCHShifter.sol
  line: 912
  has: token.mint(msg.sender, receivedAmount);
  says: a valid shiftIn mints the token to the caller
  for:
  - what
- id: rotate
  source: '0xe0926b2f1b37c2dae0c5682f5fd75adf83cfe771'
  file: BCHShifter.sol
  lines:
  - 853
  - 854
  has: mintAuthority = _nextMintAuthority;
  says: updateMintAuthority, owner only, replaces the mint authority
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe0926b2f1b37c2dae0c5682f5fd75adf83cfe771'
  fn: owner()(address)
  is: '0xfe45ab17919759cfa2ce35215ead5ca4d1fc73c7'
  says: the owner who can call updateMintAuthority
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xfe45ab17919759cfa2ce35215ead5ca4d1fc73c7'
  is: 633
  says: the owner is an account that has sent 633 transactions
  for:
  - justification
- id: authority
  call: '0xe0926b2f1b37c2dae0c5682f5fd75adf83cfe771'
  fn: mintAuthority()(address)
  is: '0x5d0b91e8a8037c3ebb55f52d76bfc64cabebcae1'
  says: the mint authority is set
  for:
  - what
- id: authcode
  code: '0x5d0b91e8a8037c3ebb55f52d76bfc64cabebcae1'
  is: empty
  says: the mint authority has no code at the block
  for:
  - what
- id: tokenowner
  call: '0x0e68ee104c768078cb3624396aaf9285c58f1a73'
  fn: owner()(address)
  is: '0xe0926b2f1b37c2dae0c5682f5fd75adf83cfe771'
  says: this contract owns the zBCH token, so it can mint
  for:
  - what
- id: tokname
  call: '0x0e68ee104c768078cb3624396aaf9285c58f1a73'
  fn: symbol()(string)
  is: zBCH
  says: the token this contract mints is zBCH
  for:
  - what
- id: token
  call: '0xe0926b2f1b37c2dae0c5682f5fd75adf83cfe771'
  fn: token()(address)
  is: '0x0e68ee104c768078cb3624396aaf9285c58f1a73'
  says: the token this contract mints
  for:
  - what
- id: supply
  call: '0x0e68ee104c768078cb3624396aaf9285c58f1a73'
  fn: totalSupply()(uint256)
  is: 0
  says: no zBCH exists
  for:
  - what
- id: shiftid
  call: '0xe0926b2f1b37c2dae0c5682f5fd75adf83cfe771'
  fn: nextShiftID()(uint256)
  is: 0
  says: no shiftIn or shiftOut has succeeded here
  for:
  - what
- id: tokfull
  call: '0x0e68ee104c768078cb3624396aaf9285c58f1a73'
  fn: name()(string)
  is: Shifted BCH
  says: the token's name is Shifted BCH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e0926b2f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: BCHShifter mints zBCH on the stored mintAuthority''s ECDSA signature; the live
    owner can updateMintAuthority; never used. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "93d031fd279754b29219b3c7fee8cf35978cbbc6f1fac63e24bd2e7c76ba95c4"
related: []
---

## What happens

This contract mints Shifted BCH (zBCH) to a caller only when its stored mint authority signs the request with ECDSA. If that key's account takes real code, minting stops until the owner replaces it; an EIP-7702 delegation keeps working. It has never minted: zBCH supply is 0.

## Evidence

- [verifySignature](https://etherscan.io/address/0xe0926b2f1b37c2dae0c5682f5fd75adf83cfe771#code) accepts a mint only if ECDSA recovers the stored mintAuthority.
- [updateMintAuthority](https://etherscan.io/address/0xe0926b2f1b37c2dae0c5682f5fd75adf83cfe771#code) lets the owner set a new mint authority.

## Reviewer notes

### Mechanism

shiftIn (line 890) hashes (pHash, amount, token, msg.sender, nHash), requires the hash unspent (line 893), and calls verifySignature, which compares the stored mintAuthority with ECDSA.recover (line 952; ecrecover at line 260). On a match it mints zBCH through token.mint (line 912), which the token allows only to its owner (line 758); the token's owner at the block is this contract. updateMintAuthority (line 853) is onlyOwner and writes mintAuthority with no other condition. Guards on the signed path at the block: no pause flag exists; the nonce-hash check holds per message; feeRecipient is set (nonzero), so the fee mint does not fail. The owner is an account with no code and nonce 633; the mint authority 0x5d0b91e8a8037c3ebb55f52d76bfc64cabebcae1 has no code and nonce 0, so it is presumed live. nextShiftID is 0 and zBCH totalSupply is 0: no shiftIn or shiftOut has ever succeeded here.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a mint authority with code: verifySignature has none (line 952).
- Ruled out: a mint path without the signature: token.mint is owner-only (line 758) and this contract calls it only from shiftIn and shiftOut; shiftOut burns the caller's zBCH first, and supply is 0.
- Ruled out: a closed path: the mint authority is set (nonzero, no code) and nothing pauses shiftIn, so a valid signature would mint today.
- Ruled out: breaks-by-itself: the recovery goes through the Solidity ecrecover call with all gas forwarded; no fixed gas amount, and no replay exists (never used).
- Ruled out: the owner can also move token ownership to another Shifter with transferTokenOwnership (line 845); that too is an owner action, not an alternative for the key holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
