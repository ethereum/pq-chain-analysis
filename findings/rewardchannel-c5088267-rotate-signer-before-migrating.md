---
id: rewardchannel-c5088267-rotate-signer-before-migrating
format: 2
title: Reward channel owner must hand over ownership before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Vouchers stop working only if the owner account moves to real code; the owner can hand ownership
  to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5088267356bd817d40c6acfb12a747555a0afff'
  name: RewardChannel
  code: verified
  code_url: https://etherscan.io/address/0xc5088267356bd817d40c6acfb12a747555a0afff#code
  copies: 2
  family: 8cef165f5353322adb773d7820de56c6
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a key that stays an ordinary account before moving the owner account to real code,
  and reissue open vouchers.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc5088267356bd817d40c6acfb12a747555a0afff'
  file: RewardChannel.sol
  line: 144
  has: require(recoverSigner(message, signature) == _owner);
  says: a claim needs a signature that recovers to the stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: message
  source: '0xc5088267356bd817d40c6acfb12a747555a0afff'
  file: RewardChannel.sol
  line: 143
  has: bytes32 message = keccak256(msg.sender, amount, expired_block);
  says: the voucher covers the caller, the amount and an expiry block
  for:
  - action
  - evidence-1
  - what
- id: expiry
  source: '0xc5088267356bd817d40c6acfb12a747555a0afff'
  file: RewardChannel.sol
  line: 145
  has: require(block.number < expired_block);
  says: a voucher is refused after its expiry block
  for:
  - evidence-1
  - what
- id: pay
  source: '0xc5088267356bd817d40c6acfb12a747555a0afff'
  file: RewardChannel.sol
  lines:
  - 204
  - 210
  has: reward_token.transfer(_to, _amount);
  says: recorded claims are paid in the reward token
  for:
  - what
- id: rotate
  source: '0xc5088267356bd817d40c6acfb12a747555a0afff'
  file: RewardChannel.sol
  lines:
  - 102
  - 105
  has: _owner = newOwner;
  says: transferOwnership replaces the owner whose key signs vouchers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0xc5088267356bd817d40c6acfb12a747555a0afff'
  file: RewardChannel.sol
  line: 98
  has: require(_owner == msg.sender);
  says: owner functions check the caller, not a signature
  for:
  - evidence-2
  - justification
- id: owner
  storage: '0xc5088267356bd817d40c6acfb12a747555a0afff'
  slot: '0x0'
  is: '0x000000000000000000000000812d5b471dd0e2dde1ef496ccf739fa726138fd6'
  says: the stored owner
  for:
  - justification
- id: owner-eoa
  code: '0x812d5b471dd0e2dde1ef496ccf739fa726138fd6'
  is: empty
  says: the owner account has no code, so its key still signs today
  for:
  - justification
- id: owner-nonce
  nonce: '0x812d5b471dd0e2dde1ef496ccf739fa726138fd6'
  is: 249
  says: the owner account has sent transactions
  for:
  - justification
- id: token
  storage: '0xc5088267356bd817d40c6acfb12a747555a0afff'
  slot: '0x1'
  is: '0x000000000000000000000000364a7381a5b378ced7ab33d1cdf6ff1bf162bfd6'
  says: the stored reward token
  for:
  - what
- id: symbol
  call: '0x364a7381a5b378ced7ab33d1cdf6ff1bf162bfd6'
  fn: symbol()(string)
  args: []
  is: TGX
  says: the reward token's symbol
  for:
  - what
- id: balance
  call: '0x364a7381a5b378ced7ab33d1cdf6ff1bf162bfd6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc5088267356bd817d40c6acfb12a747555a0afff'
  is: '417997200000000000000000000'
  says: the reward tokens this contract holds
  for:
  - what
- id: history-len
  storage: '0xc5088267356bd817d40c6acfb12a747555a0afff'
  slot: '0x2'
  is: 2
  says: claimHistory holds two recorded vouchers
  for:
  - what
- id: exp-0
  storage: '0xc5088267356bd817d40c6acfb12a747555a0afff'
  slot: '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5acf'
  is: 11481515
  says: the expiry block of the first recorded voucher
  for:
  - what
- id: exp-1
  storage: '0xc5088267356bd817d40c6acfb12a747555a0afff'
  slot: '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ad3'
  is: 11490351
  says: the expiry block of the second recorded voucher
  for:
  - what
- id: pending-len
  storage: '0xc5088267356bd817d40c6acfb12a747555a0afff'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: one recorded claim waits in the pending queue
  for:
  - what
- id: pending-amount
  storage: '0xc5088267356bd817d40c6acfb12a747555a0afff'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b'
  is: '0x00000000000000000000000000000000000000000006b1a301c0ec020b6b0000'
  says: the pending claim is 8,092,420.73 TGX
  for:
  - what
- id: pending-expiry
  storage: '0xc5088267356bd817d40c6acfb12a747555a0afff'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c'
  is: '0x0000000000000000000000000000000000000000000000000000000000af542f'
  says: the pending claim is the voucher expiring at block 11,490,351, the last one recorded
  for:
  - what
- id: pending-receiver
  storage: '0xc5088267356bd817d40c6acfb12a747555a0afff'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85e'
  is: '0x0000000000000000000000002c27756c1bf6043b435ebc79baec433b7c308dbf'
  says: the receiver owed the pending claim
  for:
  - notes
- id: history1-amount
  storage: '0xc5088267356bd817d40c6acfb12a747555a0afff'
  slot: '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ad2'
  is: '0x00000000000000000000000000000000000000000006b1a301c0ec020b6b0000'
  says: the second recorded voucher has the same amount as the pending claim
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c5088267, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card does not state the dormancy: no claim since December 2020, and the last recorded
    claim (about 8.1 million TGX) is still unpaid in the pending queue; it should say so (the card was edited after
    this answer)'
- who: reader-155, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: RewardChannel pays reward tokens only on vouchers signed by the stored owner, and transferOwnership
    replaces that owner, so it moves from signed-shortcut-lost to rotate-signer-before-migrating, INFORMATIONAL.
    Reader correction on the refuter''s objection: ''What happens'' now says the last claim, about 8.1 million TGX,
    still waits in the pending queue, backed by the refuter''s storage reads; the other sentences were shortened
    to fit.'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "1c9fd373416626eecdab775477750abe3df71ac2cd798aa2d39320be5c7badec"
related: []
---

## What happens

It pays reward tokens on vouchers signed by the owner key, and holds about 418 million TGX. Both recorded vouchers expired; the last claim, about 8.1 million TGX, still waits unpaid. If the owner account takes real code, new vouchers fail until another key is owner.

## Evidence

- [claimReward](https://etherscan.io/address/0xc5088267356bd817d40c6acfb12a747555a0afff#code) records a claim only when the voucher over caller, amount and expiry block recovers to the stored owner.
- [transferOwnership](https://etherscan.io/address/0xc5088267356bd817d40c6acfb12a747555a0afff#code) lets the current owner name a new owner, whose key then signs vouchers.

## Reviewer notes

### Mechanism

claimReward (lines 125-154) first pays any pending claims (clear_pending_list, lines 178-188, via safeTGXTransfer), requires a nonzero amount and a signature bytes string not already in claimHistory, hashes (msg.sender, amount, expired_block), requires that recoverSigner (plain ecrecover, lines 240-252) returns the stored _owner, and requires block.number < expired_block. It then stores the claim in claimHistory and pending; the payment happens on the next call. There is no pause flag, role or ERC-1271 path. _owner is slot 0, an account with no code and nonce 249 at the block. transferOwnership (lines 102-105, onlyOwner) replaces _owner; onlyOwner compares msg.sender, so an owner that has moved to real code can still call it. A rotation also voids vouchers signed by the old key, since the recovered address is compared with the current _owner. The recovery call forwards all gas minus 25,710 (GAS SUB before CALL), not a fixed amount. claimHistory holds 2 entries, with expiry blocks 11,481,515 and 11,490,351; pending holds one claim, not yet paid.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile passes GAS minus 0x646e, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a voucher others rely on that the owner cannot take back: moveToNewChannel (lines 107-111, onlyOwner) lets the owner move the whole token balance to any address without migrating, so this is a notice.
- Ruled out: the old template note (an exchange with admin-submitted orders and lockMe): this verified code is a reward voucher channel; it does not match.
- Ruled out: an ERC-1271 or code-size branch: recoverSigner calls ecrecover only (lines 240-252).
- Ruled out: a direct path for the same act: no function pays a user without an owner voucher; the owner's moveToNewChannel moves the whole balance, not a single reward.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
