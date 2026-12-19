---
id: rickhead-d216b6fd-rotate-signer-before-migrating
format: 2
title: RickHead coupon mints stop if its coupon signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the ticket contract's owner can take over and replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd216b6fdb4518548f8c7bb6da7dbd46266900724'
  name: RickHead
  label: 'RickHead: DDC Token'
  code: verified
  code_url: https://etherscan.io/address/0xd216b6fdb4518548f8c7bb6da7dbd46266900724#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
value:
  usd: 541
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new coupon signer with setAdminSigner before its account moves to real code; first move ownership
  out of the ticket contract.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd216b6fdb4518548f8c7bb6da7dbd46266900724'
  file: RickHead.sol
  line: 1609
  has: address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);
  says: the coupon is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd216b6fdb4518548f8c7bb6da7dbd46266900724'
  file: RickHead.sol
  line: 1611
  has: return signer == _adminSigner;
  says: the coupon is accepted only if it recovers to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: private
  source: '0xd216b6fdb4518548f8c7bb6da7dbd46266900724'
  file: RickHead.sol
  lines:
  - 1497
  - 1501
  has: abi.encode(CouponType.Private, msg.sender)
  says: a private-sale mint needs a coupon
  for:
  - what
- id: presale
  source: '0xd216b6fdb4518548f8c7bb6da7dbd46266900724'
  file: RickHead.sol
  lines:
  - 1510
  - 1514
  has: abi.encode(CouponType.Presale, msg.sender)
  says: a presale mint needs a coupon
  for:
  - what
- id: free
  source: '0xd216b6fdb4518548f8c7bb6da7dbd46266900724'
  file: RickHead.sol
  lines:
  - 1583
  - 1586
  has: abi.encode(CouponType.FreeMint, msg.sender)
  says: a free mint needs a coupon
  for:
  - what
- id: rotate
  source: '0xd216b6fdb4518548f8c7bb6da7dbd46266900724'
  file: RickHead.sol
  lines:
  - 1624
  - 1625
  has: function setAdminSigner(address _newAdminSigner) public onlyOwner() returns(address) {
  says: the owner replaces the signer with setAdminSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd216b6fdb4518548f8c7bb6da7dbd46266900724'
  fn: getAdminSigner()(address)
  is: '0xccad13a51947ce87a4f4b3d2e226caebe5e6da40'
  says: the stored coupon signer at the block
  for:
  - what
- id: signer-code
  code: '0xccad13a51947ce87a4f4b3d2e226caebe5e6da40'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xccad13a51947ce87a4f4b3d2e226caebe5e6da40'
  is: 0
  says: the signer has never sent a transaction; it signs off chain
  for:
  - notes
- id: owner
  call: '0xd216b6fdb4518548f8c7bb6da7dbd46266900724'
  fn: owner()(address)
  is: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
  says: the owner is the ticket contract
  for:
  - action
  - evidence-2
- id: rht-no-setter
  selector: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
  fn: setAdminSigner(address)
  absent: true
  says: the ticket contract has no setAdminSigner function of its own
  for:
  - action
- id: rht-slot
  storage: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
  slot: 11
  is: '0x000000d216b6fdb4518548f8c7bb6da7dbd462669007240002c68af0bb140000'
  says: the ticket contract stores the RickHead address in slot 11 at byte offset 9
  for:
  - action
  - evidence-2
- id: handover-code
  bytecode: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
  has: 600b60099054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1663f2fde38b
  says: the ticket contract loads the address from slot 11, offset 9, and calls transferOwnership on it
  for:
  - action
  - evidence-2
- id: handover
  call: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
  data: '0x5e0362cb0000000000000000000000003fda6ddbce8d7826560beb152c215d1b5134f494'
  from: '0x3fda6ddbce8d7826560beb152c215d1b5134f494'
  is: 0x
  says: the ticket contract's owner can call transferDopDudeOwnership, which hands over RickHead's ownership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rht-owner
  call: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
  fn: owner()(address)
  is: '0x3fda6ddbce8d7826560beb152c215d1b5134f494'
  says: the ticket contract's owner
  for:
  - evidence-2
  - justification
- id: rht-owner-code
  code: '0x3fda6ddbce8d7826560beb152c215d1b5134f494'
  is: empty
  says: the ticket contract's owner is an account without code
  for:
  - justification
- id: rht-owner-nonce
  nonce: '0x3fda6ddbce8d7826560beb152c215d1b5134f494'
  is: 47
  says: the ticket contract's owner has sent transactions
  for:
  - notes
- id: phase
  call: '0xd216b6fdb4518548f8c7bb6da7dbd46266900724'
  fn: phase()(uint8)
  is: 1
  says: the sale is in its private phase
  for:
  - what
- id: paused
  call: '0xd216b6fdb4518548f8c7bb6da7dbd46266900724'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: cap
  call: '0xd216b6fdb4518548f8c7bb6da7dbd46266900724'
  fn: remainingPrivateSupply()(uint256)
  is: 0
  says: the private-sale cap is reached
  for:
  - what
- id: setphase
  source: '0xd216b6fdb4518548f8c7bb6da7dbd46266900724'
  file: RickHead.sol
  lines:
  - 1388
  - 1391
  has: onlyOwner
  says: the owner changes the phase
  for:
  - notes
- id: withdraw
  source: '0xd216b6fdb4518548f8c7bb6da7dbd46266900724'
  file: RickHead.sol
  lines:
  - 1702
  - 1704
  has: payable(msg.sender).transfer(balance);
  says: only the owner withdraws the contract's ETH, the mint proceeds
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd216b6fdb4518548f8c7bb6da7dbd46266900724'
  is: 300000000000000000
  says: the contract holds 0.3 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d216b6fd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: the owner at the block is the ticket contract, which cannot call setAdminSigner;
    it should say the ticket contract''s owner can take ownership and set a new signer first. (the card was edited
    after this answer)'
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RickHead coupon mints accept only one stored ECDSA signer; setAdminSigner replaces it. Migration
    notice PQ-17, INFORMATIONAL (re-rated from LOW). Refuter''s objection resolved: the owner is the ticket contract,
    which cannot call setAdminSigner, so the justification now says the ticket contract''s owner takes over (transferDopDudeOwnership)
    and then replaces the signer; the simulated rotate-call check was dropped.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _isVerifiedCoupon (RickHead.sol:1605-1612) accepts only _adminSigner for private, presale and free mints; setAdminSigner onlyOwner; owner chain, phase 1 and cap 0 match the node"
  claims: "92d8dba7b5e741e4495b3afeaf9aab22adba160703b4b9e3c4b1330c51531b7e"
related: []
---

## What happens

Private sale, presale and free mints need a coupon signed with ECDSA by one stored signer key. If that key's account takes real code, coupons fail until the owner sets a new signer; an EIP-7702 delegation keeps working. Today the sale is in its private phase with its cap reached.

## Evidence

- The [verified source](https://etherscan.io/address/0xd216b6fdb4518548f8c7bb6da7dbd46266900724#code) recovers each coupon with ecrecover and accepts it only from the stored signer.
- Its [owner](https://etherscan.io/address/0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa) is a ticket contract whose owner can hand over ownership; the new owner can call setAdminSigner.

## Reviewer notes

### Mechanism

mint (lines 1491-1542) checks a coupon in the Private and Presale phases, and freeMint (lines 1576-1599) in the Public phase. _isVerifiedCoupon (lines 1605-1612) runs ecrecover over keccak256(abi.encode(couponType, msg.sender)) and accepts only _adminSigner, 0xccad...da40 at the block. setAdminSigner (onlyOwner, lines 1624-1628) replaces it. The owner is the RickHead Ticket contract 0xc65c...62fa, which exposes no setAdminSigner or setPhase forwarder for RickHead; its function transferDopDudeOwnership (selector 0x5e0362cb, onlyOwner) loads the RickHead address from its slot 11 and calls transferOwnership on it. The ticket contract's owner is the EOA 0x3fda...f494 (nonce 47). At the block the phase is Private (1), not paused, mintPrice 0, remainingPrivateSupply 0, so a private coupon mint of one or more tokens reverts on the private cap; the owner can reopen coupon mints with setPhase or setMaxPrivateMints after taking ownership. The contract holds 0.3 ETH of mint proceeds that only the owner withdraws.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: _isVerifiedCoupon has none (lines 1605-1612).
- Ruled out: the signer key being unset or already code: getAdminSigner is 0xccad...da40, an account with no code and nonce 0 (it signs off chain; 75 recoveries of it up to block 15,647,136).
- Ruled out: the path being closed for good: the private cap blocks coupon mints today, but setPhase and setMaxPrivateMints (onlyOwner) reopen them and the ticket contract's owner, a live EOA, can hand RickHead's ownership to an account that calls them.
- Ruled out: a direct path without a signature: mint in the Public phase and batchFreeMint (owner) mint without a coupon, but private, presale and free mints have no other path.
- Ruled out: a rated issue that breaks by itself: ecrecover is called through Solidity's builtin with all gas, no fixed gas amount; no replay is listed for this code.
- Ruled out: withdraw sends the balance to the owner with a 2,300-gas transfer; that concerns the owner's account, not the coupon signer, and is not part of this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
