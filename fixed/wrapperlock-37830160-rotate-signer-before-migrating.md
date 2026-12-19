---
id: wrapperlock-37830160-rotate-signer-before-migrating
format: 2
title: BAT wrapper signers must add a new key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer moves to real code; that signer can add a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37830160c2d98b3aea292aa6dc984f1a6d90946c'
  name: WrapperLock
  project: ethfinex
  code: verified
  code_url: https://etherscan.io/address/0x37830160c2d98b3aea292aa6dc984f1a6d90946c#code
  copies: 10
  family: 7f6005ae90c1f82c4afbf0d475cf4dba
  upgradeable: 'no'
  admin: '0xe1f3c653248de6894d683cb2f10de7ca2253046f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer key with addSigner before moving a signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x37830160c2d98b3aea292aa6dc984f1a6d90946c'
  file: WrapperLock.sol
  lines:
  - 308
  - 313
  has: return isSigner[ecrecover(
  says: isValidSignature accepts a signature only when the ECDSA-recovered address is marked as a signer
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x37830160c2d98b3aea292aa6dc984f1a6d90946c'
  file: WrapperLock.sol
  lines:
  - 239
  - 242
  has: if (now <= depositLock[msg.sender]) {
  says: withdraw asks for a signer's signature only while the caller's deposit is locked
  for:
  - evidence-1
  - what
- id: addsigner
  source: '0x37830160c2d98b3aea292aa6dc984f1a6d90946c'
  file: WrapperLock.sol
  lines:
  - 316
  - 319
  has: require(isSigner[msg.sender]);
  says: addSigner lets any current signer, as the caller, mark a new signer
  for:
  - action
  - evidence-2
  - justification
- id: team
  source: '0x37830160c2d98b3aea292aa6dc984f1a6d90946c'
  file: WrapperLock.sol
  line: 180
  has: Copyright Ethfinex Inc 2018
  says: the verified source names Ethfinex as its author
  for:
  - project
- id: owner
  call: '0x37830160c2d98b3aea292aa6dc984f1a6d90946c'
  fn: owner()(address)
  is: '0xe1f3c653248de6894d683cb2f10de7ca2253046f'
  says: the owner at the block
  for:
  - evidence-2
- id: ownersigner
  call: '0x37830160c2d98b3aea292aa6dc984f1a6d90946c'
  fn: isSigner(address)(bool)
  args:
  - '0xe1f3c653248de6894d683cb2f10de7ca2253046f'
  is: true
  says: the owner is marked as a signer at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xe1f3c653248de6894d683cb2f10de7ca2253046f'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
- id: token
  call: '0x37830160c2d98b3aea292aa6dc984f1a6d90946c'
  fn: originalToken()(address)
  is: '0x0d8775f648430679a709e98d2b0cb6250d2887ef'
  says: the token this wrapper holds deposits of
  for:
  - what
- id: symbol
  call: '0x0d8775f648430679a709e98d2b0cb6250d2887ef'
  fn: symbol()(string)
  is: BAT
  says: the wrapped token's symbol is BAT
  for:
  - what
- id: supply
  call: '0x37830160c2d98b3aea292aa6dc984f1a6d90946c'
  fn: totalSupply()(uint256)
  is: 0
  says: no wrapped balance is outstanding at the block
  for:
  - what
- id: held
  call: '0x0d8775f648430679a709e98d2b0cb6250d2887ef'
  fn: balanceOf(address)(uint256)
  args:
  - '0x37830160c2d98b3aea292aa6dc984f1a6d90946c'
  is: 0
  says: the wrapper holds no BAT at the block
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
- who: r-37830160, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: Ethfinex BAT WrapperLock early withdrawal needs a stored signer; signers can addSigner;
    deposits unlock without a signature. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "5375a498660c85a8806561494e7dfa004e1e5bb859c12cd8edf2f46e399bc6fd"
related: []
---

## What happens

This BAT wrapper lets a depositor exit before its lock ends only with a signature from a stored signer, recovered with ECDSA. After the lock no signature is needed. A signer whose account takes real code stops counting; an EIP-7702 delegation still works. It has no deposits.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x37830160c2d98b3aea292aa6dc984f1a6d90946c#code) accepts a signature only if ECDSA recovers a stored signer; withdraw asks for it while the deposit is locked.
- [addSigner](https://etherscan.io/address/0x37830160c2d98b3aea292aa6dc984f1a6d90946c#code) lets any current signer add another; the owner is a signer and has no real code.

## Reviewer notes

### Mechanism

withdraw (lines 227-252) pays out the caller's balance in the wrapped token. While now <= depositLock[msg.sender] (line 239) it requires block.number < signatureValidUntilBlock and isValidSignature over keccak256(sender, wrapper, validUntil) (lines 240-241); after the lock no signature is asked. isValidSignature (lines 298-314) returns isSigner[ecrecover(prefixed hash, v, r, s)], with no ERC-1271 branch. The lock is set by the depositor's own _forTime in deposit (lines 213-225), and by transferFrom from the transfer proxy (at least one hour, line 283). Signers are a mapping: the constructor marks the deployer (line 209) and addSigner (lines 316-319) lets any address already marked add another; it checks msg.sender, not a signature. At the block the owner is marked a signer and its address has no code; totalSupply is 0 and the wrapper holds 0 of the wrapped token.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: a signature another party relies on and acts on irreversibly: the early-exit signature is checked in the same withdraw call that uses it, and the depositor can always wait for its lock to end (line 239), so this is a notice, not a rated finding.
- Ruled out: an ERC-1271 path for signers with real code: isValidSignature has none (lines 298-314).
- Ruled out: a failure with nobody migrating: the recovery is a plain ecrecover in Solidity 0.4.24 that forwards the gas it needs; no fixed gas amount is in the source.
- Ruled out: transferFrom (lines 279-286) also reads isSigner but recovers no signature; it depends on the caller being the transfer proxy, not on ECDSA.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
