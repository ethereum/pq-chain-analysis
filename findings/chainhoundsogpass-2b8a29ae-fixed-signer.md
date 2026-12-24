---
id: chainhoundsogpass-2b8a29ae-fixed-signer
format: 2
title: ChainHounds OG Pass mint stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the pass and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b8a29ae7b7f57055b19b43354064d5c646a2678'
  name: ChainHoundsOGPass
  code: verified
  code_url: https://etherscan.io/address/0x2b8a29ae7b7f57055b19b43354064d5c646a2678#code
  copies: 2
  family: ca57fa6a0400c5d9c92e2d86b70e68fc
  upgradeable: 'no'
  admin: '0x2e60c51e8c2713be881b1b570d05bd543ad8d558'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the coupon signer account free of real code while the sale should accept coupons; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2b8a29ae7b7f57055b19b43354064d5c646a2678'
  file: contracts/hounds.Sol
  lines:
  - 42
  - 44
  has: return signer == _adminSigner;
  says: the coupon is recovered with ecrecover and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x2b8a29ae7b7f57055b19b43354064d5c646a2678'
  file: contracts/hounds.Sol
  line: 24
  has: address private immutable _adminSigner;
  says: the signer is immutable, so no function can change it
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x2b8a29ae7b7f57055b19b43354064d5c646a2678'
  file: contracts/hounds.Sol
  line: 33
  has: _adminSigner = adminSigner;
  says: the signer is set only in the constructor
  for:
  - justification
- id: mint
  source: '0x2b8a29ae7b7f57055b19b43354064d5c646a2678'
  file: contracts/hounds.Sol
  lines:
  - 54
  - 56
  has: _mint(msg.sender, CARD_ID, _quantity, "");
  says: a valid coupon mints the pass to the buyer
  for:
  - what
  - whose
- id: signer-bytes
  bytecode: '0x2b8a29ae7b7f57055b19b43354064d5c646a2678'
  has: 7f0000000000000000000000002e60c51e8c2713be881b1b570d05bd543ad8d558
  says: the runtime code holds the immutable signer 0x2e60c51e8c2713be881b1b570d05bd543ad8d558
  for:
  - action
- id: signer-eoa
  code: '0x2e60c51e8c2713be881b1b570d05bd543ad8d558'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
- id: sale
  call: '0x2b8a29ae7b7f57055b19b43354064d5c646a2678'
  fn: saleIsActive()(bool)
  is: 'true'
  says: the sale is open at the block
  for:
  - what
- id: supply
  call: '0x2b8a29ae7b7f57055b19b43354064d5c646a2678'
  fn: totalSupply(uint256)(uint256)
  args:
  - '1'
  is: '0'
  says: no pass has been minted
  for:
  - what
- id: "who-sends"
  source: "0x2b8a29ae7b7f57055b19b43354064d5c646a2678"
  file: "contracts/hounds.Sol"
  line: 48
  has: "bytes32 digest = keccak256(abi.encode(1, msg.sender));"
  says: "mint acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-2b8a29ae, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ChainHoundsOGPass (verified): coupon mints need a signature from a signer set once at deployment
    with no setter (the owner''s own address, no code, nonce 51); the owner still mints the 50 team passes without
    a coupon. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice: the signer must move its account to code;
    dormant: the sale is open but no pass was ever minted). Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs a coupon recovered by ecrecover against immutable _adminSigner (hounds.Sol:24,33,42-44); signer has no code, sale active, supply 0 at the block"
  claims: "be26b4fb4d7b22883557acf76457d03af1e061344ff7803db92f3e27feed2acb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the pass; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "a52d69ec332fa6d7ee3346769bce48598d2e4f2cbea647c73a50d540aaf575b2"
related: []
---

## What happens

The pass mints to a buyer only with a coupon that the signer fixed at deployment signs with ECDSA. If that account takes real code, every coupon fails. Buyers cannot make it vouch; an EIP-7702 delegation keeps working. The sale is open and no pass has been minted.

## Evidence

- [verifyCoupon](https://etherscan.io/address/0x2b8a29ae7b7f57055b19b43354064d5c646a2678#code) compares the recovered address with an immutable signer that no function changes.

## Reviewer notes

### Mechanism

mint (lines 47-57) hashes (1, msg.sender), requires an externally owned caller, an active sale and supply room, then verifyCoupon (lines 41-45) recovers the coupon with ecrecover and compares it with _adminSigner, an immutable set in the constructor (lines 24, 32-34). The runtime code holds that immutable as 0x2e60c51e8c2713be881b1b570d05bd543ad8d558, the same account as owner(), an account without code and nonce 51 at the block. No function writes the signer; the owner can only toggle the sale, change sale details, set the URI and teamMint up to 50 passes without a coupon. At the block saleIsActive is true and totalSupply(1) is 0. Amended text: buyers send the key's signature and lose the pass when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a second path for buyers: teamMint (lines 59-64) is owner-only and mints the 50 team passes without a coupon; buyers have no path without a coupon.
- Ruled out: an ERC-1271 path for a signer with code: verifyCoupon has none (lines 41-45).
- Ruled out: a proxy or upgrade: the tool read no proxy slots and no DELEGATECALL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
