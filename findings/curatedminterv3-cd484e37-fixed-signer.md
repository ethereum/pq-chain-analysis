---
id: curatedminterv3-cd484e37-fixed-signer
format: 2
title: Mirage minter refuses coupons if its fixed signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, members lose the early mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  name: curatedMinterV3
  label: 'Mirage Gallery: Curated Minter V3'
  code: verified
  code_url: https://etherscan.io/address/0xcd484e37931f62013e6bd47fda62c21480248b47#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4a462cbf4902a8d26bf2c6931f12260d8fcec69e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the coupon key's account free of real code while coupons are used, or move drops to allotments or a
  new minter.
evidence_level: source
checks:
- id: recover
  source: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  file: curatedMinterV3.sol
  line: 442
  has: address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);
  says: a coupon is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  file: curatedMinterV3.sol
  line: 444
  has: return signer == adminSigner;
  says: the recovered address must equal adminSigner
  for:
  - evidence-1
  - justification
  - what
- id: digest
  source: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  file: curatedMinterV3.sol
  lines:
  - 577
  - 578
  has: require(_isVerifiedCoupon(digest, coupon), "Invalid coupon");
  says: the member coupon mint requires a valid coupon
  for:
  - what
- id: fixed
  source: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  file: curatedMinterV3.sol
  line: 408
  has: address private immutable adminSigner;
  says: adminSigner is immutable, fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: assign
  source: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  file: curatedMinterV3.sol
  line: 416
  has: adminSigner = _adminSigner;
  says: adminSigner is set in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: imm
  bytecode: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  has: 7f0000000000000000000000001539330800eb03c4da74cdd25c5dad03a7ec3623
  says: the runtime code embeds the immutable signer 0x1539…3623
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0x1539330800eb03c4da74cdd25c5dad03a7ec3623'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer-nonce
  nonce: '0x1539330800eb03c4da74cdd25c5dad03a7ec3623'
  is: 0
  says: the signer account has sent no transaction
  for:
  - evidence-2
- id: toggle
  source: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  file: curatedMinterV3.sol
  lines:
  - 525
  - 526
  has: usingCoupons[_projectId] = !usingCoupons[_projectId];
  says: the owner switches coupons on or off per drop
  for:
  - what
- id: alt
  source: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  file: curatedMinterV3.sol
  line: 531
  has: require(!usingCoupons[_projectId], "Not a valid minting function for this drop");
  says: earlyIntelligentPurchase mints without a coupon when coupons are off
  for:
  - action
  - justification
- id: allot
  source: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  file: curatedMinterV3.sol
  line: 447
  has: function setIntelAllotment(uint256 _projectID, address[] memory _addresses, uint256[] memory allotments)
    public onlyOwner
  says: the owner sets per-member allotments for coupon-free mints
  for:
  - action
- id: owner
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: owner()(address)
  is: '0x4a462cbf4902a8d26bf2c6931f12260d8fcec69e'
  says: the owner at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x4a462cbf4902a8d26bf2c6931f12260d8fcec69e'
  min: 174
  says: the owner account has sent transactions
  for:
  - what
- id: whitelisted
  call: '0xb7ec7bbd2d2193b47027247fc666fb342d23c4b5'
  fn: isMintWhitelisted(address)(bool)
  args:
  - '0xcd484e37931f62013e6bd47fda62c21480248b47'
  is: true
  says: the curated NFT contract still lets this minter mint
  for:
  - what
- id: r-coupon-fn
  source: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  file: curatedMinterV3.sol
  line: 565
  has: require(usingCoupons[_projectId], "Not a valid minting function for this drop");
  says: the coupon mint runs only for drops with coupons switched on
  for:
  - what
- id: r-projects
  call: '0xb7ec7bbd2d2193b47027247fc666fb342d23c4b5'
  fn: nextProjectId()(uint256)
  is: 31
  says: the curated contract has projects 0 to 30
  for:
  - what
- id: r-coupons-off-0
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 0
  is: false
  says: coupons are off for drop 0
  for:
  - what
- id: r-coupons-off-1
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 1
  is: false
  says: coupons are off for drop 1
  for:
  - what
- id: r-coupons-off-2
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 2
  is: false
  says: coupons are off for drop 2
  for:
  - what
- id: r-coupons-off-3
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 3
  is: false
  says: coupons are off for drop 3
  for:
  - what
- id: r-coupons-off-4
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 4
  is: false
  says: coupons are off for drop 4
  for:
  - what
- id: r-coupons-off-5
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 5
  is: false
  says: coupons are off for drop 5
  for:
  - what
- id: r-coupons-off-6
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 6
  is: false
  says: coupons are off for drop 6
  for:
  - what
- id: r-coupons-off-7
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 7
  is: false
  says: coupons are off for drop 7
  for:
  - what
- id: r-coupons-off-8
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 8
  is: false
  says: coupons are off for drop 8
  for:
  - what
- id: r-coupons-off-9
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 9
  is: false
  says: coupons are off for drop 9
  for:
  - what
- id: r-coupons-off-10
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 10
  is: false
  says: coupons are off for drop 10
  for:
  - what
- id: r-coupons-off-11
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 11
  is: false
  says: coupons are off for drop 11
  for:
  - what
- id: r-coupons-off-12
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 12
  is: false
  says: coupons are off for drop 12
  for:
  - what
- id: r-coupons-off-13
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 13
  is: false
  says: coupons are off for drop 13
  for:
  - what
- id: r-coupons-off-14
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 14
  is: false
  says: coupons are off for drop 14
  for:
  - what
- id: r-coupons-off-15
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 15
  is: false
  says: coupons are off for drop 15
  for:
  - what
- id: r-coupons-off-16
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 16
  is: false
  says: coupons are off for drop 16
  for:
  - what
- id: r-coupons-off-17
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 17
  is: false
  says: coupons are off for drop 17
  for:
  - what
- id: r-coupons-off-18
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 18
  is: false
  says: coupons are off for drop 18
  for:
  - what
- id: r-coupons-off-19
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 19
  is: false
  says: coupons are off for drop 19
  for:
  - what
- id: r-coupons-off-20
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 20
  is: false
  says: coupons are off for drop 20
  for:
  - what
- id: r-coupons-off-21
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 21
  is: false
  says: coupons are off for drop 21
  for:
  - what
- id: r-coupons-off-22
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 22
  is: false
  says: coupons are off for drop 22
  for:
  - what
- id: r-coupons-off-23
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 23
  is: false
  says: coupons are off for drop 23
  for:
  - what
- id: r-coupons-off-24
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 24
  is: false
  says: coupons are off for drop 24
  for:
  - what
- id: r-coupons-off-25
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 25
  is: false
  says: coupons are off for drop 25
  for:
  - what
- id: r-coupons-off-26
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 26
  is: false
  says: coupons are off for drop 26
  for:
  - what
- id: r-coupons-off-27
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 27
  is: false
  says: coupons are off for drop 27
  for:
  - what
- id: r-coupons-off-28
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 28
  is: false
  says: coupons are off for drop 28
  for:
  - what
- id: r-coupons-off-29
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 29
  is: false
  says: coupons are off for drop 29
  for:
  - what
- id: r-coupons-off-30
  call: '0xcd484e37931f62013e6bd47fda62c21480248b47'
  fn: usingCoupons(uint256)(bool)
  args:
  - 30
  is: false
  says: coupons are off for drop 30
  for:
  - what
- id: "who-sends"
  source: "0xcd484e37931f62013e6bd47fda62c21480248b47"
  file: "curatedMinterV3.sol"
  line: 567
  has: "require(msg.sender == tx.origin, \"Reverting, Method can only be called directly by user.\");"
  says: "earlyIntelligentCouponPurchase acts for its sender: members send it with the signature"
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
- who: r-cd484e37, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: no drop uses coupons at the block (usingCoupons false for all 31 projects, 0 calls in
    90 days); the card should say the coupon path is dormant and only the live owner could switch it back on; what-3:
    every drop is already on allotment mints; say coupons are off everywhere rather than that the owner ''can still
    switch'' a drop (the card was edited after this answer)'
- who: reader-22, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Mirage Gallery CuratedMinterV3 (verified): coupon mints need a signature recovered to the immutable
    adminSigner 0x1539...3623 (no code, nonce 0), no setter, no ERC-1271. Re-rated MEDIUM to INFORMATIONAL, PQ-17
    (a migration notice). The refuter''s objection was accepted: coupons are off for all 31 drops at the block (usingCoupons
    read for projects 0-30), so the third sentence now says the coupon path is dormant and only the live owner could
    switch it back on; its 33 checks were added from the refuter''s answer.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mirage Gallery CuratedMinterV3 (verified): coupon mints need a signature recovered to the immutable adminSigner 0x1539...3623 (no code, nonce 0), no setter, no ERC-1271. Re-rated MEDIUM to INFORMAT..."
  claims: "c7268e2fb9d140dcb104301d25263c37753039128260fcf027129353d168634d"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable signer tied by source and runtime-bytecode checks, codeless; coupons off for all 31 drops, owner reopens (checked); mints only; INFORMATIONAL and third-party hold"
  claims: "6946590dcbbe1527911cfe2945a71f8d03e49da4c17219520baf0fd38696b596"
related: []
---

## What happens

Members of Mirage Gallery mint early through coupons that one signer key, fixed at deployment, signs with ECDSA. If that key's account takes real code, coupon mints fail. Members cannot make it vouch. Coupons are off for all 31 drops; only the live owner could switch them back on.

## Evidence

- The [verified source](https://etherscan.io/address/0xcd484e37931f62013e6bd47fda62c21480248b47#code) recovers each coupon with ecrecover and accepts it only from adminSigner, an immutable set at deployment.
- The [signer key](https://etherscan.io/address/0x1539330800eb03c4da74cdd25c5dad03a7ec3623) has no code and has sent no transaction.

## Reviewer notes

### Mechanism

earlyIntelligentCouponPurchase (lines 563-601) builds digest keccak256(abi.encode(requester, "member")) and calls _isVerifiedCoupon (lines 441-445), which runs ecrecover and returns signer == adminSigner. adminSigner is a private immutable (line 408) assigned once in the constructor (line 416); no function writes it, and the contract is not a proxy. The runtime code embeds it as 0x1539330800eb03c4da74cdd25c5dad03a7ec3623, an account with no code and nonce 0 at the block. The owner (an account with 174 transactions) can flip usingCoupons per drop (enableCoupons, lines 525-527) and set allotments (setIntelAllotment, lines 447-451); earlyIntelligentPurchase (lines 529-561) then mints without a coupon. The curated NFT contract 0xb7ec7bbd2d2193b47027247fc666fb342d23c4b5 still whitelists this minter (isMintWhitelisted true). Payments are split out in the same call, so the minter holds no ETH. Amended text: members need the key's signature and lose the early mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: _isVerifiedCoupon has none (lines 441-445).
- Ruled out: a setter for adminSigner: it is immutable (line 408), assigned only in the constructor (line 416); the code holds no DELEGATECALL, so no upgrade.
- Ruled out: a signature another party relied on (rated issue): a coupon only grants a mint in the same call that checks it; nothing is paid or delivered against it beforehand.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover, which forwards all gas.
- Ruled out: path closed: the curated contract still whitelists this minter at the block; which drops have coupons on was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
