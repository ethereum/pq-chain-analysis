---
id: contract-46943174-withdraw-needs-no-code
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
  address: '0x469431743a71bd7a0f985ddebbefea4b31f5dfd9'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x469431743a71bd7a0f985ddebbefea4b31f5dfd9#code
  proxy_of: null
  copies: 2
  family: '0x3c7d889cdf27dab97f8991c96bc7f4072bf2b455ab1c0a0cf9a777731888194c'
  upgradeable: 'no'
  admin: null
value:
  usd: 1
  whose:
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change.
evidence_level: onchain
checks:
- id: gate
  bytecode: '0x469431743a71bd7a0f985ddebbefea4b31f5dfd9'
  has: 33803b
  says: the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: '0x469431743a71bd7a0f985ddebbefea4b31f5dfd9'
  has: 736f7272792068756d616e73206f6e6c79
  says: the runtime code carries the revert reason sorry humans only
  for:
  - what
  - evidence-1
- id: withdraw-selector
  selector: '0x469431743a71bd7a0f985ddebbefea4b31f5dfd9'
  fn: withdraw()
  says: the contract has a withdraw() function
  for:
  - what
  - evidence-1
- id: activated
  call: '0x469431743a71bd7a0f985ddebbefea4b31f5dfd9'
  fn: activated_()(bool)
  is: 'true'
  says: the game is active, so withdraw passes its first check
  for:
  - what
- id: caller-with-code
  call: '0x469431743a71bd7a0f985ddebbefea4b31f5dfd9'
  data: '0x3ccfd60b'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: sorry humans only
  says: withdraw called from an address with code reverts at the code-size check
  for:
  - what
  - justification
  - action
- id: caller-without-code
  call: '0x469431743a71bd7a0f985ddebbefea4b31f5dfd9'
  data: '0x3ccfd60b'
  from: '0x36a1e87bdd8388b744f3acaba669d1b8fa61a612'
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
- contract-0fc53f7c-withdraw-needs-no-code
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them in withdraw, which refuses callers that have code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x469431743a71bd7a0f985ddebbefea4b31f5dfd9#code) reads the caller's code size and reverts with "sorry humans only"; withdraw() is how a player takes its vaults out.

## Reviewer notes

### Mechanism

The same code family as 0x0fc53f7c2659a708f46d0c4336eb8c1e0f551307 (the same code), whose reviewed card (contract-0fc53f7c-withdraw-needs-no-code) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,653,800 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check player-id and what rests on it (evidence-2), because it gives FAIL: 0.
- Left out here: check player-vaults and what rests on it (evidence-2, notes), because it gives FAIL: 0, 0, 0.
- Left out here: check delegated-id and what rests on it (evidence-3), because it gives FAIL: 0.
- Left out here: check delegated-vaults and what rests on it (evidence-3, notes), because it gives FAIL: 0, 0, 0.
- Left out with those parts: check weth-code.
- Left out with those parts: check player-code.
- Left out with those parts: check player-nonce.
- Left out with those parts: check delegated-refused.
- Left out with those parts: check delegated-code.

### History

- 2026-12-24: first written by tools/copies.py from contract-0fc53f7c-withdraw-needs-no-code.
- 2026-12-30: a card of its own: it no longer follows the card it was copied from, whose other facts do not hold here. Still to be confirmed by a reader (#209).
- 2026-12-31: `whose` emptied: the player this card named has nothing here, and the code is not verified (#209).
