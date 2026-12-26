---
id: lxzg-2773a3ba-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot take their FZC tokens out of this contract'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then seedRedeem and withdrawProfit, the only payouts, refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2773a3ba710f65baec6b7801e0b56c4586ad69e8"
  name: "LXZG"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2773a3ba710f65baec6b7801e0b56c4586ad69e8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8d71a95909cc67554704df43e300cd53b10a1fdf"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Redeem before the account moves to code; a delegated account can clear its delegation first and then redeem.'
evidence_level: onchain
checks:
- id: gate
  source: '0x2773a3ba710f65baec6b7801e0b56c4586ad69e8'
  file: LXZG.sol
  line: 384
  has: require(codeLength == 0, "sorry humans only");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x2773a3ba710f65baec6b7801e0b56c4586ad69e8'
  file: LXZG.sol
  line: 383
  has: assembly {codeLength := extcodesize(addr)}
  says: the check reads the caller's code
  for:
  - what
  - evidence-1
- id: pay
  source: '0x2773a3ba710f65baec6b7801e0b56c4586ad69e8'
  file: LXZG.sol
  line: 627
  has: fzcContract.transfer(msg.sender,user.seedUnlockAmount);
  says: seedRedeem pays the caller
  for:
  - what
  - notes
- id: plain-amount
  call: '0x2773a3ba710f65baec6b7801e0b56c4586ad69e8'
  data: '0x3a250bcb'
  from: '0x6ff4f033b358fbb6f52a9aac5810ea3f3bcb994e'
  override:
    '0x04423d360b5f2a65266a150ac109534c47830e66':
      code: '0x5f3560e01c8063a9059cbb1461004d57806323b872dd1461004d57806342842e0e1461004d578063b88d4fde1461004d57806340c10f191461004d57698cc6163ff7136d6380005f5260205ff35b365f5f37365ffd'
  reverts_with: '0xa9059cbb0000000000000000000000006ff4f033b358fbb6f52a9aac5810ea3f3bcb994e00000000000000000000000000000000000000000000014542ba12a337c00000'
  says: 'seedRedeem sends 0x6ff4f033 6,000 FZC: a token that echoes its call returns that transfer'
  for:
  - what
  - notes
  - evidence-2
- id: plain
  call: '0x2773a3ba710f65baec6b7801e0b56c4586ad69e8'
  data: '0x3a250bcb'
  from: '0x6ff4f033b358fbb6f52a9aac5810ea3f3bcb994e'
  is: 0x
  says: an account without code can take its tokens out
  for: &id001
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x2773a3ba710f65baec6b7801e0b56c4586ad69e8'
  data: '0x3a250bcb'
  from: '0x6ff4f033b358fbb6f52a9aac5810ea3f3bcb994e'
  override:
    '0x6ff4f033b358fbb6f52a9aac5810ea3f3bcb994e': &id002
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: also-1
  call: '0x2773a3ba710f65baec6b7801e0b56c4586ad69e8'
  data: '0x959499b6'
  from: '0x6ff4f033b358fbb6f52a9aac5810ea3f3bcb994e'
  override:
    '0x6ff4f033b358fbb6f52a9aac5810ea3f3bcb994e': *id002
  reverts_with: sorry humans only
  says: withdrawProfit refuses an account with code too
  for:
  - what
  - justification
  - notes
- id: held
  call: '0x04423d360b5f2a65266a150ac109534c47830e66'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2773a3ba710f65baec6b7801e0b56c4586ad69e8'
  is: 664785366200000000000000
  says: the contract holds 664,785.37 FZC
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a133-3ce0-702e-9113-65d748d47982, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: seedRedeem and withdrawProfit refuse a coded caller and pay an uncoded one; all 643 registered accounts were read from state; 149 can redeem 170,938.5 FZC."
  claims: "a881b841da9757ab556f14930dd56189bbbcc1a76613bda302e7c0f7bf52f041"
related: []
---

## What happens

This investment contract holds FZC tokens for 388 users. It gives a seed investment back in seedRedeem and pays profits in withdrawProfit, and both refuse a caller that has code. A user whose account moves to code can no longer take its tokens out.

## Evidence

- [seedRedeem](https://etherscan.io/address/0x2773a3ba710f65baec6b7801e0b56c4586ad69e8#code) refuses a caller that has code, with "sorry humans only".
- [A user](https://etherscan.io/address/0x6ff4f033b358fbb6f52a9aac5810ea3f3bcb994e) that is owed 6,000 FZC can take it out today, but not once its account has code.

## Reviewer notes

### Mechanism

seedRedeem and withdrawProfit read the caller's code size and compare the caller with tx.origin, then send FZC to the caller. No other function of the source pays a user. seedRedeem also pays the user's profit in ZXL, a second token.

At the block, 149 users can take out 170,938.5 FZC in all through seedRedeem; none of them has code. The contract holds 664,785.37 FZC. withdrawProfit pays 326 users on top. FZC has no price source here, so the value on this card leaves it out. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x6ff4f033, which has no code, can call seedRedeem, and is refused once it has one byte of code.
- Every account the contract registered was read at the block: the uid in getGameInfo matches the distinct accounts in its LogInvestIn events and its owner's registerUserInfo calls (643 accounts). Each exit was run for that account with the token's code replaced by one that returns the transfer it is asked for.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 149 accounts; none has code at 26,699,774.
