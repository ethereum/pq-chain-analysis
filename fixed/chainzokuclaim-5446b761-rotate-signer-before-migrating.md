---
id: chainzokuclaim-5446b761-rotate-signer-before-migrating
format: 2
title: ChainZoku claim's stored signing key must rotate before its account takes code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signing account takes real code, and the owner can replace the key before
  that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5446b761e03557f276226ee0df8b0376f6a7510e'
  name: ChainZokuClaim
  code: verified
  code_url: https://etherscan.io/address/0x5446b761e03557f276226ee0df8b0376f6a7510e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x76de050980cbedbca6bec638637016ea5d467d7e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Set a new signing address with setSignAddress before the current signer's account takes real code.
evidence_level: source
checks:
- id: modifier
  source: '0x5446b761e03557f276226ee0df8b0376f6a7510e'
  file: contracts/ChainZokuClaim/libs/Signature.sol
  line: 24
  has: checkSignature(_hash, _signature) == signAddress
  says: each claim's signature must recover to the stored signing address
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x5446b761e03557f276226ee0df8b0376f6a7510e'
  file: contracts/ChainZokuClaim/libs/Signature.sol
  line: 38
  has: ECDSA.recover
  says: the claim signature is recovered with ECDSA over a prefixed hash
  for:
  - evidence-1
- id: setter
  source: '0x5446b761e03557f276226ee0df8b0376f6a7510e'
  file: contracts/ChainZokuClaim/libs/Signature.sol
  lines:
  - 33
  - 34
  has: function setSignAddress(address _signAddress) public virtual onlyOwnerOrAdmins
  says: the owner or an admin can write a new signing address
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x5446b761e03557f276226ee0df8b0376f6a7510e'
  fn: signAddress()(address)
  is: '0x85097c7ee2451c6a035b7da79c3f897bdf5c2483'
  says: the stored signing address at the block
  for:
  - what
- id: signer-code
  code: '0x85097c7ee2451c6a035b7da79c3f897bdf5c2483'
  is: empty
  says: the signing account holds no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x85097c7ee2451c6a035b7da79c3f897bdf5c2483'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - notes
- id: owner
  call: '0x5446b761e03557f276226ee0df8b0376f6a7510e'
  fn: owner()(address)
  is: '0x76de050980cbedbca6bec638637016ea5d467d7e'
  says: the owner that can replace the signing address
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x76de050980cbedbca6bec638637016ea5d467d7e'
  is: empty
  says: the owner is an externally owned account
  for:
  - notes
- id: owner-nonce
  nonce: '0x76de050980cbedbca6bec638637016ea5d467d7e'
  is: 65
  says: the owner has sent transactions
  for:
  - notes
- id: cap
  call: '0x5446b761e03557f276226ee0df8b0376f6a7510e'
  fn: MAX_SUPPLY()(uint256)
  is: 3800
  says: the mint cap constant
  for:
  - what
- id: minted
  call: '0x31c6e456832052dbc337e2ac19c41ff37f9903a0'
  fn: totalMinted()(uint256)
  is: 3530
  says: the NFT collection has minted its full claim allowance
  for:
  - what
- id: capline
  source: '0x5446b761e03557f276226ee0df8b0376f6a7510e'
  file: contracts/ChainZokuClaim/ChainZokuClaim.sol
  line: 60
  has: MAX_SUPPLY - 270
  says: a claim needs room under the cap minus 270 reserved
  for:
  - what
- id: window
  call: '0x5446b761e03557f276226ee0df8b0376f6a7510e'
  fn: mints(string)(uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - CLAIM
  is:
  - 1710240386
  - 1988060400
  - 0
  - 1765
  - 0
  - false
  - true
  says: the CLAIM window runs from March 2024 to the end of 2032 and is not paused
  for:
  - what
- id: claim-tx
  tx: '0xefc9065e48f5957ff520caf4ac553a797567c1d38c4c919f04425ad6978215d7'
  to: '0x5446b761e03557f276226ee0df8b0376f6a7510e'
  ok: true
  says: a March 2024 MintZokus claim with a signature succeeded
  for:
  - evidence-2
- id: hashsign
  call: '0x5446b761e03557f276226ee0df8b0376f6a7510e'
  fn: HASH_SIGN()(uint256)
  is: 6999455
  says: the signature scheme's domain value, set at initialization
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5446b761, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ChainZokuClaim (verified source): the collection''s only signed function (MintZokus) recovers
    each claim signature with ECDSA and requires it to equal the stored signAddress (a codeless EOA that never sent
    a transaction, presumed live, the key all 265 recorded 2024 recoveries and a March 2024 mint reached), so the
    signer''s holder must rotate the key before that account takes real code; an EIP-7702 delegation keeps working.
    The live owner replaces the key with setSignAddress (no multisig on that setter; the separate multisig contract
    guards only setERC721Address). PQ-17, INFORMATIONAL (the row was LOW): the migration-notice shape. Dormancy
    stated, not closed: the claim window runs to the end of 2032 but the repointed collection reports totalMinted
    3,530 - the exact cap (MAX_SUPPLY 3,800 minus 270, no setter, not upgradeable) - so no claim mints today, and
    the card keeps the finding because setERC721Address could repoint it to a fresh collection. No PQ-14/PQ-18 beside
    the notice. Refuter agreed with no objections (19 attempts, 9 re-run checks including the cap arithmetic and
    the setters'' liveness); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MintZokus's modifier requires ECDSA.recover == stored signAddress (Signature.sol:24,38); only owner/admin setSignAddress replaces it (:33); cap 3530 vs collection totalMinted 3530 confirms the stated dormancy."
  claims: "29abc4a1197c3e77f91cbca6a3bb5aa86dc10f52fae1bda3aab10cb64bf0d6da"
related: []
---

## What happens

Users claim ChainZoku NFTs here with a signature from one stored signing address, which the owner or an admin can replace. The claim's token cap is reached, so no claim mints today, though the window runs to the end of 2032; a signer that takes real code stops counting until the key is replaced.

## Evidence

- The [verified source](https://etherscan.io/address/0x5446b761e03557f276226ee0df8b0376f6a7510e#code) recovers each claim's signature with ECDSA and requires the stored signing address.
- A [March 2024 claim](https://etherscan.io/tx/0xefc9065e48f5957ff520caf4ac553a797567c1d38c4c919f04425ad6978215d7) called MintZokus with a 65-byte signature and succeeded.

## Reviewer notes

### Mechanism

ChainZokuClaim's only signed function is MintZokus: it mints the ChainZoku collection to a caller who presents a signature. Its window modifier reads the CLAIM sale (price 0, not paused, open since March 2024). Its signature modifier then recovers the signature with ECDSA over a hash of the caller, mint name, token ids, a caller-chosen id and HASH_SIGN, and requires it to equal the stored signAddress. The body then caps the mint at MAX_SUPPLY - 270 = 3,530; the collection reports totalMinted 3,530, so every claim reverts on the cap. The stored signing address is 0x85097c7ee2451c6a035b7da79c3f897bdf5c2483, with no code, never having sent a transaction; the study's tables hold 265 recoveries of it in 2024. setSignAddress replaces the key and is callable by the owner or an admin; the owner 0x76de050980cbedbca6bec638637016ea5d467d7e is an active EOA, and setSignAddress checks nothing else. Under EIP-8151 the precompile returns nothing for an account with real code, so the recovery reverts and the claim fails in the modifier until the owner sets a new key; an account holding only an EIP-7702 delegation still recovers. MAX_SUPPLY has no setter and the contract is not a proxy, so the claim cannot complete a mint again as configured; the window stays open to 2032 and setERC721Address (owner or admin, which also validates through a separate multi-signature contract, not read here) could restart the claim against a fresh collection, so the dormancy is stated instead of a removal.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the claim check compares the recovered address with the stored signing address only, and this code makes no isValidSignature call.
- Ruled out: a fixed gas amount on the recovery, or a transaction failing at its sender's limit: the scan gives the recovery no constant gas and records no replay or failing transaction for this contract.
- Ruled out: a second signed path in this code: its only recovery is the claim check; the owner's other setters validate through a separate multi-signature contract (0x8634ab5e10f39d22bf8af7313dd9a1bc5939fa20), not read here.
- Ruled out: the key being unset, already a contract, or abandoned: the stored signer is set, holds no code and has never transacted, and the owner is a live EOA.
- Ruled out: the signed path closed for good: it is capped out today, but a live owner and admin keep the setters, the window is open to 2032, and the claim could be repointed to a fresh collection, so the dormancy is stated instead of a removal.
- Ruled out: the row's placement from an Apollox treasury template: this contract's trusted key gates a free user claim, and its state differs (cap reached, window open).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
