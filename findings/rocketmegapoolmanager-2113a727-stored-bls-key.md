---
id: rocketmegapoolmanager-2113a727-stored-bls-key
format: 2
title: "Rocket Pool's new megapool manager compares stored BLS keys after the fork"
status: confirmed
severity: LOW
justification: "Stake, exit and balance reports compare stored BLS keys; Rocket Pool can register a fixed manager and verifier."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-24
block: 26703000
contract:
  address: "0x2113a727832dbc152682ccf7d159f8b3598770a6"
  name: "RocketMegapoolManager"
  project: rocketpool
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2113a727832dbc152682ccf7d159f8b3598770a6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Register a manager that compares the nine-field record's XMSS key and a fixed verifier in the same upgrade."
evidence_level: source
checks:
- id: "verify-call"
  source: "0x2113a727832dbc152682ccf7d159f8b3598770a6"
  file: "contracts/contract/megapool/RocketMegapoolManager.sol"
  line: 88
  has: "VerifiedValidator memory verified = BeaconStateVerifierInterface(getContractAddress(\"beaconStateVerifier\")).verifyValidator(_slotTimestamp, _proofVersion, _proofData);"
  says: "stake asks the beacon verifier for a validator proof"
  for:
  - what
  - evidence-1
- id: "stored-compare"
  source: "0x2113a727832dbc152682ccf7d159f8b3598770a6"
  file: "contracts/contract/megapool/RocketMegapoolManager.sol"
  line: 100
  has: "require(keccak256(verified.validator.pubkey) == keccak256(pubkey), \"Pubkey does not match\");"
  says: "the proven key must equal the megapool's stored key"
  for:
  - what
  - evidence-1
- id: "final-balance"
  source: "0x2113a727832dbc152682ccf7d159f8b3598770a6"
  file: "contracts/contract/megapool/RocketMegapoolManager.sol"
  line: 234
  has: "require(verified.validatorPubkeyHash == keccak256(pubkey), \"Pubkey does not match\");"
  says: "the final-balance proof's key hash must match the stored key"
  for:
  - what
  - evidence-2
- id: "project"
  source: "0x2113a727832dbc152682ccf7d159f8b3598770a6"
  file: "contracts/contract/RocketBase.sol"
  line: 7
  has: "Base settings / modifiers for each contract in Rocket Pool"
  says: "the verified source names Rocket Pool as its author"
  for:
  - project
- id: "old-manager"
  call: "0x1d8f8f00cfa6758d7be78336684788fb0ee0fa46"
  fn: "getAddress(bytes32)(address)"
  args:
  - "0x2a2b4a8dd1ebf36039ccacb8955595756efac973c96d20c49559e03f5c7154ae"
  is: "0xf2ccd522ba5ffeda28fe0389963845d61f342034"
  says: "Rocket Pool's storage still names the old manager"
  for:
  - what
  - justification
- id: "new-not-registered"
  call: "0x1d8f8f00cfa6758d7be78336684788fb0ee0fa46"
  fn: "getBool(bytes32)(bool)"
  args:
  - "0x77932a4f41fffc5d911da4dcded5bd8d78e8af08cc4519bdbe25ba5a214456d0"
  is: false
  says: "the new manager is not registered in Rocket Pool's storage"
  for:
  - what
  - justification
- id: "staged"
  call: "0x3147e50dc139b41d68b7cb8fba87dd2579a08429"
  fn: "rocketMegapoolManagerAddress()(address)"
  is: "0x2113a727832dbc152682ccf7d159f8b3598770a6"
  says: "the deployed upgrade names this manager"
  for:
  - justification
  - action
- id: "upgrade-path"
  source: "0x3147e50dc139b41d68b7cb8fba87dd2579a08429"
  file: "contracts/contract/upgrade/RocketUpgradeOneDotFourDotOne.sol"
  line: 46
  has: "function execute() external onlyGuardian {"
  says: "Rocket Pool's guardian executes the upgrade after the oDAO votes it in"
  for:
  - justification
  - action
- id: "upgrade-registers"
  source: "0x3147e50dc139b41d68b7cb8fba87dd2579a08429"
  file: "contracts/contract/upgrade/RocketUpgradeOneDotFourDotOne.sol"
  line: 52
  has: "_upgradeContract(\"rocketMegapoolManager\", rocketMegapoolManagerAddress, rocketMegapoolManagerAbi);"
  says: "executing the upgrade registers this manager"
  for:
  - justification
  - action
- id: "guardian"
  call: "0x1d8f8f00cfa6758d7be78336684788fb0ee0fa46"
  fn: "getGuardian()(address)"
  is: "0x0ccf14983364a7735d369879603930afe10df21e"
  says: "Rocket Pool's guardian is a live account that can execute the upgrade"
  for:
  - justification
  - action
- id: "old-verifier"
  call: "0x1d8f8f00cfa6758d7be78336684788fb0ee0fa46"
  fn: "getAddress(bytes32)(address)"
  args:
  - "0x5a6367e6222199e9e1cbd0452d13a79590451226ef0963b81b55f3b08a73b949"
  is: "0xe9a114c50f26001443b91079ab5573a90d2d8469"
  says: "the upgrade also replaces the beacon verifier"
  for:
  - notes
- id: "new-verifier"
  call: "0x3147e50dc139b41d68b7cb8fba87dd2579a08429"
  fn: "beaconStateVerifierAddress()(address)"
  is: "0x9dc0001320dbe92f18bfe754a06cbcd4fb9f5b24"
  says: "the same upgrade registers the new verifier"
  for:
  - notes
- id: "old-version"
  call: "0xf2ccd522ba5ffeda28fe0389963845d61f342034"
  fn: "version()(uint8)"
  is: 1
  says: "the registered manager is the v1 contract"
  for:
  - notes
- id: "new-version"
  call: "0x2113a727832dbc152682ccf7d159f8b3598770a6"
  fn: "version()(uint8)"
  is: 2
  says: "this is the v2 manager"
  for:
  - notes
- id: "eip8530"
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator"
  says: "the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root and nine fields"
  for:
  - evidence-3

sources:
- who: "skylenet:T-01a2aa51-4d14-77f4-b96d-ad6528d6bec9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-run on the node and the verified source read here: stake, dissolve and exit proofs and the final balance must match the megapool's stored key; the staged upgrade registers it."
  claims: "c4e074a45a5ccc2d263c1c552c3dfce9616c961dfae21c2d94db9583716c257b"
related: []
---

## What happens

This Rocket Pool manager checks stake, dissolve, exit and final-balance proofs through the beacon verifier, then compares the proven validator's key with the one stored in the megapool. Both are BLS keys today. After EIP-8530 the record holds a 32-byte XMSS key, so proof and comparison fail.

## Evidence

- The [manager](https://etherscan.io/address/0x2113a727832dbc152682ccf7d159f8b3598770a6#code) calls the beacon verifier and compares the proven key with the megapool's stored key.
- The [manager](https://etherscan.io/address/0x2113a727832dbc152682ccf7d159f8b3598770a6#code) also compares the final-balance proof's key hash with the stored key.
- Under [EIP-8530](https://github.com/ethereum/EIPs/blob/94433ac718cc93de3a0cc1ce674c019ccd4d1d5f/EIPS/eip-8530.md) a validator holds a 32-byte XMSS key and a new second field, and every key changes.

## Reviewer notes

### Mechanism

stake (line 80), dissolve (line 111), notifyExit (line 147) and notifyNotExit (line 176) call the beaconStateVerifier named in RocketStorage (line 88) and then require keccak256(verified.validator.pubkey) == keccak256(pubkey) where pubkey is read from the megapool (lines 100, 136, 160, 189). notifyFinalBalance (line 221) compares verified.validatorPubkeyHash with keccak256(pubkey) (line 234). Today the verifier returns an eight-field validator with a 48-byte BLS key, and the stored key is also 48 bytes. Under the pq feature the record has nine fields and a 32-byte XMSS key, so the proof and the key comparison both fail. Rocket Pool's storage still names the old manager (0xf2ccd522) and the old verifier (0xe9a114c5); the new manager and the new verifier are not registered. The deployed RocketUpgradeOneDotFourDotOne (0x3147e50d) registers both, and its execute() is onlyGuardian after an oDAO vote (guardian 0x0ccf1498, protocol.version still 1.4). The new manager is v2, the registered one v1. Value 0.

### Checks

- eth_getCode at block 26,703,000: 10,459 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgrade selector
- owner() and admin() at block 26,703,000: no answer
- Sourcify for 0x2113a727832dbc152682ccf7d159f8b3598770a6: verified, name RocketMegapoolManager
- value at block 26,703,000: 0.00 ETH + 0 priced tokens = $0
- Read the verified source on Sourcify; RocketStorage and the upgrade contract read at block 26,703,000. XATU traces show no call to this address in the window.
- Found from the scan of creations in blocks 26,439,000 to 26,703,337 for code that calls the beacon verifier and compares stored BLS keys. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26703000.
- 2026-12-25: judgment written for issue #5215.
- 2026-12-25: confirmed for issue #5245; the proof path and the way to replace the contract re-read in the verified source and on chain.
