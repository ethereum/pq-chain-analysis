---
id: pythupgradable-4305fb66-guardian-signatures
format: 2
title: Pyth's Ethereum contract obeys governance VAAs signed by forgeable guardian keys
status: confirmed
severity: MEDIUM
justification: Forged guardian signatures upgrade Pyth or take its fees; the fix is a new receiver installed by governance.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x4305fb66699c3b2702d4d05cf36551390a4c69c6"
  name: "PythUpgradable"
  project: pyth
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4305fb66699c3b2702d4d05cf36551390a4c69c6#code
  proxy_of: "0x3f38404a2e3cb949bcdfa19a5c3bdf3fe375feb0"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Install a post-quantum message verifier through a governance message before the guardian keys can be derived.
evidence_level: source
checks:
- id: project
  source: '0x3f38404a2e3cb949bcdfa19a5c3bdf3fe375feb0'
  file: PythGovernance.sol
  line: 17
  has: abstract contract PythGovernance is
  says: the verified source is Pyth's governance contract
  for:
  - project
- id: wormhole
  call: '0x4305fb66699c3b2702d4d05cf36551390a4c69c6'
  fn: wormhole()(address)
  is: '0x3a2dd09b4739d905183d503d594c8fb3e3d41820'
  says: Pyth verifies messages with Wormhole receiver 0x3a2dd09b
  for:
  - what
  - evidence-1
  - justification
- id: gov-verify
  source: '0x3f38404a2e3cb949bcdfa19a5c3bdf3fe375feb0'
  file: PythGovernance.sol
  line: 47
  has: (IWormhole.VM memory vm, bool valid, ) = wormhole().parseAndVerifyVM(
  says: a governance message is valid if the receiver verifies it
  for:
  - what
  - evidence-1
- id: gov-source
  source: '0x3f38404a2e3cb949bcdfa19a5c3bdf3fe375feb0'
  file: PythGovernance.sol
  line: 53
  has: if (!isValidGovernanceDataSource(vm.emitterChainId, vm.emitterAddress))
  says: and it comes from the governance emitter named in the message
  for:
  - what
  - notes
- id: upgrade
  source: '0x3f38404a2e3cb949bcdfa19a5c3bdf3fe375feb0'
  file: PythGovernance.sol
  line: 77
  has: upgradeContract(parseUpgradeContractPayload(gi.payload));
  says: such a message can upgrade Pyth
  for:
  - what
  - evidence-2
  - justification
- id: set-wh
  source: '0x3f38404a2e3cb949bcdfa19a5c3bdf3fe375feb0'
  file: PythGovernance.sol
  line: 98
  has: setWormholeAddress(parseSetWormholeAddressPayload(gi.payload));
  says: or point it at another receiver
  for:
  - what
  - evidence-2
  - action
- id: withdraw
  source: '0x3f38404a2e3cb949bcdfa19a5c3bdf3fe375feb0'
  file: PythGovernance.sol
  line: 104
  has: withdrawFee(parseWithdrawFeePayload(gi.payload));
  says: or withdraw its fees
  for:
  - what
  - evidence-2
- id: pay
  source: '0x3f38404a2e3cb949bcdfa19a5c3bdf3fe375feb0'
  file: PythGovernance.sol
  line: 238
  has: '(bool success, ) = payload.targetAddress.call{value: payload.fee}("");'
  says: to any address the message names
  for:
  - what
  - evidence-2
- id: rcv-ecdsa
  source: '0x8d289cdd60e7f73f352f42c8524a06ef1ad746f8'
  file: ReceiverMessages.sol
  line: 267
  has: if (ecrecover(hash, v, r, s) != guardianSetKey) {
  says: the receiver recovers guardian signatures with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4305fb66699c3b2702d4d05cf36551390a4c69c6'
  is: 3416000000000004
  says: Pyth holds fees in ETH
  for:
  - whose
  - notes
sources:
- who: "skylenet:T-01a26074-f07d-72b8-b09c-487647808bac"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Governance trusts parseAndVerifyVM of receiver 0x3a2dd09b (impl 0x8d289cdd, ecrecover per guardian), then can upgrade, set the receiver or withdraw fees (PythGovernance.sol:77,98,104,238)"
  claims: "a118e0a61beb71a43dae29254a97a808f9beedb7684ff17b9ad8b91a6fd904a9"
related:
- receiverimplementationhalf-3a2dd09b-wormhole-receiver
---

## What happens

Pyth's Ethereum contract accepts governance messages that its Wormhole receiver verifies by recovering guardian ECDSA signatures. A quantum attacker who derives enough guardian keys can sign a governance message that upgrades Pyth, swaps its receiver or withdraws its fees.

## Evidence

- [Pyth](https://etherscan.io/address/0x3f38404a2e3cb949bcdfa19a5c3bdf3fe375feb0#code) trusts governance messages its [Wormhole receiver](https://etherscan.io/address/0x8d289cdd60e7f73f352f42c8524a06ef1ad746f8#code) verifies with ecrecover.
- A governance [message](https://etherscan.io/address/0x3f38404a2e3cb949bcdfa19a5c3bdf3fe375feb0#code) can upgrade the contract, set the receiver or send its fees to any address.

## Reviewer notes

### Mechanism

executeGovernanceInstruction runs verifyGovernanceVM: the receiver's parseAndVerifyVM must pass, the emitter must be the governance data source and the sequence new. The action can be UpgradeContract, SetWormholeAddress, SetDataSources or WithdrawFee, which sends the named amount to the named address. The receiver needs a majority of guardian signatures, each checked with ecrecover. Governance can install a new receiver by the same path, so the fix is one governance message: MEDIUM. It holds about 0.0034 ETH in fees.

### Checks

- eth_getCode at block 26,600,000: 680 bytes
- EIP-1967 implementation slot at block 26,600,000: 0x3f38404a2e3cb949bcdfa19a5c3bdf3fe375feb0
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,600,000: no answer
- the verified source of 0x3f38404a2e3cb949bcdfa19a5c3bdf3fe375feb0 can upgrade: _authorizeUpgrade in PythUpgradable does not always revert
- Sourcify/Blockscout for 0x4305fb66699c3b2702d4d05cf36551390a4c69c6: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x3f38404a2e3cb949bcdfa19a5c3bdf3fe375feb0: verified, name PythUpgradable
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $5
- Price updates pass through the same receiver; contracts that read Pyth prices are other contracts, each with a card of its own, and were not read here.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: checked by parithosh:01a25a43-beea: the open question about Pyth's price consumers moved to the task, since each consumer is its own card; MEDIUM kept (one governance message installs a new receiver).
