---
id: ethcrosschainmanager-14413419-rotate-signer-before-migrating
format: 2
title: Cross-chain keepers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless keepers move their accounts to real code, and they can rotate their keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14413419452aaf089762a0c5e95ed2a13bbc488c'
  name: EthCrossChainManager
  code: verified
  code_url: https://etherscan.io/address/0x14413419452aaf089762a0c5e95ed2a13bbc488c#code
  copies: 2
  family: 6d1aa67a2dce3d1ee08ba7a70db776ac
  upgradeable: 'no'
  admin: '0x5a51e2ebf8d136926b9ca7b59b60464e7c44d2eb'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 186
impact: liveness
action: Rotate each keeper to a new key with changeBookKeeper before that keeper's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x14413419452aaf089762a0c5e95ed2a13bbc488c'
  file: EthCrossChainManager.sol
  line: 1165
  has: signers[j] =  ecrecover(sha256(abi.encodePacked(hash)), v, r, s);
  says: each keeper signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x14413419452aaf089762a0c5e95ed2a13bbc488c'
  file: EthCrossChainManager.sol
  lines:
  - 1167
  - 1168
  has: return Utils.containMAddresses(_keepers, signers, _m);
  says: the recovered addresses are matched against the keeper list
  for:
  - evidence-1
  - what
- id: quorum
  source: '0x14413419452aaf089762a0c5e95ed2a13bbc488c'
  file: EthCrossChainManager.sol
  line: 1543
  has: require(ECCUtils.verifySig(rawHeader, headerSig, polyChainBKs, n - ( n - 1) / 3)
  says: a relayed message needs n - (n - 1) / 3 keeper signatures
  for:
  - evidence-1
  - what
- id: eccd
  source: '0x14413419452aaf089762a0c5e95ed2a13bbc488c'
  file: EthCrossChainManager.sol
  line: 1536
  has: address[] memory polyChainBKs = ECCUtils.deserializeKeepers(eccd.getCurEpochConPubKeyBytes());
  says: the keepers are read from the data contract's storage
  for:
  - what
- id: keepers
  call: '0xcf2afe102057ba5c16f899271045a0a37fcb10f2'
  fn: getCurEpochConPubKeyBytes()(bytes)
  is: '0x0400000000000000146c5af9c18673cac370da68b4a8e85f15e1290e9214c26d451ccb8073893d497e66ef6815396d2007d714a50700e7a6304a8cd9448d9ab8f3b86542b33a091487018bebb0f77e7ebf75fce3db8ba3021236bccf'
  says: four keeper addresses are stored
  for:
  - evidence-2
  - what
- id: dataowner
  call: '0xcf2afe102057ba5c16f899271045a0a37fcb10f2'
  fn: owner()(address)
  is: '0x14413419452aaf089762a0c5e95ed2a13bbc488c'
  says: the data contract is owned by this manager, so this address is in use
  for:
  - what
- id: rotate
  source: '0x14413419452aaf089762a0c5e95ed2a13bbc488c'
  file: EthCrossChainManager.sol
  line: 1467
  has: require(ECCUtils.verifySig(rawHeader, sigList, polyChainBKs, n - (n - 1) / 3), "Verify signature failed!");
  says: changeBookKeeper needs the current keepers' quorum
  for:
  - action
  - evidence-2
  - justification
- id: store
  source: '0x14413419452aaf089762a0c5e95ed2a13bbc488c'
  file: EthCrossChainManager.sol
  line: 1476
  has: require(eccd.putCurEpochConPubKeyBytes(ECCUtils.serializeKeepers(keepers))
  says: changeBookKeeper stores the new keeper set
  for:
  - action
  - evidence-2
- id: upgrade
  source: '0x14413419452aaf089762a0c5e95ed2a13bbc488c'
  file: EthCrossChainManager.sol
  lines:
  - 1339
  - 1341
  has: eccd.transferOwnership(newEthCrossChainManagerAddress);
  says: the owner, while paused, can hand the data contract to a new manager
  for:
  - what
- id: owner
  call: '0x14413419452aaf089762a0c5e95ed2a13bbc488c'
  fn: owner()(address)
  is: '0x5a51e2ebf8d136926b9ca7b59b60464e7c44d2eb'
  says: the owner is the manager proxy
  for:
  - what
- id: eccmpsel
  selector: '0x5a51e2ebf8d136926b9ca7b59b60464e7c44d2eb'
  fn: upgradeEthCrossChainManager(address)
  says: the owner proxy has a function to upgrade the manager
  for:
  - what
- id: eccmp
  call: '0x5a51e2ebf8d136926b9ca7b59b60464e7c44d2eb'
  fn: getEthCrossChainManager()(address)
  is: '0x14413419452aaf089762a0c5e95ed2a13bbc488c'
  says: the manager proxy points at this address
  for:
  - whose
- id: eccmpowner
  call: '0x5a51e2ebf8d136926b9ca7b59b60464e7c44d2eb'
  fn: owner()(address)
  is: '0xfd9da60af12c7bf327897a097c48e8873a94e226'
  says: the manager proxy's owner
  for:
  - what
- id: safe
  call: '0xfd9da60af12c7bf327897a097c48e8873a94e226'
  fn: getThreshold()(uint256)
  is: '2'
  says: the proxy's owner is a Safe with threshold 2
  for:
  - what
- id: lpmgr
  call: '0x250e76987d838a75310c34bf422ea9f1ac4cc906'
  fn: managerProxyContract()(address)
  is: '0x5a51e2ebf8d136926b9ca7b59b60464e7c44d2eb'
  says: a lock proxy trusts the manager proxy that points here
  for:
  - whose
- id: lpwl
  call: '0x14413419452aaf089762a0c5e95ed2a13bbc488c'
  fn: whiteListFromContract(address)(bool)
  args:
  - '0x250e76987d838a75310c34bf422ea9f1ac4cc906'
  is: 'true'
  says: the lock proxy is whitelisted to send through this manager
  for:
  - whose
- id: lpusdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x250e76987d838a75310c34bf422ea9f1ac4cc906'
  is: '85823176'
  says: the lock proxy holds users' bridged USDT
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-14413419, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EthCrossChainManager (verified): accepts a cross-chain message only with 3 of the 4 stored keepers''
    ECDSA signatures, no ERC-1271; changeBookKeeper lets the quorum replace keepers, and the owner proxy (2-of-3
    Safe) can move the data contract with upgradeToNew. PQ-17, INFORMATIONAL, confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySig (lines 1153-1168) needs 3 of 4 stored keepers via ecrecover only; changeBookKeeper (1452-1476) rotates keepers; owner proxy has pause and upgradeToNew paths"
  claims: "9001d50f5147dd3083eabfd96ed703157c522e50243bb6a6bad2b979eb0f5ed3"
related: []
---

## What happens

This manager runs incoming cross-chain messages only when 3 of its 4 stored keepers sign the header with ECDSA. A keeper whose account takes real code stops counting; an EIP-7702 delegation keeps working. If two do, relays stop until the owner moves the data to a new manager.

## Evidence

- [verifySig](https://etherscan.io/address/0x14413419452aaf089762a0c5e95ed2a13bbc488c#code) recovers each keeper signature with ecrecover and needs n - (n - 1) / 3 of the stored keepers.
- [changeBookKeeper](https://etherscan.io/address/0x14413419452aaf089762a0c5e95ed2a13bbc488c#code) stores a new keeper set signed by the current quorum; 4 keepers are stored.

## Reviewer notes

### Mechanism

verifyHeaderAndExecuteTx (lines 1530-1572) reads the keeper addresses from the data contract EthCrossChainData 0xcf2a...10f2, whose owner is this manager, and calls ECCUtils.verifySig (lines 1153-1168): each 65-byte signature is recovered with ecrecover over sha256 of the header hash, a zero result fails, and containMAddresses (lines 989-999) counts distinct keepers and requires n - (n - 1) / 3, which is 3 of the 4 keepers stored at the block. Only then is the whitelisted target called. changeBookKeeper (lines 1452-1476) checks the same quorum and stores keepers derived from a new public key list. The owner is the proxy 0x5a51...d2eb (getEthCrossChainManager returns this address; owned by a 2-of-3 Safe 1.4.1); its code holds the selectors of upgradeEthCrossChainManager and upgradeToNew, and upgradeToNew (lines 1339-1341, whenPaused, onlyOwner) hands the data contract to a new manager.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for keepers: verifySig has none (lines 1153-1168); ecrecover is the only check.
- Ruled out: unused code: the data contract's owner() is this address and the owner proxy's getEthCrossChainManager() returns it; the contract is not paused.
- Ruled out: a rated issue: the study's replay of 0x1dd3cd39... passed under EIP-8151 alone (today 296,777 gas, eip8151 306,077, limit 540,360) and failed only with code at the signer; it is not cited because the transaction goes through another contract (0xbb08...ceca) whose calls a trace would be needed to read.
- Ruled out: the old note's 'keeper list given by the caller': the list is read from the data contract's storage, not from the caller.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
