---
id: contract-bb24c87d-rotate-signer-before-migrating
format: 2
title: Bridge releases stop if either validator moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a validator moves its account to real code, and the admin key can replace it
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  code: bytecode
  code_url: https://etherscan.io/address/0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b#code
  proxy_of: '0xa6454c92ae720d0d520b34b618055c63a5c16746'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8d8800687afea249451734af243a8983c8c2a9e5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a validator with setValidators before its account takes real code; an EIP-7702 delegation keeps
  working.
evidence_level: bytecode
checks:
- id: validators
  call: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  fn: viewValidators()(address[])
  is:
  - '0xed6445ba362d7e63e9cd382aa7e76a13c51cce9e'
  - '0x5535fc13fdd7c79b7dcd4e2c9bf4fe08f180ff07'
  says: the proxy trusts two validators
  for:
  - what
- id: consensus
  call: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  fn: consensus()(uint256)
  is: 100
  says: the consensus setting is 100
  for:
  - what
- id: maint
  call: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  fn: maintenance()(bool)
  is: false
  says: the bridge is not in maintenance, so releases are open
  for:
  - what
- id: sim-one
  call: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  data: '0x614a26f80000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000a7265766965772d73696d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041fa0f52c767f3d4b06bfac93206c1e702991d1b570c494b93015f94c98fdca56d66b1a0a681fc6c4ef235d5032521b7d0a01b4ee0f107842c3942185c51e182da1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000c0de'
  override:
    '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b':
      stateDiff:
        '0x5bc19ff2299cdd9c52c622a9137c53ea8dded8f746ee6e3f831227e4983e3f38': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
        '0x5bc19ff2299cdd9c52c622a9137c53ea8dded8f746ee6e3f831227e4983e3f39': '0x0000000000000000000000001563915e194d8cfba1943570603f7606a3115508'
  reverts_with: 'receiveToken: Invalid signatures'
  says: with the two validators replaced by test keys, a release signed by one of them is refused
  for:
  - what
- id: sim-two
  call: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  data: '0x614a26f80000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000a7265766965772d73696d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041fa0f52c767f3d4b06bfac93206c1e702991d1b570c494b93015f94c98fdca56d66b1a0a681fc6c4ef235d5032521b7d0a01b4ee0f107842c3942185c51e182da1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041131369a20462b813c65a9f0f13e12c35aaae90e48eee89c148acfed0aeb96deb4b2b60021c44c1edba27dc8234ae53fc29301d99021a5895c61bd8a30191f2bc1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000c0de'
  override:
    '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b':
      stateDiff:
        '0x5bc19ff2299cdd9c52c622a9137c53ea8dded8f746ee6e3f831227e4983e3f38': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
        '0x5bc19ff2299cdd9c52c622a9137c53ea8dded8f746ee6e3f831227e4983e3f39': '0x0000000000000000000000001563915e194d8cfba1943570603f7606a3115508'
  is: 0x
  says: the same release signed by both test validators goes through
  for:
  - what
- id: sim-dup
  call: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  data: '0x614a26f80000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000a7265766965772d73696d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041fa0f52c767f3d4b06bfac93206c1e702991d1b570c494b93015f94c98fdca56d66b1a0a681fc6c4ef235d5032521b7d0a01b4ee0f107842c3942185c51e182da1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fa0f52c767f3d4b06bfac93206c1e702991d1b570c494b93015f94c98fdca56d66b1a0a681fc6c4ef235d5032521b7d0a01b4ee0f107842c3942185c51e182da1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000c0de'
  override:
    '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b':
      stateDiff:
        '0x5bc19ff2299cdd9c52c622a9137c53ea8dded8f746ee6e3f831227e4983e3f38': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
        '0x5bc19ff2299cdd9c52c622a9137c53ea8dded8f746ee6e3f831227e4983e3f39': '0x0000000000000000000000001563915e194d8cfba1943570603f7606a3115508'
  reverts_with: 'receiveToken: Invalid signatures'
  says: one validator's signature given twice counts once and is refused
  for:
  - what
- id: sim-real
  call: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  data: '0x614a26f80000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000a7265766965772d73696d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041fa0f52c767f3d4b06bfac93206c1e702991d1b570c494b93015f94c98fdca56d66b1a0a681fc6c4ef235d5032521b7d0a01b4ee0f107842c3942185c51e182da1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041131369a20462b813c65a9f0f13e12c35aaae90e48eee89c148acfed0aeb96deb4b2b60021c44c1edba27dc8234ae53fc29301d99021a5895c61bd8a30191f2bc1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000c0de'
  reverts_with: 'receiveToken: Invalid signatures'
  says: 'without the override the test keys are refused: the stored validators decide'
  for:
  - what
- id: ecrecover
  bytecode: '0xa6454c92ae720d0d520b34b618055c63a5c16746'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xa6454c92ae720d0d520b34b618055c63a5c16746'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 check
  for:
  - evidence-1
  - justification
  - what
- id: v1-code
  code: '0xed6445ba362d7e63e9cd382aa7e76a13c51cce9e'
  is: empty
  says: the first validator has no code
  for:
  - notes
- id: v2-code
  code: '0x5535fc13fdd7c79b7dcd4e2c9bf4fe08f180ff07'
  is: empty
  says: the second validator has no code
  for:
  - notes
- id: role
  call: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2'
  says: the admin role's member
  for:
  - action
  - evidence-3
  - justification
  - what
- id: role-count
  call: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the admin role has one member
  for:
  - evidence-3
  - what
- id: admin-code
  code: '0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2'
  is: empty
  says: the admin key is a plain account
  for:
  - evidence-3
- id: admin-nonce
  nonce: '0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2'
  is: 19
  says: the admin key has sent 19 transactions
  for:
  - notes
- id: sv-admin
  call: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  data: '0x9300c92600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000c0de'
  from: '0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2'
  is: 0x
  says: the admin key can call setValidators
  for:
  - action
  - justification
  - what
- id: sv-other
  call: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  data: '0x9300c92600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000c0de'
  from: '0x000000000000000000000000000000000000c0de'
  reverts_with: Must have admin role to setValidators
  says: another account cannot call setValidators
  for:
  - what
- id: sc-other
  call: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  fn: setConsensus(uint256)()
  args:
  - 50
  from: '0x000000000000000000000000000000000000c0de'
  reverts_with: Must have admin role to setConsensus
  says: only the admin role can change the consensus
  for:
  - notes
- id: sm-admin
  call: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  fn: setMaintenance(bool)()
  args:
  - true
  from: '0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2'
  is: []
  says: the admin key can pause releases with setMaintenance
  for:
  - what
- id: sm-other
  call: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  fn: setMaintenance(bool)()
  args:
  - true
  from: '0x000000000000000000000000000000000000c0de'
  reverts_with: Must have admin role to setMaintenance
  says: another account cannot pause releases
  for:
  - notes
- id: ew-admin
  call: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  fn: emergencyWithdraw()()
  from: '0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2'
  is: []
  says: the admin key can call emergencyWithdraw
  for:
  - what
- id: ew-other
  call: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  fn: emergencyWithdraw()()
  from: '0x000000000000000000000000000000000000c0de'
  reverts_with: must have admin role to emergencyWithdraw
  says: another account cannot call emergencyWithdraw
  for:
  - what
- id: pa-owner
  call: '0x8d8800687afea249451734af243a8983c8c2a9e5'
  fn: owner()(address)
  is: '0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2'
  says: the admin key owns the proxy's upgrade admin
  for:
  - evidence-3
  - what
- id: pa-impl
  call: '0x8d8800687afea249451734af243a8983c8c2a9e5'
  fn: getProxyImplementation(address)(address)
  args:
  - '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  is: '0xa6454c92ae720d0d520b34b618055c63a5c16746'
  says: the upgrade admin manages this proxy
  for:
  - evidence-3
- id: up-admin
  call: '0x8d8800687afea249451734af243a8983c8c2a9e5'
  fn: upgrade(address,address)()
  args:
  - '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  - '0xa6454c92ae720d0d520b34b618055c63a5c16746'
  from: '0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2'
  is: []
  says: the admin key can upgrade the proxy
  for:
  - what
- id: up-other
  call: '0x8d8800687afea249451734af243a8983c8c2a9e5'
  fn: upgrade(address,address)()
  args:
  - '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  - '0xa6454c92ae720d0d520b34b618055c63a5c16746'
  from: '0x000000000000000000000000000000000000c0de'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account cannot upgrade it
  for:
  - notes
- id: token
  call: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  fn: token()(address)
  is: '0x6cb755c4b82e11e727c05f697c790fdbc4253957'
  says: the token the bridge releases
  for:
  - what
- id: bal
  call: '0x6cb755c4b82e11e727c05f697c790fdbc4253957'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  is: 673237017684614730919935033
  says: the proxy holds 673,237,017.68 COGI
  for:
  - notes
- id: supply
  call: '0x6cb755c4b82e11e727c05f697c790fdbc4253957'
  fn: totalSupply()(uint256)
  is: 673238017684614730919935033
  says: COGI's supply is 673,238,017.68
  for:
  - notes
- id: symbol
  call: '0x6cb755c4b82e11e727c05f697c790fdbc4253957'
  fn: symbol()(string)
  is: COGI
  says: the token's symbol
  for:
  - what
- id: release-tx
  tx: '0x25de6a8e68349e8d87670d0a02cca5a4ae7f464fa58e0deebf330e8cd2a2dcdb'
  to: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  ok: true
  says: a release transaction to the proxy succeeded
  for:
  - evidence-2
- id: release-log
  logs: '0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b'
  topic: '0x823baeb5ae076a15da7680bfe697eb96b6d55913f9fc9ef657f4d20bf1b99a9f'
  from: 16400279
  to: 16400279
  count: 1
  says: that block holds one release event, the one receiveToken emits after the signature check
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-bb24c87d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 candidate (unverified code; open: whose the COGI is); releases need both validators; the one
    admin key''s setValidators writes what receiveToken reads, simulated; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: two codeless validators, consensus 100, maintenance false (live path), sims refuse one or duplicate signature, accept two; only the admin key calls setValidators"
  claims: "c3a82526fce2d5de7318c7577026650a6731cbdb32e5d53962dce589fd855fa3"
related: []
---

## What happens

This bridge pays out COGI only when both of its two validators sign with ECDSA, and releases are open. If either validator's account takes real code, releases fail until one admin key replaces it with setValidators; that key can also pause, upgrade, or withdraw all COGI.

## Evidence

- The [implementation](https://etherscan.io/address/0xa6454c92ae720d0d520b34b618055c63a5c16746#code) checks each validator signature with ecrecover and has no ERC-1271 check.
- A [release](https://etherscan.io/tx/0x25de6a8e68349e8d87670d0a02cca5a4ae7f464fa58e0deebf330e8cd2a2dcdb) went through the signed path at block 16,400,279.
- The [admin key](https://etherscan.io/address/0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2) is the one admin role member and owns the proxy's upgrade admin.

## Reviewer notes

### Mechanism

receiveToken(string,uint256,bytes[]) pays the caller: it hashes the transfer id, the caller and the amount (EIP-712), recovers each signature with the ecrecover precompile, counts the stored validators that match (each once) and compares the count with the consensus setting, 100, so with two validators both must sign: a simulation with the validators replaced by test keys refuses one signature or the same one twice and accepts two. The bridge is not in maintenance. setValidators, setConsensus and setMaintenance need the admin role, whose one member is a plain account with 19 transactions; the same account owns the upgrade admin and can call emergencyWithdraw, which other accounts cannot. The proxy holds 673,237,017.68 COGI of a supply of 673,238,017.68. Judged from bytecode and a decompile of the unverified implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: the implementation has no isValidSignature selector.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas.
- Ruled out: a closed path: the bridge is not in maintenance and both validators are plain accounts with no code.
- Ruled out: a validator set that nobody can replace: the admin key calls setValidators, and another account is refused.

### Questions

- Whose COGI the proxy holds (bridged users' or the issuer's) is not established, so whose stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
