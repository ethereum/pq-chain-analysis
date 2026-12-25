---
id: cmmemonopoly-544639d2-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot take their CMME tokens out of this contract'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then redeem and withdrawProfit, the only payouts, refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x544639d2b82d5d586cdfa3f040139a5f7c428f49"
  name: "CMMEMonopoly"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x544639d2b82d5d586cdfa3f040139a5f7c428f49#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8948e4b00deb0a5adb909f4dc5789d20d0851d71"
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
  source: '0x544639d2b82d5d586cdfa3f040139a5f7c428f49'
  file: CMMEMonopoly.sol
  line: 363
  has: require(codeLength == 0, "sorry humans only");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x544639d2b82d5d586cdfa3f040139a5f7c428f49'
  file: CMMEMonopoly.sol
  line: 362
  has: assembly {codeLength := extcodesize(addr)}
  says: the check reads the caller's code
  for:
  - what
  - evidence-1
- id: pay
  source: '0x544639d2b82d5d586cdfa3f040139a5f7c428f49'
  file: CMMEMonopoly.sol
  line: 666
  has: tokenTransfer(tokencontract).transfer(msg.sender,resultMoney.div(1e10));
  says: redeem pays the caller
  for:
  - what
  - notes
- id: plain-amount
  call: '0x544639d2b82d5d586cdfa3f040139a5f7c428f49'
  data: '0xbe040fb0'
  from: '0x443084ddedcf4c848087e5c478490c4676569cab'
  override:
    '0x244bd00b4b1623fc59ab542ff34f5b6fcbe7b128':
      code: '0x5f3560e01c8063a9059cbb1461004857806323b872dd1461004857806342842e0e14610048578063b88d4fde1461004857806340c10f1914610048576459df6494005f5260205ff35b365f5f37365ffd'
  reverts_with: '0xa9059cbb000000000000000000000000443084ddedcf4c848087e5c478490c4676569cab0000000000000000000000000000000000000000000000000000002e90edd000'
  says: 'redeem sends 0x443084dd 2,000 CMME: a token that echoes its call returns that transfer'
  for:
  - what
  - notes
  - evidence-2
- id: plain
  call: '0x544639d2b82d5d586cdfa3f040139a5f7c428f49'
  data: '0xbe040fb0'
  from: '0x443084ddedcf4c848087e5c478490c4676569cab'
  is: 0x
  says: an account without code can take its tokens out
  for: &id001
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x544639d2b82d5d586cdfa3f040139a5f7c428f49'
  data: '0xbe040fb0'
  from: '0x443084ddedcf4c848087e5c478490c4676569cab'
  override:
    '0x443084ddedcf4c848087e5c478490c4676569cab': &id002
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: also-1
  call: '0x544639d2b82d5d586cdfa3f040139a5f7c428f49'
  data: '0x959499b6'
  from: '0x443084ddedcf4c848087e5c478490c4676569cab'
  override:
    '0x443084ddedcf4c848087e5c478490c4676569cab': *id002
  reverts_with: sorry humans only
  says: withdrawProfit refuses an account with code too
  for:
  - what
  - justification
  - notes
- id: held
  call: '0x244bd00b4b1623fc59ab542ff34f5b6fcbe7b128'
  fn: balanceOf(address)(uint256)
  args:
  - '0x544639d2b82d5d586cdfa3f040139a5f7c428f49'
  is: 386000000000
  says: the contract holds 3,860 CMME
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
  note: "tools/verify_card.py, another model, from --prepare: redeem and withdrawProfit refuse a coded caller; both registered accounts were read from state; redeem pays 4,000 CMME against 3,860 held."
  claims: "1e82c88878052f1d796e5b4a55df1aa1b1ffcf1ca729dc41cfe367c316c6ec8b"
related: []
---

## What happens

This investment contract holds CMME tokens for 2 users. It gives them back in redeem and pays profits in withdrawProfit, and both refuse a caller that has code. A user whose account moves to code can no longer take its tokens out.

## Evidence

- [redeem](https://etherscan.io/address/0x544639d2b82d5d586cdfa3f040139a5f7c428f49#code) refuses a caller that has code, with "sorry humans only".
- [A user](https://etherscan.io/address/0x443084ddedcf4c848087e5c478490c4676569cab) that is owed 2,000 CMME can take it out today, but not once its account has code.

## Reviewer notes

### Mechanism

redeem and withdrawProfit read the caller's code size and compare the caller with tx.origin, then send CMME to the caller. No other function of the source pays a user.

At the block, 2 users can take out 4,000 CMME in all through redeem; none of them has code. The contract holds 3,860 CMME, less than that, so not all of them can be paid. Profits come on top: withdrawProfit pays 1 user. CMME has no price source here, so the value on this card leaves it out. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x443084dd, which has no code, can call redeem, and is refused once it has one byte of code.
- Every account the contract registered was read at the block: the uid in getGameInfo matches the distinct accounts in its LogInvestIn events and its owner's registerUserInfo calls (2 accounts). Each exit was run for that account with the token's code replaced by one that returns the transfer it is asked for.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 2 accounts; none has code at 26,699,774.
