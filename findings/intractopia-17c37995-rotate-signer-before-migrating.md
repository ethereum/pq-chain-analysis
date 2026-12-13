---
id: intractopia-17c37995-rotate-signer-before-migrating
format: 2
title: Intractopia reward claims fail once the claim-signing account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'A notice: nothing breaks unless the claim-signing account takes real code; the owner can rotate
  the key first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17c379952782ac4d04d5d30f7d4b12f37fc6e293'
  name: Intractopia
  code: verified
  code_url: https://etherscan.io/address/0x4781ec486f32c9e5229df81bc257a6d06214a47d#code
  proxy_of: '0x4781ec486f32c9e5229df81bc257a6d06214a47d'
  copies: 3
  family: 5d2b8c456caec81d5359086d6558a743
  upgradeable: 'yes'
  admin: '0x8f0acfa2338363d89dc686f1dde8f407357158ed'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Set a fresh signer with updateSigner before the claim-signing account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: signer-value
  call: '0x17c379952782ac4d04d5d30f7d4b12f37fc6e293'
  fn: intractSigner()(address)
  is: '0x5c6929783c5c0fc7237c9ed24acb39248dd7262e'
  says: the one signer address the contract trusts, stored and set at initialize
  for:
  - what
  - whose
- id: verify
  source: '0x4781ec486f32c9e5229df81bc257a6d06214a47d'
  file: contracts/erc1155/Intractopia.sol
  lines:
  - 332
  - 334
  has: ECDSA.recover(hash, signature) == intractSigner
  says: each claim's signature is recovered with plain ECDSA and compared with the stored signer, with no contract-signature
    fallback
  for:
  - evidence-1
  - justification
  - what
- id: claim-mint
  source: '0x4781ec486f32c9e5229df81bc257a6d06214a47d'
  file: contracts/erc1155/Intractopia.sol
  lines:
  - 160
  - 165
  has: _mint(_userAddress, _tokenId, _amountToClaim, "");
  says: a claim that passes the signature check marks the reward claimed and mints to the address the claim names
  for:
  - evidence-1
  - what
  - whose
- id: rotate
  source: '0x4781ec486f32c9e5229df81bc257a6d06214a47d'
  file: contracts/erc1155/Intractopia.sol
  lines:
  - 202
  - 206
  has: function updateSigner(address _intractSigner) external onlyOwner {
  says: only the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-value
  call: '0x17c379952782ac4d04d5d30f7d4b12f37fc6e293'
  fn: owner()(address)
  is: '0x910975a5244edf03cb254d8a2a6611bec365b7b2'
  says: the owner that can call updateSigner
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0x910975a5244edf03cb254d8a2a6611bec365b7b2'
  is: empty
  says: the owner is a plain account
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x910975a5244edf03cb254d8a2a6611bec365b7b2'
  is: 0
  says: the owner key has never sent a transaction; it is presumed live
  for:
  - notes
- id: signer-code
  code: '0x5c6929783c5c0fc7237c9ed24acb39248dd7262e'
  is: empty
  says: the stored signer is a plain account that has not taken code
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x5c6929783c5c0fc7237c9ed24acb39248dd7262e'
  is: 0
  says: the signer key has never sent a transaction, consistent with an off-chain claim signer
  for:
  - notes
- id: paused
  call: '0x17c379952782ac4d04d5d30f7d4b12f37fc6e293'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - what
- id: tokenid
  call: '0x17c379952782ac4d04d5d30f7d4b12f37fc6e293'
  fn: currentTokenId()(uint256)
  is: 12
  says: the token counter stands at 12, so collections have been created beyond the first and the contract is in
    use
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
  pattern: PQ-17
reviews:
- who: r-17c37995, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Intractopia (verified source, UUPS proxy to 0x4781ec48): both claim functions check plain ECDSA
    recovery against the stored intractSigner (a key account with no code that has never transacted), with no ERC-1271
    anywhere in the implementation; the owner (also a never-transacted key, presumed live) can rotate it. INFORMATIONAL
    PQ-17 notice, not LOW: if that signer account takes real code, claims revert until the key moves. Live at the
    block (not paused, 12 token ids, claims open) and nothing held or locked (tool reads /bin/bash); the stake is
    users'' ability to claim reward mints. project left empty (the metadata URI''s host no longer serves the file;
    the source names no team). Refuter agreed; no corrections.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: both claim paths recover with plain ECDSA against the stored signer with no ERC-1271 in the implementation, updateSigner is owner-only, and at the block the signer and owner are codeless accounts with claims open"
  claims: "07fd2474bf8015d86c88c4466b9994f8d4d359cd415bad9f546a044b709e7dd9"
related: []
---

## What happens

A claim mints reward tokens to the address it names when its signature recovers to the stored signer address. If that signer account takes real code, claims revert; the owner can set a new signer with updateSigner. An EIP-7702 delegation recovers; the contract is not paused and 12 token ids exist.

## Evidence

- [The claim path](https://etherscan.io/address/0x4781ec486f32c9e5229df81bc257a6d06214a47d#code) recovers each signature and requires the stored signer; a pass mints to the user named.
- [updateSigner](https://etherscan.io/address/0x4781ec486f32c9e5229df81bc257a6d06214a47d#code) is owner-only; at the block the owner and the stored signer are accounts with no code.

## Reviewer notes

### Mechanism

initialize sets one signer address (intractSigner) beside the owner; only the owner can replace it with updateSigner. claim and dummyClaim build an EIP-712 hash of the reward and pass it to _verify, which returns `ECDSA.recover(hash, signature) == intractSigner` with no ERC-1271 branch, so a signature counts only if plain recovery returns the stored signer. A claim that passes marks the reward claimed and mints to the address the claim names. Under EIP-8151, ecrecover returns nothing when the recovered account holds real code, so recover reverts and both claim functions revert; an EIP-7702 delegation still recovers. At block 26,438,999 the stored signer is 0x5c6929783c5c0fc7237c9ed24acb39248dd7262e and the owner is 0x910975a5244edf03cb254d8a2a6611bec365b7b2, both plain accounts that have never sent a transaction (the signer signs off-chain; ownership reached this key from the initialize caller 0x7a5b6528e2ab63b02c9554f840b75d5157d62da4, since initialize sets the owner to its caller and only the owner can transfer ownership). Claims are open and 12 token ids exist, so the mint path is live. The contract holds no ETH and no priced tokens; what users lose is the ability to claim rewards.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271 for a signer with code: _verify has no contract-signature branch; it only compares plain recovery with the stored signer, so a signature from an account with code fails outright.
- Ruled out: A second signature path: createCollection, mint, mintBatch, addAdmin, pause, setURI and the payable fallback take no signature; only the two claim functions check one.
- Ruled out: A fixed gas stipend on the recovery: none; the precompile is called through the library inside an ordinary require, so no call fails on a gas amount.
- Ruled out: The recovered address is never compared with the caller or the account itself, so this is not an own-signature exit or a relayed-shortcut issue.
- Ruled out: Broken already: the stored signer and the owner are accounts with no code and the contract is not paused at the block, so claims still work under today's rules.
- Ruled out: The ERC-2771 sender override touches only which address counts as the caller for admin checks; the claim's signature check never uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
