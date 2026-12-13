---
id: valueethusd-d1e6aae6-rotate-signer-before-migrating
format: 2
title: Ether price feed stops updating if its oracles move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if oracle accounts move to real code; the change alone breaks nothing.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe'
  name: ValueETHUSD
  label: 'deployed by USDD: Deployer 1'
  code: verified
  code_url: https://etherscan.io/address/0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe#code
  copies: 2
  family: 12bb3918c3929f9e437746636f7ce5af
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 22
impact: liveness
evidence_level: source
checks:
- id: ecdsa
  source: '0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe'
  file: src/osm/values.sol
  line: 13
  has: return ecrecover(
  says: the price signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: orcl-check
  source: '0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe'
  file: src/osm/oracles/BaseValue.sol
  lines:
  - 104
  - 106
  has: require(orcl[signer] == 1, "BaseValue/invalid-oracle");
  says: the recovered address must be an authorized oracle or poke reverts
  for:
  - evidence-1
  - justification
  - what
- id: bar-check
  source: '0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe'
  file: src/osm/oracles/BaseValue.sol
  line: 96
  has: require(val_.length == bar, "BaseValue/bar-too-low");
  says: poke needs exactly bar signed prices
  for:
  - what
- id: bloom
  source: '0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe'
  file: src/osm/oracles/BaseValue.sol
  line: 114
  has: require((bloom >> sl) % 2 == 0, "BaseValue/oracle-already-signed");
  says: each signed price must come from a different oracle
  for:
  - what
- id: bar
  call: '0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe'
  fn: bar()(uint256)
  is: '7'
  says: the quorum is seven signed prices
  for:
  - evidence-2
  - what
- id: age
  call: '0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe'
  fn: age()(uint32)
  is: '1793780387'
  says: the time of the last price update
  for:
  - what
- id: ttl
  call: '0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe'
  fn: ttl()(uint256)
  is: '86400'
  says: a price is valid for one day
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block time, 1,189,092 seconds (about 14 days) after the last update
  for:
  - what
- id: poke-tx
  tx: '0xfdaf786b18a05217a1c2c0e3fda2f2a95d61d4fd861155e24807c2e8deb54acc'
  to: '0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe'
  ok: true
  says: the last price update to this address succeeded
  for:
  - evidence-2
  - justification
- id: sig1
  call: '0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe'
  fn: orcl(address)(uint256)
  args:
  - '0xaa983c5b6a8b9d89a06eadb98f59459cfd5c94c8'
  is: '1'
  says: an oracle recovered in the last update is in the set
  for:
  - evidence-2
- id: sig2
  call: '0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe'
  fn: orcl(address)(uint256)
  args:
  - '0x32ae10dbd2a1e26f2adc1dda1bee2cc7319a578a'
  is: '1'
  says: an oracle recovered in the last update is in the set
  for:
  - evidence-2
- id: sig3
  call: '0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe'
  fn: orcl(address)(uint256)
  args:
  - '0xb9b4357f9d788a3e9bf27165884b5cd558e0598a'
  is: '1'
  says: an oracle recovered in the last update is in the set
  for:
  - evidence-2
- id: sig1-code
  code: '0xaa983c5b6a8b9d89a06eadb98f59459cfd5c94c8'
  is: empty
  says: that oracle has no code at the block
  for:
  - notes
- id: rotate
  source: '0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe'
  file: src/osm/oracles/BaseValue.sol
  lines:
  - 124
  - 141
  has: function drop(address[] calldata a) external auth {
  says: lift and drop, callable by a ward, add and remove oracle keys
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d1e6aae6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xd1e6aae6 is a Sky median oracle (ETH/USD): a price is accepted only with 7 ECDSA signatures
    from distinct oracles in its set, with no ERC-1271 path, so an oracle whose account takes real code stops counting.
    The last price is about 14 days old at the block, past its one-day validity. PQ-17, INFORMATIONAL (re-rated
    from LOW), candidate: who holds wards and can replace oracle keys needs a log read, so the action is empty.
    Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Claims settled by checks and source: poke takes only bar=7 ecrecover-signed prices from orcl==1 oracles, no signature-free price path, lift/drop rotate keys; PQ-17 stored signer set fits."
  claims: "c44a094c2a2ad3e048af0bebfa844b913c4a0238feb37fac607f7cb9385c9b92"
related: []
---

## What happens

This ETH/USD price feed takes a new price only with seven ECDSA-signed prices from seven different oracles in its set. An oracle whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Its last price is about 14 days old, past its one-day validity.

## Evidence

- The [verified source](https://etherscan.io/address/0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe#code) recovers each price signature with ecrecover and requires the signer to be an authorized oracle.
- Its [last price update](https://etherscan.io/tx/0xfdaf786b18a05217a1c2c0e3fda2f2a95d61d4fd861155e24807c2e8deb54acc) carried seven oracle signatures and succeeded.

## Reviewer notes

### Mechanism

poke (BaseValue.sol lines 92-122) requires exactly bar signed prices (bar is 7 at the block), recovers each with ecrecover over the price, its age and wat (values.sol lines 12-17), requires orcl[signer] == 1, fresh ages, sorted values and distinct signers by the first address byte, then stores the median. lift and drop (lines 124-141), callable only by an address with wards == 1, add and remove oracle keys; rely and deny (line 28) manage wards. A ward can therefore replace an oracle key before that oracle moves to real code, if a live ward exists. No function sets the price without the oracle signatures.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for oracles with code: poke has none (BaseValue.sol lines 92-122).
- Ruled out: a direct path: no function other than poke sets val; wards can only change the oracle set, the quorum, the validity and the readers.
- Ruled out: the replay 0x66595e96b6923e3b85f415864397704d057ba12ce53c80cbc6ec46a424f70d44 belongs to the copy 0x2c32f6d19bcb29425a0e7179ff2fd461287eaa20, not to this address, so it is not cited; it succeeds under EIP-8151 alone and fails only with code at the signer.
- Ruled out: a break by the change alone: no fixed gas amount is given to ecrecover in the source, and the last real update here succeeded with seven recoveries.
- Ruled out: unset keys: the three oracles recovered in the last update are in the set (orcl == 1) and have no code at the block.

### Questions

- Who holds wards (and can call lift and drop to replace an oracle key) at block 26,438,999? The contract was created by an internal call in block 25,144,549, its constructor grants wards to that creator without an event, and later rely/deny events need a log read of this address.
- Which contracts are whitelisted readers (bud) of this price, and whose money relies on it? This needs the Kiss events of this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
