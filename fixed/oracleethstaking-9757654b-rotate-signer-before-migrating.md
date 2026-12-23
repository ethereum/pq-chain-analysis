---
id: oracleethstaking-9757654b-rotate-signer-before-migrating
format: 2
title: Alkimiya staking oracle updates stop if its calculator key takes real code
status: candidate
severity: INFORMATIONAL
justification: Updates key 0xbad9…25f4 signs work until it takes real code; the admin can grant the role to a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9757654b5f292862c633b644e091cb82db8fd830'
  name: OracleEthStaking
  project: alkimiya
  code: verified
  code_url: https://etherscan.io/address/0x9757654b5f292862c633b644e091cb82db8fd830#code
  copies: 2
  family: bb582e3cf23be0668978040e489ff04a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the calculator role to a new key with grantRole before key 0xbad9…25f4 takes real code.
evidence_level: executed
checks:
- id: src-pub
  source: '0x9757654b5f292862c633b644e091cb82db8fd830'
  file: node_modules/@alkimiya/v2.1-core/contracts/OracleEthStaking.sol
  line: 49
  has: require(hasRole(PUBLISHER_ROLE, msg.sender), "Update not allowed to everyone");
  says: updateIndex requires a publisher-role caller
  for:
  - evidence-1
  - what
- id: src-recover
  source: '0x9757654b5f292862c633b644e091cb82db8fd830'
  file: node_modules/@alkimiya/v2.1-core/contracts/OracleEthStaking.sol
  line: 66
  has: require(hasRole(CALCULATOR_ROLE, ECDSA.recover(messageHash, signature)), "Invalid signature");
  says: the signature must recover with ECDSA to a calculator-role key
  for:
  - evidence-1
  - justification
  - what
- id: src-grant
  source: '0x9757654b5f292862c633b644e091cb82db8fd830'
  file: node_modules/@openzeppelin/contracts/access/AccessControl.sol
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: grantRole is gated by the role admin role
  for:
  - action
  - evidence-2
- id: team
  source: '0x9757654b5f292862c633b644e091cb82db8fd830'
  file: node_modules/@alkimiya/v2.1-core/contracts/OracleEthStaking.sol
  line: 9
  has: '@title Alkimiya Oracle'
  says: the verified source names Alkimiya as the oracle team
  for:
  - project
- id: calc-role
  call: '0x9757654b5f292862c633b644e091cb82db8fd830'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x49e5b8548b5bb0055e7e9cb1e982f642296e438bfc6aebfb9f4e4d3dd6bb5d6d'
  - '0xbad915306c69c3c160adc25d063dd373803e25f4'
  is: true
  says: this account holds the calculator role at the block
  for:
  - action
  - justification
  - what
- id: calc-eoa
  code: '0xbad915306c69c3c160adc25d063dd373803e25f4'
  is: empty
  says: the calculator account has no code at the block
  for:
  - justification
  - what
- id: pub-role
  call: '0x9757654b5f292862c633b644e091cb82db8fd830'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0ac90c257048ef1c3e387c26d4a99bde06894efbcbff862dc1885c3a9319308a'
  - '0xf097f6f407a064eff3fc4b82ae4c30de19226025'
  is: true
  says: this account holds the publisher role at the block
  for:
  - what
- id: calc-admin
  call: '0x9757654b5f292862c633b644e091cb82db8fd830'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x49e5b8548b5bb0055e7e9cb1e982f642296e438bfc6aebfb9f4e4d3dd6bb5d6d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the calculator role
  for:
  - notes
- id: admin-role
  call: '0x9757654b5f292862c633b644e091cb82db8fd830'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x036f876773f959b0fbb81bbbc4293f0774535d7a'
  is: true
  says: this account holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-eoa
  code: '0x036f876773f959b0fbb81bbbc4293f0774535d7a'
  is: empty
  says: the admin account has no code at the block
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0x036f876773f959b0fbb81bbbc4293f0774535d7a'
  min: 1
  says: the admin account has sent transactions
  for:
  - notes
- id: grant-ok
  call: '0x9757654b5f292862c633b644e091cb82db8fd830'
  data: '0x2f2ff15d49e5b8548b5bb0055e7e9cb1e982f642296e438bfc6aebfb9f4e4d3dd6bb5d6d000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c'
  from: '0x036f876773f959b0fbb81bbbc4293f0774535d7a'
  reverts: false
  says: the admin call granting the calculator role to a new key passes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant-other
  call: '0x9757654b5f292862c633b644e091cb82db8fd830'
  data: '0x2f2ff15d49e5b8548b5bb0055e7e9cb1e982f642296e438bfc6aebfb9f4e4d3dd6bb5d6d000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c'
  from: '0xf097f6f407a064eff3fc4b82ae4c30de19226025'
  reverts_with: 'AccessControl: account'
  says: the same grant from another account reverts
  for:
  - evidence-2
- id: probe-ok
  call: '0x9757654b5f292862c633b644e091cb82db8fd830'
  data: '0x466a263100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004118d370e2934e893a5d716ea1b60ecef06872be6d1725446a4a08164b54567da24b0b6dd169c0b7c805746e4196dacae728759bd6a105e4312ea5670230ae814f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf097f6f407a064eff3fc4b82ae4c30de19226025'
  override:
    '0x9757654b5f292862c633b644e091cb82db8fd830':
      stateDiff:
        '0x806044b553340efd58967cf52bcb11e32e872ec2e5e2cae39cc6c034597804f4': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with a test key given the calculator role, the publisher update signed by that key passes
  for:
  - what
- id: probe-foreign
  call: '0x9757654b5f292862c633b644e091cb82db8fd830'
  data: '0x466a263100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004118d370e2934e893a5d716ea1b60ecef06872be6d1725446a4a08164b54567da24b0b6dd169c0b7c805746e4196dacae728759bd6a105e4312ea5670230ae814f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf097f6f407a064eff3fc4b82ae4c30de19226025'
  reverts_with: Invalid signature
  says: the same signature from a key without the calculator role is refused
  for:
  - evidence-1
- id: probe-bad
  call: '0x9757654b5f292862c633b644e091cb82db8fd830'
  data: '0x466a263100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf097f6f407a064eff3fc4b82ae4c30de19226025'
  reverts_with: 'ECDSA: invalid signature'
  says: a malformed signature reverts in the ECDSA recovery
  for:
  - notes
- id: probe-outsider
  call: '0x9757654b5f292862c633b644e091cb82db8fd830'
  data: '0x466a263100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004118d370e2934e893a5d716ea1b60ecef06872be6d1725446a4a08164b54567da24b0b6dd169c0b7c805746e4196dacae728759bd6a105e4312ea5670230ae814f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x9757654b5f292862c633b644e091cb82db8fd830':
      stateDiff:
        '0x806044b553340efd58967cf52bcb11e32e872ec2e5e2cae39cc6c034597804f4': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Update not allowed to everyone
  says: a caller without the publisher role is refused
  for:
  - evidence-1
- id: last-day
  call: '0x9757654b5f292862c633b644e091cb82db8fd830'
  fn: getLastIndexedDay()(uint32)
  is: 19506
  says: the latest indexed day is 19,506
  for:
  - what
- id: day-last
  call: '0x9757654b5f292862c633b644e091cb82db8fd830'
  fn: isDayIndexed(uint256)(bool)
  args:
  - 19506
  is: true
  says: day 19,506 is indexed
  for:
  - what
- id: no1271
  bytecode: '0x9757654b5f292862c633b644e091cb82db8fd830'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: last-ts
  storage: '0x9757654b5f292862c633b644e091cb82db8fd830'
  slot: '0x0c8010c1ae5ece8362aa24b7cb5cb8066a20eb71d688afe372e4ed13a9eac33c'
  is: '0x0000000000000000000000000000000000000000000000000000000064756a63'
  says: day 19,506 was stored at timestamp 1685416547 (2023-05-30)
  for:
  - what
- id: next-day
  call: '0x9757654b5f292862c633b644e091cb82db8fd830'
  fn: isDayIndexed(uint256)(bool)
  args:
  - 19507
  is: false
  says: no day after 19,506 has been recorded
  for:
  - what
- id: last-log
  logs: '0x9757654b5f292862c633b644e091cb82db8fd830'
  topic: '0xa4f339c6fee573da0cfc2b6116a1f4b546d31bab7ebc051c25de7368e0c42d26'
  from: 17369017
  to: 17369017
  count: 1
  says: the oracle update for day 19,506 was emitted in block 17,369,017
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9757654b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: Alkimiya''s OracleEthStaking records a day only on an ECDSA signature from
    a calculator-role key (no ERC-1271); the admin can grant the role to a new key. Dormant since May 2023. Open
    question: which contracts read it (candidate). One refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updateIndex needs a publisher caller and an ECDSA signature by a CALCULATOR_ROLE key (OracleEthStaking.sol:49,66); 0xbad9 holds the role, the EOA admin can grant it; dormant since day 19506"
  claims: "767d0cc96f754a1c374bfcdf14fb296b50d36fc678280043c2f260eb7c46a056"
related: []
---

## What happens

The oracle records a day of staking data only when signed with ECDSA by a calculator-role key. It is dormant: day 19,506, stored in May 2023, is the last; its live keys could restart it. If calculator key 0xbad9…25f4 takes real code, updates fail until the admin grants the role to a new key.

## Evidence

- [updateIndex](https://etherscan.io/address/0x9757654b5f292862c633b644e091cb82db8fd830#code) needs a publisher-role caller and a signature recovering to a calculator-role key; other keys are refused.
- [grantRole](https://etherscan.io/address/0x9757654b5f292862c633b644e091cb82db8fd830#code) lets the default admin, an account with no code, give the calculator role to a new key.

## Reviewer notes

### Mechanism

updateIndex (lines 40-92) requires hasRole(PUBLISHER_ROLE, msg.sender) (line 49), hashes the six index fields under the eth_sign prefix, and requires that ECDSA.recover of the signature holds CALCULATOR_ROLE (line 66); each day can be written once (line 68). Calculator key 0xbad9…25f4 and publisher 0xf097…6025 hold their roles and have no code; the default admin 0x036f…5d7a, which administers both roles, has no code and has sent transactions. grantRole and revokeRole (AccessControl lines 144-161) are gated by the role admin. A simulated update from the publisher with a test key given the calculator role passes; a foreign key is refused with Invalid signature, a malformed signature reverts in the ECDSA library, and a non-publisher caller is refused. lastIndexedDay is 19,506 and that day is indexed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a calculator with code: the runtime code has no isValidSignature selector, and updateIndex has one ECDSA recovery (line 66).
- Ruled out: A fixed gas amount: the recovery goes through the ECDSA library with no gas constant, so the change does not break it by itself.
- Ruled out: A direct path that records an index without a calculator signature: an outsider and a foreign signature are both refused in the probes.

### Questions

- Which contracts read this oracle, and so whose service would stop: no reader is shown by a check here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
