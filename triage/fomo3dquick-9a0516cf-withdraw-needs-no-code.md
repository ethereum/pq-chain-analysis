---
id: fomo3dquick-9a0516cf-withdraw-needs-no-code
format: 2
title: Players who move their account to code cannot withdraw from this game
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses
  it.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-12-18
block: 26653800
contract:
  address: '0x9a0516cfb85c42a3f62cacb3c310784c0fcb0da2'
  name: FoMo3Dquick
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x9a0516cfb85c42a3f62cacb3c310784c0fcb0da2#code
  proxy_of: null
  copies: 2
  family: '0xf2596230305ad80a6be07d0f8e1c1f901147139378f707a4a0dce91faa9f1e75'
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Tell players to withdraw their vaults before they move their accounts to code.
evidence_level: onchain
checks:
- id: gate
  source: '0x9a0516cfb85c42a3f62cacb3c310784c0fcb0da2'
  file: FoMo3Dquick.sol
  line: 218
  has: extcodesize(
  says: isHuman reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-require
  source: '0x9a0516cfb85c42a3f62cacb3c310784c0fcb0da2'
  file: FoMo3Dquick.sol
  line: 219
  has: sorry humans only
  says: isHuman reverts unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: '0x9a0516cfb85c42a3f62cacb3c310784c0fcb0da2'
  file: FoMo3Dquick.sol
  lines:
  - 505
  - 507
  has: isHuman
  says: withdraw carries the isHuman check
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: '0x9a0516cfb85c42a3f62cacb3c310784c0fcb0da2'
  file: FoMo3Dquick.sol
  line: 537
  has: plyr_[_pID].addr.transfer(_eth);
  says: withdraw pays the player's own address
  for:
  - evidence-1
- id: payout-2
  source: '0x9a0516cfb85c42a3f62cacb3c310784c0fcb0da2'
  file: FoMo3Dquick.sol
  line: 566
  has: plyr_[_pID].addr.transfer(_eth);
  says: withdraw pays the player's own address
  for:
  - evidence-1
- id: activated
  call: '0x9a0516cfb85c42a3f62cacb3c310784c0fcb0da2'
  fn: activated_()(bool)
  is: 'true'
  says: the game is active, so withdraw passes its first check
  for:
  - what
- id: caller-with-code
  call: '0x9a0516cfb85c42a3f62cacb3c310784c0fcb0da2'
  data: '0x3ccfd60b'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: sorry humans only
  says: withdraw called from an address with code reverts at the code-size check
  for:
  - what
  - justification
- id: caller-without-code
  call: '0x9a0516cfb85c42a3f62cacb3c310784c0fcb0da2'
  data: '0x3ccfd60b'
  from: '0x54e06ab7dcbb06ace157369a0eeec179de2631b4'
  is: 0x
  says: withdraw called from the player's address, which has no code, succeeds
  for:
  - justification
- id: send-1271
  source: '0x9a0516cfb85c42a3f62cacb3c310784c0fcb0da2'
  file: FoMo3Dquick.sol
  line: 1271
  has: admin.transfer(_com);
  says: endRound sends ETH to admin
  for:
  - whose
- id: com-pot
  source: '0x9a0516cfb85c42a3f62cacb3c310784c0fcb0da2'
  file: FoMo3Dquick.sol
  line: 1252
  has: uint256 _com = (_pot / 50)
  says: when a round ends, a share of the pot is the operator's
  for:
  - whose
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related:
- fomo3dquick-8fc3f097-withdraw-needs-no-code
---

## What happens

This FoMo3D-style game, nearly empty today, keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x9a0516cfb85c42a3f62cacb3c310784c0fcb0da2#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.

## Reviewer notes

### Mechanism

The same code family as 0x8fc3f0970c82f2741730bb0d8e33b83fc646014d (the same code), whose reviewed card (fomo3dquick-8fc3f097-withdraw-needs-no-code) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,653,800 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check player-vaults and what rests on it (evidence-2, notes), because it gives FAIL: 0, 0, 0.
- Left out with those parts: check weth-code.
- Left out with those parts: check player-code.
- Left out with those parts: check player-nonce.
- Left out with those parts: check player-id.
- Left out with those parts: check book-const.
- Left out with those parts: check book-only.
- Left out with those parts: check book-new.
- Left out with those parts: check book-write.
- Left out with those parts: check pid-new.
- Left out with those parts: check pid-addr.
- Left out with those parts: check send-1278.
- Left out with those parts: check send-1376.
- Left out with those parts: check send-1407.
- Left out with those parts: check decl-admin.
- Left out with those parts: check decl-divies.

### History

- 2026-12-19: first written by tools/copies.py from fomo3dquick-8fc3f097-withdraw-needs-no-code.
- 2026-12-30: a card of its own: it no longer follows the card it was copied from, whose other facts do not hold here. Still to be confirmed by a reader (#209).
- 2026-12-31: the front says that it is nearly empty (#209).
