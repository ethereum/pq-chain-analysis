---
id: beaconstateverifier-9dc00013-bls-validator-format
format: 2
title: "Rocket Pool's new beacon verifier fails once keys turn post-quantum"
status: confirmed
severity: LOW
justification: "Validator proofs stop at the fork; Rocket Pool resolves this verifier by name, so an upgrade can register a fixed one."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-24
block: 26703000
contract:
  address: "0x9dc0001320dbe92f18bfe754a06cbcd4fb9f5b24"
  name: "BeaconStateVerifier"
  project: rocketpool
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9dc0001320dbe92f18bfe754a06cbcd4fb9f5b24#code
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
action: "Register a verifier for the nine-field validator record and the 32-byte XMSS key before the fork."
evidence_level: source
checks:
- id: "pair"
  source: "0x9dc0001320dbe92f18bfe754a06cbcd4fb9f5b24"
  file: "contracts/contract/util/BeaconStateVerifier.sol"
  line: 273
  has: "bytes32 a = SSZ.efficientSha256(SSZ.merkleisePubkey(_validator.pubkey), _validator.withdrawalCredentials);"
  says: "the record is merkleised with the public key and the withdrawal credentials as its first pair"
  for:
  - what
  - evidence-1
- id: "bls-len"
  source: "0x9dc0001320dbe92f18bfe754a06cbcd4fb9f5b24"
  file: "contracts/contract/util/SSZ.sol"
  line: 115
  has: "require(pubkey.length == 48, \"Invalid pubkey length\");"
  says: "the key must be 48 bytes, a BLS key"
  for:
  - what
  - evidence-1
- id: "verify"
  source: "0x9dc0001320dbe92f18bfe754a06cbcd4fb9f5b24"
  file: "contracts/contract/util/BeaconStateVerifier.sol"
  line: 105
  has: "function verifyValidator(uint64 _slotTimestamp, uint256 _proofVersion, bytes calldata _proofData) override external view returns (VerifiedValidator memory result) {"
  says: "verifyValidator checks a versioned validator proof bundle"
  for:
  - what
- id: "beacon-root"
  source: "0x9dc0001320dbe92f18bfe754a06cbcd4fb9f5b24"
  file: "contracts/contract/util/BeaconStateVerifier.sol"
  line: 250
  has: "(bool success, bytes memory result) = beaconRoots.staticcall(abi.encode(_slotTimestamp));"
  says: "the proof is checked against the EIP-4788 beacon block root"
  for:
  - what
- id: "project"
  source: "0x9dc0001320dbe92f18bfe754a06cbcd4fb9f5b24"
  file: "contracts/contract/util/BeaconStateVerifier.sol"
  line: 18
  has: "Rocket Pool is a first-of-its-kind Ethereum staking pool protocol"
  says: "the verified source names Rocket Pool as its author"
  for:
  - project
- id: "registered"
  call: "0x1d8f8f00cfa6758d7be78336684788fb0ee0fa46"
  fn: "getAddress(bytes32)(address)"
  args:
  - "0x5a6367e6222199e9e1cbd0452d13a79590451226ef0963b81b55f3b08a73b949"
  is: "0xe9a114c50f26001443b91079ab5573a90d2d8469"
  says: "Rocket Pool's storage still names the old verifier"
  for:
  - evidence-2
  - what
  - justification
  - notes
- id: "not-registered"
  call: "0x1d8f8f00cfa6758d7be78336684788fb0ee0fa46"
  fn: "getBool(bytes32)(bool)"
  args:
  - "0xd73e609e374fa182804a12a8fcf60fb6ea035084b75015cc82363c051246a0bb"
  is: false
  says: "the new verifier is not registered in Rocket Pool's storage"
  for:
  - what
  - justification
- id: "staged"
  call: "0x3147e50dc139b41d68b7cb8fba87dd2579a08429"
  fn: "beaconStateVerifierAddress()(address)"
  is: "0x9dc0001320dbe92f18bfe754a06cbcd4fb9f5b24"
  says: "the deployed upgrade names this verifier"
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
  line: 51
  has: "_upgradeContract(\"beaconStateVerifier\", beaconStateVerifierAddress, beaconStateVerifierAbi);"
  says: "executing the upgrade registers this verifier under the beaconStateVerifier name"
  for:
  - evidence-2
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
- id: "old-version"
  call: "0xe9a114c50f26001443b91079ab5573a90d2d8469"
  fn: "version()(uint8)"
  is: 1
  says: "the registered verifier is the v1 contract"
  for:
  - notes
- id: "new-version"
  call: "0x9dc0001320dbe92f18bfe754a06cbcd4fb9f5b24"
  fn: "version()(uint8)"
  is: 2
  says: "this is the v2 verifier"
  for:
  - notes
- id: "no-upgrade"
  selector: "0x9dc0001320dbe92f18bfe754a06cbcd4fb9f5b24"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the contract has no upgrade function"
  for:
  - upgradeable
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-run on the node and the verified source read here: eight-field record with a 48-byte key (lines 272-280, SSZ 115); storage names the old verifier, the staged upgrade registers this one."
  claims: "9995f827972bdd4ceacbea1eef91f2090001e6ade3734da9e57104716733815f"
related: []
---

## What happens

Rocket Pool's new beacon verifier proves validator records for megapool stake, exit and final-balance reports. It rebuilds the validator as eight fields with a 48-byte BLS key first. EIP-8530 makes the record nine fields with a 32-byte XMSS key, so every proof fails.

## Evidence

- The [verifier](https://etherscan.io/address/0x9dc0001320dbe92f18bfe754a06cbcd4fb9f5b24#code) merkleises a validator from eight fields and hashes its 48-byte public key with the withdrawal credentials.
- Rocket Pool's [storage](https://etherscan.io/address/0x1d8f8f00cfa6758d7be78336684788fb0ee0fa46#code) still names the old verifier; the deployed upgrade would register this one.
- Under [EIP-8530](https://github.com/ethereum/EIPs/blob/94433ac718cc93de3a0cc1ce674c019ccd4d1d5f/EIPS/eip-8530.md) a validator holds a 32-byte XMSS key and a new second field.

## Reviewer notes

### Mechanism

verifyValidator (line 105) checks a versioned proof bundle, restores the block root from EIP-4788 (line 250) and calls _merkleiseValidator (line 273). The record is merkleised with SSZ.merkleisePubkey(_validator.pubkey) paired with the withdrawal credentials, and SSZ.merkleisePubkey requires a 48-byte key (SSZ.sol line 115). The code also understands the Gloas state layout (slotGloas, progressive validator list), but the validator record it rebuilds is still today's eight-field record. Under the pq feature a Validator has pubkey: XMSSPubkey (Bytes32) and vrf_root second, nine fields, and every validator takes a new key, so neither the leaf nor the key matches. Rocket Pool finds contracts by name in RocketStorage: the storage still names the old verifier (0xe9a114c5) and does not list this one; the deployed RocketUpgradeOneDotFourDotOne (0x3147e50d) would register it, and its execute() is onlyGuardian after an oDAO vote (guardian 0x0ccf1498, protocol.version still 1.4). The new verifier is v2, the registered one v1. Value 0.

### Checks

- eth_getCode at block 26,703,000: 11,333 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: the contract has no upgrade function; the DELEGATECALL opcode the scaffold flagged is in the metadata tail
- owner() and admin() at block 26,703,000: no answer
- Sourcify for 0x9dc0001320dbe92f18bfe754a06cbcd4fb9f5b24: verified, name BeaconStateVerifier
- value at block 26,703,000: 0.00 ETH + 0 priced tokens = $0
- Read the verified source on Sourcify; RocketStorage and the upgrade contract read at block 26,703,000. XATU traces show no call to this address in the window.
- Found from the scan of creations in blocks 26,439,000 to 26,703,337 for code that pushes the beacon-roots address. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26703000.
- 2026-12-25: judgment written for issue #5215.
- 2026-12-25: confirmed for issue #5245 from the verified source of this contract, the manager and the upgrade; the only DELEGATECALL byte lies in the metadata after the code, so the upgradeable field now says no.
