---
id: cnpr-836b4d9c-rotate-signer-before-migrating
format: 2
title: CNP Rookies coupon signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop if the coupon key's account takes real code; the owner or admin can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x836b4d9c0f01275a28085acef53ac30460f58242'
  name: CNPR
  code: verified
  code_url: https://etherscan.io/address/0x836b4d9c0f01275a28085acef53ac30460f58242#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa1561815235ae1bfa17d1d7606f68a2ddfc559a7'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 49
impact: liveness
action: Replace the coupon signer with setAdminSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x836b4d9c0f01275a28085acef53ac30460f58242'
  file: contracts/CNPR.sol
  line: 13
  has: contract CNPR is CNPRadmin
  says: the verified contract is named CNPR
  for:
  - name
- id: ecdsa
  source: '0x836b4d9c0f01275a28085acef53ac30460f58242'
  file: contracts/lib/CouponSet.sol
  lines:
  - 40
  - 42
  has: return signer == _adminSigner;
  says: the coupon is recovered with ecrecover and must equal the stored admin signer
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0x836b4d9c0f01275a28085acef53ac30460f58242'
  file: contracts/CNPR.sol
  lines:
  - 34
  - 44
  has: adminSigner
  says: presaleMint requires the PreSale phase and a coupon of adminSigner
  for:
  - what
- id: burnmint
  source: '0x836b4d9c0f01275a28085acef53ac30460f58242'
  file: contracts/CNPR.sol
  lines:
  - 70
  - 80
  has: adminSigner
  says: burnMint requires the BurnMint phase and a coupon of adminSigner
  for:
  - what
- id: rotate
  source: '0x836b4d9c0f01275a28085acef53ac30460f58242'
  file: contracts/CNPRadmin.sol
  lines:
  - 64
  - 67
  has: function setAdminSigner(address _adminSigner) external onlyAdmin
  says: setAdminSigner replaces the stored signer, under onlyAdmin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyadmin
  source: '0x836b4d9c0f01275a28085acef53ac30460f58242'
  file: contracts/CNPRadmin.sol
  lines:
  - 15
  - 21
  has: owner() == _msgSender() || admin == _msgSender()
  says: onlyAdmin admits the owner or the admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setphase
  source: '0x836b4d9c0f01275a28085acef53ac30460f58242'
  file: contracts/CNPRadmin.sol
  lines:
  - 74
  - 76
  has: function setPhase(SalePhase _phase) external onlyAdmin
  says: the owner or admin can set the sale phase
  for:
  - evidence-2
  - what
- id: adminmint
  source: '0x836b4d9c0f01275a28085acef53ac30460f58242'
  file: contracts/CNPR.sol
  lines:
  - 122
  - 124
  has: onlyAdmin
  says: adminMint mints without a signature for the owner or admin
  for:
  - what
- id: locked
  source: '0x836b4d9c0f01275a28085acef53ac30460f58242'
  file: contracts/CNPRcore.sol
  lines:
  - 18
  - 22
  has: Locked,
  says: phase 0 is Locked
  for:
  - what
- id: phase
  call: '0x836b4d9c0f01275a28085acef53ac30460f58242'
  fn: phase()(uint8)
  args: []
  is: '0'
  says: the sale phase is Locked at the block
  for:
  - what
- id: signer
  call: '0x836b4d9c0f01275a28085acef53ac30460f58242'
  fn: adminSigner()(address)
  args: []
  is: '0xd99879bfaf4d6c3d349924d43f6bf64a2b930953'
  says: the stored coupon signer
  for:
  - action
- id: signercode
  code: '0xd99879bfaf4d6c3d349924d43f6bf64a2b930953'
  is: empty
  says: the coupon signer has no code at the block
  for:
  - what
- id: owner
  call: '0x836b4d9c0f01275a28085acef53ac30460f58242'
  fn: owner()(address)
  args: []
  is: '0xa1561815235ae1bfa17d1d7606f68a2ddfc559a7'
  says: the owner, who can call onlyAdmin functions
  for:
  - justification
  - what
- id: ownernonce
  nonce: '0xa1561815235ae1bfa17d1d7606f68a2ddfc559a7'
  min: 38
  says: the owner is an account that has sent transactions
  for:
  - what
- id: adminaddr
  call: '0x836b4d9c0f01275a28085acef53ac30460f58242'
  fn: admin()(address)
  args: []
  is: '0x38cec7c07a83e4187c293f2294da3682fca0729f'
  says: the admin, who can also call onlyAdmin functions
  for:
  - what
- id: withdraw
  source: '0x836b4d9c0f01275a28085acef53ac30460f58242'
  file: contracts/CNPRadmin.sol
  lines:
  - 40
  - 41
  has: function withdraw() external onlyAdmin
  says: the owner or admin withdraws the contract's ETH
  for:
  - whose
- id: emergency
  source: '0x836b4d9c0f01275a28085acef53ac30460f58242'
  file: contracts/CNPRadmin.sol
  line: 30
  has: function emergencyWithdraw(address _recipient) external onlyOwner
  says: the owner can send the balance anywhere
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x836b4d9c0f01275a28085acef53ac30460f58242'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-836b4d9c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CNPR: presale and burn mints need the stored adminSigner; dormant (phase Locked, setPhase reopens);
    owner or admin can setAdminSigner. PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CNPR: signed mints need stored adminSigner; dormant (phase 0, setPhase reopens); owner/admin can setAdminSigner. Checks back each part. PQ-17 INFORMATIONAL."
  claims: "fa7c54c0718c93c3d77cd4ad22c93b15f647c19589e2e265f6738439acb5a5fa"
- who: "skylenet:T-01a26367-058b-7167-81c3-51dffd5c23e5, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: coupons recover by ecrecover to the stored signer (ecdsa) replaceable by owner or admin (rotate, onlyadmin); the signed mints are dormant (phase 0) and reopenable (setphase); the signer holds no code (signercode)"
  claims: "fa7c54c0718c93c3d77cd4ad22c93b15f647c19589e2e265f6738439acb5a5fa"
related: []
---

## What happens

Presale and burn mints of this NFT need a coupon signed with ECDSA by a stored signer key. If that signer's account takes real code, coupons stop verifying; an EIP-7702 delegation still works. Both mints are locked at this block; the owner or admin can reopen them, replace the key or mint directly.

## Evidence

- [_isVerifiedCoupon](https://etherscan.io/address/0x836b4d9c0f01275a28085acef53ac30460f58242#code) recovers the coupon with ecrecover and compares it with the stored adminSigner.
- [setAdminSigner](https://etherscan.io/address/0x836b4d9c0f01275a28085acef53ac30460f58242#code) lets the owner or the admin replace the signer; setPhase reopens the mints.

## Reviewer notes

### Mechanism

presaleMint (CNPR.sol 29-56) and burnMint (65-112) require the sale phase (PreSale or BurnMint) and CouponSet._isVerifiedCoupon, which hashes (type, allotted, index, msg.sender), recovers it with ecrecover (CouponSet.sol 40) and returns signer == adminSigner (42). adminSigner is stored (CNPRcore 35) and setAdminSigner (CNPRadmin 64-67) replaces it, callable under onlyAdmin by owner() or admin (15-21). At the block phase is 0 (Locked), so both signed mints are dormant; setPhase (74-76, onlyAdmin) reopens them. adminMint (CNPR 122-145) mints without any signature for owner or admin. adminSigner 0xd998...0953 has no code and nonce 0; owner 0xa156...59a7 is an EOA with nonce 38; admin 0x38ce...729f is an EOA with nonce 0. The contract holds no ETH; withdraw and emergencyWithdraw send its balance on owner or admin calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _isVerifiedCoupon has only ecrecover (CouponSet.sol 40-42).
- Ruled out: the minter moving to code: the minter is msg.sender, bound into the digest, and is never recovered.
- Ruled out: a gas-fixed recovery: ecrecover is the Solidity builtin with all gas forwarded; no replays are listed.
- Ruled out: path closed for good: phase is Locked but setPhase lets a live owner or admin reopen it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
