---
id: contract-bb24c87d-signer-quorum
format: 2
title: "COGI bridge pays out on two validators' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pay out what it holds; the proxy's admin can upgrade the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b#code
  proxy_of: "0xa6454c92ae720d0d520b34b618055c63a5c16746"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x8d8800687afea249451734af243a8983c8c2a9e5"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum validator signatures."
evidence_level: bytecode
checks:
- id: "validators"
  call: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  fn: "viewValidators()(address[])"
  is: ["0xed6445ba362d7e63e9cd382aa7e76a13c51cce9e", "0x5535fc13fdd7c79b7dcd4e2c9bf4fe08f180ff07"]
  says: "the proxy trusts two validators"
  for: [what]
- id: "consensus"
  call: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  fn: "consensus()(uint256)"
  is: 100
  says: "the consensus setting is 100"
  for: [what]
- id: "maint"
  call: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  fn: "maintenance()(bool)"
  is: false
  says: "the bridge is not in maintenance, so releases are open"
  for: [what]
- id: "sim-one"
  call: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  data: "0x614a26f80000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000a7265766965772d73696d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041fa0f52c767f3d4b06bfac93206c1e702991d1b570c494b93015f94c98fdca56d66b1a0a681fc6c4ef235d5032521b7d0a01b4ee0f107842c3942185c51e182da1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000c0de"
  override: {"0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b": {"stateDiff": {"0x5bc19ff2299cdd9c52c622a9137c53ea8dded8f746ee6e3f831227e4983e3f38": "0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a", "0x5bc19ff2299cdd9c52c622a9137c53ea8dded8f746ee6e3f831227e4983e3f39": "0x0000000000000000000000001563915e194d8cfba1943570603f7606a3115508"}}}
  reverts_with: "receiveToken: Invalid signatures"
  says: "with the two validators replaced by test keys, a release signed by one of them is refused"
  for: [what]
- id: "sim-two"
  call: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  data: "0x614a26f80000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000a7265766965772d73696d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041fa0f52c767f3d4b06bfac93206c1e702991d1b570c494b93015f94c98fdca56d66b1a0a681fc6c4ef235d5032521b7d0a01b4ee0f107842c3942185c51e182da1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041131369a20462b813c65a9f0f13e12c35aaae90e48eee89c148acfed0aeb96deb4b2b60021c44c1edba27dc8234ae53fc29301d99021a5895c61bd8a30191f2bc1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000c0de"
  override: {"0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b": {"stateDiff": {"0x5bc19ff2299cdd9c52c622a9137c53ea8dded8f746ee6e3f831227e4983e3f38": "0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a", "0x5bc19ff2299cdd9c52c622a9137c53ea8dded8f746ee6e3f831227e4983e3f39": "0x0000000000000000000000001563915e194d8cfba1943570603f7606a3115508"}}}
  is: "0x"
  says: "the same release signed by both test validators goes through"
  for: [what]
- id: "sim-dup"
  call: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  data: "0x614a26f80000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000a7265766965772d73696d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041fa0f52c767f3d4b06bfac93206c1e702991d1b570c494b93015f94c98fdca56d66b1a0a681fc6c4ef235d5032521b7d0a01b4ee0f107842c3942185c51e182da1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fa0f52c767f3d4b06bfac93206c1e702991d1b570c494b93015f94c98fdca56d66b1a0a681fc6c4ef235d5032521b7d0a01b4ee0f107842c3942185c51e182da1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000c0de"
  override: {"0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b": {"stateDiff": {"0x5bc19ff2299cdd9c52c622a9137c53ea8dded8f746ee6e3f831227e4983e3f38": "0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a", "0x5bc19ff2299cdd9c52c622a9137c53ea8dded8f746ee6e3f831227e4983e3f39": "0x0000000000000000000000001563915e194d8cfba1943570603f7606a3115508"}}}
  reverts_with: "receiveToken: Invalid signatures"
  says: "one validator's signature given twice counts once and is refused"
  for: [what, justification, action]
- id: "sim-real"
  call: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  data: "0x614a26f80000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000a7265766965772d73696d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041fa0f52c767f3d4b06bfac93206c1e702991d1b570c494b93015f94c98fdca56d66b1a0a681fc6c4ef235d5032521b7d0a01b4ee0f107842c3942185c51e182da1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041131369a20462b813c65a9f0f13e12c35aaae90e48eee89c148acfed0aeb96deb4b2b60021c44c1edba27dc8234ae53fc29301d99021a5895c61bd8a30191f2bc1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000c0de"
  reverts_with: "receiveToken: Invalid signatures"
  says: "without the override the test keys are refused: the stored validators decide"
  for: [what]
- id: "ecrecover"
  bytecode: "0xa6454c92ae720d0d520b34b618055c63a5c16746"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the implementation calls the ecrecover precompile (address 1) with all remaining gas"
  for: [what, justification, action]
- id: "role"
  call: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", 0]
  is: "0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2"
  says: "the admin role's member"
  for: [evidence-2, what]
- id: "role-count"
  call: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000"]
  is: 1
  says: "the admin role has one member"
  for: [evidence-2, what]
- id: "sv-admin"
  call: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  data: "0x9300c92600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000c0de"
  from: "0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2"
  is: "0x"
  says: "the admin key can call setValidators"
  for: [what]
- id: "sv-other"
  call: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  data: "0x9300c92600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000c0de"
  from: "0x000000000000000000000000000000000000c0de"
  reverts_with: "Must have admin role to setValidators"
  says: "another account cannot call setValidators"
  for: [what]
- id: "sm-admin"
  call: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  fn: "setMaintenance(bool)()"
  args: [true]
  from: "0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2"
  is: []
  says: "the admin key can pause releases with setMaintenance"
  for: [what]
- id: "ew-admin"
  call: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  fn: "emergencyWithdraw()()"
  from: "0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2"
  is: []
  says: "the admin key can call emergencyWithdraw"
  for: [what]
- id: "ew-other"
  call: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  fn: "emergencyWithdraw()()"
  from: "0x000000000000000000000000000000000000c0de"
  reverts_with: "must have admin role to emergencyWithdraw"
  says: "another account cannot call emergencyWithdraw"
  for: [what]
- id: "pa-owner"
  call: "0x8d8800687afea249451734af243a8983c8c2a9e5"
  fn: "owner()(address)"
  is: "0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2"
  says: "the admin key owns the proxy's upgrade admin"
  for: [evidence-2, what]
- id: "pa-impl"
  call: "0x8d8800687afea249451734af243a8983c8c2a9e5"
  fn: "getProxyImplementation(address)(address)"
  args: ["0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"]
  is: "0xa6454c92ae720d0d520b34b618055c63a5c16746"
  says: "the upgrade admin manages this proxy"
  for: [evidence-2]
- id: "up-admin"
  call: "0x8d8800687afea249451734af243a8983c8c2a9e5"
  fn: "upgrade(address,address)()"
  args: ["0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b", "0xa6454c92ae720d0d520b34b618055c63a5c16746"]
  from: "0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2"
  is: []
  says: "the admin key can upgrade the proxy"
  for: [what]
- id: "token"
  call: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  fn: "token()(address)"
  is: "0x6cb755c4b82e11e727c05f697c790fdbc4253957"
  says: "the token the bridge releases"
  for: [what]
- id: "symbol"
  call: "0x6cb755c4b82e11e727c05f697c790fdbc4253957"
  fn: "symbol()(string)"
  is: "COGI"
  says: "the token's symbol"
  for: [what]
- id: "release-tx"
  tx: "0x25de6a8e68349e8d87670d0a02cca5a4ae7f464fa58e0deebf330e8cd2a2dcdb"
  to: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  ok: true
  says: "a release transaction to the proxy succeeded"
  for: [evidence-1]
- id: "release-log"
  logs: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  topic: "0x823baeb5ae076a15da7680bfe697eb96b6d55913f9fc9ef657f4d20bf1b99a9f"
  from: 16400279
  to: 16400279
  count: 1
  says: "that block holds one release event, the one receiveToken emits after the signature check"
  for: [evidence-1]
- id: "proxy-admin"
  storage: "0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000008d8800687afea249451734af243a8983c8c2a9e5"
  says: "the proxy's admin contract is 0x8d88…a9e5"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0x8d8800687afea249451734af243a8983c8c2a9e5"
  fn: "owner()(address)"
  is: "0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2"
  says: "the admin contract's owner is 0x0e64…23d2"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0x8d8800687afea249451734af243a8983c8c2a9e5"
  data: "0x99a88ec4000000000000000000000000bb24c87d7d4f3bfe579611f8d6d212dce736fe0b000000000000000000000000a6454c92ae720d0d520b34b618055c63a5c16746"
  from: "0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2"
  is: "0x"
  says: "an upgrade of this proxy passes when 0x0e64…23d2 calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0x8d8800687afea249451734af243a8983c8c2a9e5"
  data: "0x99a88ec4000000000000000000000000bb24c87d7d4f3bfe579611f8d6d212dce736fe0b000000000000000000000000a6454c92ae720d0d520b34b618055c63a5c16746"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: with both validator slots set to test keys a release passes (sim-two) and one key or a duplicate is refused; releases are open; the admin key owns the proxy admin (do-upgrade)"
  claims: "d2edfd135cf85da8f4f77230e9f33671ffa005a401eeee5897213fa7712a3231"
related:
- contract-bb24c87d-rotate-signer-before-migrating
---

## What happens

This bridge pays COGI to a caller whose transfer both of its validators signed with ECDSA. A quantum attacker who derives both keys can sign payouts of everything it holds to itself.

## Evidence

- A [release](https://etherscan.io/tx/0x25de6a8e68349e8d87670d0a02cca5a4ae7f464fa58e0deebf330e8cd2a2dcdb) went through the signed path at block 16,400,279.
- The [admin key](https://etherscan.io/address/0x0e64aa3a7151571db20ebfd0864d7d4c9ba323d2) is the one admin role member and owns the proxy's upgrade admin.

## Reviewer notes

### Mechanism

Unverified code. receiveToken(string,uint256,bytes[]) hashes the transfer id, the caller and the amount with EIP-712, recovers each signature with ecrecover, counts distinct stored validators and compares the count with the consensus setting, so both must sign. One admin key holds the admin role and the proxy's admin. The last release was in block 16,400,279. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,141 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xa6454c92ae720d0d520b34b618055c63a5c16746
- EIP-1967 admin slot at block 26,700,000: 0x8d8800687afea249451734af243a8983c8c2a9e5
- Sourcify for 0xbb24c87d7d4f3bfe579611f8d6d212dce736fe0b: verified, name TransparentUpgradeableProxy
- Sourcify and Etherscan for 0xa6454c92ae720d0d520b34b618055c63a5c16746: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one validator being enough: with one signature the call is refused.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
