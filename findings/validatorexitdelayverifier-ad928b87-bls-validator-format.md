---
id: validatorexitdelayverifier-ad928b87-bls-validator-format
format: 2
title: "Lido's new exit-delay verifier cannot prove late exits after the fork"
status: confirmed
severity: LOW
justification: "Late-exit reports stop at the fork; Lido's Agent can point the locator at a fixed verifier."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-24
block: 26703000
contract:
  address: "0xad928b8753b35357907c092f21d27acc0709045e"
  name: "ValidatorExitDelayVerifier"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0xad928b8753b35357907c092f21d27acc0709045e#code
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
action: "Deploy an exit-delay verifier for the nine-field validator record and point the Lido locator at it before the fork."
evidence_level: source
checks:
- id: "eight-leaves"
  source: "0xad928b8753b35357907c092f21d27acc0709045e"
  file: "contracts/common/lib/SSZ.sol"
  line: 110
  has: "bytes32[8] memory nodes = ["
  says: "the validator record is rebuilt from eight leaves"
  for:
  - what
  - evidence-1
- id: "bls-key"
  source: "0xad928b8753b35357907c092f21d27acc0709045e"
  file: "contracts/common/lib/SSZ.sol"
  line: 96
  has: "mcopy(0x00, add(offset, 32), 48)"
  says: "the public key leaf is hashed from a 48-byte BLS key"
  for:
  - what
  - evidence-1
- id: "key-from-request"
  source: "0xad928b8753b35357907c092f21d27acc0709045e"
  file: "contracts/0.8.25/ValidatorExitDelayVerifier.sol"
  line: 302
  has: "pubkey: pubkey,"
  says: "the record is rebuilt with the key from Lido's exit request"
  for:
  - what
  - evidence-2
- id: "beacon-roots"
  source: "0xad928b8753b35357907c092f21d27acc0709045e"
  file: "contracts/0.8.25/ValidatorExitDelayVerifier.sol"
  line: 80
  has: "address public constant BEACON_ROOTS = 0x000F3df6D732807Ef1319fB7B8bB8522d0Beac02;"
  says: "proofs are checked against EIP-4788 beacon block roots"
  for:
  - what
- id: "report"
  source: "0xad928b8753b35357907c092f21d27acc0709045e"
  file: "contracts/0.8.25/ValidatorExitDelayVerifier.sol"
  line: 245
  has: "stakingRouter.reportValidatorExitDelay(moduleId, nodeOpId, proofSlotTimestamp, pubkey, eligibleToExitInSec);"
  says: "a passing proof reports the late exit to the staking router"
  for:
  - what
  - evidence-2
- id: "project"
  source: "0xad928b8753b35357907c092f21d27acc0709045e"
  file: "contracts/0.8.25/ValidatorExitDelayVerifier.sol"
  line: 1
  has: "SPDX-FileCopyrightText: 2025 Lido"
  says: "the source carries Lido's copyright"
  for:
  - project
- id: "live-locator"
  call: "0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb"
  fn: "validatorExitDelayVerifier()(address)"
  is: "0xbdb567672c867db533119c2dcd4fb9d8b44ec82f"
  says: "Lido's live locator still names the old verifier"
  for:
  - what
  - justification
- id: "new-locator"
  call: "0x9bdf9dadcb30f603a7aabc9da94b00e1274c69d1"
  fn: "validatorExitDelayVerifier()(address)"
  is: "0xad928b8753b35357907c092f21d27acc0709045e"
  says: "the deployed new locator names this verifier"
  for:
  - justification
  - action
- id: "locator-admin"
  call: "0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb"
  fn: "proxy__getAdmin()(address)"
  is: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
  says: "Lido's Agent administers the locator proxy and can point it at a fixed verifier"
  for:
  - justification
  - action
- id: "locator-impl"
  storage: "0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x60e09f1791f1168d0450e4f100616b4a3f95119c"
  says: "the live locator proxy still runs the old locator implementation"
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-run on the node and the verified source read here: record rebuilt with the exit request's 48-byte key (295-318); live locator names the old verifier, Agent can upgrade it."
  claims: "f822a1cf951b4c7ecfa732764c750104a37f277f84d4229e07f7cbc2778a45ad"
related: []
---

## What happens

This new Lido verifier proves that a validator Lido asked to exit is still active, so the staking router records the delay against its operator. It rebuilds the validator as eight fields with the 48-byte key from the exit request. EIP-8530 changes the record and key, so no delay can be proven.

## Evidence

- The [verifier](https://etherscan.io/address/0xad928b8753b35357907c092f21d27acc0709045e#code) rebuilds a validator from eight leaves, the first hashed from a 48-byte BLS key.
- The [verifier](https://etherscan.io/address/0xad928b8753b35357907c092f21d27acc0709045e#code) takes the key from Lido's exit request and reports a proven delay to the staking router.
- Under [EIP-8530](https://github.com/ethereum/EIPs/blob/94433ac718cc93de3a0cc1ce674c019ccd4d1d5f/EIPS/eip-8530.md) a validator holds a 32-byte XMSS key and a new second field, and every key changes.

## Reviewer notes

### Mechanism

verifyValidatorExitDelay and verifyHistoricalValidatorExitDelay (lines 186 and 206) verify the beacon block root against EIP-4788 (line 80, _verifyBeaconBlockRoot at 253) and rebuild the Validator with exitEpoch fixed to FAR_FUTURE_EPOCH and the pubkey from the exit request (line 295). SSZ.hashTreeRoot copies a 48-byte key (SSZ.sol line 96) and merkleises eight nodes (line 110). A passing proof calls stakingRouter.reportValidatorExitDelay (line 245), which feeds the node operator's exit penalties. Under the pq feature a Validator has a 32-byte XMSS key and vrf_root second, nine fields, and each validator's key changes at the fork, so neither the leaf nor the key matches. The new code understands the Gloas state layout (GLOAS_SLOT, progressive validator list), but the record it rebuilds is still eight fields. Lido's live locator still names the old verifier (0xbdb56767); a new LidoLocator (0x9bdf9dad) names this one but is not installed. Lido's Agent administers the locator proxy, so pointing it at a fixed verifier is the live update path. XATU traces show no call to this address in the window. Value 0.

### Checks

- eth_getCode at block 26,703,000: 6,097 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgrade selector
- owner() and admin() at block 26,703,000: no answer
- Sourcify/Routescan for 0xad928b8753b35357907c092f21d27acc0709045e: verified, name ValidatorExitDelayVerifier
- value at block 26,703,000: 0.00 ETH + 0 priced tokens = $0
- Read the verified source; locator, admin and implementation slots read at block 26,703,000. XATU traces show no call to this address in the window.
- Found from the scan of creations in blocks 26,439,000 to 26,703,337 for code that pushes the beacon-roots address. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26703000.
- 2026-12-25: judgment written for issue #5215.
- 2026-12-25: confirmed for issue #5245; the proof path and the way to replace the contract re-read in the verified source and on chain.
