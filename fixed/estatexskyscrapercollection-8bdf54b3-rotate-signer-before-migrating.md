---
id: estatexskyscrapercollection-8bdf54b3-rotate-signer-before-migrating
format: 2
title: EstateX NFT mint coupons fail if signer keys move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer key's account moves to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8bdf54b3e043700daaf9d763ac1c2c533ef72e25'
  name: EstateXSkyscraperCollection
  project: estatex
  code: verified
  code_url: https://etherscan.io/address/0x8bdf54b3e043700daaf9d763ac1c2c533ef72e25#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb340f28c6273f4a7e90f0399782d7d4321d17d9b'
value:
  usd: 4
  whose: operator
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Set new keys with setClaimVerificationAddress and setPublicVerificationAddress before moving either signer's
  account to real code.
evidence_level: source
checks:
- id: claimrec
  source: '0x8bdf54b3e043700daaf9d763ac1c2c533ef72e25'
  file: contracts/EstateXSkyscraperCollection.sol
  lines:
  - 147
  - 150
  has: require(signer == claimMintVerificationAddress, "invalid signature");
  says: the claim coupon's ECDSA signer must equal the stored claim key
  for:
  - evidence-1
  - justification
  - what
- id: pubrec
  source: '0x8bdf54b3e043700daaf9d763ac1c2c533ef72e25'
  file: contracts/EstateXSkyscraperCollection.sol
  lines:
  - 165
  - 168
  has: require(signer == publicMintVerificationAddress, "invalid signature");
  says: the public coupon's ECDSA signer must equal the stored public key
  for:
  - evidence-1
  - justification
  - what
- id: setclaim
  source: '0x8bdf54b3e043700daaf9d763ac1c2c533ef72e25'
  file: contracts/EstateXSkyscraperCollection.sol
  lines:
  - 493
  - 496
  has: claimMintVerificationAddress = addr;
  says: the owner replaces the claim key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setpub
  source: '0x8bdf54b3e043700daaf9d763ac1c2c533ef72e25'
  file: contracts/EstateXSkyscraperCollection.sol
  lines:
  - 503
  - 506
  has: publicMintVerificationAddress = addr;
  says: the owner replaces the public key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reserved
  source: '0x8bdf54b3e043700daaf9d763ac1c2c533ef72e25'
  file: contracts/EstateXSkyscraperCollection.sol
  line: 316
  has: function mintReservedClaim(address receiver, uint256 buildingId, uint256 tokenId) external nonReentrant onlyOwner
  says: the owner mints claim tokens without a coupon
  for:
  - evidence-2
- id: withdraw
  source: '0x8bdf54b3e043700daaf9d763ac1c2c533ef72e25'
  file: contracts/EstateXSkyscraperCollection.sol
  line: 541
  has: function ownerWithdraw(address payable account, uint256 amount) external virtual onlyOwner
  says: what the contract holds is sale proceeds the owner withdraws
  for:
  - whose
- id: team
  source: '0x8bdf54b3e043700daaf9d763ac1c2c533ef72e25'
  file: contracts/EstateXSkyscraperCollection.sol
  line: 5
  has: /// @author EstateX B.V.
  says: the verified source names EstateX as its author
  for:
  - project
- id: owner
  call: '0x8bdf54b3e043700daaf9d763ac1c2c533ef72e25'
  fn: owner()(address)
  is: '0xb340f28c6273f4a7e90f0399782d7d4321d17d9b'
  says: the owner who can replace the keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: state
  call: '0x8bdf54b3e043700daaf9d763ac1c2c533ef72e25'
  fn: contractState()(uint8)
  is: 2
  says: the sale is in its PUBLIC state
  for:
  - notes
- id: keyclaim
  storage: '0x8bdf54b3e043700daaf9d763ac1c2c533ef72e25'
  slot: 16
  is: '0x000000000000000000000022690d25956747b9ee97ee7aa196e5eefc41495501'
  says: the claim key is 0x22690d25956747b9ee97ee7aa196e5eefc414955 (packed after isRevealed)
  for:
  - what
- id: keypub
  storage: '0x8bdf54b3e043700daaf9d763ac1c2c533ef72e25'
  slot: 17
  is: '0x0000000000000000000000006eb5d948a0ad25ea368334af3166a71208186c54'
  says: the public key is 0x6eb5d948a0ad25ea368334af3166a71208186c54
  for:
  - what
- id: claimcode
  code: '0x22690d25956747b9ee97ee7aa196e5eefc414955'
  is: empty
  says: the claim key's account has no code
  for:
  - notes
- id: pubcode
  code: '0x6eb5d948a0ad25ea368334af3166a71208186c54'
  is: empty
  says: the public key's account has no code
  for:
  - notes
- id: b100
  call: '0x8bdf54b3e043700daaf9d763ac1c2c533ef72e25'
  fn: buildings(uint256)(uint32,uint32,uint32,uint32,uint32,uint48,uint48)
  args:
  - 100
  is:
  - 2671
  - 24
  - 5
  - 19
  - 1
  - 150000000000
  - 35
  says: building 100 has 5 claim tokens of which 1 is minted
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8bdf54b3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''the sale is in its public phase'' misleads; the public allocation is sold out in all
    103 buildings, so public coupons mint nothing until the owner adds a building, and only 395 claim tokens remain
    mintable with claim coupons (claim key last recovered at block 24,066,317). The card should say so. (the card
    was edited after this answer)'
- who: reader-49, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EstateX skyscraper collection (verified): users mint only with a coupon signed by the stored
    claim or public key, ECDSA only; the owner can replace either key: migration notice, INFORMATIONAL (PQ-17),
    down from the study''s LOW. The refuter objected that ''the sale is in its public phase'' misleads, since every
    building''s public allocation is minted and only claim coupons can still mint: the reader replaced that clause
    with ''claim coupons can still mint, as building 100 shows'' (backed by the b100 check) and resubmitted (accepted).'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: modifiers at lines 147-150/165-168 require ECDSA signer == stored claim/public key; onlyOwner setters lines 493-506; building 100 claimMinted 1 of 5, tokens 2672-2675 unminted"
  claims: "b3b6a66cae823780895f2f1de3a052b41e103c1a0a443dd60555df1e20a6b4e4"
related: []
---

## What happens

EstateX's skyscraper NFT sale lets users mint only with a coupon signed by one of two stored ECDSA keys; claim coupons can still mint, as building 100 shows. If a key's account moves to real code, its coupons fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [The mint functions](https://etherscan.io/address/0x8bdf54b3e043700daaf9d763ac1c2c533ef72e25#code) recover the coupon's signer with ECDSA and require it to equal the stored claim or public key.
- The [owner](https://etherscan.io/address/0xb340f28c6273f4a7e90f0399782d7d4321d17d9b) can replace either key, and can mint reserved tokens without a coupon.

## Reviewer notes

### Mechanism

mintClaim (open in any state but OFF) and mintEthPublic / mintTokenPublic (state PUBLIC) run modifiers that recover the coupon's signer with ECDSA.recover (lines 147, 165) and require it to equal claimMintVerificationAddress or publicMintVerificationAddress (lines 150, 168). Both keys are private storage (slot 16 after the isRevealed byte, slot 17), set by the onlyOwner setters setClaimVerificationAddress and setPublicVerificationAddress (lines 493-506). There is no ERC-1271 or code-size branch. At the block the state is PUBLIC (2), the claim key is 0x2269...4955 and the public key 0x6eb5...6c54, both without code, and the owner is 0xb340...7d9b, an account without code. Building 100 still has 4 of 5 claim tokens unminted, so the claim path can still be used. The owner mints reserved tokens directly (mintReservedClaim, mintReservedPublic) and withdraws the sale proceeds (ownerWithdraw).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: the modifiers compare the ECDSA result only (lines 142-174).
- Ruled out: a closed path: contractState is PUBLIC and building 100 has claim tokens left; public allocations of buildings 100 to 102 are sold out, the other 100 buildings were not read.
- Ruled out: an unset key: both key slots hold nonzero addresses without code.
- Ruled out: a dead owner: the owner is an account without code at nonce 0; a key that never sent a transaction is presumed live.
- Ruled out: a break with nobody migrating: ECDSA.recover forwards all gas, no fixed gas amount; the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
