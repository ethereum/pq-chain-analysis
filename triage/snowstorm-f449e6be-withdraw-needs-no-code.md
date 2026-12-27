---
id: snowstorm-f449e6be-withdraw-needs-no-code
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
  address: '0xf449e6beac410b030d4f848672505d4b35ddd415'
  name: SnowStorm
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xf449e6beac410b030d4f848672505d4b35ddd415#code
  proxy_of: null
  copies: 3
  family: '0x9c650e075ce6059c015fe1d66c10c628d63eeb48dc10fb80b0d53ad62bd1688e'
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
  source: '0xf449e6beac410b030d4f848672505d4b35ddd415'
  file: SnowStorm.sol
  line: 218
  has: extcodesize(_addr)
  says: isHuman reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-require
  source: '0xf449e6beac410b030d4f848672505d4b35ddd415'
  file: SnowStorm.sol
  line: 219
  has: require(_codeLength == 0, "sorry humans only");
  says: isHuman reverts unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: '0xf449e6beac410b030d4f848672505d4b35ddd415'
  file: SnowStorm.sol
  lines:
  - 505
  - 507
  has: isHuman()
  says: withdraw carries the isHuman check
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: '0xf449e6beac410b030d4f848672505d4b35ddd415'
  file: SnowStorm.sol
  line: 537
  has: plyr_[_pID].addr.transfer(_eth);
  says: withdraw pays the player's own address when it also ends a round
  for:
  - evidence-1
- id: payout-2
  source: '0xf449e6beac410b030d4f848672505d4b35ddd415'
  file: SnowStorm.sol
  line: 566
  has: plyr_[_pID].addr.transfer(_eth);
  says: withdraw pays the player's own address
  for:
  - evidence-1
- id: activated
  call: '0xf449e6beac410b030d4f848672505d4b35ddd415'
  fn: activated_()(bool)
  is: 'true'
  says: the game is active, so withdraw passes its first check
  for:
  - what
- id: caller-with-code
  call: '0xf449e6beac410b030d4f848672505d4b35ddd415'
  data: '0x3ccfd60b'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: sorry humans only
  says: withdraw called from an address with code reverts at the code-size check
  for:
  - what
  - justification
- id: caller-without-code
  call: '0xf449e6beac410b030d4f848672505d4b35ddd415'
  data: '0x3ccfd60b'
  from: '0xa53406ec936758685572db8e301de71107fcf11d'
  is: 0x
  says: withdraw called from the player's address, which has no code, succeeds
  for:
  - justification
- id: player-with-code
  call: '0xf449e6beac410b030d4f848672505d4b35ddd415'
  data: '0x3ccfd60b'
  from: '0xa53406ec936758685572db8e301de71107fcf11d'
  override:
    '0xa53406ec936758685572db8e301de71107fcf11d':
      code: '0x00'
  reverts_with: sorry humans only
  says: withdraw called from the same player, given one byte of code by a state override, reverts at the code-size
    check
  for:
  - what
  - justification
- id: playerbook-only
  source: '0xf449e6beac410b030d4f848672505d4b35ddd415'
  file: SnowStorm.sol
  line: 1132
  has: require (msg.sender == address(PlayerBook)
  says: only the PlayerBook can set a player's address in the game
  for:
  - justification
- id: eth-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf449e6beac410b030d4f848672505d4b35ddd415']
  is: '0'
  at: 26714000
  says: the contract holds no ETH
  for:
  - notes
- id: round-now
  call: '0xf449e6beac410b030d4f848672505d4b35ddd415'
  fn: rID_()(uint256)
  is: '1'
  at: 26714000
  says: the game is still in its first round
  for:
  - notes
sources:
- who: skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related:
- snowstorm-b2b30d39-withdraw-needs-no-code
---

## What happens

SnowStorm is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses callers that have code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xf449e6beac410b030d4f848672505d4b35ddd415#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.

## Reviewer notes

### Mechanism

The same code family as 0xb2b30d39074c52a60283a26f238abff31fcb4217 (the same code), whose reviewed card (snowstorm-b2b30d39-withdraw-needs-no-code) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,653,800 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check player-id and what rests on it (evidence-2), because it gives FAIL: 0.
- Left out here: check player-vaults and what rests on it (evidence-2, notes), because it gives FAIL: 0, 0, 0.
- Left out with those parts: check weth-code.
- Left out with those parts: check player-code.
- Left out with those parts: check player-nonce.
- Left out with those parts: check playerbook.
- Stake (block 26,714,000): no player is owed ETH. The contract holds none, and it is still in its first round.

### History

- 2026-12-24: Written by script from the reviewed card of the same code (snowstorm-b2b30d39-withdraw-needs-no-code), by tools/copies.py; no reader has read this address.
- 2026-12-26: #5638: added who has something at stake: nobody at block 26,714,000.
