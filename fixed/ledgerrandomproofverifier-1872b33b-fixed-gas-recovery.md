---
id: ledgerrandomproofverifier-1872b33b-fixed-gas-recovery
format: 2
title: Ledger random-proof verifier rejects every proof once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Its signature check gets a fixed 3,000 gas, below the new price, and the code cannot be changed.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1872b33bb33e372d6f039a8b6af2e1be228bda23'
  name: LedgerRandomProofVerifier
  code: verified
  code_url: https://etherscan.io/address/0x1872b33bb33e372d6f039a8b6af2e1be228bda23#code
  copies: 2
  family: c3529bc6fd8e884e3922bbf8683a1d23
  upgradeable: 'no'
  admin: '0xd19e13d40188a0123da1561c8f063ce5cadecd56'
value:
  usd: 0
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Move the contracts that call this verifier to a new verifier before EIP-8151 activates; this code cannot
  change.
evidence_level: source
checks:
- id: fixed-gas
  source: '0x1872b33bb33e372d6f039a8b6af2e1be228bda23'
  file: LedgerRandomProofVerifier.sol
  line: 969
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile call gets a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: fixed-gas-bc
  bytecode: '0x1872b33bb33e372d6f039a8b6af2e1be228bda23'
  has: 6001610bb8f1
  says: the deployed code calls address 1 with 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: verify-sig
  source: '0x1872b33bb33e372d6f039a8b6af2e1be228bda23'
  file: LedgerRandomProofVerifier.sol
  lines:
  - 809
  - 813
  has: (sigok, signer) = safer_ecrecover(tosignh, 27, sigr, sigs);
  says: verifySig accepts a signature only if the recovered address matches the expected key
  for:
  - what
- id: whitelist
  source: '0x1872b33bb33e372d6f039a8b6af2e1be228bda23'
  file: LedgerRandomProofVerifier.sol
  lines:
  - 1098
  - 1099
  has: function external_oraclize_randomDS_proofVerify(bytes proof, bytes32 queryId, bytes result, string context_name)
    onlyWhitelisted returns (bool){
  says: proofs are verified for whitelisted calling contracts
  for:
  - action
  - what
- id: no-proxy
  storage: '0x1872b33bb33e372d6f039a8b6af2e1be228bda23'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x1872b33bb33e372d6f039a8b6af2e1be228bda23'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: oraclize-1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: oracle sender count in March 2021
  for:
  - what
- id: oraclize-1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: oraclize-2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: oracle sender count in January 2022
  for:
  - what
- id: oraclize-2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews: []
related:
- ledgerrandomproofverifier-aa8786ee-fixed-gas-recovery
---

## What happens

This contract checks Oraclize random-number proofs for contracts its owner whitelists, by recovering ECDSA signatures. Each recovery gets a fixed 3,000 gas, so under the new price every recovery fails and every proof is rejected. The oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x1872b33bb33e372d6f039a8b6af2e1be228bda23#code) calls the signature precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

The same code family as 0xaa8786eecd289fa7dd48a35ea31493bb67626623 (code hash 0xb717b45cb1d00024da5730b435f33fe15c5d169c18abd6f4d0eacc2a1ba3b7d1), whose reviewed card (ledgerrandomproofverifier-aa8786ee-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-10: Written by script from the reviewed card of the same code (ledgerrandomproofverifier-aa8786ee-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
