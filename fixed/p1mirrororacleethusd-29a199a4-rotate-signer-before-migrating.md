---
id: p1mirrororacleethusd-29a199a4-rotate-signer-before-migrating
format: 2
title: Mirror price oracle refuses feeds whose accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if feeds move to real code; a key the mirrored oracle drops can then be dropped here
  too.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29a199a49af8d657c110418c2b0d2f932b025de7'
  name: P1MirrorOracleETHUSD
  project: dydx
  code: verified
  code_url: https://etherscan.io/address/0x29a199a49af8d657c110418c2b0d2f932b025de7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xba2906b18b069b40c6d2cafd392e76ad479b1b53'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1055
impact: liveness
action: Have a feed's key replaced on the mirrored ETHUSD oracle before that feed moves to real code, then call
  drop and lift here.
evidence_level: source
checks:
- id: ecdsa
  source: '0x29a199a49af8d657c110418c2b0d2f932b025de7'
  file: P1MirrorOracleETHUSD.sol
  line: 662
  has: return ecrecover(
  says: each price message is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  source: '0x29a199a49af8d657c110418c2b0d2f932b025de7'
  file: P1MirrorOracleETHUSD.sol
  line: 494
  has: 'require(_ORCL_[signer] == 1, "P1MirrorOracle#poke: Invalid signer");'
  says: the recovered address must be an authorized feed
  for:
  - evidence-1
  - what
- id: barlen
  source: '0x29a199a49af8d657c110418c2b0d2f932b025de7'
  file: P1MirrorOracleETHUSD.sol
  line: 471
  has: 'require(val_.length == _BAR_, "P1MirrorOracle#poke: Wrong number of messages");'
  says: poke takes exactly _BAR_ signed messages
  for:
  - evidence-1
  - what
- id: bar
  call: '0x29a199a49af8d657c110418c2b0d2f932b025de7'
  fn: _BAR_()(uint256)
  is: 13
  says: 13 signed messages are required at the block
  for:
  - evidence-1
  - what
- id: age
  call: '0x29a199a49af8d657c110418c2b0d2f932b025de7'
  fn: _AGE_()(uint32)
  is: 1788737075
  says: the price was last set at 2026-09-06 23:24:35 UTC
  for:
  - evidence-2
  - what
- id: drop
  source: '0x29a199a49af8d657c110418c2b0d2f932b025de7'
  file: P1MirrorOracleETHUSD.sol
  lines:
  - 554
  - 563
  has: I_MakerOracle(_ORACLE_).orcl(signer) == 0,
  says: drop, open to any caller, removes a feed once the underlying oracle no longer authorizes it
  for:
  - action
  - justification
  - what
- id: lift
  source: '0x29a199a49af8d657c110418c2b0d2f932b025de7'
  file: P1MirrorOracleETHUSD.sol
  lines:
  - 523
  - 532
  has: I_MakerOracle(_ORACLE_).orcl(signer) == 1,
  says: lift, open to any caller, adds a feed the underlying oracle authorizes
  for:
  - action
  - what
- id: oracle
  call: '0x29a199a49af8d657c110418c2b0d2f932b025de7'
  fn: _ORACLE_()(address)
  is: '0x64de91f5a373cd4c28de3600cb34c7c6ce410c85'
  says: the oracle whose feed list this one mirrors
  for:
  - action
  - what
- id: uwat
  call: '0x64de91f5a373cd4c28de3600cb34c7c6ce410c85'
  fn: wat()(bytes32)
  is: '0x4554485553440000000000000000000000000000000000000000000000000000'
  says: the mirrored oracle is an ETHUSD oracle
  for:
  - what
- id: uward
  call: '0x64de91f5a373cd4c28de3600cb34c7c6ce410c85'
  fn: wards(address)(uint256)
  args:
  - '0xbe8e3e3618f7474f8cb1d074a26affef007e98fb'
  is: 1
  says: the mirrored oracle has a live ward that can change its feeds
  for:
  - action
- id: tx
  tx: '0x354d4615a61ada8b46af5ab1521b11477922688f621bccc099c64ae16a270eb5'
  ok: true
  says: the transaction that set the current price succeeded
  for:
  - evidence-2
- id: logs
  logs: '0x29a199a49af8d657c110418c2b0d2f932b025de7'
  topic: '0xb78ebc573f1f889ca9e1e0fb62c843c836f3d3a2e1f43ef62940e9b894f4ea4c'
  from: 25921576
  to: 25921576
  count: 1
  has: 6a9df633
  says: this address emitted LogMedianPrice with age 1788737075 in that block
  for:
  - evidence-2
- id: name
  source: '0x29a199a49af8d657c110418c2b0d2f932b025de7'
  file: P1MirrorOracleETHUSD.sol
  line: 710
  has: contract P1MirrorOracleETHUSD is
  says: the verified contract name
  for:
  - name
- id: author
  source: '0x29a199a49af8d657c110418c2b0d2f932b025de7'
  file: P1MirrorOracleETHUSD.sol
  line: 706
  has: '@author dYdX'
  says: the verified source names dYdX as the author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-29a199a4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: dYdX P1MirrorOracleETHUSD: poke needs 13 authorized ECDSA feed signatures (26 feeds, all EOAs);
    feeds copy the mirrored Maker oracle via drop and lift, controlled by a live Maker ward. PQ-17 INFORMATIONAL.
    Refuter agreed (4 mirrored feeds not yet lifted here).'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source: poke needs 13 distinct authorized ECDSA feed signatures, no 1271; feeds are copied from the mirrored oracle with drop and lift, which a live Maker ward controls. PQ-17 INFORMATIONAL fits. Trace refused by the gateway."
  claims: "2592b8ae0c4af66295949c4a913fc58734c5434f292cbfe7e0547226212c58e0"
related: []
---

## What happens

This oracle sets its ETH/USD price only when 13 different authorized feeds sign it with ECDSA; it was last set on 2026-09-06. A feed whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Its feed list copies the ETHUSD oracle it mirrors.

## Evidence

- [poke](https://etherscan.io/address/0x29a199a49af8d657c110418c2b0d2f932b025de7#code) recovers each price signature with ecrecover and needs as many authorized signers as the bar, 13.
- [This transaction](https://etherscan.io/tx/0x354d4615a61ada8b46af5ab1521b11477922688f621bccc099c64ae16a270eb5) set the current price on 2026-09-06.

## Reviewer notes

### Mechanism

poke (lines 462-518) requires exactly _BAR_ messages (line 471, _BAR_ is 13 at the block), recovers each with ecrecover over the signed hash of (val, age, ETHUSD) (lines 651-671) and requires _ORCL_[signer] == 1 (line 494) and a distinct signer id per message. A feed whose account takes real code recovers nothing under EIP-8151 and fails line 494. The signer list is not set by the owner: lift (lines 523-549) and drop (lines 554-579) have no access modifier and only mirror the underlying oracle _ORACLE_ (0x64de91f5..., wat ETHUSD, bar 13): lift needs orcl == 1 there, drop needs orcl == 0 there. So a key is replaced here once the underlying oracle drops it and lifts a new one; anyone can then call drop and lift. 26 slots are filled at the block, so 13 feeds that can still sign are enough. The underlying oracle's wards include 0xbe8e3e36... (wards = 1).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for feeds with code: recover (lines 651-671) calls ecrecover only.
- Ruled out: a fixed gas amount: the Solidity ecrecover builtin forwards the available gas; the scanner found no constant gas on the call.
- Ruled out: the owner (0xba2906b1..., a contract) replacing feeds: onlyOwner guards only kiss and diss (reader access), not lift, drop or setBar.
- Ruled out: a closed path: the price was set on 2026-09-06 by a successful transaction with LogMedianPrice from this address; checkSynced shows one key of the underlying oracle (slot 250) not yet lifted here, which anyone can lift.
- Ruled out: the underlying oracle itself was last updated 2025-04-28 (age 1745837015); this mirror is poked separately and still runs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for issue #6132. Holds.
