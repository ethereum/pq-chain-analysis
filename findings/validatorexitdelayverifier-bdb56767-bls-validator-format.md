---
id: validatorexitdelayverifier-bdb56767-bls-validator-format
format: 2
title: Lido's exit-delay verifier cannot prove late exits once keys turn post-quantum
status: confirmed
severity: LOW
justification: Late-exit reports against node operators stop at the fork; Lido's Agent can point the locator at a fixed verifier.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xbdb567672c867db533119c2dcd4fb9d8b44ec82f"
  name: "ValidatorExitDelayVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbdb567672c867db533119c2dcd4fb9d8b44ec82f#code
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
action: Deploy an exit-delay verifier for the nine-field validator record and the new keys, and point the Lido locator at it.
evidence_level: source
checks:
- id: eight-leaves
  source: '0xbdb567672c867db533119c2dcd4fb9d8b44ec82f'
  file: contracts/common/lib/SSZ.sol
  line: 110
  has: bytes32[8] memory nodes = [
  says: the validator record is rebuilt from eight leaves
  for:
  - what
  - evidence-1
- id: bls-key
  source: '0xbdb567672c867db533119c2dcd4fb9d8b44ec82f'
  file: contracts/common/lib/SSZ.sol
  line: 96
  has: mcopy(0x00, add(offset, 32), 48)
  says: the public key leaf is hashed from a 48-byte BLS key
  for:
  - what
  - evidence-1
- id: key-from-request
  source: '0xbdb567672c867db533119c2dcd4fb9d8b44ec82f'
  file: contracts/0.8.25/ValidatorExitDelayVerifier.sol
  line: 340
  has: 'pubkey: pubkey,'
  says: the record is rebuilt with the key from Lido's exit request
  for:
  - what
  - evidence-2
- id: beacon-roots
  source: '0xbdb567672c867db533119c2dcd4fb9d8b44ec82f'
  file: contracts/0.8.25/ValidatorExitDelayVerifier.sol
  line: 87
  has: address public constant BEACON_ROOTS = 0x000F3df6D732807Ef1319fB7B8bB8522d0Beac02;
  says: proofs are checked against EIP-4788 beacon block roots
  for:
  - what
- id: report
  source: '0xbdb567672c867db533119c2dcd4fb9d8b44ec82f'
  file: contracts/0.8.25/ValidatorExitDelayVerifier.sol
  line: 233
  has: stakingRouter.reportValidatorExitDelay(moduleId, nodeOpId, proofSlotTimestamp, pubkey, eligibleToExitInSec);
  says: a passing proof reports the late exit to the staking router
  for:
  - what
  - evidence-2
- id: locator-points-here
  call: '0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb'
  fn: validatorExitDelayVerifier()(address)
  is: '0xbdb567672c867db533119c2dcd4fb9d8b44ec82f'
  says: Lido's locator names this contract as its exit-delay verifier
  for:
  - what
  - justification
- id: locator-admin
  call: '0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb'
  fn: proxy__getAdmin()(address)
  is: '0x3e40d73eb977dc6a537af587d48316fee66e9c8c'
  says: 'Lido''s Agent is the locator''s proxy admin and can repoint it'
  for:
  - justification
  - action
- id: eip8530
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root and nine fields
  for:
  - evidence-3
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28e7b-2be0-72dd-9716-1233215a3dcb, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the verified source unpacks exit requests from the validators exit bus, rebuilds the Validator with the request's pubkey and exitEpoch fixed to FAR_FUTURE_EPOCH, merkleises eight nodes from a 48-byte key copy, proves it against a beacon block header root read from EIP-4788, and reports a passing delay to the staking router; the pinned pq spec gives the Validator a 32-byte XMSS pubkey, a vrf_root second field and nine fields with new keys at the fork, so neither the leaf nor the key matches after it. The locator names this verifier and the Agent administers the locator proxy. No other card covers this address."
  claims: "5cb43e886de12550fa342e3089a0c9867f40e34ec362ee47375704e6ac619f2e"
related: []
---

## What happens

Anyone can prove here that a validator Lido asked to exit is still active, and the staking router records the delay against its operator. The proof rebuilds the validator as eight fields with the 48-byte key from Lido's request. After EIP-8530 records change, so no delay can be proven.

## Evidence

- The [verifier](https://etherscan.io/address/0xbdb567672c867db533119c2dcd4fb9d8b44ec82f#code) rebuilds a validator from eight leaves, the first hashed from a 48-byte BLS key.
- The [verifier](https://etherscan.io/address/0xbdb567672c867db533119c2dcd4fb9d8b44ec82f#code) takes the key from Lido's exit request and reports a proven delay to the staking router.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) a validator holds a 32-byte XMSS key and a new second field, and every validator takes a new key at the fork.

## Reviewer notes

### Mechanism

verifyValidatorExitDelay and verifyHistoricalValidatorExitDelay (lines 203, 248) unpack each exit request from Lido's validators exit bus (pubkey, node operator, module, validator index), check a beacon block header against the EIP-4788 root (line 87, _verifyBeaconBlockRoot at 288), and rebuild the Validator with exitEpoch fixed to FAR_FUTURE_EPOCH and the request's pubkey (_verifyValidatorExitUnset, lines 333-356). SSZ.hashTreeRoot copies a 48-byte key (line 96) and merkleises eight nodes (line 110). A passing proof calls stakingRouter.reportValidatorExitDelay (line 233), which feeds the node operator's exit penalties. Under the pq feature a Validator has a 32-byte XMSS key and vrf_root second, nine fields, and each validator's key changes at the fork, so neither the leaf nor the key matches. The validator gindex is a constructor value with a pivot slot; it covers a state layout change, not the record. Lido's locator names this verifier, and Lido's Agent administers the locator proxy.

### Checks

- eth_getCode at block 26,660,000: 6,744 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0xbdb567672c867db533119c2dcd4fb9d8b44ec82f: verified, name ValidatorExitDelayVerifier
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Read the verified source on Etherscan. XATU traces show no call to this address up to block 26,660,000; the locator implementations embed its address.
- Found from the scan for code that pushes the beacon-roots address. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judgment written for issue #3678.
- 2026-12-19: confirmed for issue #3699; every check re-read at block 26,660,000, the proof path re-read in the verified source.
