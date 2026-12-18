---
id: skydoge-3c00f3e5-rotate-signer-before-migrating
format: 2
title: Token claims stop if the owner key that signs them takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop if the owner account takes real code; the owner can first hand the role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c00f3e5a1cb06cca9ec0fb8b36af2daaf54fbbb'
  name: SkyDoge
  code: verified
  code_url: https://etherscan.io/address/0x3c00f3e5a1cb06cca9ec0fb8b36af2daaf54fbbb#code
  copies: 2
  family: 0e5b38531c2a44611a08489f0d6f13d0
  upgradeable: 'no'
  admin: '0xbdcecc30cfec2ca04803b29c91c092047c459bc0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a new key with transferOwnership before the owner's account takes real code.
evidence_level: source
checks:
- id: cmp
  source: '0x3c00f3e5a1cb06cca9ec0fb8b36af2daaf54fbbb'
  file: SkyDoge.sol
  line: 2485
  has: return signedHash.recover(signature) == owner();
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: req
  source: '0x3c00f3e5a1cb06cca9ec0fb8b36af2daaf54fbbb'
  file: SkyDoge.sol
  line: 2472
  has: require(isValidSignature(msgHash, signature), "Invalid Signature");
  says: claim requires the owner's signature before minting
  for:
  - evidence-1
  - what
- id: ecr
  source: '0x3c00f3e5a1cb06cca9ec0fb8b36af2daaf54fbbb'
  file: SkyDoge.sol
  line: 2324
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - what
- id: mint
  source: '0x3c00f3e5a1cb06cca9ec0fb8b36af2daaf54fbbb'
  file: SkyDoge.sol
  line: 2439
  has: function mint(address account, uint amount) external onlyOwner {
  says: the owner mints by a direct call
  for:
  - notes
- id: xfer
  source: '0x3c00f3e5a1cb06cca9ec0fb8b36af2daaf54fbbb'
  file: SkyDoge.sol
  line: 1738
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to a new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x3c00f3e5a1cb06cca9ec0fb8b36af2daaf54fbbb'
  fn: owner()(address)
  is: '0xBdcecC30cfEC2CA04803B29c91c092047C459bc0'
  says: the owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0xbdcecc30cfec2ca04803b29c91c092047c459bc0'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: ownernonce
  nonce: '0xbdcecc30cfec2ca04803b29c91c092047c459bc0'
  min: 9
  says: the owner account has sent transactions
  for:
  - notes
- id: supply
  call: '0x3c00f3e5a1cb06cca9ec0fb8b36af2daaf54fbbb'
  fn: totalSupply()(uint256)
  is: '11000000000000000000000'
  says: tokens have been minted
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3c00f3e5-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SkyDoge: claim mints only when the signature recovers to owner(), through plain ecrecover with
    no ERC-1271 path; the owner has no code and transferOwnership can hand the key on. A migration notice: LOW re-rated
    INFORMATIONAL. First settled as moved to PQ-19; the card check rejected that (the owner''s direct mint is not
    the claimers'' act), so the row was reopened and redrafted as PQ-17. The card check accepted it, and a fresh
    refuter agreed with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: claim (SkyDoge.sol:2462-2476) mints only if recovered signer == owner() (2485, ecrecover 2324), no ERC-1271 or pause; owner has no code; transferOwnership (1738) rotates; mint is owner-only."
  claims: "7ced463ea54895d74a3f78243fc43530b237bbfbf9c1ce4724694c142b9479a9"
related: []
---

## What happens

claim mints new tokens to an account when the recovered signer equals the owner, an account without code. If the owner moves to real code, claims stop; an EIP-7702 delegation keeps working. The owner can hand the role to a new key first.

## Evidence

- [claim](https://etherscan.io/address/0x3c00f3e5a1cb06cca9ec0fb8b36af2daaf54fbbb#code) accepts a signature only if the recovered signer equals the owner.
- [transferOwnership](https://etherscan.io/address/0x3c00f3e5a1cb06cca9ec0fb8b36af2daaf54fbbb#code) lets the owner hand the role to a new key.

## Reviewer notes

### Mechanism

claim (lines 2462-2476) hashes account, amount and deadline and requires isValidSignature, which (lines 2478-2486) recovers the eth_sign hash with OpenZeppelin ECDSA (ecrecover, line 2324) and compares it with owner(). On success _claim mints to the account, subject to a five-minute time lock and the deadline. mint (line 2439) is onlyOwner and mints by a direct call. transferOwnership (line 1738) lets the owner hand the role to a new key. At the block the owner is an account without code that has sent transactions, and supply is nonzero.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature compares the recovered address only (lines 2478-2486).
- Ruled out: a closed path: claim has no pause and no supply cap check; the owner key is set and has no code at the block.
- Ruled out: a rated finding: the voucher is checked in the same call that uses it, so nobody acted on it beforehand; no fixed gas amount (OpenZeppelin ECDSA calls ecrecover with all gas).
- Ruled out: a direct-call alternative for claimers: mint (line 2439) is onlyOwner, so an account that claims cannot mint itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
