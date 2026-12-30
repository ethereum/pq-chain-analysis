---
id: f5d-9aace38e-withdraw-needs-no-code
format: 2
title: Players who move their account to code can never withdraw from this game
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
  address: '0x9aace38e75a49d248865551a9599cff3495b6d5b'
  name: F5D
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x9aace38e75a49d248865551a9599cff3495b6d5b#code
  proxy_of: null
  copies: 2
  family: '0x76f6e3bb635c1e03d1e37bba257be28c10ae2e09d017a1a3839865a49b66da41'
  upgradeable: 'no'
  admin: null
value:
  usd: 183
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change.
evidence_level: onchain
checks:
- id: gate
  source: '0x9aace38e75a49d248865551a9599cff3495b6d5b'
  file: F5D.sol
  line: 216
  has: extcodesize(
  says: isHuman reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-require
  source: '0x9aace38e75a49d248865551a9599cff3495b6d5b'
  file: F5D.sol
  line: 217
  has: sorry humans only
  says: isHuman reverts unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: '0x9aace38e75a49d248865551a9599cff3495b6d5b'
  file: F5D.sol
  lines:
  - 503
  - 505
  has: isHuman
  says: withdraw carries the isHuman check
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: '0x9aace38e75a49d248865551a9599cff3495b6d5b'
  file: F5D.sol
  line: 535
  has: plyr_[_pID].addr.transfer(_eth);
  says: withdraw pays the player's own address
  for:
  - whose
  - evidence-1
- id: payout-2
  source: '0x9aace38e75a49d248865551a9599cff3495b6d5b'
  file: F5D.sol
  line: 564
  has: plyr_[_pID].addr.transfer(_eth);
  says: withdraw pays the player's own address
  for:
  - evidence-1
- id: activated
  call: '0x9aace38e75a49d248865551a9599cff3495b6d5b'
  fn: activated_()(bool)
  is: 'true'
  says: the game is active, so withdraw passes its first check
  for:
  - what
- id: caller-with-code
  call: '0x9aace38e75a49d248865551a9599cff3495b6d5b'
  data: '0x3ccfd60b'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: sorry humans only
  says: withdraw called from an address with code reverts at the code-size check
  for:
  - what
  - justification
- id: caller-without-code
  call: '0x9aace38e75a49d248865551a9599cff3495b6d5b'
  data: '0x3ccfd60b'
  from: '0xabcd3976464519c648758233f6fd19fecdf70eb6'
  is: 0x
  says: withdraw called from the player's address, which has no code, succeeds
  for:
  - justification
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related:
- f5d-d58ac53a-withdraw-needs-no-code
---

## What happens

F5D is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses callers that have code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x9aace38e75a49d248865551a9599cff3495b6d5b#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.

## Reviewer notes

### Mechanism

The same code family as 0xd58ac53abd1e9a67b8096f5bd3653ebc49bf9f84 (the same code), whose reviewed card (f5d-d58ac53a-withdraw-needs-no-code) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,653,800 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check player-vaults and what rests on it (evidence-2, notes), because it gives FAIL: 0, 9675099751056265, 0.
- Left out with those parts: check weth-code.
- Left out with those parts: check player-code.
- Left out with those parts: check player-nonce.
- Left out with those parts: check player-id.
- Left out with those parts: check book-const.
- Left out with those parts: check book-only.

### History

- 2026-12-24: first written by tools/copies.py from f5d-d58ac53a-withdraw-needs-no-code.
- 2026-12-30: the check that shows whose money it is now says so (#209).
- 2026-12-30: a card of its own: it no longer follows the card it was copied from, whose other facts do not hold here. Still to be confirmed by a reader (#209).
