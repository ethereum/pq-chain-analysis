---
id: liquiditypool-2506cb86-rotate-signer-before-migrating
format: 2
title: Staking pool's signed claims and batch payouts stop if a key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the second owner's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2506cb864df6336d93a87c4af2b644fd61cf4d81'
  name: LiquidityPool
  code: verified
  code_url: https://etherscan.io/address/0x2506cb864df6336d93a87c4af2b644fd61cf4d81#code
  copies: 1
  upgradeable: 'no'
  admin: '0x82f18677b93c526f02129c34edba7066dd8d9cae'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move ownership with transferOwnership and replace the second owner with setSecondOwner before either account
  takes real code.
evidence_level: source
checks:
- id: recover2nd
  source: '0x2506cb864df6336d93a87c4af2b644fd61cf4d81'
  file: contracts/LiquidityPool.sol
  line: 316
  has: ethSignedMessageHash.recover(_signature) == secondOwner,
  says: a reward claim needs a signature that recovers to the stored second owner
  for:
  - evidence-1
  - justification
  - what
- id: notpaused
  source: '0x2506cb864df6336d93a87c4af2b644fd61cf4d81'
  file: contracts/LiquidityPool.sol
  line: 302
  has: external nonReentrant whenNotPaused {
  says: requestRewardClaim runs only while the pool is not paused
  for:
  - what
- id: batch
  source: '0x2506cb864df6336d93a87c4af2b644fd61cf4d81'
  file: contracts/LiquidityPool.sol
  line: 461
  has: require(signer1 == owner() && signer2 == secondOwner, "Invalid signatures");
  says: batch payouts need ECDSA signatures of the owner and the second owner
  for:
  - notes
- id: direct
  source: '0x2506cb864df6336d93a87c4af2b644fd61cf4d81'
  file: contracts/LiquidityPool.sol
  line: 366
  has: function processRewardClaim(address _user) external nonReentrant onlyOwner {
  says: the owner can pay a reward claim by a direct call without a signature
  for:
  - notes
- id: setter
  source: '0x2506cb864df6336d93a87c4af2b644fd61cf4d81'
  file: contracts/LiquidityPool.sol
  lines:
  - 423
  - 428
  has: function setSecondOwner(address _newSecondOwner) external onlyOwner {
  says: the owner can replace the second owner key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unpause
  source: '0x2506cb864df6336d93a87c4af2b644fd61cf4d81'
  file: contracts/LiquidityPool.sol
  line: 243
  has: function unpause() external onlyOwner {
  says: the owner can lift the pause
  for:
  - notes
- id: usdt
  call: '0x2506cb864df6336d93a87c4af2b644fd61cf4d81'
  fn: usdt()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the pool's token is USDT
  for:
  - what
- id: owner
  call: '0x2506cb864df6336d93a87c4af2b644fd61cf4d81'
  fn: owner()(address)
  is: '0x82f18677b93c526f02129c34edba7066dd8d9cae'
  says: the owner that can replace the second owner
  for:
  - action
  - evidence-2
  - justification
- id: second
  call: '0x2506cb864df6336d93a87c4af2b644fd61cf4d81'
  fn: secondOwner()(address)
  is: '0xd8424ee7cc2520f7dae828f84f99f53ac0dd6734'
  says: the stored second owner key that signs reward claims
  for:
  - action
  - what
- id: ownercode
  code: '0x82f18677b93c526f02129c34edba7066dd8d9cae'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: secondcode
  code: '0xd8424ee7cc2520f7dae828f84f99f53ac0dd6734'
  is: empty
  says: the second owner is an account without code
  for:
  - notes
- id: ownernonce
  nonce: '0x82f18677b93c526f02129c34edba7066dd8d9cae'
  is: 715
  says: the owner has sent 715 transactions, a live key
  for:
  - justification
- id: paused
  call: '0x2506cb864df6336d93a87c4af2b644fd61cf4d81'
  fn: paused()(bool)
  is: true
  says: the pool is paused at the block
  for:
  - what
- id: balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2506cb864df6336d93a87c4af2b644fd61cf4d81'
  is: 1797232
  says: the pool holds 1,797,232 USDT base units, about 1.80 USDT
  for:
  - what
- id: batchsig
  source: '0x2506cb864df6336d93a87c4af2b644fd61cf4d81'
  file: contracts/LiquidityPool.sol
  line: 461
  has: require(signer1 == owner() && signer2 == secondOwner, "Invalid signatures");
  says: batch payouts need ECDSA signatures of the owner and the second owner
  for:
  - what
- id: batchnonce
  call: '0x2506cb864df6336d93a87c4af2b644fd61cf4d81'
  fn: batchNonce()(uint256)
  is: 291
  says: 291 batch payouts have passed the two-signature check
  for:
  - what
- id: direct-w
  source: '0x2506cb864df6336d93a87c4af2b644fd61cf4d81'
  file: contracts/LiquidityPool.sol
  line: 181
  has: function processWithdrawal(address _user) external nonReentrant onlyOwner {
  says: the owner can pay a withdrawal directly
  for:
  - what
- id: direct-r
  source: '0x2506cb864df6336d93a87c4af2b644fd61cf4d81'
  file: contracts/LiquidityPool.sol
  line: 366
  has: function processRewardClaim(address _user) external nonReentrant onlyOwner {
  says: the owner alone pays a filed reward request
  for:
  - what
- id: transfer-own
  source: '0x2506cb864df6336d93a87c4af2b644fd61cf4d81'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 69
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to a new key
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2506cb86, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/title: the second owner''s ECDSA signature also gates batchProcessWithdrawals and batchProcessRewardClaims
    (lines 456-519, batchNonce 291); the card should say batch payouts stop too, while the owner can still pay each
    request directly; action: the owner''s key is also recovered by ECDSA for every batch (line 461); the card should
    tell the owner to transferOwnership to a new key, as well as replacing the second owner, before either account
    moves to real code (the card was edited after this answer)'
- who: reader-51, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a PQ-17 migration notice, INFORMATIONAL, with the reader''s corrections. The verified USDT
    LiquidityPool 0x2506cb86 files reward claims only with an ECDSA signature from its stored second owner (line
    316), and pays batches only when both the owner and the second owner sign (line 461; 291 batches so far); the
    owner can replace the second owner with setSecondOwner and move ownership with transferOwnership, and can still
    pay each request directly (processWithdrawal, processRewardClaim). The pool is paused and holds about 1.80 USDT.
    The refuter objected that the card covered only reward claims and only the second owner''s key; the reader added
    the refuter''s checks and rewrote the title, What happens and action to cover batch payouts and the owner''s
    key. PQ-15 ruled out because the owner approves every payment.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requestRewardClaim requires recover == secondOwner (LiquidityPool.sol:316), batches need owner+secondOwner (:461); setSecondOwner (:423) and transferOwnership rotate; node reads match"
  claims: "2e1e19a6322dc764b043778c97267afa69c85a9a6029de9ca7ec112b755c4b27"
related: []
---

## What happens

This USDT pool files reward claims signed by its second owner and pays batches signed by both the owner and the second owner, with ECDSA. If either key's account takes real code, those stop until it is replaced; the owner can still pay each request directly. It is paused and holds about 1.80 USDT.

## Evidence

- [requestRewardClaim](https://etherscan.io/address/0x2506cb864df6336d93a87c4af2b644fd61cf4d81#code) requires the recovered signer to equal the stored second owner.
- [setSecondOwner](https://etherscan.io/address/0x2506cb864df6336d93a87c4af2b644fd61cf4d81#code) lets the owner replace that key; the owner is an account without code.

## Reviewer notes

### Mechanism

requestRewardClaim (LiquidityPool.sol, lines 298-338, whenNotPaused) hashes the caller, amount, nonce and pool address, recovers the signature with ECDSA and requires it to equal secondOwner (line 316), then records a claim that the owner pays with processRewardClaim (line 366, onlyOwner, no signature) or batchProcessRewardClaims. The batch payouts (lines 456-519) recover two signatures and require the owner and secondOwner (line 461); if either account takes real code the batch paths fail, but the owner can still pay each request by a direct call (processWithdrawal line 181, processRewardClaim line 366). setSecondOwner (lines 423-429, onlyOwner) replaces the reward signer. At block 26,438,999: owner 0x82f1...9cae and secondOwner 0xd842...6734 are accounts without code (owner nonce 715); paused() is true, so requestRewardClaim is closed until the owner calls unpause (line 243); batchNonce is 291; the pool holds 1,797,232 USDT base units (about 1.80 USDT).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a second owner with code: the comparison at line 316 and line 461 is a plain address equality after ECDSA recovery, with no other branch.
- Ruled out: A rated voucher finding (signature checked after others relied on it): a reward signature is checked when the user files the claim, and payment still needs the owner, who can also replace the signer at any time, so a migration notice fits.
- Ruled out: The owner's own signature in the batch paths: the owner can still pay each request by a direct onlyOwner call (lines 181 and 366), so the owner loses only the batch shortcut.
- Ruled out: Path closed for good: the pool is paused, but the owner is a live account without code (nonce 715) and can unpause (line 243).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
