---
id: contract-09f6654b-fixed-signer
format: 2
title: Oracle stops accepting proofs if its fixed signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code, and that key is fixed in the code with no setter.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09f6654bf4637f5db935a5963fb4a107f9e8be7f'
  code: bytecode
  code_url: https://etherscan.io/address/0x09f6654bf4637f5db935a5963fb4a107f9e8be7f#code
  copies: 2
  family: 2aae52c974aa675386a13b8f3f67be8c
  upgradeable: 'no'
  admin: '0xad00eb5dc02e56d628d68abd144b8c223a6cf1ef'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before the signer key 0xad00…f1ef takes real code, deploy a new oracle and a new registry, since this oracle
  owns its registry.
evidence_level: bytecode
checks:
- id: signer
  call: '0x09f6654bf4637f5db935a5963fb4a107f9e8be7f'
  fn: QXMP_ORACLE_SIGNER()(address)
  is: '0xad00eb5dc02e56d628d68abd144b8c223a6cf1ef'
  says: the oracle signer the contract names
  for:
  - evidence-1
  - what
- id: const
  bytecode: '0x09f6654bf4637f5db935a5963fb4a107f9e8be7f'
  has: 73ad00eb5dc02e56d628d68abd144b8c223a6cf1ef
  says: the signer address is pushed as a constant in the runtime code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: index
  call: '0x09f6654bf4637f5db935a5963fb4a107f9e8be7f'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0xad00eb5dc02e56d628d68abd144b8c223a6cf1ef'
  is: 0
  says: the constant key is the authorised signer at index 0
  for:
  - evidence-1
  - what
- id: index-other
  call: '0x09f6654bf4637f5db935a5963fb4a107f9e8be7f'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts_with: Signer not authorized
  says: any other signer is rejected
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x09f6654bf4637f5db935a5963fb4a107f9e8be7f'
  fn: getUniqueSignersThreshold()(uint8)
  is: 1
  says: one signer's signature is required
  for:
  - what
- id: owner
  call: '0x09f6654bf4637f5db935a5963fb4a107f9e8be7f'
  fn: owner()(address)
  is: '0xad00eb5dc02e56d628d68abd144b8c223a6cf1ef'
  says: the owner is the same key as the signer
  for:
  - action
  - what
- id: eoa
  code: '0xad00eb5dc02e56d628d68abd144b8c223a6cf1ef'
  is: empty
  says: the signer key has no code today
  for:
  - justification
- id: eoa-live
  nonce: '0xad00eb5dc02e56d628d68abd144b8c223a6cf1ef'
  min: 649
  says: the signer key has sent 649 transactions
  for:
  - what
- id: ecrec
  bytecode: '0x09f6654bf4637f5db935a5963fb4a107f9e8be7f'
  has: 60015afa
  says: the code calls precompile 1 (ecrecover) with all remaining gas
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x09f6654bf4637f5db935a5963fb4a107f9e8be7f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: submit-payload
  call: '0x09f6654bf4637f5db935a5963fb4a107f9e8be7f'
  fn: submitProof(bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xad00eb5dc02e56d628d68abd144b8c223a6cf1ef'
  reverts_with: '0xe7764c9e'
  says: called by the owner without a signed payload, submitProof reverts with CalldataMustHaveValidPayload
  for:
  - evidence-2
  - what
- id: submit-owner
  call: '0x09f6654bf4637f5db935a5963fb4a107f9e8be7f'
  fn: submitProof(bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Only owner can call this function
  says: submitProof is for the owner only
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x09f6654bf4637f5db935a5963fb4a107f9e8be7f'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: registry
  call: '0x09f6654bf4637f5db935a5963fb4a107f9e8be7f'
  fn: registry()(address)
  is: '0xb9e9a83dba56e37ebdffcd9d854ad12cf3583459'
  says: the oracle's asset registry
  for:
  - action
- id: registry-owner
  call: '0xb9e9a83dba56e37ebdffcd9d854ad12cf3583459'
  fn: owner()(address)
  is: '0x09f6654bf4637f5db935a5963fb4a107f9e8be7f'
  says: the registry is owned by this oracle
  for:
  - action
- id: asset-count
  call: '0xb9e9a83dba56e37ebdffcd9d854ad12cf3583459'
  fn: getAssetCount()(uint256)
  is: 1
  says: one asset was ever registered
  for:
  - what
- id: asset-id
  storage: '0xb9e9a83dba56e37ebdffcd9d854ad12cf3583459'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19b'
  is: '0x35a9064cfc443d34de56c49bcc715e42a7a777cdd7e8f21a92508cce74262aad'
  says: the id of the registry's only asset
  for:
  - notes
- id: proof-count
  call: '0x09f6654bf4637f5db935a5963fb4a107f9e8be7f'
  fn: getProofCount(bytes32)(uint256)
  args:
  - '0x35a9064cfc443d34de56c49bcc715e42a7a777cdd7e8f21a92508cce74262aad'
  is: 0
  says: no proof was ever recorded for that asset
  for:
  - what
- id: has-proof
  call: '0x09f6654bf4637f5db935a5963fb4a107f9e8be7f'
  fn: hasProof(bytes32)(bool)
  args:
  - '0x35a9064cfc443d34de56c49bcc715e42a7a777cdd7e8f21a92508cce74262aad'
  is: false
  says: the asset has no proof
  for:
  - what
- id: other-asset
  call: '0xb9e9a83dba56e37ebdffcd9d854ad12cf3583459'
  data: '0x44db836c00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000001'
  from: '0x09f6654bf4637f5db935a5963fb4a107f9e8be7f'
  reverts_with: Asset does not exist or is inactive
  says: a proof for an unregistered id is refused by the registry, so no proof exists for another asset
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-09f6654b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: activity: the card should state that the oracle has never recorded a proof since its deployment
    on 2025-12-02 (its registry''s only asset has none), a dormant oracle whose live owner could still start it;
    action: a new oracle alone is not enough; this oracle owns its asset registry and cannot hand it over, so the
    action should say to deploy a new oracle and registry with a replaceable signer (the card was edited after this
    answer)'
- who: reader-22, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified QXMP proof-of-reserve oracle: submitProof (owner only) needs a payload signed by QXMP_ORACLE_SIGNER,
    a constant equal to the owner key 0xad00...f1ef (no code, live), recovered with all gas, no ERC-1271. Re-rated
    MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). The refuter''s two objections were accepted: the card now
    says the oracle never recorded a proof (the registry''s only asset has proof count 0) and that its live owner
    could start it, and the action now says a new registry is needed too, since this oracle owns its registry. What
    happens shortened to fit; the 7702 clause dropped from it. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified QXMP proof-of-reserve oracle: submitProof (owner only) needs a payload signed by QXMP_ORACLE_SIGNER, a constant equal to the owner key 0xad00...f1ef (no code, live), recovered with all g..."
  claims: "40b926709682b2c2749c8d1c06103cd3dcf751840d6affdfa02e69481d8a5d34"
related: []
---

## What happens

This oracle accepts signed price data from one key fixed in its code, which is also its owner. Its owner-only proof submission needs that signed data, so it stops if the key's account takes real code. It holds no ETH and has never recorded a proof; its live owner could start it.

## Evidence

- The [contract code](https://etherscan.io/address/0x09f6654bf4637f5db935a5963fb4a107f9e8be7f#code) names the signer 0xad00…f1ef as a constant and rejects any other with "Signer not authorized".
- [submitProof](https://etherscan.io/address/0x09f6654bf4637f5db935a5963fb4a107f9e8be7f#code) is for the owner only and reverts without a signed data payload.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompiler's output. It is a RedStone-style consumer: getUniqueSignersThreshold returns 1, and getAuthorisedSignerIndex returns 0 for the constant 0xad00…f1ef (a PUSH20 in the code) and reverts with 'Signer not authorized' for any other address. Signatures in the payload appended to calldata are recovered with a STATICCALL to precompile 1 forwarding all gas (PUSH1 1, GAS, STATICCALL). submitProof(bytes32,bytes32) first requires msg.sender == owner (storage slot 1, 0xad00…f1ef) and then parses the payload: called by the owner without one it reverts with CalldataMustHaveValidPayload. getOracleValue(bytes32) reads the payload the same way. Under EIP-8151 a signature by 0xad00…f1ef stops recovering once that account holds real code, so submitProof and getOracleValue revert. transferOwnership can move ownership, but the signer stays the constant; the code has no proxy and no signer setter.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the only call to precompile 1 forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a signer already with code: 0xad00…f1ef has no code and has sent 649 transactions at the block.
- Ruled out: an upgrade path: the scaffold read no proxy slots and no DELEGATECALL; the signer is a PUSH20 constant, not storage.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
