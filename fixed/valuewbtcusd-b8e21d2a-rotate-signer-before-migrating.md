---
id: valuewbtcusd-b8e21d2a-rotate-signer-before-migrating
format: 2
title: Bitcoin price oracle stops updating if its keys move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an oracle key's account takes real code; the admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  name: ValueWBTCUSD
  label: 'deployed by USDD: Deployer 1'
  code: verified
  code_url: https://etherscan.io/address/0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a#code
  copies: 2
  family: 7f5c807702ed84ccbe3bf9ecea89bc25
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace an oracle key with drop and lift before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  file: src/osm/ValueWBTCUSD.sol
  lines:
  - 191
  - 195
  has: return ecrecover(
  says: each price message is recovered with ecrecover over the value, age and WBTCUSD
  for:
  - evidence-1
  - justification
  - what
- id: orcl
  source: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  file: src/osm/ValueWBTCUSD.sol
  lines:
  - 106
  - 108
  has: require(orcl[signer] == 1, "BaseValue/invalid-oracle");
  says: the recovered address must be in the stored oracle set
  for:
  - evidence-1
  - justification
  - what
- id: barlen
  source: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  file: src/osm/ValueWBTCUSD.sol
  line: 98
  has: require(val_.length == bar, "BaseValue/bar-too-low");
  says: poke takes exactly bar signed prices
  for:
  - evidence-1
  - what
- id: bar
  call: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  fn: bar()(uint256)
  is: '5'
  says: bar is 5 at the block
  for:
  - evidence-1
  - what
- id: onlypoke
  source: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  file: src/osm/ValueWBTCUSD.sol
  lines:
  - 120
  - 121
  has: val = uint128(val_[val_.length >> 1]);
  says: poke is where the price is written; no other function sets val
  for:
  - what
- id: lift
  source: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  file: src/osm/ValueWBTCUSD.sol
  lines:
  - 126
  - 135
  has: function lift(address[] calldata a) external auth {
  says: an authorized ward adds oracle keys
  for:
  - action
  - evidence-2
  - justification
- id: drop
  source: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  file: src/osm/ValueWBTCUSD.sol
  lines:
  - 137
  - 143
  has: function drop(address[] calldata a) external auth {
  says: an authorized ward removes oracle keys
  for:
  - action
  - evidence-2
  - justification
- id: ward
  call: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  fn: wards(address)(uint256)
  args:
  - '0x045a1b4cc48483f55e2d266a601b683ed95aaa3c'
  is: '1'
  says: the pause proxy 0x045a1b4c is a ward of this oracle
  for:
  - action
  - evidence-2
  - justification
- id: proxyowner
  call: '0x045a1b4cc48483f55e2d266a601b683ed95aaa3c'
  fn: owner()(address)
  is: '0xdfb2d51f02738a96b13bead58efc91447bfb8af8'
  says: the pause 0xdfb2d51f owns the pause proxy
  for:
  - evidence-2
- id: settl
  tx: '0x338b11659239c4b27f27f96e96c2cd090640cc7bc70876b9cd1888d4cf4db7e8'
  to: '0x532af15add2ea5f092116a08e4ce6e4245be61f9'
  ok: true
  says: a Safe transaction through the pause set this oracle's ttl on 2026-09-29, so the admin path is in use
  for:
  - evidence-3
- id: ttl
  call: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  fn: ttl()(uint256)
  is: '86401'
  says: a price counts as fresh for 86,401 seconds
  for:
  - what
- id: age
  call: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  fn: age()(uint32)
  is: '1780696727'
  says: the last poke was at 1780696727, 2026-06-05
  for:
  - what
- id: peek
  source: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  file: src/osm/ValueWBTCUSD.sol
  line: 84
  has: block.timestamp - age <= ttl
  says: peek reports the price as invalid once it is older than ttl
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  is: '0'
  says: the oracle holds no ETH
  for:
  - notes
- id: slot15
  call: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  fn: slot(uint8)(address)
  args:
  - '15'
  is: '0x0f0c5274f9a275df809b346b2dcdbf5dabfb98d2'
  says: oracle key 0x0F0C5274F9a275Df809B346B2Dcdbf5Dabfb98d2 is in the set
  for:
  - notes
- id: code15
  code: '0x0f0c5274f9a275df809b346b2dcdbf5dabfb98d2'
  is: empty
  says: oracle key 0x0F0C5274F9a275Df809B346B2Dcdbf5Dabfb98d2 has no code
  for:
  - notes
- id: slot16
  call: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  fn: slot(uint8)(address)
  args:
  - '16'
  is: '0x100b7f2907629068a1c889ccf3f91a523e976081'
  says: oracle key 0x100b7f2907629068a1C889cCF3F91a523E976081 is in the set
  for:
  - notes
- id: code16
  code: '0x100b7f2907629068a1c889ccf3f91a523e976081'
  is: empty
  says: oracle key 0x100b7f2907629068a1C889cCF3F91a523E976081 has no code
  for:
  - notes
- id: slot50
  call: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  fn: slot(uint8)(address)
  args:
  - '50'
  is: '0x32ae10dbd2a1e26f2adc1dda1bee2cc7319a578a'
  says: oracle key 0x32ae10DbD2A1E26F2adc1dDa1bee2CC7319a578A is in the set
  for:
  - notes
- id: code50
  code: '0x32ae10dbd2a1e26f2adc1dda1bee2cc7319a578a'
  is: empty
  says: oracle key 0x32ae10DbD2A1E26F2adc1dDa1bee2CC7319a578A has no code
  for:
  - notes
- id: slot59
  call: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  fn: slot(uint8)(address)
  args:
  - '59'
  is: '0x3b02137c1051904a30542c12806de6b6e09407f7'
  says: oracle key 0x3b02137c1051904a30542C12806dE6B6E09407f7 is in the set
  for:
  - notes
- id: code59
  code: '0x3b02137c1051904a30542c12806de6b6e09407f7'
  is: empty
  says: oracle key 0x3b02137c1051904a30542C12806dE6B6E09407f7 has no code
  for:
  - notes
- id: slot69
  call: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  fn: slot(uint8)(address)
  args:
  - '69'
  is: '0x453b22245b057ea8af2ad610121c9b16be9d4589'
  says: oracle key 0x453B22245b057Ea8AF2aD610121c9b16Be9D4589 is in the set
  for:
  - notes
- id: code69
  code: '0x453b22245b057ea8af2ad610121c9b16be9d4589'
  is: empty
  says: oracle key 0x453B22245b057Ea8AF2aD610121c9b16Be9D4589 has no code
  for:
  - notes
- id: slot170
  call: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  fn: slot(uint8)(address)
  args:
  - '170'
  is: '0xaa983c5b6a8b9d89a06eadb98f59459cfd5c94c8'
  says: oracle key 0xAA983c5b6A8b9D89A06EADB98f59459CFd5c94c8 is in the set
  for:
  - notes
- id: code170
  code: '0xaa983c5b6a8b9d89a06eadb98f59459cfd5c94c8'
  is: empty
  says: oracle key 0xAA983c5b6A8b9D89A06EADB98f59459CFd5c94c8 has no code
  for:
  - notes
- id: slot185
  call: '0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a'
  fn: slot(uint8)(address)
  args:
  - '185'
  is: '0xb9b4357f9d788a3e9bf27165884b5cd558e0598a'
  says: oracle key 0xb9B4357F9D788a3E9Bf27165884B5cd558E0598A is in the set
  for:
  - notes
- id: code185
  code: '0xb9b4357f9d788a3e9bf27165884b5cd558e0598a'
  is: empty
  says: oracle key 0xb9B4357F9D788a3E9Bf27165884B5cd558E0598A has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b8e21d2a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xb8e21d2a is a Sky median oracle (WBTC/USD): poke accepts a price signed by 5 of its 7 stored
    ECDSA oracle keys, with no ERC-1271 path; a live ward, the pause proxy, replaces keys with drop and lift. The
    last poke was 2026-06-05, so it is dormant but kept configured (ttl changed 2026-09). PQ-17, INFORMATIONAL (re-rated
    from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: poke takes 5 signed prices recovered by ecrecover against the stored orcl set (bar=5 at the block) and lift/drop let a ward rotate keys: PQ-17 fits and every check returned ok."
  claims: "10ee1ff0d01d1894cc4a7c6eed13678d58463e6038eeb86aacc2af5144301218"
related: []
---

## What happens

This WBTC/USD oracle takes a new price only when 5 keys of its oracle set sign it with ECDSA. An oracle key whose account takes real code stops counting; an EIP-7702 delegation keeps working. It was last updated on 2026-06-05, so its price is stale.

## Evidence

- [poke](https://etherscan.io/address/0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a#code) recovers each signed price with ecrecover, requires its signer in the oracle set, and takes exactly bar (5) prices.
- [lift and drop](https://etherscan.io/address/0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a#code) let a ward replace oracle keys; the pause proxy 0x045a1b4c is a ward.
- [A Safe transaction through the pause](https://etherscan.io/tx/0x338b11659239c4b27f27f96e96c2cd090640cc7bc70876b9cd1888d4cf4db7e8) changed this oracle's ttl in September 2026.

## Reviewer notes

### Mechanism

poke (lines 94-124) requires exactly bar prices (bar is 5), recovers each with recover (lines 191-195: ecrecover over the Ethereum signed message of value, age and WBTCUSD), requires orcl[signer] == 1 (line 108), fresh and ordered prices and distinct signers by their first byte, then stores the median and the time. No other function sets the price. lift and drop (lines 126-143) are auth: a ward adds or removes keys. The pause proxy 0x045a1b4c is a ward; its owner is the pause 0xdfb2d51f, which executed setTTL on this oracle in tx 0x338b1165 (2026-09-29). The set holds 7 keys (slots 15, 16, 50, 59, 69, 170, 185), each with no code and nonce 0. The last poke was 2026-06-05; ttl is 86,401 s, so peek reports the price invalid at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for oracle keys with code: poke has none (lines 104-118).
- Ruled out: a direct path: no function sets the price without signatures; lift and drop change the key set only.
- Ruled out: the family replay 0x610167bd (reverts with code at the signer) calls the other copy 0xf396a8cd, which has a different oracle set and is poked daily; it is not cited here.
- Ruled out: nothing breaks under EIP-8151 alone: the recovery forwards all gas (source has no gas amount), and the keys have no code.
- Ruled out: not-affected as a retired copy: the admin changed this oracle's ttl on 2026-09-29, after its last poke, so it is dormant, not shown to be retired.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
