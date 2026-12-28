---
id: bridgecommittee-c3ea4591-signer-upgrade-only
format: 2
title: 'Dormant bridge committee can lock releases if members take real code'
status: candidate
severity: HIGH
justification: 'Users couldn''t make a member vouch; if enough move, releases lock unless the members sign an upgrade first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  name:
  code: bytecode
  code_url: https://etherscan.io/address/0x8f8865c3e7b240fa2ec7f3afee28b689319905e8#code
  proxy_of: '0x8f8865c3e7b240fa2ec7f3afee28b689319905e8'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Replace any member key by a signed upgrade before that member moves its account to real code, or retire
  the committee.
evidence_level: bytecode
checks:
- id: ecdsa
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: contracts/BridgeCommittee.sol
  line: 92
  has: (signer,,) = ECDSA.tryRecover(BridgeUtils.computeHash(message), v, r, s);
  says: each signature is recovered with ECDSA over the message hash
  for:
  - evidence-1
  - justification
  - what
- id: nostake
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: contracts/BridgeCommittee.sol
  line: 95
  has: 'require(committeeStake[signer] > 0, "BridgeCommittee: Signer has no stake");'
  says: a recovered address without stake makes the verification revert
  for:
  - evidence-1
  - justification
  - what
- id: enough
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: contracts/BridgeCommittee.sol
  line: 105
  has: 'require(approvalStake >= requiredStake, "BridgeCommittee: Insufficient stake amount");'
  says: the signers' stake must reach the message type's threshold
  for:
  - evidence-1
  - what
- id: init-set
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: contracts/BridgeCommittee.sol
  lines:
  - 47
  - 54
  has: committeeStake[committee[i]] = stake[i];
  says: initialize writes each member's stake; no other line writes committeeStake
  for:
  - evidence-2
  - justification
  - what
- id: init-once
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: contracts/BridgeCommittee.sol
  lines:
  - 30
  - 33
  has: initializer
  says: initialize can run only once
  for:
  - evidence-2
  - what
- id: initialized
  storage: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy has been initialized (Initializable version 1)
  for:
  - evidence-2
  - evidence-3
  - what
- id: self-committee
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committee()(address)
  is: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  says: initialize set the committee to the proxy itself
  for:
  - evidence-3
- id: upgrade
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: contracts/utils/CommitteeUpgradeable.sol
  lines:
  - 45
  - 60
  has: verifyMessageAndSignatures(message, signatures, BridgeUtils.UPGRADE)
  says: upgradeWithSignatures installs new code only with a committee-signed upgrade message
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-auth
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: contracts/utils/CommitteeUpgradeable.sol
  line: 71
  has: 'require(_upgradeAuthorized, "CommitteeUpgradeable: Unauthorized upgrade");'
  says: any other upgrade is refused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-stake
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: contracts/utils/BridgeUtils.sol
  line: 61
  has: UPGRADE_STAKE_REQUIRED = 5001;
  says: an upgrade message needs signers worth 5,001 stake
  for:
  - action
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  is: 0
  says: the committee holds no ETH
  for:
  - what
- id: n-blocklist
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: nonces(uint8)(uint64)
  args:
  - 1
  is: 0
  says: the committee has processed no blocklist message
  for:
  - evidence-3
  - what
- id: n-upgrade
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: nonces(uint8)(uint64)
  args:
  - 5
  is: 0
  says: the committee has processed no signed upgrade
  for:
  - evidence-3
  - what
- id: own-config
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: config()(address)
  is: '0x3b1ed00ffe24c7b4a5ce4a622363a767bc46377a'
  says: its config is 0x3b1ed00f
  for:
  - notes
- id: cfg-committee
  call: '0x3b1ed00ffe24c7b4a5ce4a622363a767bc46377a'
  fn: committee()(address)
  is: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  says: that config names this committee
  for:
  - notes
- id: cfg-price
  call: '0x3b1ed00ffe24c7b4a5ce4a622363a767bc46377a'
  fn: nonces(uint8)(uint64)
  args:
  - 4
  is: 0
  says: its config has processed no token-price message
  for:
  - what
- id: cfg-tokens
  call: '0x3b1ed00ffe24c7b4a5ce4a622363a767bc46377a'
  fn: nonces(uint8)(uint64)
  args:
  - 7
  is: 0
  says: its config has processed no add-token message
  for:
  - what
- id: live-committee
  call: '0xda3bd1fe1973470312db04551b65f401bc8a92fd'
  fn: committee()(address)
  is: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  says: the live Sui bridge asks another committee
  for:
  - notes
- id: live-tx
  tx: '0x042a71b7e6aba6fb743c2654f3915935de99c466559c4664156b0f789966b48e'
  to: '0xda3bd1fe1973470312db04551b65f401bc8a92fd'
  ok: true
  says: a transfer claimed on the live bridge with committee signatures
  for:
  - notes
- id: live-s01
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xd76b5e12dc125250cd1f4dbdc581ed3a75541af5'
  is: 145
  says: a signer of that transfer holds stake in the live committee
  for:
  - notes
- id: s01
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xd76b5e12dc125250cd1f4dbdc581ed3a75541af5'
  is: 0
  says: that signer holds no stake here
  for:
  - notes
- id: s02
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x9b7ba78c021f9e616636074b435a39724de82f64'
  is: 0
  says: another signer of that transfer holds no stake here
  for:
  - notes
- id: s03
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xf90ee80cf156e7bdf0ee4a1a135658b67aacb5cd'
  is: 0
  says: another signer of that transfer holds no stake here
  for:
  - notes
- id: create
  tx: '0x704583017998184e53ee2efe728fab4774624f90d25062f2e92360dc1855eadc'
  ok: true
  says: the committee's creation, whose initialize calldata names its 17 members and their stakes
  for:
  - evidence-3
- id: m01
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x11a596f574eb3f3a65994ddba6bdcce29b6d4923'
  is: 409
  says: member 0x11a596f5 holds 409 stake here
  for:
  - evidence-3
- id: m01-code
  code: '0x11a596f574eb3f3a65994ddba6bdcce29b6d4923'
  is: empty
  says: member 0x11a596f5 has no code
  for:
  - evidence-3
- id: m01-live
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x11a596f574eb3f3a65994ddba6bdcce29b6d4923'
  is: 0
  says: member 0x11a596f5 holds no stake in the live committee
  for:
  - evidence-3
- id: m02
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x4357672d65ea125e91c4b651fed929d7100b69de'
  is: 300
  says: member 0x4357672d holds 300 stake here
  for:
  - evidence-3
- id: m02-code
  code: '0x4357672d65ea125e91c4b651fed929d7100b69de'
  is: empty
  says: member 0x4357672d has no code
  for:
  - evidence-3
- id: m02-live
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x4357672d65ea125e91c4b651fed929d7100b69de'
  is: 0
  says: member 0x4357672d holds no stake in the live committee
  for:
  - evidence-3
- id: m03
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xc324103041624df259ee0750ebc8775c95a20114'
  is: 384
  says: member 0xc3241030 holds 384 stake here
  for:
  - evidence-3
- id: m03-code
  code: '0xc324103041624df259ee0750ebc8775c95a20114'
  is: empty
  says: member 0xc3241030 has no code
  for:
  - evidence-3
- id: m03-live
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xc324103041624df259ee0750ebc8775c95a20114'
  is: 0
  says: member 0xc3241030 holds no stake in the live committee
  for:
  - evidence-3
- id: m04
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x51d1a20ff9ef689bd1a1072e7a63e0d8d6e6152a'
  is: 1000
  says: member 0x51d1a20f holds 1000 stake here
  for:
  - evidence-3
- id: m04-code
  code: '0x51d1a20ff9ef689bd1a1072e7a63e0d8d6e6152a'
  is: empty
  says: member 0x51d1a20f has no code
  for:
  - evidence-3
- id: m04-live
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x51d1a20ff9ef689bd1a1072e7a63e0d8d6e6152a'
  is: 0
  says: member 0x51d1a20f holds no stake in the live committee
  for:
  - evidence-3
- id: m05
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x7bc8b35ddb0a7fcc86120807fa92ca4ac17a63f3'
  is: 936
  says: member 0x7bc8b35d holds 936 stake here
  for:
  - evidence-3
- id: m05-code
  code: '0x7bc8b35ddb0a7fcc86120807fa92ca4ac17a63f3'
  is: empty
  says: member 0x7bc8b35d has no code
  for:
  - evidence-3
- id: m05-live
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x7bc8b35ddb0a7fcc86120807fa92ca4ac17a63f3'
  is: 0
  says: member 0x7bc8b35d holds no stake in the live committee
  for:
  - evidence-3
- id: m06
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xe0e8591cead59c941ef665c51d94826fdbe929a6'
  is: 390
  says: member 0xe0e8591c holds 390 stake here
  for:
  - evidence-3
- id: m06-code
  code: '0xe0e8591cead59c941ef665c51d94826fdbe929a6'
  is: empty
  says: member 0xe0e8591c has no code
  for:
  - evidence-3
- id: m06-live
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xe0e8591cead59c941ef665c51d94826fdbe929a6'
  is: 0
  says: member 0xe0e8591c holds no stake in the live committee
  for:
  - evidence-3
- id: m07
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xa2dfae69d4e970c968d7b4d511feef95821c4271'
  is: 279
  says: member 0xa2dfae69 holds 279 stake here
  for:
  - evidence-3
- id: m07-code
  code: '0xa2dfae69d4e970c968d7b4d511feef95821c4271'
  is: empty
  says: member 0xa2dfae69 has no code
  for:
  - evidence-3
- id: m07-live
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xa2dfae69d4e970c968d7b4d511feef95821c4271'
  is: 0
  says: member 0xa2dfae69 holds no stake in the live committee
  for:
  - evidence-3
- id: m08
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xbbf210f219deeb109630b8177cca2a40967e6bda'
  is: 392
  says: member 0xbbf210f2 holds 392 stake here
  for:
  - evidence-3
- id: m08-code
  code: '0xbbf210f219deeb109630b8177cca2a40967e6bda'
  is: empty
  says: member 0xbbf210f2 has no code
  for:
  - evidence-3
- id: m08-live
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xbbf210f219deeb109630b8177cca2a40967e6bda'
  is: 0
  says: member 0xbbf210f2 holds no stake in the live committee
  for:
  - evidence-3
- id: m09
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x4bf149a0eddd6027d32395472f768dd8ad63ee28'
  is: 1000
  says: member 0x4bf149a0 holds 1000 stake here
  for:
  - evidence-3
- id: m09-code
  code: '0x4bf149a0eddd6027d32395472f768dd8ad63ee28'
  is: empty
  says: member 0x4bf149a0 has no code
  for:
  - evidence-3
- id: m09-live
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x4bf149a0eddd6027d32395472f768dd8ad63ee28'
  is: 0
  says: member 0x4bf149a0 holds no stake in the live committee
  for:
  - evidence-3
- id: m10
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x616b2cd60a1ace2edbf91855798d0246e24408e4'
  is: 933
  says: member 0x616b2cd6 holds 933 stake here
  for:
  - evidence-3
- id: m10-code
  code: '0x616b2cd60a1ace2edbf91855798d0246e24408e4'
  is: empty
  says: member 0x616b2cd6 has no code
  for:
  - evidence-3
- id: m10-live
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x616b2cd60a1ace2edbf91855798d0246e24408e4'
  is: 0
  says: member 0x616b2cd6 holds no stake in the live committee
  for:
  - evidence-3
- id: m11
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x7be1258f76e219e8732ec08779e36bad16876a75'
  is: 371
  says: member 0x7be1258f holds 371 stake here
  for:
  - evidence-3
- id: m11-code
  code: '0x7be1258f76e219e8732ec08779e36bad16876a75'
  is: empty
  says: member 0x7be1258f has no code
  for:
  - evidence-3
- id: m11-live
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x7be1258f76e219e8732ec08779e36bad16876a75'
  is: 0
  says: member 0x7be1258f holds no stake in the live committee
  for:
  - evidence-3
- id: m12
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xadb10a0633975323a826adbd7f95cd318040e156'
  is: 713
  says: member 0xadb10a06 holds 713 stake here
  for:
  - evidence-3
- id: m12-code
  code: '0xadb10a0633975323a826adbd7f95cd318040e156'
  is: empty
  says: member 0xadb10a06 has no code
  for:
  - evidence-3
- id: m12-live
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xadb10a0633975323a826adbd7f95cd318040e156'
  is: 0
  says: member 0xadb10a06 holds no stake in the live committee
  for:
  - evidence-3
- id: m13
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xa0d57b9524246af94bbeae579c532674681f81aa'
  is: 353
  says: member 0xa0d57b95 holds 353 stake here
  for:
  - evidence-3
- id: m13-code
  code: '0xa0d57b9524246af94bbeae579c532674681f81aa'
  is: empty
  says: member 0xa0d57b95 has no code
  for:
  - evidence-3
- id: m13-live
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xa0d57b9524246af94bbeae579c532674681f81aa'
  is: 0
  says: member 0xa0d57b95 holds no stake in the live committee
  for:
  - evidence-3
- id: m14
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x56f57cbb652552fb1807edf02d91015f5115e2e5'
  is: 500
  says: member 0x56f57cbb holds 500 stake here
  for:
  - evidence-3
- id: m14-code
  code: '0x56f57cbb652552fb1807edf02d91015f5115e2e5'
  is: empty
  says: member 0x56f57cbb has no code
  for:
  - evidence-3
- id: m14-live
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x56f57cbb652552fb1807edf02d91015f5115e2e5'
  is: 0
  says: member 0x56f57cbb holds no stake in the live committee
  for:
  - evidence-3
- id: m15
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xc03032f50fc20fdaaddba1acf7aceb03f01eed43'
  is: 1000
  says: member 0xc03032f5 holds 1000 stake here
  for:
  - evidence-3
- id: m15-code
  code: '0xc03032f50fc20fdaaddba1acf7aceb03f01eed43'
  is: empty
  says: member 0xc03032f5 has no code
  for:
  - evidence-3
- id: m15-live
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xc03032f50fc20fdaaddba1acf7aceb03f01eed43'
  is: 0
  says: member 0xc03032f5 holds no stake in the live committee
  for:
  - evidence-3
- id: m16
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x5958ca9b079709b12c7baef282be2349f6ebce27'
  is: 415
  says: member 0x5958ca9b holds 415 stake here
  for:
  - evidence-3
- id: m16-code
  code: '0x5958ca9b079709b12c7baef282be2349f6ebce27'
  is: empty
  says: member 0x5958ca9b has no code
  for:
  - evidence-3
- id: m16-live
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x5958ca9b079709b12c7baef282be2349f6ebce27'
  is: 0
  says: member 0x5958ca9b holds no stake in the live committee
  for:
  - evidence-3
- id: m17
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xd74e0da18b9a89b8d82465a0583a395008186a59'
  is: 328
  says: member 0xd74e0da1 holds 328 stake here
  for:
  - evidence-3
- id: m17-code
  code: '0xd74e0da18b9a89b8d82465a0583a395008186a59'
  is: empty
  says: member 0xd74e0da1 has no code
  for:
  - evidence-3
- id: m17-live
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xd74e0da18b9a89b8d82465a0583a395008186a59'
  is: 0
  says: member 0xd74e0da1 holds no stake in the live committee
  for:
  - evidence-3
- id: tryrecover-zero
  source: "0x1757944e10325e8f44e8cff4974dcc3857411b37"
  file: dependencies/@openzeppelin-contracts-5.0.1/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 145
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty ecrecover result is returned as address(0), not skipped
  for:
  - what
- id: zero-no-stake
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: address 0 has no stake, so the stake check reverts
  for:
  - what
- id: zero-not-blocklisted
  call: '0xc3ea459135ae06c3f0df2e0aab9937be28d0037f'
  fn: blocklist(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: address 0 passes the blocklist test and reaches the no-stake revert
  for:
  - what
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000008f8865c3e7b240fa2ec7f3afee28b689319905e800000000000000000000000000000000000000000000000000000000000011bb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000011e4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000013940000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x6fa43c0bf7d89638021159f9d2fa358c23f87198598faf62e9560a3d33eaa1db"
  says: "this contract's code, its 3 immutable words zeroed, hashes to this"
  for: [action, evidence-1, evidence-2, justification, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000001757944e10325e8f44e8cff4974dcc3857411b3700000000000000000000000000000000000000000000000000000000000011bb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000011e4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000013940000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x6fa43c0bf7d89638021159f9d2fa358c23f87198598faf62e9560a3d33eaa1db"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [action, evidence-1, evidence-2, justification, what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-c3ea4591-c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-16, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Sui BridgeCommittee proxy (implementation 0x8f8865c3) that accepts messages signed by ECDSA
    from members with stake; members are written once by initialize, and only an upgrade signed by 5,001 of the
    9,703 stake replaces them. INFORMATIONAL PQ-17 notice that states its dormancy: its own config names it but
    no bridge does (the live Sui bridge uses 0xee2d…), all nonces are 0 and it holds $0. Reader corrections: the
    17 members, decoded from the creation transaction 0x70458301…, are on the card with stake, code and live-committee
    checks; the action says to replace a key by signed upgrade or retire the committee; and, after the live committee''s
    refuter showed it, a member whose account has real code recovers to address zero and reverts the whole check
    unless its signature is left out. Settled again after that last correction, which reopened the row.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: members set only in initialize (BridgeCommittee.sol:51; creation calldata names the 17 with stake 9,703), tryRecover+stake check at :92-95, upgrade only by 5,001-stake signed message"
  claims: "70d1e049268d8127d3d60de42dc9e1a54df629fe6a2c4d12361fcd750f65ecbd"
related: []
---

## What happens

This committee's ECDSA signatures release a bridge's tokens. No release has passed yet. If members with enough stake take real code, none can, and the upgrade that could replace them needs their signatures too. Whoever uses the bridge can't make a member vouch; a 7702 delegation still works.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x1757944e10325e8f44e8cff4974dcc3857411b37#code) recovers each signature with ECDSA and requires the signer to hold stake; it asks no signer through ERC-1271.
- [initialize](https://etherscan.io/address/0x1757944e10325e8f44e8cff4974dcc3857411b37#code) sets the members once; a code upgrade needs members' signatures worth 5,001 stake.
- [The committee](https://etherscan.io/address/0xc3ea459135ae06c3f0df2e0aab9937be28d0037f) got 17 members without code at [creation](https://etherscan.io/tx/0x704583017998184e53ee2efe728fab4774624f90d25062f2e92360dc1855eadc); none sits on the live committee, and its nonces are 0.

## Reviewer notes

### Mechanism

The proxy runs BridgeCommittee 0x8f8865c3. verifySignatures (BridgeCommittee lines 75-106) recovers each 65-byte signature with ECDSA.tryRecover over the message hash, requires the signer not blocklisted and committeeStake[signer] > 0, rejects duplicates and requires the summed stake to reach the message type's threshold. committeeStake is written only in initialize (lines 47-54), which runs once (initializer; the Initializable version slot reads 1). updateBlocklistWithSignatures can mark members as blocked but adds or replaces none. upgradeWithSignatures (CommitteeUpgradeable lines 45-63) installs new code only after a committee-signed UPGRADE message worth 5,001 stake; _authorizeUpgrade refuses any other upgrade. Under EIP-8151 a member whose account has real code recovers nothing, so its signature makes the call revert and its stake no longer counts; once the remaining members hold less than 5,001, no upgrade can replace them. At block 26,438,999 the committee names itself as committee and 0x3b1ed00f as config, that config names it back with chain id 10, and the nonces of the messages each one handles (blocklist and upgrade here; token price and add-token there) are 0. Relayers bring the members' signatures, and users of the bridge lose when too few count. No money is behind it at the block, which doesn't set the rating. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Like bridgeimplementation-3ee18b22, rated HIGH: users' funds would lock for good, and only an upgrade the members sign first prevents it.

### Checks

- The code has no verified source of its own. Its lines are read at 0x1757944e, which runs the same code but for three immutable words (`same-code`, `same-code-twin`).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for members with code: verifySignatures has none (lines 75-106).
- Ruled out: a setter for members: committeeStake is written only in initialize (line 51), and the Initializable version slot reads 1, so initialize cannot run again.
- Ruled out: closed for good: not shown. The committee is initialized and its upgrade path is open to whichever members hold 5,001 stake, so the card states the dormancy instead.
- Ruled out: an empty member set: the creation transaction's initialize names 17 members holding 9,703 stake in all, each read back with committeeStake at the block; none has code (one has sent 3 transactions, the rest none).

### Questions

- Does any contract other than its own config 0x3b1ed00ffe24c7b4a5ce4a622363a767bc46377a rely on this committee? The live Sui bridge asks another committee; answering needs logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: someone other than the signer loses and can't make it vouch (#6011).
