---
id: game-25fc7a72-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot take their TC3 tokens out of this contract'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then withdrawProfit, the only payout that works, refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x25fc7a72ac09deb13d423d144834f16d899cc98d"
  name: "Game"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x25fc7a72ac09deb13d423d144834f16d899cc98d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xbefe8742a99c97275d6cdab4c1ea41aef10de987"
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
  source: '0x25fc7a72ac09deb13d423d144834f16d899cc98d'
  file: Game.sol
  line: 376
  has: require(codeLength == 0, "sorry humans only");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x25fc7a72ac09deb13d423d144834f16d899cc98d'
  file: Game.sol
  line: 375
  has: assembly {codeLength := extcodesize(addr)}
  says: the check reads the caller's code
  for:
  - what
  - evidence-1
- id: pay
  source: '0x25fc7a72ac09deb13d423d144834f16d899cc98d'
  file: Game.sol
  line: 488
  has: tokenContract.transfer(msg.sender,resultMoney);
  says: withdrawProfit pays the caller
  for:
  - what
  - notes
- id: plain-amount
  call: '0x25fc7a72ac09deb13d423d144834f16d899cc98d'
  data: '0x959499b6'
  from: '0xbefe8742a99c97275d6cdab4c1ea41aef10de987'
  override:
    '0xca513a1d535824f06041785efc7c7971fd804cb2':
      code: '0x5f3560e01c8063a9059cbb1461004d57806323b872dd1461004d57806342842e0e1461004d578063b88d4fde1461004d57806340c10f191461004d57696723088d428133e800005f5260205ff35b365f5f37365ffd'
  reverts_with: '0xa9059cbb000000000000000000000000befe8742a99c97275d6cdab4c1ea41aef10de987000000000000000000000000000000000000000000000025f273933db5700000'
  says: 'withdrawProfit sends 0xbefe8742 700 TC3: a token that echoes its call returns that transfer'
  for:
  - what
  - notes
  - evidence-2
- id: plain
  call: '0x25fc7a72ac09deb13d423d144834f16d899cc98d'
  data: '0x959499b6'
  from: '0xbefe8742a99c97275d6cdab4c1ea41aef10de987'
  is: 0x
  says: an account without code can take its tokens out
  for: &id001
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x25fc7a72ac09deb13d423d144834f16d899cc98d'
  data: '0x959499b6'
  from: '0xbefe8742a99c97275d6cdab4c1ea41aef10de987'
  override:
    '0xbefe8742a99c97275d6cdab4c1ea41aef10de987': &id002
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: also-1
  call: '0x25fc7a72ac09deb13d423d144834f16d899cc98d'
  data: '0x3a250bcb'
  from: '0xbefe8742a99c97275d6cdab4c1ea41aef10de987'
  override:
    '0xbefe8742a99c97275d6cdab4c1ea41aef10de987': *id002
  reverts_with: sorry humans only
  says: seedRedeem refuses an account with code too
  for:
  - what
  - justification
  - notes
- id: held
  call: '0xca513a1d535824f06041785efc7c7971fd804cb2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x25fc7a72ac09deb13d423d144834f16d899cc98d'
  is: 487050000000000000000000
  says: the contract holds 487,050 TC3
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawProfit refuses a coded caller and pays an uncoded one; both registered accounts were read from state; seedRedeem fails for lack of the second token."
  claims: "cb93013f72e8ded4c377a54ec27bcc8b5c2a34dbfeb744bdb297b96749b253ae"
related: []
---

## What happens

This investment contract holds TC3 tokens and pays users their profits only in withdrawProfit, which refuses a caller that has code. A user whose account moves to code can no longer take its tokens out.

## Evidence

- [withdrawProfit](https://etherscan.io/address/0x25fc7a72ac09deb13d423d144834f16d899cc98d#code) refuses a caller that has code, with "sorry humans only".
- [The only user](https://etherscan.io/address/0xbefe8742a99c97275d6cdab4c1ea41aef10de987) that is owed 700 TC3 can take it out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdrawProfit reads the caller's code size, compares the caller with tx.origin and sends TC3 to the caller. seedRedeem, which gives a seed investment back, carries the same check, but it fails today for the two users it owes, with or without code.

At the block, 1 user can take out 700 TC3 in all through withdrawProfit; it has no code. The contract holds 487,050 TC3. TC3 has no price source here, so the value on this card leaves it out. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xbefe8742, which has no code, can call withdrawProfit, and is refused once it has one byte of code.
- Every account the contract registered was read at the block: the uid in getGameInfo matches the distinct accounts in its LogInvestIn events and its owner's registerUserInfo calls (2 accounts). Each exit was run for that account with the token's code replaced by one that returns the transfer it is asked for.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
