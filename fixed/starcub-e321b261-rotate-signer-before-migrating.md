---
id: starcub-e321b261-rotate-signer-before-migrating
format: 2
title: STAR CUB minting stops if its signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Minting stops if the signing key's account takes real code; the owner can replace that key beforehand.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe321b261c99c47abfaacce04ff9d37e8bfd91ef2'
  name: STARCUB
  code: verified
  code_url: https://etherscan.io/address/0xe321b261c99c47abfaacce04ff9d37e8bfd91ef2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1ddb5791a473de6fe299f0e61a1c0245b6fc6fff'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signing key with setEyewitness before that key's account takes real code.
evidence_level: source
checks:
- id: sig
  source: '0xe321b261c99c47abfaacce04ff9d37e8bfd91ef2'
  file: contracts/level0.sol
  line: 52
  has: ecrecover(keccak256(abi.encodePacked(msg.sender)), v, r, s) == eyewitness
  says: mint requires the recovered address to equal the stored eyewitness key
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe321b261c99c47abfaacce04ff9d37e8bfd91ef2'
  file: contracts/level0.sol
  lines:
  - 91
  - 94
  has: function setEyewitness(address addr) public onlyOwner
  says: the owner can replace the eyewitness key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eye
  call: '0xe321b261c99c47abfaacce04ff9d37e8bfd91ef2'
  fn: eyewitness()(address)
  is: '0x6f9990411b0c0596129784d8681f79272ac9d9a6'
  says: the stored key at the block
  for:
  - evidence-1
  - what
- id: eye-code
  code: '0x6f9990411b0c0596129784d8681f79272ac9d9a6'
  is: empty
  says: the stored key's account has no code at the block
  for:
  - what
- id: owner
  call: '0xe321b261c99c47abfaacce04ff9d37e8bfd91ef2'
  fn: owner()(address)
  is: '0x1ddb5791a473de6fe299f0e61a1c0245b6fc6fff'
  says: the owner who can call setEyewitness
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x1ddb5791a473de6fe299f0e61a1c0245b6fc6fff'
  is: empty
  says: the owner's account has no code, so it is a key that can sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply-old
  call: '0xe321b261c99c47abfaacce04ff9d37e8bfd91ef2'
  fn: totalSupply()(uint256)
  is: 1075
  at: 17039694
  says: total supply at the block of the last recovery in the dossier's table
  for:
  - evidence-3
  - what
- id: supply-now
  call: '0xe321b261c99c47abfaacce04ff9d37e8bfd91ef2'
  fn: totalSupply()(uint256)
  is: 1075
  says: total supply at the pinned block is unchanged; the contract has no burn function, so no mint happened between
  for:
  - evidence-3
  - what
- id: max
  call: '0xe321b261c99c47abfaacce04ff9d37e8bfd91ef2'
  fn: MAX_SUPPLY()(uint256)
  is: 9999
  says: the supply cap is above the current supply
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e321b261, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: STAR CUB minting stops if its signing key''s account takes real code. STAR CUB mints an NFT when
    a stored signing key has signed the minter''s address. If that key''s account takes real code, minting fails;
    an EIP-7702 delegation keeps working. The owner, an account with no code, can replace the key. Supply has stayed
    at 1,075 since block 17,039,694. Replace the signing key with setEyewitness before that key''s account takes
    real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

STAR CUB mints an NFT when a stored signing key has signed the minter's address. If that key's account takes real code, minting fails; an EIP-7702 delegation keeps working. The owner, an account with no code, can replace the key. Supply has stayed at 1,075 since block 17,039,694.

## Evidence

- [mint](https://etherscan.io/address/0xe321b261c99c47abfaacce04ff9d37e8bfd91ef2#code) requires ecrecover to return the stored eyewitness key.
- [setEyewitness](https://etherscan.io/address/0xe321b261c99c47abfaacce04ff9d37e8bfd91ef2#code) lets the owner replace that key; the owner's account has no code.
- [Supply](https://etherscan.io/address/0xe321b261c99c47abfaacce04ff9d37e8bfd91ef2#readContract) is 1,075 of 9,999, the same as at block 17,039,694.

## Reviewer notes

### Mechanism

mint (level0.sol, lines 50-57) requires totalSupply() <= MAX_SUPPLY, then ecrecover(keccak256(msg.sender), v, r, s) == eyewitness, then marks the caller as minted and mints. eyewitness is one stored address, an account with no code that has never sent a transaction. setEyewitness (lines 91-94) is onlyOwner and replaces it; the owner is an account with no code and 39 transactions. Under EIP-8151 a signature by an eyewitness account with real code recovers nothing, so mint reverts until the owner sets a new key. Mint is not gated by pause. The contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: mint compares the recovered address with a stored address and has no contract-signature path (lines 50-57).
- Ruled out: Direct path: adminMint (lines 59-65) lets the owner mint to itself without a signature, so it is no direct path for other minters.
- Ruled out: Path closed: the supply is 1,075 of 9,999 and mint has no pause or sale switch, so the signed path is open; no mint has happened since block 17,039,694, so it is dormant.
- Ruled out: Key state: eyewitness is an account with no code and nonce 0, the key mint checks.
- Ruled out: Breaks by itself: the dossier's scan finds no fixed gas amount for the recovery; the one call in 90 days is a transaction to another contract whose selector is not mint, and it is not cited.
- Ruled out: Copies: none; the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
