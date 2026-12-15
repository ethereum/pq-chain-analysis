---
id: oraclepos-9b036f89-rotate-signer-before-migrating
format: 2
title: Alkimiya oracle updates signed by key 0xbad9 stop if that key takes real code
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
  address: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
  name: OraclePoS
  project: alkimiya
  code: verified
  code_url: https://etherscan.io/address/0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the calculator role to a new key with grantRole before key 0xbad9…25f4 takes real code.
evidence_level: executed
checks:
- id: src-pub
  source: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
  file: contracts/OraclePoS.sol
  line: 55
  has: require(hasRole(PUBLISHER_ROLE, msg.sender), "Update not allowed to everyone");
  says: updateIndex requires a publisher-role caller
  for:
  - evidence-1
  - what
- id: src-recover
  source: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
  file: contracts/OraclePoS.sol
  line: 76
  has: require(hasRole(CALCULATOR_ROLE, ECDSA.recover(messageHash, signature)), "Invalid signature");
  says: the signature must recover with ECDSA to a calculator-role key
  for:
  - evidence-1
  - justification
  - what
- id: src-grant
  source: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
  file: node_modules/@openzeppelin/contracts/access/AccessControl.sol
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: grantRole is gated by the role's admin role
  for:
  - action
  - evidence-2
- id: team
  source: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
  file: contracts/OraclePoS.sol
  line: 9
  has: '@title Alkimiya Oracle for Proof Of Stake instruments'
  says: the verified source names Alkimiya as the oracle's team
  for:
  - project
- id: calc-role
  call: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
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
  call: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0ac90c257048ef1c3e387c26d4a99bde06894efbcbff862dc1885c3a9319308a'
  - '0xf097f6f407a064eff3fc4b82ae4c30de19226025'
  is: true
  says: this account holds the publisher role at the block
  for:
  - what
- id: pub-eoa
  code: '0xf097f6f407a064eff3fc4b82ae4c30de19226025'
  is: empty
  says: the publisher account has no code at the block
  for:
  - notes
- id: pub-admin
  call: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x0ac90c257048ef1c3e387c26d4a99bde06894efbcbff862dc1885c3a9319308a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the publisher role
  for:
  - notes
- id: admin-role
  call: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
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
- id: calc-admin
  call: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x49e5b8548b5bb0055e7e9cb1e982f642296e438bfc6aebfb9f4e4d3dd6bb5d6d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the calculator role
  for:
  - notes
- id: admin-eoa
  code: '0x036f876773f959b0fbb81bbbc4293f0774535d7a'
  is: empty
  says: the admin account has no code at the block
  for:
  - evidence-2
  - justification
- id: admin-nonce
  nonce: '0x036f876773f959b0fbb81bbbc4293f0774535d7a'
  min: 1
  says: the admin account has sent transactions
  for:
  - notes
- id: grant-ok
  call: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
  data: '0x2f2ff15d49e5b8548b5bb0055e7e9cb1e982f642296e438bfc6aebfb9f4e4d3dd6bb5d6d000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c'
  from: '0x036f876773f959b0fbb81bbbc4293f0774535d7a'
  reverts: false
  says: the admin's call granting the calculator role to a new key passes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant-other
  call: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
  data: '0x2f2ff15d49e5b8548b5bb0055e7e9cb1e982f642296e438bfc6aebfb9f4e4d3dd6bb5d6d000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c'
  from: '0xf097f6f407a064eff3fc4b82ae4c30de19226025'
  reverts_with: 'AccessControl: account'
  says: the same grant from another account reverts
  for:
  - evidence-2
- id: probe-ok
  call: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
  data: '0x60389e5e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041befb3dabe1484282bb6ec0823977a40a1d1b1c64f7bad68e619d69ed05b87aac4ade989b5f339e793b8c90b62306381ba80a035d0ebc81fc151c2d53b9a7cd401c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf097f6f407a064eff3fc4b82ae4c30de19226025'
  override:
    '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4':
      stateDiff:
        '0x6ebdaecc467bda80933fad7392a9a8fa4b00d1d07cb29c930ab1933fdd0f633d': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with a test key given the calculator role, the publisher's update signed by that key passes
  for:
  - what
- id: probe-foreign
  call: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
  data: '0x60389e5e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041befb3dabe1484282bb6ec0823977a40a1d1b1c64f7bad68e619d69ed05b87aac4ade989b5f339e793b8c90b62306381ba80a035d0ebc81fc151c2d53b9a7cd401c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf097f6f407a064eff3fc4b82ae4c30de19226025'
  reverts_with: Invalid signature
  says: the same signature from a key without the calculator role is refused
  for:
  - evidence-1
- id: probe-bad
  call: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
  data: '0x60389e5e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf097f6f407a064eff3fc4b82ae4c30de19226025'
  reverts_with: 'ECDSA: invalid signature'
  says: a malformed signature reverts in the ECDSA recovery
  for:
  - notes
- id: probe-outsider
  call: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
  data: '0x60389e5e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041befb3dabe1484282bb6ec0823977a40a1d1b1c64f7bad68e619d69ed05b87aac4ade989b5f339e793b8c90b62306381ba80a035d0ebc81fc151c2d53b9a7cd401c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Update not allowed to everyone
  says: a caller without the publisher role is refused
  for:
  - evidence-1
- id: last-day
  call: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
  fn: getLastIndexedDay()(uint32)
  is: 0
  says: no day above 0 has been indexed
  for:
  - what
- id: day0
  call: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
  fn: isDayIndexed(uint256)(bool)
  args:
  - 0
  is: false
  says: day 0 has not been indexed either
  for:
  - what
- id: no1271
  bytecode: '0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code has no ERC-1271 selector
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
- who: r-9b036f89, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and action: ''the calculator''s account'' / ''the current calculator account'' presume
    a single calculator-role key, which no check backs (AccessControl is not enumerable; only the first 2,000 blocks
    of grants were read); say ''if the calculator-role key it uses (0xbad9…25f4) takes real code, its signatures
    fail until the admin grants the role to a new key'' (the card was edited after this answer)'
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 candidate (open question: which contracts read the oracle); refuter''s objection applied: names
    calculator key 0xbad9 without implying it is the only one'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updateIndex needs a calculator-role ECDSA signer (OraclePoS.sol:76, calc-role true, no 1271); admin EOA can grantRole (grant-ok passes); path live, nothing indexed (last-day 0)"
  claims: "a126e73b9d86cc778fe48690e0d95b5cdeb5731105d6441d88bb550ec58e9101"
related: []
---

## What happens

The oracle records a day's index when a publisher sends it signed with ECDSA by a calculator-role key. Both roles are held, but no index is recorded yet. If calculator key 0xbad9…25f4 takes real code, its updates fail until the admin grants the role to a new key.

## Evidence

- [updateIndex](https://etherscan.io/address/0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4#code) needs a publisher-role caller and a signature recovering to a calculator-role key; other keys are refused.
- [grantRole](https://etherscan.io/address/0x9b036f89b2b52fc735719e71a6d31b6c3633f4b4#code) lets the default admin, an account with no code, give the calculator role to a new key.

## Reviewer notes

### Mechanism

updateIndex (lines 43-109) requires hasRole(PUBLISHER_ROLE, msg.sender), hashes the nine index fields under the eth_sign prefix, and requires that ECDSA.recover of the signature holds CALCULATOR_ROLE (line 76); each day can be written once (line 78). The calculator and publisher roles are held by accounts with no code, and the default admin, which administers both roles, is an account with no code. grantRole and revokeRole (AccessControl lines 144-161) are gated by the role's admin role. A simulated update from the publisher with a test key given the calculator role passes; a malformed signature reverts in the ECDSA library, a foreign key's signature reverts with Invalid signature, and a caller without the publisher role is refused. lastIndexedDay is 0 and day 0 is not indexed, so no update has been recorded at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a calculator with code: the runtime code has no isValidSignature selector, and updateIndex has one ECDSA recovery (line 76).
- Ruled out: A fixed gas amount: the code calls the recovery through the ECDSA library with no gas constant, so the change does not break it by itself.
- Ruled out: A direct path that records an index without a calculator signature: an outsider and a foreign signature are both refused in the probes.

### Questions

- Which contracts read this oracle, and so whose service would stop: no reader is shown by a check here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
