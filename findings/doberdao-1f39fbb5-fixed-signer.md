---
id: doberdao-1f39fbb5-fixed-signer
format: 2
title: DoberDAO claims stop if its fixed claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; no function replaces it and claimers cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa'
  name: DoberDAO
  code: verified
  code_url: https://etherscan.io/address/0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
evidence_level: source
checks:
- id: ecdsa
  source: '0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa'
  file: DoberDAO.sol
  line: 850
  has: 'require(ECDSA.recover(digest, signature) == cSigner, "DoberDAO: Invalid signature");'
  says: claim accepts a signature only if ECDSA recovers it to cSigner
  for:
  - evidence-1
  - justification
  - what
- id: mintto
  source: '0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa'
  file: DoberDAO.sol
  line: 855
  has: _mint(msg.sender, amount);
  says: a passing claim mints the amount to the caller
  for:
  - evidence-1
  - what
- id: immutable
  source: '0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa'
  file: DoberDAO.sol
  line: 799
  has: address public immutable cSigner;
  says: the claim signer is an immutable
  for:
  - evidence-1
  - justification
  - what
- id: setsig
  source: '0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa'
  file: DoberDAO.sol
  line: 832
  has: cSigner = _signer;
  says: the constructor sets the claim signer
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa'
  fn: cSigner()(address)
  is: '0x7303e2e61fae13d3b84156dda04fdf35eb8b9edf'
  says: the claim signer at the block
  for:
  - evidence-2
- id: signercode
  code: '0x7303e2e61fae13d3b84156dda04fdf35eb8b9edf'
  is: empty
  says: the claim signer has no code
  for:
  - evidence-2
- id: signernonce
  nonce: '0x7303e2e61fae13d3b84156dda04fdf35eb8b9edf'
  is: 0
  says: the claim signer has sent no transaction
  for:
  - evidence-2
- id: supply
  call: '0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa'
  fn: totalSupply()(uint256)
  is: '700128571300000000000000000'
  says: 700,128,571.3 DOBER exist
  for:
  - what
- id: cap
  call: '0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa'
  fn: MAX_SUPPLY()(uint256)
  is: '1000000000000000000000000000'
  says: the supply cap is 1 billion DOBER
  for:
  - what
- id: capcheck
  source: '0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa'
  file: DoberDAO.sol
  line: 838
  has: 'require(total <= MAX_SUPPLY, "DoberDAO: Exceed max supply");'
  says: a claim may mint up to the supply cap
  for:
  - what
- id: nextmint
  call: '0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa'
  fn: nextMintAfter()(uint256)
  is: '1674900113'
  says: nextMintAfter still holds its constructor value, 2023-01-28
  for:
  - notes
- id: mintmoves
  source: '0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa'
  file: DoberDAO.sol
  lines:
  - 865
  - 867
  has: nextMintAfter = block.timestamp + minimumTimeBetweenMints;
  says: mint() needs the time past nextMintAfter and moves it 365 days ahead
  for:
  - notes
- id: minter
  call: '0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa'
  fn: minter()(address)
  is: '0x8dfb35ea8e3875498638efbc26ff253fda98cc8e'
  says: the minter at the block
  for:
  - notes
- id: mintergate
  source: '0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa'
  file: DoberDAO.sol
  line: 864
  has: 'require(msg.sender == minter, "DoberDAO: Only minter can mint");'
  says: only the minter may call mint()
  for:
  - notes
- id: no1271
  selector: '0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - notes
- id: zerorevert
  source: '0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa'
  file: DoberDAO.sol
  lines:
  - 329
  - 331
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery of the zero address is an error, and recover reverts on it
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1f39fbb5, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-190, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DoberDAO: claim mints only when the signature recovers to the immutable cSigner (no code, nonce 0);
    nothing replaces it, no ERC-1271. If that key takes real code, claims stop and claimers cannot make it vouch
    (unfixed: third-party). About 299.9 million DOBER remain claimable under the cap. PQ-17, INFORMATIONAL, liveness.
    Refuter agreed; no corrections.'
- who: "reader-190"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cSigner is immutable (DoberDAO.sol:799, 832); claim binds msg.sender (844), so claimers send and cannot make it vouch; supply 700.13M is under the 1B cap, so claims are live"
  claims: "93d6e4b29becc26a2ac80c9b2f5423e91b09182f4d7579971f691423d38d326e"
related: []
---

## What happens

DoberDAO mints DOBER to a caller who presents a claim signed with ECDSA by one signer set at deployment. No function replaces that signer and claimers cannot make it vouch, so claims stop if its account takes real code; an EIP-7702 delegation keeps working. 299.9 million DOBER remain claimable.

## Evidence

- [claim](https://etherscan.io/address/0x1f39fbb51dd1c9d8259f2c8e0cdf25715e1b8baa#code) mints to the caller only if the signature recovers to cSigner, an immutable set in the constructor.
- The [claim signer](https://etherscan.io/address/0x7303e2e61fae13d3b84156dda04fdf35eb8b9edf) has no code and has sent no transaction.

## Reviewer notes

### Mechanism

claim(amount, signature) checks that the total supply plus amount stays within MAX_SUPPLY (1 billion DOBER), builds an EIP-712 digest of the caller, the amount and the caller's nonce, and requires ECDSA.recover of it to equal cSigner. It then raises the caller's nonce and mints the amount to the caller. cSigner is immutable and is written only in the constructor; the contract is not a proxy. Under EIP-8151 a signer account with real code recovers nothing, ECDSA.recover reverts on the zero address, and every claim reverts. At the block the signer 0x7303...9edf has no code and nonce 0 (it signs off chain). Total supply is 700,128,571.3 DOBER: the constructor minted 700 million, and mint() has never run, because nextMintAfter still holds 1,674,900,113 (2023-01-28) while every mint moves it forward to a later time, so the 128,571.3 above came from claims. The minter can mint at most 2% of supply once per 365 days to any address; that is the team's path, not a way for a claimer to redeem a signed claim.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no isValidSignature selector and claim compares only the recovered address.
- Ruled out: anyone passing once the signer has code: ECDSA.recover reverts when the recovery returns the zero address.
- Ruled out: a signature others relied on before (PQ-15): nothing in the code or on chain shows claimers gave anything for a claim; claim checks the signature in the same call that mints.
- Ruled out: a fixed gas amount: claim calls the library recover, which forwards all gas to the precompile.
- Ruled out: a mint path for claimers: mint() is limited to the minter (a contract, 0x8dfb...cc8e), at most 2% of supply once per 365 days.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
