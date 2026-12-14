---
id: valuewstethusd-21e696ea-rotate-signer-before-migrating
format: 2
title: Wrapped staked ether price feed stops updating if its oracles move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an oracle moves its account to real code; the wards can swap its key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21e696ea8d94f6969fa587577a3d8a2c5be5af1b'
  name: ValueWSTETHUSD
  code: verified
  code_url: https://etherscan.io/address/0x21e696ea8d94f6969fa587577a3d8a2c5be5af1b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Lift a new oracle key and drop the old one before that oracle's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x21e696ea8d94f6969fa587577a3d8a2c5be5af1b'
  file: src/osm/ValueWSTETHUSD.sol
  line: 17
  has: return ecrecover(
  says: the price signature is recovered with plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: orcl
  source: '0x21e696ea8d94f6969fa587577a3d8a2c5be5af1b'
  file: src/osm/oracles/BaseValue.sol
  line: 106
  has: require(orcl[signer] == 1, "BaseValue/invalid-oracle");
  says: the recovered address must be an authorized oracle
  for:
  - evidence-1
  - justification
  - what
- id: bar
  source: '0x21e696ea8d94f6969fa587577a3d8a2c5be5af1b'
  file: src/osm/oracles/BaseValue.sol
  line: 96
  has: require(val_.length == bar, "BaseValue/bar-too-low");
  says: poke takes exactly bar signed values
  for:
  - evidence-1
  - what
- id: barcall
  call: '0x21e696ea8d94f6969fa587577a3d8a2c5be5af1b'
  fn: bar()(uint256)
  is: '1'
  says: one signature is required at the block
  for:
  - evidence-1
  - what
- id: write
  source: '0x21e696ea8d94f6969fa587577a3d8a2c5be5af1b'
  file: src/osm/oracles/BaseValue.sol
  line: 118
  has: val = uint128(val_[val_.length >> 1]);
  says: poke stores the median of the signed values as the price
  for:
  - what
- id: lift
  source: '0x21e696ea8d94f6969fa587577a3d8a2c5be5af1b'
  file: src/osm/oracles/BaseValue.sol
  lines:
  - 124
  - 133
  has: orcl[a[i]] = 1;
  says: lift, an auth function, authorizes new oracle keys
  for:
  - action
  - evidence-2
  - justification
- id: drop
  source: '0x21e696ea8d94f6969fa587577a3d8a2c5be5af1b'
  file: src/osm/oracles/BaseValue.sol
  lines:
  - 135
  - 141
  has: orcl[a[i]] = 0;
  says: drop, an auth function, removes oracle keys
  for:
  - action
  - evidence-2
  - justification
- id: auth
  source: '0x21e696ea8d94f6969fa587577a3d8a2c5be5af1b'
  file: src/osm/oracles/BaseValue.sol
  line: 31
  has: require(wards[msg.sender] == 1, "BaseValue/not-authorized");
  says: auth functions are open to wards only
  for:
  - action
  - evidence-2
- id: ward
  call: '0x21e696ea8d94f6969fa587577a3d8a2c5be5af1b'
  fn: wards(address)(uint256)
  args:
  - '0x045a1b4cc48483f55e2d266a601b683ed95aaa3c'
  is: '1'
  says: a live ward exists at the block
  for:
  - action
  - evidence-2
  - justification
- id: lifttx
  tx: '0x2d1c4d2b0e4971619b0fec14ad8b5e0dc271779e6531a0880b48369a968de8ad'
  ok: true
  says: a governance transaction lifted oracle key 0xeeadead3...89f0 and succeeded
  for:
  - evidence-2
- id: orcl1
  call: '0x21e696ea8d94f6969fa587577a3d8a2c5be5af1b'
  fn: orcl(address)(uint256)
  args:
  - '0x3b02137c1051904a30542c12806de6b6e09407f7'
  is: '1'
  says: this recovered key is an authorized oracle
  for:
  - notes
- id: orcl2
  call: '0x21e696ea8d94f6969fa587577a3d8a2c5be5af1b'
  fn: orcl(address)(uint256)
  args:
  - '0xeeadead3583fe9970f76e2a63a4a7fba2c5589f0'
  is: '1'
  says: this recovered key is an authorized oracle
  for:
  - notes
- id: code1
  code: '0x3b02137c1051904a30542c12806de6b6e09407f7'
  is: empty
  says: the oracle account has no code
  for:
  - notes
- id: code2
  code: '0xeeadead3583fe9970f76e2a63a4a7fba2c5589f0'
  is: empty
  says: the oracle account has no code
  for:
  - notes
- id: poketx
  tx: '0x42a74d57584608ea5c3309822470558a35398405e40c9537bd22103dcc981dc4'
  to: '0x21e696ea8d94f6969fa587577a3d8a2c5be5af1b'
  ok: true
  says: the latest poke before the block succeeded
  for:
  - notes
- id: age
  call: '0x21e696ea8d94f6969fa587577a3d8a2c5be5af1b'
  fn: age()(uint32)
  is: '1792066715'
  says: the price was last stored at this timestamp
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block's timestamp, about 33.6 days after the last update
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-21e696ea, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ValueWstETHUSD price feed (Maker-style oracle): poke stores a price only when ecrecover returns
    an authorized orcl and bar is 1; no ERC-1271 path, no direct setter. Wards (one a contract owned by a timelock)
    replace oracle keys with lift and drop. Last update about 34 days before the block, so peek reports invalid.
    PQ-17 migration notice, INFORMATIONAL (was LOW). Refuter agreed; no corrections. Who reads the feed is not established.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; one stored key set a live party replaces, a PQ-17 INFORMATIONAL notice"
  claims: "ae3ad9db46fde255c2ac3caf40bf06eeae76a21405ac24259e3c8c46d1df8c54"
related: []
---

## What happens

This feed stores a wstETH/USD price only with a signature from an authorized oracle key, recovered with ECDSA. An oracle whose account takes real code stops counting; an EIP-7702 delegation keeps working. Its last update is about 34 days before this date.

## Evidence

- [poke](https://etherscan.io/address/0x21e696ea8d94f6969fa587577a3d8a2c5be5af1b#code) recovers each signature with ECDSA and requires an authorized oracle; one signature is required.
- lift and drop, open to the contract's wards, add and remove oracle keys, as in [this lift](https://etherscan.io/tx/0x2d1c4d2b0e4971619b0fec14ad8b5e0dc271779e6531a0880b48369a968de8ad).

## Reviewer notes

### Mechanism

poke (BaseValue.sol lines 92-122) requires exactly bar signed values (bar is 1 at the block), recovers each with ecrecover over an Ethereum signed message of (val, age, 'WSTETHUSD') (ValueWSTETHUSD.sol lines 11-25), requires orcl[signer] == 1, and stores the median at line 118; no other function writes the price. lift and drop (lines 124-141) set orcl and are auth, i.e. wards only. wards(0x045a1b4c...aa3c) is 1; that contract's owner() is 0xdfb2d51f...8af8, a pause-style contract whose authority is 0x3ec9b1b5...3118; the lift of 0xeeadead3... at block 26,159,488 went through it. Both oracle keys recovered in recent pokes, 0x3b02137c...07f7 and 0xeeadead3...89f0, are authorized and have no code at the block. Anyone can relay a poke (the last one was sent by an EOA that is not an oracle). Price age 1,792,066,715 against block time 1,794,969,479: about 33.6 days old, beyond the 1-day ttl, so peek reports it invalid; read still returns it to whitelisted readers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an oracle with code: recover is a plain ecrecover (ValueWSTETHUSD.sol line 17) and poke has no other branch.
- Ruled out: a direct path: only poke writes the price (line 118); the wards can change oracles, quorum and ttl but not set a price.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all available gas, no constant gas is given to the precompile; the scanner found no fixed gas.
- Ruled out: key-state: both recently recovered oracle keys have orcl = 1 and no code at the block, and 0x3b02...07f7 has never sent a transaction (presumed live).
- Ruled out: no copies of this code; the project is not named in the source or on chain, and who reads the feed (bud) needs logs, so neither is stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
