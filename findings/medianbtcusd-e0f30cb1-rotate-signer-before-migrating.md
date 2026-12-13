---
id: medianbtcusd-e0f30cb1-rotate-signer-before-migrating
format: 2
title: BTC price feed stops updating if its oracles move accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if oracles move to real code; a ward can drop their keys and lift new ones first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0f30cb149faadc7247e953746be9bbbb6b5751f'
  name: MedianBTCUSD
  code: verified
  code_url: https://etherscan.io/address/0xe0f30cb149faadc7247e953746be9bbbb6b5751f#code
  copies: 5
  family: 2948fcb48d451961fbd7453bf3acee57
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Replace with drop and lift any oracle key whose holder plans to move that account to real code, before it
  moves.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe0f30cb149faadc7247e953746be9bbbb6b5751f'
  file: lib/median/src/median.sol
  lines:
  - 75
  - 80
  has: return ecrecover(
  says: recover is a plain ecrecover over an eth_sign hash; the BTCUSD contract overrides it with the same code
    and its own wat
  for:
  - evidence-1
  - justification
  - what
- id: call94
  source: '0xe0f30cb149faadc7247e953746be9bbbb6b5751f'
  file: lib/median/src/median.sol
  line: 94
  has: address signer = recover(val_[i], age_[i], v[i], r[i], s[i]);
  says: poke recovers the signer of each price
  for:
  - evidence-1
  - what
- id: wat
  call: '0xe0f30cb149faadc7247e953746be9bbbb6b5751f'
  fn: wat()(bytes32)
  is: '0x4254435553440000000000000000000000000000000000000000000000000000'
  says: the feed's pair is BTCUSD
  for:
  - what
- id: orcl
  source: '0xe0f30cb149faadc7247e953746be9bbbb6b5751f'
  file: lib/median/src/median.sol
  lines:
  - 94
  - 96
  has: require(orcl[signer] == 1, "Median/invalid-oracle");
  says: the recovered address must be a listed oracle
  for:
  - evidence-1
  - justification
  - what
- id: barlen
  source: '0xe0f30cb149faadc7247e953746be9bbbb6b5751f'
  file: lib/median/src/median.sol
  line: 86
  has: require(val_.length == bar, "Median/bar-too-low");
  says: poke needs exactly bar signed prices
  for:
  - evidence-1
  - what
- id: barval
  call: '0xe0f30cb149faadc7247e953746be9bbbb6b5751f'
  fn: bar()(uint256)
  is: '13'
  says: the quorum is 13 at the block
  for:
  - evidence-1
  - what
- id: age
  call: '0xe0f30cb149faadc7247e953746be9bbbb6b5751f'
  fn: age()(uint32)
  is: '1736974283'
  says: the last poke was at 2025-01-15 20:51 UTC
  for:
  - what
- id: lift
  source: '0xe0f30cb149faadc7247e953746be9bbbb6b5751f'
  file: lib/median/src/median.sol
  lines:
  - 114
  - 122
  has: orcl[a[i]] = 1;
  says: lift adds oracle keys, auth only
  for:
  - action
  - evidence-2
  - justification
- id: drop
  source: '0xe0f30cb149faadc7247e953746be9bbbb6b5751f'
  file: lib/median/src/median.sol
  lines:
  - 124
  - 129
  has: orcl[a[i]] = 0;
  says: drop removes oracle keys, auth only
  for:
  - action
  - evidence-2
  - justification
- id: setbar
  source: '0xe0f30cb149faadc7247e953746be9bbbb6b5751f'
  file: lib/median/src/median.sol
  lines:
  - 131
  - 135
  has: require(bar_ % 2 != 0, "Median/quorum-not-odd-number");
  says: setBar sets an odd quorum, auth only
  for:
  - evidence-2
- id: auth
  source: '0xe0f30cb149faadc7247e953746be9bbbb6b5751f'
  file: lib/median/src/median.sol
  line: 39
  has: require(wards[msg.sender] == 1, "Median/not-authorized");
  says: auth functions need a ward
  for:
  - evidence-2
- id: ward
  call: '0xe0f30cb149faadc7247e953746be9bbbb6b5751f'
  fn: wards(address)(uint256)
  args:
  - '0xbe8e3e3618f7474f8cb1d074a26affef007e98fb'
  is: '1'
  says: 0xbe8e…98fb is a ward at the block
  for:
  - action
  - evidence-2
  - justification
- id: wardcode
  code: '0xbe8e3e3618f7474f8cb1d074a26affef007e98fb'
  is: contract
  says: the ward is a contract
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e0f30cb1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Maker MedianBTCUSD: a new price needs 13 of 30 stored ECDSA oracle keys (all codeless); a ward (the
    Maker pause proxy under DSPause) can drop and lift keys first. Dormant since 2025-01-15 and the WBTC feed now
    reads another source. INFORMATIONAL PQ-17. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: poke needs bar (13) signatures recovered by plain ecrecover and checked only against orcl (median.sol 86-96); auth lift/drop/setBar (114-135) and a live ward (wards=1) let keys rotate"
  claims: "413c6bb8815c3cc45e4be674e31690fdf13fe3f6a4b812780b1fe0ca8f6f1f84"
related: []
---

## What happens

This BTC/USD feed takes a new price only when 13 keys from its stored oracle list sign it with ECDSA. An oracle whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Its last price dates from 2025-01-15.

## Evidence

- [poke](https://etherscan.io/address/0xe0f30cb149faadc7247e953746be9bbbb6b5751f#code) recovers each price signature with ECDSA, requires a listed oracle and exactly 13 signatures.
- [A ward](https://etherscan.io/address/0xbe8e3e3618f7474f8cb1d074a26affef007e98fb) can drop and lift oracle keys and set a lower odd quorum.

## Reviewer notes

### Mechanism

poke (lib/median/src/median.sol 82-112) requires val_.length == bar (13 at the block), recovers each (val, age, wat) message with recover (plain ecrecover over an eth_sign hash; MedianBTCUSD overrides it with the same code and wat BTCUSD), requires orcl[signer] == 1, rising ages and ordered values, and a distinct first byte per signer, then stores the median. The recovered address is compared only with the stored orcl mapping. lift and drop (114-129, auth) add and remove oracle keys; setBar (131-135, auth) sets an odd quorum. No function sets the price without the signatures. Wards: 0xbe8e3e3618f7474f8cb1d074a26affef007e98fb holds wards = 1 and is a contract; other wards can only be listed from logs. At the block, 30 slots hold oracle keys, each with orcl = 1 and no code (read slot(0..255), orcl and code one by one). age is 1736974283 (2025-01-15), so nobody has poked it since. The price feed 0xf185d0682d50819263941e5f4eacc763cc5c6c42 is still whitelisted (bud = 1) but its src() at the block is 0x24c392cdbf32cf911b258981a66d5541d85269ce, not this feed.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for oracles with code: poke has none (lib/median/src/median.sol 92-106).
- Ruled out: a way to set the price without signatures: none; only poke writes val.
- Ruled out: keys already with real code: all 30 listed oracle keys have no code at the block.
- Ruled out: closed for good: the feed is dormant since 2025-01-15, but listed oracles can still poke and a ward contract with wards = 1 can change keys and quorum.
- Ruled out: a rated issue: no fixed gas amount; ecrecover is a plain Solidity call with all gas; the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
