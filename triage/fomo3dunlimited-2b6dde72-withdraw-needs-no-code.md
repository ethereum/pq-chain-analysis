---
id: fomo3dunlimited-2b6dde72-withdraw-needs-no-code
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
  address: '0x2b6dde72b505341df0aa98b98bb765c6daa0f031'
  name: FoMo3DUnlimited
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x2b6dde72b505341df0aa98b98bb765c6daa0f031#code
  proxy_of: null
  copies: 2
  family: '0x686e8830663ff6cced2525936016ad9b00f766729c6053b5b1faf36565fbcf62'
  upgradeable: 'no'
  admin: null
value:
  usd: 0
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
  source: '0x2b6dde72b505341df0aa98b98bb765c6daa0f031'
  file: FoMo3DUnlimited.sol
  line: 215
  has: extcodesize(
  says: isHuman reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-require
  source: '0x2b6dde72b505341df0aa98b98bb765c6daa0f031'
  file: FoMo3DUnlimited.sol
  line: 216
  has: sorry humans only
  says: isHuman reverts unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: '0x2b6dde72b505341df0aa98b98bb765c6daa0f031'
  file: FoMo3DUnlimited.sol
  lines:
  - 502
  - 504
  has: isHuman
  says: withdraw carries the isHuman check
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: '0x2b6dde72b505341df0aa98b98bb765c6daa0f031'
  file: FoMo3DUnlimited.sol
  line: 534
  has: plyr_[_pID].addr.transfer(_eth);
  says: withdraw pays the player's own address
  for:
  - whose
  - evidence-1
- id: payout-2
  source: '0x2b6dde72b505341df0aa98b98bb765c6daa0f031'
  file: FoMo3DUnlimited.sol
  line: 563
  has: plyr_[_pID].addr.transfer(_eth);
  says: withdraw pays the player's own address
  for:
  - evidence-1
- id: activated
  call: '0x2b6dde72b505341df0aa98b98bb765c6daa0f031'
  fn: activated_()(bool)
  is: 'true'
  says: the game is active, so withdraw passes its first check
  for:
  - what
- id: caller-with-code
  call: '0x2b6dde72b505341df0aa98b98bb765c6daa0f031'
  data: '0x3ccfd60b'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: sorry humans only
  says: withdraw called from an address with code reverts at the code-size check
  for:
  - what
  - justification
- id: caller-without-code
  call: '0x2b6dde72b505341df0aa98b98bb765c6daa0f031'
  data: '0x3ccfd60b'
  from: '0xca392061b7d86b23e235526a6e86d6bfac77d9b9'
  is: 0x
  says: withdraw called from the player's address, which has no code, succeeds
  for:
  - justification
- id: player-with-code
  call: '0x2b6dde72b505341df0aa98b98bb765c6daa0f031'
  data: '0x3ccfd60b'
  from: '0xca392061b7d86b23e235526a6e86d6bfac77d9b9'
  override:
    '0xca392061b7d86b23e235526a6e86d6bfac77d9b9':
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
- fomo3dunlimited-39ffccec-withdraw-needs-no-code
---

## What happens

FoMo3DUnlimited is a FoMo3D-style game, empty today, that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses callers that have code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x2b6dde72b505341df0aa98b98bb765c6daa0f031#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.

## Reviewer notes

### Mechanism

The same code family as 0x39ffccecc551f35f8dfcb52c8c01060919aed1ea (the same code), whose reviewed card (fomo3dunlimited-39ffccec-withdraw-needs-no-code) gives the path through the code and the judgment.

### Checks

- Whose money: the players'. withdraw pays each player's own winnings to the player's address (`payout-1`). The contract holds nothing at the block.
- Every other check of that card was asked here at block 26,653,800 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check player-id and what rests on it (evidence-2), because it gives FAIL: 0.
- Left out here: check player-vaults and what rests on it (evidence-2, notes), because it gives FAIL: 0, 0, 0.
- Left out with those parts: check weth-code.
- Left out with those parts: check player-code.
- Left out with those parts: check player-nonce.

### History

- 2026-12-24: first written by tools/copies.py from fomo3dunlimited-39ffccec-withdraw-needs-no-code.
- 2026-12-30: a card of its own: it no longer follows the card it was copied from, whose other facts do not hold here. Still to be confirmed by a reader (#209).
- 2026-12-31: the front says it is empty, and whose money it handles (#209).
