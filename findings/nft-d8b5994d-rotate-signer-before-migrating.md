---
id: nft-d8b5994d-rotate-signer-before-migrating
format: 2
title: Shiba Wing mint refuses its signer if that key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8b5994da8bd594bc46b498056095c1ebb40097f'
  name: NFT
  code: verified
  code_url: https://etherscan.io/address/0xd8b5994da8bd594bc46b498056095c1ebb40097f#code
  copies: 1
  admin: '0x2702fa6dec0801f99a630681063e4cf1990c6188'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Set a new signer with setSigner before the current signer's account moves to real code or minting reopens.
evidence_level: source
checks:
- id: recover
  source: '0xd8b5994da8bd594bc46b498056095c1ebb40097f'
  file: contracts/NFT.sol
  lines:
  - 172
  - 173
  has: require(recoveredSigner == signer, "Unauthorized mint");
  says: the mint signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: staged
  source: '0xd8b5994da8bd594bc46b498056095c1ebb40097f'
  file: contracts/NFT.sol
  lines:
  - 66
  - 69
  has: whenAuthorized(request_, signature_) whenNotPaused
  says: stagedMint requires the signer's authorisation and an unpaused contract
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0xd8b5994da8bd594bc46b498056095c1ebb40097f'
  file: contracts/NFT.sol
  lines:
  - 86
  - 89
  has: _requireCallerIsContractOwner();
  says: setSigner replaces the stored signer, owner only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unpause
  source: '0xd8b5994da8bd594bc46b498056095c1ebb40097f'
  file: contracts/NFT.sol
  lines:
  - 101
  - 104
  has: _unpause();
  says: the owner can unpause
  for:
  - what
- id: setmax
  source: '0xd8b5994da8bd594bc46b498056095c1ebb40097f'
  file: contracts/Supply.sol
  lines:
  - 14
  - 17
  has: _maxSupply = maxSupply_;
  says: the owner can change the supply cap
  for:
  - what
- id: owner
  call: '0xd8b5994da8bd594bc46b498056095c1ebb40097f'
  fn: owner()(address)
  is: '0x2702fa6dec0801f99a630681063e4cf1990c6188'
  says: the owner who can call setSigner, unpause and setMaxSupply
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x2702fa6dec0801f99a630681063e4cf1990c6188'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x2702fa6dec0801f99a630681063e4cf1990c6188'
  is: 12
  says: the owner has sent transactions
  for:
  - notes
- id: signer
  call: '0xd8b5994da8bd594bc46b498056095c1ebb40097f'
  fn: signer()(address)
  is: '0xbb75c84958b8dab67e5f6ea8135a061843cff79c'
  says: the stored mint signer
  for:
  - notes
- id: signercode
  code: '0xbb75c84958b8dab67e5f6ea8135a061843cff79c'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: paused
  call: '0xd8b5994da8bd594bc46b498056095c1ebb40097f'
  fn: paused()(bool)
  is: true
  says: minting is paused at the block
  for:
  - what
- id: supply
  call: '0xd8b5994da8bd594bc46b498056095c1ebb40097f'
  fn: totalSupply()(uint256)
  is: 1000
  says: 1,000 tokens are minted
  for:
  - what
- id: max
  call: '0xd8b5994da8bd594bc46b498056095c1ebb40097f'
  fn: maxSupply()(uint256)
  is: 1000
  says: the cap is 1,000
  for:
  - what
- id: mint-tx
  tx: '0xd1b355dffca676b905572ccfac0dfe2a4e1e5f321c0ab4a29f772f962f5ac2d0'
  to: '0xd8b5994da8bd594bc46b498056095c1ebb40097f'
  ok: true
  says: a stagedMint call to this contract succeeded
  for:
  - evidence-3
- id: ownermint
  source: '0xd8b5994da8bd594bc46b498056095c1ebb40097f'
  file: contracts/OwnerMint.sol
  lines:
  - 8
  - 12
  has: _requireCallerIsContractOwner();
  says: ownerMint lets the owner mint to any account with no signature and no pause check
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d8b5994d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: minting does not need a signature ''only''; ownerMint lets the owner mint to any account
    without one (and without the pause). The card should say signed mints need the stored signer, and the owner
    can also mint directly. (the card was edited after this answer)'
- who: reader-83, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Shiba Wing NFT: stagedMint accepts only an ECDSA signature from the stored signer, which the
    owner replaces with setSigner; if that key''s account takes real code, signed mints fail. Re-rated LOW to INFORMATIONAL
    PQ-17 (a migration notice: it breaks only if the key holder moves its account to code). Fix: the owner sets
    a new signer first. Correction after the refuter''s objection: the card said mints need a signature, but ownerMint
    (OwnerMint.sol 8-12) lets the owner mint unsigned; What happens now says signed mints need the key and the owner
    can also mint unsigned, backed by a source check. Signed minting is paused and sold out (1,000 of 1,000), reopenable
    by the owner.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block; the source lines show stagedMint's ECDSA check against the stored signer, setSigner and ownerMint owner-only, and paused/supply/cap reads back the dormant-not-closed claim; name() is Shiba Wing. A migration notice, INFORMATIONAL PQ-17."
  claims: "de3da3e9f5e91a2db4ad3e9276ca05c002d6d4f973617df113941db2f229c6b0"
related: []
---

## What happens

Signed mints need an ECDSA signature from one stored key the owner can replace; the owner can also mint unsigned. If that key's account takes real code, signed mints fail; an EIP-7702 delegation still works. Signed minting is paused, 1,000 of 1,000 minted; the owner can unpause and raise the cap.

## Evidence

- [whenAuthorized](https://etherscan.io/address/0xd8b5994da8bd594bc46b498056095c1ebb40097f#code) recovers the mint signature with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0xd8b5994da8bd594bc46b498056095c1ebb40097f#code) lets the owner, an account without code, replace the signer.
- [A signed mint](https://etherscan.io/tx/0xd1b355dffca676b905572ccfac0dfe2a4e1e5f321c0ab4a29f772f962f5ac2d0) succeeded in December 2024.

## Reviewer notes

### Mechanism

stagedMint (NFT.sol 66-76) runs the whenAuthorized modifier (166-175): it hashes the MintRequest with EIP-712, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover) and requires it to equal the stored signer (0xbb75c849..., an account with no code and nonce 0 at the block). setSigner (86-89) replaces it, owner only through _checkOwner. The owner is 0x2702fa6d..., an account with no code and nonce 12. At the block the contract is paused (whenNotPaused on stagedMint), the stage is Public (2), and totalSupply equals maxSupply at 1,000, so onlyInSupply refuses any mint; the owner can call unpause (101-104) and setMaxSupply (Supply.sol 14-17), so the signed path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: whenAuthorized has none (lines 166-175).
- Ruled out: a closed path: the pause and the supply cap both have owner setters, and the owner is a live account without code (nonce 12).
- Ruled out: a key that is already a contract or unset: signer() returns a nonzero address with no code.
- Ruled out: the transfer validator setters named in the old note: they configure transfer policy, not the mint signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
