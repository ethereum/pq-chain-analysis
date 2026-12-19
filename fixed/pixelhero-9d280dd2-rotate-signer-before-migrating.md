---
id: pixelhero-9d280dd2-rotate-signer-before-migrating
format: 2
title: PixelHero coupon signer must be rotated before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The owner can replace the stored signer key, so rotating it before the account takes real code avoids
  any break.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d280dd20e2250a3ded05b759915c335d88dd771'
  name: PixelHero
  code: verified
  code_url: https://etherscan.io/address/0x9d280dd20e2250a3ded05b759915c335d88dd771#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc2f98011e1ed26b728d7915a54a77c16043d91c3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setSigner with a new key before the current coupon signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9d280dd20e2250a3ded05b759915c335d88dd771'
  file: src/PixelHero.sol
  lines:
  - 152
  - 153
  has: hashed.tryRecover(_coupon.signature)
  says: the coupon signature is recovered with ECDSA and the result must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9d280dd20e2250a3ded05b759915c335d88dd771'
  file: src/PixelHero.sol
  lines:
  - 80
  - 83
  has: function setSigner(address _signer) public onlyOwner
  says: setSigner lets the owner replace the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: public
  source: '0x9d280dd20e2250a3ded05b759915c335d88dd771'
  file: src/PixelHero.sol
  lines:
  - 187
  - 188
  has: function mintPublic(uint256 amount) public payable nonReentrant
  says: mintPublic mints without a signature when public minting is open
  for:
  - what
- id: signer
  call: '0x9d280dd20e2250a3ded05b759915c335d88dd771'
  fn: config()(address)
  is: '0x26d30d136158fdffe69387c6508d8cd1584947cb'
  says: the stored signer is 0x26d3...47cb
  for:
  - evidence-1
  - what
- id: owner
  call: '0x9d280dd20e2250a3ded05b759915c335d88dd771'
  fn: owner()(address)
  is: '0xc2f98011e1eD26b728d7915A54a77c16043D91c3'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xc2f98011e1ed26b728d7915a54a77c16043d91c3'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
- id: pubcfg
  call: '0x9d280dd20e2250a3ded05b759915c335d88dd771'
  fn: publicMintConfig()(bool,uint256,uint256)
  is:
  - true
  - 90000000000000000
  - 5
  says: public minting is open at 0.09 ETH with 5 per wallet
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9d280dd2, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/what-3: the card does not state dormancy: the dossier''s traces show the coupon signer
    last recovered at block 18,472,936 (710 recoveries in 2023) and no recovery to block 24.7M; its one 90-day call
    is a transfer. Rules say a dormant contract a live owner could restart stays a notice that states the dormancy.'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PixelHero coupon signer must be rotated before its account moves to real code. PixelHero mints for
    buyers who present a coupon signed by one stored signer key. If that signer''s account takes real code, its
    coupons stop working; an EIP-7702 delegation keeps working. Public minting is open at 0.09 ETH, up to 5 per
    wallet. Call setSigner with a new key before the current coupon signer''s account moves to real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter disagree, objections kept as the reader''s notes, none a
    failing part: what-2/what-3: the card does not state dormancy: the dossier''s traces show the coupon signer
    last recovered at block 18,472,936 (710 recoveries in 2023) and no recovery to block 24.7M; its one 90-day call
    is a transfer. Rules say a dormant contract a live owner could restart stays a notice that states the dormancy..'
related: []
---

## What happens

PixelHero mints for buyers who present a coupon signed by one stored signer key. If that signer's account takes real code, its coupons stop working; an EIP-7702 delegation keeps working. Public minting is open at 0.09 ETH, up to 5 per wallet.

## Evidence

- [mintFromCoupon](https://etherscan.io/address/0x9d280dd20e2250a3ded05b759915c335d88dd771#code) recovers the coupon signature with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x9d280dd20e2250a3ded05b759915c335d88dd771#code) lets the owner replace the signer; the owner is an account without code.

## Reviewer notes

### Mechanism

mintFromCoupon calls validateCouponSignature (PixelHero.sol, lines 126-154), which hashes the coupon with the buyer and tryRecover-s the signature, then requires the recovered address to equal config.signer. Under EIP-8151 tryRecover returns the zero address for a signer account with real code, which differs from the non-zero stored signer, so the call reverts with Signature mismatch. setSigner (lines 80-83) replaces config.signer and is onlyOwner. mintPublic (lines 187-201) needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: validateCouponSignature only calls tryRecover (lines 152-153).
- Ruled out: a fixed gas amount: the library does the recovery and the scanner found no constant gas (ec_gas_const null), so nothing breaks without the signer moving.
- Ruled out: the signer is an account with no code that has never sent a transaction (nonce 0), presumed live; the owner has no code and has sent 9 transactions.
- Ruled out: the contract holds no ETH at the block; mint proceeds go straight to the sales wallet (chargeEth).
- Ruled out: an alternative path exists: mintPublic needs no signature and is open at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
