---
id: metamorphicgg-19b7937e-rotate-signer-before-migrating
format: 2
title: Album claims stop if the backend signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the backend signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19b7937edb65f90bfb6cd132bc9792e1db7cc521'
  name: MetamorphicGG
  code: verified
  code_url: https://etherscan.io/address/0x19b7937edb65f90bfb6cd132bc9792e1db7cc521#code
  copies: 2
  family: 6c9883616f1baca330a713302bd6ba58
  upgradeable: 'no'
  admin: '0x73a6715ebe475f7e4e0ef108d4470ab0e3e81a68'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the backend signer with setBackendSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x19b7937edb65f90bfb6cd132bc9792e1db7cc521'
  file: contracts/MetamorphicGG.sol
  lines:
  - 255
  - 259
  has: .recover(_signature) == backendSigner,
  says: claimAlbum recovers the signature with ECDSA and requires it to equal the stored backendSigner
  for:
  - evidence-1
  - justification
  - what
- id: cap
  source: '0x19b7937edb65f90bfb6cd132bc9792e1db7cc521'
  file: contracts/MetamorphicGG.sol
  line: 51
  has: uint256 public constant MAX_SUPPLY = 10;
  says: at most 10 albums exist
  for:
  - what
- id: setter
  source: '0x19b7937edb65f90bfb6cd132bc9792e1db7cc521'
  file: contracts/MetamorphicGG.sol
  lines:
  - 365
  - 367
  has: backendSigner = newAddress;
  says: setBackendSigner, owner only, replaces the backend signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x19b7937edb65f90bfb6cd132bc9792e1db7cc521'
  fn: backendSigner()(address)
  is: '0xABCD747b0E10950506e18c4B898F5F2c658C5583'
  says: the backend signer key at the block
  for:
  - evidence-1
  - what
- id: owner
  call: '0x19b7937edb65f90bfb6cd132bc9792e1db7cc521'
  fn: owner()(address)
  is: '0x73a6715ebe475f7e4e0ef108d4470ab0e3e81a68'
  says: the owner that can replace the backend signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  nonce: '0x73a6715ebe475f7e4e0ef108d4470ab0e3e81a68'
  is: 50
  says: the owner is an account that has sent 50 transactions
  for:
  - evidence-2
  - justification
- id: supply
  call: '0x19b7937edb65f90bfb6cd132bc9792e1db7cc521'
  fn: totalSupply()(uint256)
  is: 0
  says: no album has been minted at the block
  for:
  - what
- id: ownercode
  code: '0x73a6715ebe475f7e4e0ef108d4470ab0e3e81a68'
  is: empty
  says: 'the owner has no code: a plain account'
  for:
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-19b7937e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MetamorphicGG: claimAlbum mints an album only when OpenZeppelin''s ECDSA recovers the stored
    backendSigner (no code), with no ERC-1271 path, time gate or pause, so the signed path is open. Claims stop
    only if that signer moves to real code: a migration notice, INFORMATIONAL, PQ-17 (was LOW). The owner (no code,
    50 transactions) replaces the key with setBackendSigner first. No album has been minted (0 of 10); the paid
    mints buyAlbum and publicMintAlbum need no signature. The row''s 2 copies are not in the dossier and were not
    reviewed. Holds nothing; whose stays empty. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimAlbum (MetamorphicGG.sol:255-259) requires recover == backendSigner; owner-only setBackendSigner (365-367) replaces it; owner is a live EOA and totalSupply 0 of 10"
  claims: "10747a304f0409fa69ab6daffd95a9b76ffa3c19c3b600f1bcef407d40b61244"
related: []
---

## What happens

This NFT contract mints an album to a caller who presents an ECDSA signature from one stored backend signer key. If that key's account takes real code, claims fail until the owner sets a new key; an EIP-7702 delegation keeps working. No album has been minted yet, out of a cap of 10.

## Evidence

- [claimAlbum](https://etherscan.io/address/0x19b7937edb65f90bfb6cd132bc9792e1db7cc521#code) requires the recovered address to equal the stored backendSigner.
- [setBackendSigner](https://etherscan.io/address/0x19b7937edb65f90bfb6cd132bc9792e1db7cc521#code) lets the owner, a plain account, replace that key.

## Reviewer notes

### Mechanism

claimAlbum (MetamorphicGG.sol, lines 249-264) checks the supply cap of 10 and an unused nonce, hashes abi.encode(nonce, msg.sender) as an Ethereum signed message, recovers it with OpenZeppelin ECDSA and requires the result to equal backendSigner, then marks the nonce and mints one album. It has no time or pause guard. backendSigner (line 66) is 0xABCD747b0E10950506e18c4B898F5F2c658C5583 at the block, an address with no code and nonce 0. setBackendSigner (lines 365-367, onlyOwner) replaces it; owner() is 0x73a6715e...1a68, an account with no code and nonce 50. totalSupply is 0, so the path is open.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: claimAlbum has none (lines 255-259), it compares the ECDSA result only.
- Ruled out: a closed path: claimAlbum has no start time or pause, and totalSupply is 0 of a cap of 10 at the block.
- Ruled out: a dead owner: owner() is an account with no code that has sent 50 transactions.
- Ruled out: a rated issue: the recovery goes through Solidity's ecrecover with all gas, no fixed gas amount; nothing re-checks a signature someone else already acted on, since a claim is used once at submission.
- Ruled out: a direct path: albums also come from buyAlbum (allowlist) and publicMintAlbum, paid paths with no backend signature; the free claim itself has no path other than the signature, and the owner can replace the key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
