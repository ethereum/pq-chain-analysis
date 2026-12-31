---
id: f5d-a3c887aa-withdraw-needs-no-code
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
  address: '0xa3c887aa5998104a321efc24cbf745fe1fd5b75d'
  name: F5D
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xa3c887aa5998104a321efc24cbf745fe1fd5b75d#code
  proxy_of: null
  copies: 5
  family: '0xa9f350e92c60f5f71be3ff200fd61806bed0512ef2a244a55f3acf793b5ac310'
  upgradeable: 'no'
  admin: null
value:
  usd: 80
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
  source: '0xa3c887aa5998104a321efc24cbf745fe1fd5b75d'
  file: F5D.sol
  line: 216
  has: extcodesize(
  says: isHuman reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-require
  source: '0xa3c887aa5998104a321efc24cbf745fe1fd5b75d'
  file: F5D.sol
  line: 217
  has: sorry humans only
  says: isHuman reverts unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: '0xa3c887aa5998104a321efc24cbf745fe1fd5b75d'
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
  source: '0xa3c887aa5998104a321efc24cbf745fe1fd5b75d'
  file: F5D.sol
  line: 535
  has: plyr_[_pID].addr.transfer(_eth);
  says: withdraw pays the player's own address
  for:
  - whose
  - evidence-1
- id: payout-2
  source: '0xa3c887aa5998104a321efc24cbf745fe1fd5b75d'
  file: F5D.sol
  line: 564
  has: plyr_[_pID].addr.transfer(_eth);
  says: withdraw pays the player's own address
  for:
  - evidence-1
- id: activated
  call: '0xa3c887aa5998104a321efc24cbf745fe1fd5b75d'
  fn: activated_()(bool)
  is: 'true'
  says: the game is active, so withdraw passes its first check
  for:
  - what
- id: caller-with-code
  call: '0xa3c887aa5998104a321efc24cbf745fe1fd5b75d'
  data: '0x3ccfd60b'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: sorry humans only
  says: withdraw called from an address with code reverts at the code-size check
  for:
  - what
  - justification
- id: caller-without-code
  call: '0xa3c887aa5998104a321efc24cbf745fe1fd5b75d'
  data: '0x3ccfd60b'
  from: '0x88411e64561ce38c5a01e41da9d9ffe0c73c1515'
  is: 0x
  says: withdraw called from the player's address, which has no code, succeeds
  for:
  - justification
- id: player-with-code
  call: '0xa3c887aa5998104a321efc24cbf745fe1fd5b75d'
  data: '0x3ccfd60b'
  from: '0x88411e64561ce38c5a01e41da9d9ffe0c73c1515'
  override:
    '0x88411e64561ce38c5a01e41da9d9ffe0c73c1515':
      code: '0x00'
  reverts_with: sorry humans only
  says: withdraw called from the same player, given one byte of code by a state override, reverts at the code-size
    check
  for:
  - what
  - justification
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related:
- f5d-1ca95b07-withdraw-needs-no-code
---

## What happens

F5D is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses callers that have code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xa3c887aa5998104a321efc24cbf745fe1fd5b75d#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.

## Reviewer notes

### Mechanism

The same code family as 0x1ca95b07290db4cb91f9efc9060a8df2a8eaff00 (the same code), whose reviewed card (f5d-1ca95b07-withdraw-needs-no-code) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,653,800 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check player-vaults and what rests on it (evidence-2, notes), because it gives FAIL: 13404608164126350, 37078314702297034, 0.
- Left out here: check delegated-id and what rests on it (evidence-3), because it gives FAIL: 0.
- Left out here: check delegated-vaults and what rests on it (evidence-3, notes), because it gives FAIL: 0, 0, 0.
- Left out with those parts: check weth-code.
- Left out with those parts: check player-code.
- Left out with those parts: check player-nonce.
- Left out with those parts: check player-id.
- Left out with those parts: check delegated-refused.
- Left out with those parts: check delegated-code.

### History

- 2026-12-24: first written by tools/copies.py from f5d-1ca95b07-withdraw-needs-no-code.
- 2026-12-30: the check that shows whose money it is now says so (#209).
- 2026-12-30: a card of its own: it no longer follows the card it was copied from, whose other facts do not hold here. Still to be confirmed by a reader (#209).
