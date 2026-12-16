---
id: nfiniti721-2da7cab8-rotate-signer-before-migrating
format: 2
title: NFT sale stops minting if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the minting signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2da7cab8a268613b3ee133dbba907ce62ae01630'
  name: NFiniTi721
  code: verified
  code_url: https://etherscan.io/address/0x2da7cab8a268613b3ee133dbba907ce62ae01630#code
  copies: 6
  family: 677d225df8a28355507d38a2ac4346b3
  upgradeable: 'no'
  admin: '0xdd8d662e9b077d1fc9fa009c0ffab5d695d00db0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the minting signer with updateAuthorizedSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: mintsig
  source: '0x2da7cab8a268613b3ee133dbba907ce62ae01630'
  file: NFiniTi721.sol
  line: 2244
  has: if (!_isValidSignature(tokenId_, signature_)) {
  says: mint reverts unless the signature is valid
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2da7cab8a268613b3ee133dbba907ce62ae01630'
  file: NFiniTi721.sol
  line: 2356
  has: address signer = ECDSA.recover(messageHash, signature_);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2da7cab8a268613b3ee133dbba907ce62ae01630'
  file: NFiniTi721.sol
  line: 2358
  has: return (signer == authorizedSigner);
  says: the recovered address must equal the stored authorizedSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2da7cab8a268613b3ee133dbba907ce62ae01630'
  file: NFiniTi721.sol
  line: 2050
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile, with no ERC-1271 branch
  for:
  - what
- id: onlymint
  source: '0x2da7cab8a268613b3ee133dbba907ce62ae01630'
  file: NFiniTi721.sol
  line: 2278
  has: _safeMint(msg.sender, tokenId_);
  says: mint is where tokens are minted
  for:
  - what
- id: rotate
  source: '0x2da7cab8a268613b3ee133dbba907ce62ae01630'
  file: NFiniTi721.sol
  lines:
  - 2285
  - 2293
  has: authorizedSigner = authorizedSigner_;
  says: the owner-only updateAuthorizedSigner replaces the signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x2da7cab8a268613b3ee133dbba907ce62ae01630'
  fn: owner()(address)
  is: '0xdd8d662e9b077d1fc9fa009c0ffab5d695d00db0'
  says: the owner that can replace the signer is set
  for:
  - action
  - evidence-2
  - justification
- id: ownereoa
  code: '0xdd8d662e9b077d1fc9fa009c0ffab5d695d00db0'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: signer
  call: '0x2da7cab8a268613b3ee133dbba907ce62ae01630'
  fn: authorizedSigner()(address)
  is: '0x49f2b1332464189dbfc1e0655b0969e334418ac1'
  says: the stored signer key
  for:
  - notes
- id: signereoa
  code: '0x49f2b1332464189dbfc1e0655b0969e334418ac1'
  is: empty
  says: the signer account has no code today
  for:
  - notes
- id: paused
  call: '0x2da7cab8a268613b3ee133dbba907ce62ae01630'
  fn: paused()(bool)
  is: false
  says: minting is not paused
  for:
  - what
- id: count
  call: '0x2da7cab8a268613b3ee133dbba907ce62ae01630'
  fn: mintCount()(uint256)
  is: 0
  says: no token has been minted
  for:
  - what
- id: max
  call: '0x2da7cab8a268613b3ee133dbba907ce62ae01630'
  fn: maxSupply()(uint256)
  is: 21
  says: the sale is capped at 21 tokens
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
- who: r-2da7cab8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFiniTi721 is a plain NFT sale contract whose mint needs an ECDSA signature from one stored signer,
    which the owner replaces with updateAuthorizedSigner. Re-rated from LOW to an INFORMATIONAL migration notice
    (PQ-17): nothing breaks unless the signer''s account takes real code, and the live owner (no code, 14 transactions)
    can replace the key first. The sale is dormant but open (unpaused, 0 of 21 minted, holds no ETH), as the card
    says. The refuter agreed with no objections; no corrections to the author''s text.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: lines 2244, 2356-2358 recover and match authorizedSigner; updateAuthorizedSigner is owner-only, owner has no code; unpaused, 0 of 21 minted."
  claims: "8609195a5c857797bcfbf521b6c258182774df98bf1edb88303c8cf176f15fe4"
related: []
---

## What happens

This 21-piece NFT sale mints a token only with an ECDSA signature from one stored signer key. If that key's account takes real code, minting stops; an EIP-7702 delegation keeps working. The sale is open and nothing is minted yet.

## Evidence

- [mint](https://etherscan.io/address/0x2da7cab8a268613b3ee133dbba907ce62ae01630#code) requires a signature that recovers to authorizedSigner.
- [updateAuthorizedSigner](https://etherscan.io/address/0x2da7cab8a268613b3ee133dbba907ce62ae01630#code) lets the owner, a plain account, replace the signer.

## Reviewer notes

### Mechanism

mint(tokenId, signature) reverts when paused, then calls _isValidSignature: it hashes this address and the tokenId with the eth_sign prefix, recovers with OpenZeppelin ECDSA.recover (ecrecover, no ERC-1271 branch) and compares the result with the stored authorizedSigner (lines 2339-2358). It then reads the buyer's membership level, charges priceFoLevel (0.223 ETH at every level) and mints until maxSupply (21). updateAuthorizedSigner (lines 2285-2293, onlyOwner) replaces the signer with any non-zero address. The owner is an account without code, pendingOwner is zero. The signer account has no code and nonce 0 at the block. Under EIP-8151 a signer account with real code recovers nothing, so every mint reverts until the owner sets a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: a proxy or clone: the scaffold found no proxy slots and no DELEGATECALL; this address holds its own state (name, signer, prices) and is a standalone sale.
- Ruled out: an ERC-1271 or second path: ECDSA.tryRecover calls ecrecover only (line 2050), and _safeMint is called only from mint (line 2278), so no owner mint bypasses the signature.
- Ruled out: a closed path: paused is false, mintCount is 0 of 21, and the membership contract has code and answers getHighestMembershipLevel.
- Ruled out: a rated issue: no fixed gas amount (library ecrecover forwards all gas) and no signature another party holds and acts on later; the contract holds 0 ETH and withdraw needs no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
