---
id: fzc-b944ff24-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot take their FZC tokens out of this contract'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then redeem and withdrawProfit, the only payouts, refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb944ff240a4e7d344ebad72baffc71b4fecbfd8c"
  name: "FZC"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb944ff240a4e7d344ebad72baffc71b4fecbfd8c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x837d4d82e26ea05143b000658602f5439d85b6d6"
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
  source: '0xb944ff240a4e7d344ebad72baffc71b4fecbfd8c'
  file: FZC.sol
  line: 369
  has: require(codeLength == 0, "sorry humans only");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xb944ff240a4e7d344ebad72baffc71b4fecbfd8c'
  file: FZC.sol
  line: 368
  has: assembly {codeLength := extcodesize(addr)}
  says: the check reads the caller's code
  for:
  - what
  - evidence-1
- id: pay
  source: '0xb944ff240a4e7d344ebad72baffc71b4fecbfd8c'
  file: FZC.sol
  line: 690
  has: tokenTransfer(tokencontract).transfer(msg.sender,resultMoney.mul(30));
  says: redeem pays the caller
  for:
  - what
  - notes
- id: plain-amount
  call: '0xb944ff240a4e7d344ebad72baffc71b4fecbfd8c'
  data: '0xbe040fb0'
  from: '0x837d4d82e26ea05143b000658602f5439d85b6d6'
  override:
    '0x1fd4fd5b079ab1eda7f08719737ff61945289aef':
      code: '0x5f3560e01c8063a9059cbb1461004d57806323b872dd1461004d57806342842e0e1461004d578063b88d4fde1461004d57806340c10f191461004d576915a79354ac150876c0005f5260205ff35b365f5f37365ffd'
  reverts_with: '0xa9059cbb000000000000000000000000837d4d82e26ea05143b000658602f5439d85b6d600000000000000000000000000000000000000000000014542ba12a337c00000'
  says: 'redeem sends 0x837d4d82 6,000 FZC: a token that echoes its call returns that transfer'
  for:
  - what
  - notes
  - evidence-2
- id: plain
  call: '0xb944ff240a4e7d344ebad72baffc71b4fecbfd8c'
  data: '0xbe040fb0'
  from: '0x837d4d82e26ea05143b000658602f5439d85b6d6'
  is: 0x
  says: an account without code can take its tokens out
  for: &id001
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xb944ff240a4e7d344ebad72baffc71b4fecbfd8c'
  data: '0xbe040fb0'
  from: '0x837d4d82e26ea05143b000658602f5439d85b6d6'
  override:
    '0x837d4d82e26ea05143b000658602f5439d85b6d6': &id002
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: also-1
  call: '0xb944ff240a4e7d344ebad72baffc71b4fecbfd8c'
  data: '0x959499b6'
  from: '0x837d4d82e26ea05143b000658602f5439d85b6d6'
  override:
    '0x837d4d82e26ea05143b000658602f5439d85b6d6': *id002
  reverts_with: sorry humans only
  says: withdrawProfit refuses an account with code too
  for:
  - what
  - justification
  - notes
- id: held
  call: '0x1fd4fd5b079ab1eda7f08719737ff61945289aef'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb944ff240a4e7d344ebad72baffc71b4fecbfd8c'
  is: 102260918700000000000000
  says: the contract holds 102,260.92 FZC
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
  note: "tools/verify_card.py, another model, from --prepare: redeem and withdrawProfit refuse a coded caller and pay an uncoded one; all 17 registered accounts were read from state and each exit was run with the token's code replaced."
  claims: "aecb4954d96063c31ae840415e6ba9004d1ac441b93ea4404d17d36e1f4d63f5"
related: []
---

## What happens

This investment contract holds FZC tokens for 17 users. It gives them back in redeem and pays profits in withdrawProfit, and both refuse a caller that has code. A user whose account moves to code can no longer take its tokens out.

## Evidence

- [redeem](https://etherscan.io/address/0xb944ff240a4e7d344ebad72baffc71b4fecbfd8c#code) refuses a caller that has code, with "sorry humans only".
- [A user](https://etherscan.io/address/0x837d4d82e26ea05143b000658602f5439d85b6d6) that is owed 6,000 FZC can take it out today, but not once its account has code.

## Reviewer notes

### Mechanism

redeem and withdrawProfit read the caller's code size and compare the caller with tx.origin, then send FZC to the caller. No other function of the source pays a user. withdrwProfit (its spelling) lets an admin send tokens to itself and the team; nothing obliges it to pay a user.

At the block, 16 users can take out 28,080 FZC in all through redeem; none of them has code. The contract holds 102,260.92 FZC. Profits come on top: withdrawProfit pays 14 users. FZC has no price source here, so the value on this card leaves it out. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x837d4d82, which has no code, can call redeem, and is refused once it has one byte of code.
- Every account the contract registered was read at the block: the uid in getGameInfo matches the distinct accounts in its LogInvestIn events and its owner's registerUserInfo calls (17 accounts). Each exit was run for that account with the token's code replaced by one that returns the transfer it is asked for.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 16 accounts; none has code at 26,699,774.
