---
id: bridgecommittee-822779c4-signer-quorum
format: 2
title: "Bridge committee copy approves messages on ECDSA signatures"
status: confirmed
severity: MEDIUM
justification: "Forged committee keys pass any message and an upgrade; only the committee can sign in new code."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x822779c4183ed69bdd38e0454ec1826d2ae186a5"
  name: "BridgeCommittee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x822779c4183ed69bdd38e0454ec1826d2ae186a5#code
  proxy_of: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Sign an upgrade that checks post-quantum signatures before a bridge relies on this committee."
evidence_level: source
checks:
- id: "recover"
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: "contracts/BridgeCommittee.sol"
  line: 92
  has: "ECDSA.tryRecover(BridgeUtils.computeHash(message), v, r, s)"
  says: "each signature is recovered with ECDSA"
  for:
  - what
  - evidence-1
- id: "stake"
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: "contracts/BridgeCommittee.sol"
  line: 102
  has: "approvalStake += committeeStake[signer]"
  says: "the signer's stake is added"
  for:
  - what
  - evidence-1
- id: "member"
  call: "0x822779c4183ed69bdd38e0454ec1826d2ae186a5"
  fn: "committeeStake(address)(uint16)"
  args: ["0x373ee3febe317168fe58c66faaa446e26e57c2f1"]
  is: 3334
  says: "one of the three members holds 3,334 stake"
  for:
  - what
  - evidence-1
  - notes
- id: "upgrade"
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: "contracts/utils/CommitteeUpgradeable.sol"
  line: 50
  has: "verifyMessageAndSignatures(message, signatures, BridgeUtils.UPGRADE)"
  says: "an upgrade needs the committee's signatures"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: "auth"
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: "contracts/utils/CommitteeUpgradeable.sol"
  line: 73
  has: "require(_upgradeAuthorized"
  says: "no one else can upgrade"
  for:
  - evidence-2
  - justification
  - action
- id: member-2
  call: '0x822779c4183ed69bdd38e0454ec1826d2ae186a5'
  fn: committeeStake(address)(uint16)
  args:
  - '0x2829ea9323836b5c8e0f8c47cd3abdc70962e891'
  is: 3334
  says: a second member holds 3,334 stake
  for:
  - what
  - evidence-1
  - notes
- id: member-3
  call: '0x822779c4183ed69bdd38e0454ec1826d2ae186a5'
  fn: committeeStake(address)(uint16)
  args:
  - '0x97b3c777af04e4df7cb3fd1c92893a0358db9beb'
  is: 3333
  says: the third member holds 3,333 stake
  for:
  - what
  - evidence-1
  - notes
- id: transfer-need
  source: '0xde7abd5d94c926a4fce924cfecf9d28580adfb10'
  file: contracts/utils/BridgeUtils.sol
  line: 56
  has: TRANSFER_STAKE_REQUIRED = 3334
  says: a transfer message needs 3,334 stake
  for:
  - what
  - evidence-1
  - notes
- id: upgrade-need
  source: '0xde7abd5d94c926a4fce924cfecf9d28580adfb10'
  file: contracts/utils/BridgeUtils.sol
  line: 59
  has: UPGRADE_STAKE_REQUIRED = 5001
  says: an upgrade needs 5,001 stake
  for:
  - what
  - justification
  - action
  - notes
- id: nonce
  call: '0x822779c4183ed69bdd38e0454ec1826d2ae186a5'
  fn: nonces(uint8)(uint64)
  args:
  - 5
  is: 0
  says: 'no upgrade has been signed at the block: the upgrade nonce is 0'
  for:
  - notes
- id: config
  call: '0x822779c4183ed69bdd38e0454ec1826d2ae186a5'
  fn: config()(address)
  is: '0xaf9414c8ab0a0905a6b9ad24c927416ac765a4ce'
  says: the committee names its config
  for:
  - notes
- id: chainid
  call: '0xaf9414c8ab0a0905a6b9ad24c927416ac765a4ce'
  fn: chainID()(uint8)
  is: 10
  says: messages must name chain ID 10
  for:
  - notes
- id: init-locked
  call: '0x822779c4183ed69bdd38e0454ec1826d2ae186a5'
  fn: initialize(address[],uint16[],uint16)
  args:
  - - '0x373ee3febe317168fe58c66faaa446e26e57c2f1'
  - - 1
  - 1
  reverts_with: '0xf92ee8a9'
  says: initialize has run and cannot run again
  for:
  - what
  - justification
  - action
  - notes
- id: initconfig-locked
  call: '0x822779c4183ed69bdd38e0454ec1826d2ae186a5'
  fn: initializeConfig(address)
  args:
  - '0xaf9414c8ab0a0905a6b9ad24c927416ac765a4ce'
  reverts_with: 'BridgeCommittee: Config already initialized'
  says: initializeConfig refuses a second config
  for:
  - notes
- id: direct-upgrade
  call: '0x822779c4183ed69bdd38e0454ec1826d2ae186a5'
  fn: upgradeToAndCall(address,bytes)
  args:
  - '0xde7abd5d94c926a4fce924cfecf9d28580adfb10'
  - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'CommitteeUpgradeable: Unauthorized upgrade'
  says: a direct upgrade from an unrelated sender is refused
  for:
  - justification
  - action
  - notes
- id: blocklist-1
  call: '0x822779c4183ed69bdd38e0454ec1826d2ae186a5'
  fn: blocklist(address)(bool)
  args:
  - '0x373ee3febe317168fe58c66faaa446e26e57c2f1'
  is: false
  says: no member is blocklisted at the block
  for:
  - notes
- id: test-transfer
  call: '0x822779c4183ed69bdd38e0454ec1826d2ae186a5'
  fn: verifySignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))()
  args:
  - - '0xcbc9089b106a2974d7beede1b2df36e80a0956c4668497852a665362dfad3c680dd75772f639a32d74b732162246b868cabcce4ce7c464dbc2ca4e4b9c17fba81c'
  - - 0
    - 1
    - 0
    - 10
    - 0x
  override:
    '0x822779c4183ed69bdd38e0454ec1826d2ae186a5':
      stateDiff:
        '0x8ce12e84bcfbd68b15952f3384b657e00ad4d4ab87b20537fdd6b40c11d7855a': '0x0000000000000000000000000000000000000000000000000000000000000d06'
        '0xb4c4f138b9d91b3148aca5ba0a006bfc6b20ee3f11aada1675294e85a3962558': '0x0000000000000000000000000000000000000000000000000000000000000003'
  is: 0x
  says: with one test key given 3,334 stake in a member slot, its signed transfer message passes
  for:
  - what
  - evidence-1
  - evidence-3
  - notes
- id: test-transfer-nostake
  call: '0x822779c4183ed69bdd38e0454ec1826d2ae186a5'
  fn: verifySignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))()
  args:
  - - '0xcbc9089b106a2974d7beede1b2df36e80a0956c4668497852a665362dfad3c680dd75772f639a32d74b732162246b868cabcce4ce7c464dbc2ca4e4b9c17fba81c'
  - - 0
    - 1
    - 0
    - 10
    - 0x
  reverts_with: 'BridgeCommittee: Signer has no stake'
  says: without the override the test key has no stake and is refused
  for:
  - notes
- id: test-upgrade
  call: '0x822779c4183ed69bdd38e0454ec1826d2ae186a5'
  fn: upgradeWithSignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))()
  args:
  - - '0x944a02331cef58ba4335bbd18dcd177987187ca8478b3ec8aa4539b4e4dfb27c38e135ee3394aa35949263c596eb7b726f9f59d2a4de78fc4a0719d92615c90a1c'
    - '0x0418376a4ae56fae8e84da85021cb0a6d7c302b72758e711549f0c097e07c5632c0a7d8dea1443477ccb04f1e141b82c761235c53a29bdd382f7fba8b1eb745c1b'
  - - 5
    - 1
    - 0
    - 10
    - '0x000000000000000000000000822779c4183ed69bdd38e0454ec1826d2ae186a5000000000000000000000000de7abd5d94c926a4fce924cfecf9d28580adfb1000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  override: &id001
    '0x822779c4183ed69bdd38e0454ec1826d2ae186a5':
      stateDiff:
        '0x8ce12e84bcfbd68b15952f3384b657e00ad4d4ab87b20537fdd6b40c11d7855a': '0x0000000000000000000000000000000000000000000000000000000000000d06'
        '0x860d3c9dcc09bacea1685538f27a0d9deee0d9fbaca7becdbdafce4377db7bec': '0x0000000000000000000000000000000000000000000000000000000000000d06'
        '0xb4c4f138b9d91b3148aca5ba0a006bfc6b20ee3f11aada1675294e85a3962558': '0x0000000000000000000000000000000000000000000000000000000000000003'
        '0xdbb0b952db57569817f502e9f99f68ce800a7b4a4a7c4719b3f0b92db5bde7b6': '0x0000000000000000000000000000000000000000000000000000000000000004'
  is: 0x
  says: with two test keys given 3,334 stake each, their signed upgrade passes
  for:
  - what
  - evidence-2
  - evidence-3
  - justification
  - action
  - notes
- id: test-upgrade-nostake
  call: '0x822779c4183ed69bdd38e0454ec1826d2ae186a5'
  fn: upgradeWithSignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))()
  args:
  - - '0x944a02331cef58ba4335bbd18dcd177987187ca8478b3ec8aa4539b4e4dfb27c38e135ee3394aa35949263c596eb7b726f9f59d2a4de78fc4a0719d92615c90a1c'
    - '0x0418376a4ae56fae8e84da85021cb0a6d7c302b72758e711549f0c097e07c5632c0a7d8dea1443477ccb04f1e141b82c761235c53a29bdd382f7fba8b1eb745c1b'
  - - 5
    - 1
    - 0
    - 10
    - '0x000000000000000000000000822779c4183ed69bdd38e0454ec1826d2ae186a5000000000000000000000000de7abd5d94c926a4fce924cfecf9d28580adfb1000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'BridgeCommittee: Signer has no stake'
  says: without the override the same signatures are refused as stakeless
  for:
  - notes
- id: test-upgrade-one
  call: '0x822779c4183ed69bdd38e0454ec1826d2ae186a5'
  fn: upgradeWithSignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))()
  args:
  - - '0x944a02331cef58ba4335bbd18dcd177987187ca8478b3ec8aa4539b4e4dfb27c38e135ee3394aa35949263c596eb7b726f9f59d2a4de78fc4a0719d92615c90a1c'
  - - 5
    - 1
    - 0
    - 10
    - '0x000000000000000000000000822779c4183ed69bdd38e0454ec1826d2ae186a5000000000000000000000000de7abd5d94c926a4fce924cfecf9d28580adfb1000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  override: *id001
  reverts_with: 'BridgeCommittee: Insufficient stake amount'
  says: one member's 3,334 stake is short of the 5,001 an upgrade needs
  for:
  - what
  - justification
  - notes
- id: test-upgrade-nonce
  call: '0x822779c4183ed69bdd38e0454ec1826d2ae186a5'
  fn: upgradeWithSignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))()
  args:
  - - '0x5b59cdffde51d3b956c555bc5b0725db5cae070c025c142c7b2acb84a2b81808265737e78e51252ca50bcdfeed49e2810febd0c24d0b3b338686ee0ddb3314141b'
    - '0xcc74d3e0701956e73c02ce87050d385d4097a9fd68ba912deff81fd35502e9c71b4f4e22b152f3d1897ae31a12996b0887449faeea578e166234553228c8b6191c'
  - - 5
    - 1
    - 1
    - 10
    - '0x000000000000000000000000822779c4183ed69bdd38e0454ec1826d2ae186a5000000000000000000000000de7abd5d94c926a4fce924cfecf9d28580adfb1000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  override: *id001
  reverts_with: 'MessageVerifier: Invalid nonce'
  says: an upgrade message with a stale nonce is refused
  for:
  - notes
- id: test-upgrade-blocked
  call: '0x822779c4183ed69bdd38e0454ec1826d2ae186a5'
  fn: upgradeWithSignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))()
  args:
  - - '0x944a02331cef58ba4335bbd18dcd177987187ca8478b3ec8aa4539b4e4dfb27c38e135ee3394aa35949263c596eb7b726f9f59d2a4de78fc4a0719d92615c90a1c'
    - '0x0418376a4ae56fae8e84da85021cb0a6d7c302b72758e711549f0c097e07c5632c0a7d8dea1443477ccb04f1e141b82c761235c53a29bdd382f7fba8b1eb745c1b'
  - - 5
    - 1
    - 0
    - 10
    - '0x000000000000000000000000822779c4183ed69bdd38e0454ec1826d2ae186a5000000000000000000000000de7abd5d94c926a4fce924cfecf9d28580adfb1000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x822779c4183ed69bdd38e0454ec1826d2ae186a5':
      stateDiff:
        '0x8ce12e84bcfbd68b15952f3384b657e00ad4d4ab87b20537fdd6b40c11d7855a': '0x0000000000000000000000000000000000000000000000000000000000000d06'
        '0x860d3c9dcc09bacea1685538f27a0d9deee0d9fbaca7becdbdafce4377db7bec': '0x0000000000000000000000000000000000000000000000000000000000000d06'
        '0xb4c4f138b9d91b3148aca5ba0a006bfc6b20ee3f11aada1675294e85a3962558': '0x0000000000000000000000000000000000000000000000000000000000000003'
        '0xdbb0b952db57569817f502e9f99f68ce800a7b4a4a7c4719b3f0b92db5bde7b6': '0x0000000000000000000000000000000000000000000000000000000000000004'
        '0x0382b00a5de046c44aabfae15690fcd2a779af188d7bffe610625d18093efe6e': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'BridgeCommittee: Signer is blocklisted'
  says: a blocklisted signer is refused
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x822779c4183ed69bdd38e0454ec1826d2ae186a5'
  is: 0
  says: the committee holds no ETH
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6d-0637-76e7-95f8-5a61ed7998e4, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer set, test-key upgrade and transfer, guards, replacement path checked"
  claims: "7e0e11fdd095cb5bea9902995d19d94fb457902263f0116daa3d98513b6c9cbf"
related: []
---

## What happens

This contract checks a bridge committee's signatures. It recovers each signer with ECDSA and adds up stake; its three members hold about a third each. A quantum attacker who derives one member's key can pass a transfer message, and two keys can pass an upgrade.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xde7abd5d94c926a4fce924cfecf9d28580adfb10#code) recovers each signer with ECDSA and adds its stake.
- [An upgrade](https://etherscan.io/address/0xde7abd5d94c926a4fce924cfecf9d28580adfb10#code) needs only the committee's signatures.
- With a test key given stake in a member's slot, [a signed upgrade](https://etherscan.io/address/0x822779c4183ed69bdd38e0454ec1826d2ae186a5) passes.

## Reviewer notes

### Mechanism

verifySignatures (BridgeCommittee.sol, lines 84 to 105) recovers each signature with ECDSA.tryRecover, refuses blocklisted, repeated or stakeless signers and sums their stake. upgradeWithSignatures (CommitteeUpgradeable.sol, line 47) checks an UPGRADE message (type 5, version 1, nonce 0, chain ID 10) naming the proxy and an implementation, sets the upgrade flag and calls upgradeToAndCall. One member (3,334 stake) reaches the 3,334 transfer threshold; any two reach the 5,001 upgrade threshold. initialize is locked and initializeConfig refuses a second config; there is no owner or admin. Rated MEDIUM (exposure rubric, step 3): an upgrade that the committee signs.

### Checks

- eth_getCode at block 26,700,000: 132 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xde7abd5d94c926a4fce924cfecf9d28580adfb10
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0xde7abd5d94c926a4fce924cfecf9d28580adfb10 can upgrade: _authorizeUpgrade in CommitteeUpgradeable does not always revert
- Sourcify for 0x822779c4183ed69bdd38e0454ec1826d2ae186a5: verified, name ERC1967Proxy
- Sourcify for 0xde7abd5d94c926a4fce924cfecf9d28580adfb10: verified, name BridgeCommittee
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the keys.
- Signed path at the block: a test key with 3,334 stake (stateDiff) passes verifySignatures for a transfer; two test keys with 3,334 stake each pass upgradeWithSignatures; one signature reverts Insufficient stake amount, a stale nonce reverts Invalid nonce, a blocklisted signer reverts Signer is blocklisted, and without the override they revert Signer has no stake.
- Guards on the signed path at the block: three members hold 3,334, 3,334 and 3,333 stake and none is blocklisted; transfer needs 3,334, upgrade needs 5,001; nonce 0 and chain ID 10; initialize and initializeConfig are locked; a direct upgrade is refused. The path is live.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: second reading: signer set, test-key upgrade, guards and replacement path checked; MEDIUM kept (step 3: an upgrade the committee signs).
