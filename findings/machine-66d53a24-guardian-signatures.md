---
id: machine-66d53a24-guardian-signatures
format: 2
title: "Vault prices its shares on forgeable Wormhole guardian signatures"
status: confirmed
severity: MEDIUM
justification: "Forged answers misprice the shares; the owner can upgrade the vault, and the guardians can change their keys."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x66d53a249cdb124bc388b0f2c7e30dab56bcef01"
  name: "Machine"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x66d53a249cdb124bc388b0f2c7e30dab56bcef01#code
  proxy_of: "0x114326e02aef9e257944d3e9d30f13cbf2bf6897"
  copies: 19
  family: "0x96e7b169327be86dd08d6b71aa825c1d3d216b8001343c67b38a3d25cc1f025a"
  upgradeable: "yes"
  admin: "0xb7444ccf1236b5df1b7820a551268e9ee420cef4"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the vault to a post-quantum check, and stop deposits and redemptions if a value looks wrong."
evidence_level: source
checks:
- id: "core"
  call: "0x66d53a249cdb124bc388b0f2c7e30dab56bcef01"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "entry"
  source: "0x114326e02aef9e257944d3e9d30f13cbf2bf6897"
  file: "src/machine/Machine.sol"
  line: 475
  has: "function updateSpokeCaliberAccountingData(bytes calldata response, GuardianSignature[] calldata signatures)"
  says: "anyone may hand in a signed response"
  for: [what, evidence-1]
- id: "store"
  source: "0x114326e02aef9e257944d3e9d30f13cbf2bf6897"
  file: "src/libraries/MachineUtils.sol"
  line: 179
  has: "caliberData.netAum = accountingData.netAum;"
  says: "a verified response sets the value of a chain"
  for: [what, evidence-1, justification]
- id: "price"
  source: "0x114326e02aef9e257944d3e9d30f13cbf2bf6897"
  file: "src/libraries/MachineUtils.sol"
  line: 144
  has: "return DecimalsUtils.SHARE_TOKEN_UNIT.mulDiv(aum + 1, supply + 10 ** shareTokenDecimalsOffset);"
  says: "the share price divides that total by the shares"
  for: [what, justification]
- id: "beacon-owner"
  call: "0xb91a42faade04549e6385c4d276ca519674c4720"
  fn: "owner()(address)"
  is: "0xb7444ccf1236b5df1b7820a551268e9ee420cef4"
  says: "the beacon's owner can replace the vault's code"
  for: [justification, action, notes]
- id: "core-impl"
  storage: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  says: "the core bridge runs implementation 0x3c3d457f"
  for: [evidence-2, notes]
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the core bridge recovers each guardian signature with ecrecover"
  for: [what, evidence-2, justification]
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: 13
  says: "a message needs 13 of 19 guardian signatures"
  for: [what, evidence-2]
- id: "set-now"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: 8
  says: "guardian set 8 is current at the block"
  for: [evidence-3, notes]
- id: "set-before"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  at: 26600000
  is: 7
  says: "set 7 was current 100,000 blocks earlier, so the guardians still sign and replace their set"
  for: [evidence-3, justification]
- id: "rotate"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set is installed by a governance message"
  for: [evidence-3, justification, action]
- id: "current-only"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: "only the current guardian set signs that message"
  for: [evidence-3, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the release or pricing path is source or decompile checked, the consumer has no switch away from the core verifier, and the rating case under the ruling on live signers is stated with the card's checks"
  claims: "c3c4d5fdeb837c6eaabc8689a549b7108885b5102fd84a461670c1e09e9f6237"
related:
- wormhole-98f3c9e6-guardian-signatures
- machine-66d53a24-rotate-signer-before-migrating
---

## What happens

This vault values its positions on other chains from answers Wormhole's guardians sign, 13 of 19 with ECDSA, and prices its shares on that value. A quantum attacker who derives 13 guardian keys can report a false value, so shares are bought cheaply or redeemed for too much.

## Evidence

- [updateSpokeCaliberAccountingData](https://etherscan.io/address/0x114326e02aef9e257944d3e9d30f13cbf2bf6897#code) verifies guardian signatures and stores the net value they report for each chain.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

updateSpokeCaliberAccountingData hands the response to CaliberAccountingCCQ, which checks it against the core bridge's current guardian set; each signature is recovered with ecrecover. The stored net values of the seven other chains add up in updateTotalAum, and getSharePrice divides that total by the shares. deposit and redeem run through the vault's own depositor and redeemer contracts at that price. The beacon's owner can replace the code. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation plus the beacon owner's change, several parties acting; by the ruling on live signers, the signers are Wormhole's guardians, whose governance can change both the keys and, through the core, the verification.

### Checks

- eth_getCode at block 26,700,000: 283 bytes
- EIP-1967 beacon slot at block 26,700,000: beacon 0xb91a42faade04549e6385c4d276ca519674c4720, implementation() 0x114326e02aef9e257944d3e9d30f13cbf2bf6897
- owner() of the beacon at block 26,700,000: 0xb7444ccf1236b5df1b7820a551268e9ee420cef4
- Etherscan for 0x66d53a249cdb124bc388b0f2c7e30dab56bcef01: verified, name BeaconProxy
- Sourcify for 0x114326e02aef9e257944d3e9d30f13cbf2bf6897: verified, name Machine
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the staleness limit helping: it is about 420 years.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; MEDIUM kept (exposure rubric, step 3).
