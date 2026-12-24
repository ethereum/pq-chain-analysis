---
id: accountfactory-9f98a3d5-entry-by-own-signature-only
format: 2
title: New account creation fails once the owner's key takes code, unless it vouches
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer's account takes real code; it can send createAccount itself, so its wallet vouches first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f98a3d58681077c3d596e8ec5b997d6bb76a350'
  name: AccountFactory
  code: verified
  code_url: https://etherscan.io/address/0xda1c4e3aae33ea19e9adfea978aaaf4c24f0f075#code
  proxy_of: '0xda1c4e3aae33ea19e9adfea978aaaf4c24f0f075'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe37d04edb0dbc34b588c1b621ea2d6c2973c64cb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell owners to create their accounts before moving keys to code, or accept ERC-1271 signatures in createAccount.
evidence_level: source
checks:
- id: create
  source: '0xda1c4e3aae33ea19e9adfea978aaaf4c24f0f075'
  file: src/factory/AccountFactory.sol
  line: 156
  has: ) external whenNotPaused returns (address) {
  says: createAccount is external with only the whenNotPaused modifier
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xda1c4e3aae33ea19e9adfea978aaaf4c24f0f075'
  file: src/factory/AccountFactory.sol
  line: 169
  has: address recovered = wrappedMessageHash.recover(signature);
  says: createAccount recovers the signer from the signed chain id, factory and account address
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: compare
  source: '0xda1c4e3aae33ea19e9adfea978aaaf4c24f0f075'
  file: src/factory/AccountFactory.sol
  line: 171
  has: signer == recovered,
  says: createAccount requires the recovered signer to equal the signer argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: perm
  source: '0xda1c4e3aae33ea19e9adfea978aaaf4c24f0f075'
  file: src/factory/AccountFactory.sol
  line: 175
  has: management.getSignPermission(recovered),
  says: createAccount requires the recovered signer to have permission
  for:
  - action
  - what
- id: ecdsa
  source: '0xda1c4e3aae33ea19e9adfea978aaaf4c24f0f075'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with no gas cap
  for:
  - evidence-1
  - what
- id: paused
  call: '0x9f98a3d58681077c3d596e8ec5b997d6bb76a350'
  fn: paused()(bool)
  args: []
  is: false
  says: the factory is unpaused at the block
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xda1c4e3aae33ea19e9adfea978aaaf4c24f0f075'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xda1c4e3aae33ea19e9adfea978aaaf4c24f0f075'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
  for:
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9f98a3d5, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-21 INFORMATIONAL migration notice, unfixed no-vouch. The EIP-1967 AccountFactory proxy
    0x9f98a3d5 runs 0xda1c4e3a: createAccount (AccountFactory.sol 156 external whenNotPaused, unpaused at the block)
    recovers the signer from the signed chain id, factory and account address (169; ECDSA.sol 148) and requires
    signer == recovered (171) and getSignPermission (175); it runs in the EntryPoint''s initCode where the bundler
    sends it and the signer is not the sender. No ERC-1271 selector. Author and refuter agree; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "4fd1e344b0bf0429e0b9872691163fbc22bb0c02c01820e2e6cf0240ab31b6c3"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "b445f86680c0ea780a67aa89238abbae32b3246997c58b025227ced13d204b5d"
related: []
---

## What happens

createAccount deploys a wallet for a signer after ecrecover returns that signer from the signed chain id, factory and account address. Anyone may send it. If the signer's account takes real code, it can call createAccount itself, so its wallet runs first and vouches for the signature.

## Evidence

- [createAccount](https://etherscan.io/address/0x9f98a3d58681077c3d596e8ec5b997d6bb76a350#code) recovers the signer from the signed chain id, factory and account address and requires it to equal the signer argument.
- [AccountFactory](https://etherscan.io/address/0xda1c4e3aae33ea19e9adfea978aaaf4c24f0f075#code) is unpaused at the block and its signature check calls ecrecover with no ERC-1271 branch.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

The EIP-1967 proxy 0x9f98a3d5 runs the verified AccountFactory 0xda1c4e3a at the block. createAccount (AccountFactory.sol 151-192) is external whenNotPaused (156); paused() returns false at the block. It reads management.getSignerContracts(signer), computes addr and returns early if deployed, then message = keccak256(abi.encode(block.chainid, address(this), addr)) (165-167), wrappedMessageHash = message.toEthSignedMessageHash() (168), recovered = wrappedMessageHash.recover(signature) (169; ECDSA.sol 148 ecrecover), requires signer == recovered (170-173) and management.getSignPermission(recovered) (174-177), then deploys a BeaconProxy (179-182). The factory is called during ERC-4337 account deployment (initCode), or directly: createAccount never reads its caller, so the signer can send it and its wallet vouches first. Neither ERC-1271 selector is in the implementation code. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so without a vouch the require reverts and the account is not created.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the implementation code (no-1271, no-1271-legacy).
- Covered by the amended text: createAccount has no caller check (create), so the signer can send it itself after its wallet vouches.
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that deploys the account.
- Ruled out: Unused implementation: the EIP-1967 proxy in use points to 0xda1c4e3a at the block.
- Ruled out: Fixed gas (PQ-14): ECDSA.recover calls ecrecover with all gas.
- Ruled out: Paused: paused() returns false at the block (paused).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
