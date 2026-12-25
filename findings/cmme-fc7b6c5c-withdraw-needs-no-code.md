---
id: cmme-fc7b6c5c-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot take their CMME tokens out of this contract'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then withdrawProfit and redeem, the only payouts, refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xfc7b6c5c314b08a0f81dcdcf6a9336581b435628"
  name: "CMME"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfc7b6c5c314b08a0f81dcdcf6a9336581b435628#code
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
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0xfc7b6c5c314b08a0f81dcdcf6a9336581b435628'
  file: CMME.sol
  line: 363
  has: require(codeLength == 0, "sorry humans only");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xfc7b6c5c314b08a0f81dcdcf6a9336581b435628'
  file: CMME.sol
  line: 362
  has: assembly {codeLength := extcodesize(addr)}
  says: the check reads the caller's code
  for:
  - what
  - evidence-1
- id: pay
  source: '0xfc7b6c5c314b08a0f81dcdcf6a9336581b435628'
  file: CMME.sol
  line: 537
  has: tokenTransfer(tokencontract).transfer(msg.sender,resultMoney.div(1e8));
  says: withdrawProfit pays the caller
  for:
  - what
  - notes
- id: plain-amount
  call: '0xfc7b6c5c314b08a0f81dcdcf6a9336581b435628'
  data: '0x959499b6'
  from: '0x8948e4b00deb0a5adb909f4dc5789d20d0851d71'
  override:
    '0x244bd00b4b1623fc59ab542ff34f5b6fcbe7b128':
      code: '0x5f3560e01c8063a9059cbb1461004957806323b872dd1461004957806342842e0e14610049578063b88d4fde1461004957806340c10f19146100495765010cf1533f005f5260205ff35b365f5f37365ffd'
  reverts_with: '0xa9059cbb0000000000000000000000008948e4b00deb0a5adb909f4dc5789d20d0851d710000000000000000000000000000000000000000000000000000000a1ad77200'
  says: 'withdrawProfit sends 0x8948e4b0 434 CMME: a token that echoes its call returns that transfer'
  for:
  - what
  - notes
  - evidence-2
- id: plain
  call: '0xfc7b6c5c314b08a0f81dcdcf6a9336581b435628'
  data: '0x959499b6'
  from: '0x8948e4b00deb0a5adb909f4dc5789d20d0851d71'
  is: 0x
  says: an account without code can take its tokens out
  for: &id001
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xfc7b6c5c314b08a0f81dcdcf6a9336581b435628'
  data: '0x959499b6'
  from: '0x8948e4b00deb0a5adb909f4dc5789d20d0851d71'
  override:
    '0x8948e4b00deb0a5adb909f4dc5789d20d0851d71': &id002
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: also-1
  call: '0xfc7b6c5c314b08a0f81dcdcf6a9336581b435628'
  data: '0xbe040fb0'
  from: '0x8948e4b00deb0a5adb909f4dc5789d20d0851d71'
  override:
    '0x8948e4b00deb0a5adb909f4dc5789d20d0851d71': *id002
  reverts_with: sorry humans only
  says: redeem refuses an account with code too
  for:
  - what
  - justification
  - notes
- id: held
  call: '0x244bd00b4b1623fc59ab542ff34f5b6fcbe7b128'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfc7b6c5c314b08a0f81dcdcf6a9336581b435628'
  is: 1155100000000
  says: the contract holds 11,551 CMME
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawProfit and redeem refuse a coded caller; all 7 registered accounts were read from state; 7 can withdrawProfit 1,371 CMME and six can redeem 2,000 CMME each."
  claims: "033d4872073933ff417792fd3edd8f6990486518361c4543a615d6ac3fa942eb"
related: []
---

## What happens

This investment contract holds CMME tokens for 7 users. It gives them back in redeem and pays profits in withdrawProfit, and both refuse a caller that has code. A user whose account moves to code can no longer take its tokens out.

## Evidence

- [withdrawProfit](https://etherscan.io/address/0xfc7b6c5c314b08a0f81dcdcf6a9336581b435628#code) refuses a caller that has code, with "sorry humans only".
- [A user](https://etherscan.io/address/0x8948e4b00deb0a5adb909f4dc5789d20d0851d71) that is owed 434 CMME can take it out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdrawProfit and redeem read the caller's code size and compare the caller with tx.origin, then send CMME to the caller. No other function of the source pays a user.

At the block, 7 users can take out 1,371 CMME in all through withdrawProfit; none of them has code. The contract holds 11,551 CMME. Six of them can also call redeem for 2,000 CMME each; the contract holds 11,551 CMME, enough for five of them. CMME has no price source here, so the value on this card leaves it out. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x8948e4b0, which has no code, can call withdrawProfit, and is refused once it has one byte of code.
- Every account the contract registered was read at the block: the uid in getGameInfo matches the distinct accounts in its LogInvestIn events and its owner's registerUserInfo calls (7 accounts). Each exit was run for that account with the token's code replaced by one that returns the transfer it is asked for.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 7 accounts; none has code at 26,699,774.
