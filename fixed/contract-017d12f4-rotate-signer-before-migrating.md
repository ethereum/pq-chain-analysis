---
id: contract-017d12f4-rotate-signer-before-migrating
format: 2
title: Vesting claims stop if the signing key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signing key's account takes real code; the admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x017d12f44d97a8d8028bcedf5328e9769b67aeac'
  code: bytecode
  code_url: https://etherscan.io/address/0x017d12f44d97a8d8028bcedf5328e9769b67aeac#code
  proxy_of: '0x6b4c12696b8b1406100d24aeab0d0b64129185f1'
  copies: 4
  family: c5e929914e4e9b290e9c3fe428a111ef
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Grant the operation role to a new key and revoke the old one before the signing key's account takes real
  code.
evidence_level: bytecode
checks:
- id: sigcheck
  bytecode: '0x6b4c12696b8b1406100d24aeab0d0b64129185f1'
  has: 7fe5aa68d808fe6e654c4f495f7a544cc0c29de21858d9e9fd5a4a58eaa65d6fea602052604090205490
  says: after recovery the code reads the operation role's member mapping for the recovered signer
  for:
  - evidence-2
  - justification
  - what
- id: invalid
  bytecode: '0x6b4c12696b8b1406100d24aeab0d0b64129185f1'
  has: 56657374696e673a20696e76616c6964207369676e6174757265
  says: 'the code reverts with ''Vesting: invalid signature'' when the signer lacks the role'
  for:
  - evidence-2
  - what
- id: ecrec
  bytecode: '0x6b4c12696b8b1406100d24aeab0d0b64129185f1'
  has: 6020604051602081039080840390855afa
  says: the recovery is a STATICCALL that forwards all remaining gas
  for:
  - what
- id: no1271
  selector: '0x6b4c12696b8b1406100d24aeab0d0b64129185f1'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271legacy
  bytecode: '0x6b4c12696b8b1406100d24aeab0d0b64129185f1'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent too
  for:
  - what
- id: grant
  selector: '0x6b4c12696b8b1406100d24aeab0d0b64129185f1'
  fn: grantRole(bytes32,address)
  says: grantRole exists to give a role to a new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0x017d12f44d97a8d8028bcedf5328e9769b67aeac'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x20296b01d0b6bd176f0c1e29644934c0047abf080dae43609a1bbc09e39bafdb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role grants and revokes the operation role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: isop
  call: '0x017d12f44d97a8d8028bcedf5328e9769b67aeac'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x20296b01d0b6bd176f0c1e29644934c0047abf080dae43609a1bbc09e39bafdb'
  - '0x4fc46a125e282dcd7e1cdfdf2a226e6ca72000e7'
  is: true
  says: 0x4fc4…00e7 holds the operation role
  for:
  - action
  - evidence-3
  - what
- id: isadmin
  call: '0x017d12f44d97a8d8028bcedf5328e9769b67aeac'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4fc46a125e282dcd7e1cdfdf2a226e6ca72000e7'
  is: true
  says: 0x4fc4…00e7 holds the admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: slot
  storage: '0x017d12f44d97a8d8028bcedf5328e9769b67aeac'
  slot: '0x3d54b7f34bf5b75c1b86fd18f45fb9da86b1d95deddc9edea2dc75629daee3e7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the mapping entry the signature check reads is set for 0x4fc4…00e7
  for:
  - evidence-3
- id: eoa
  code: '0x4fc46a125e282dcd7e1cdfdf2a226e6ca72000e7'
  is: empty
  says: the signing key is an account without code today
  for:
  - evidence-3
- id: claimtx
  tx: '0x20448e6715bbb32306863a6e0626b6a20981c99ae590c1ea5fbdf074a33c9787'
  to: '0x017d12f44d97a8d8028bcedf5328e9769b67aeac'
  ok: true
  says: a signed claim to this contract succeeded
  for:
  - evidence-1
  - what
- id: paid
  logs: '0xc555d625828c4527d477e595ff1dd5801b4a600e'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26004341
  to: 26004341
  min: 1
  says: in that block MON moved out of this contract
  has: 017d12f44d97a8d8028bcedf5328e9769b67aeac
  for:
  - evidence-1
  - what
- id: notpaused
  call: '0x017d12f44d97a8d8028bcedf5328e9769b67aeac'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: mon
  call: '0xc555d625828c4527d477e595ff1dd5801b4a600e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x017d12f44d97a8d8028bcedf5328e9769b67aeac'
  is: 722906261817527937045160
  says: the contract holds about 722,906 MON
  for:
  - notes
- id: revoke
  selector: '0x6b4c12696b8b1406100d24aeab0d0b64129185f1'
  fn: revokeRole(bytes32,address)
  says: revokeRole exists to take a role from the old key
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-017d12f4, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified vesting proxy paying MON on claims signed by an operation-role key (role map at slot
    151), with no ERC-1271 path; the signing key, a live plain account, also holds the admin role and can grant
    the role to a new key first. A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-17).
    Refuter agreed. Candidate: whose the 722,906 MON are, and whether other keys hold the role, are open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "6b0f1fcb3c8ea84e01b7f770254279a87376e79e8504cc9bbb082246b2348904"
related: []
---

## What happens

This vesting contract pays out MON tokens on claims signed by a key that holds its operation role. If that key's account takes real code, its signatures stop counting and the claims it signs fail until the admin grants the role to a new key. An EIP-7702 delegation keeps working.

## Evidence

- [A claim](https://etherscan.io/tx/0x20448e6715bbb32306863a6e0626b6a20981c99ae590c1ea5fbdf074a33c9787) passed the signature check and paid MON tokens out of this contract.
- [The code](https://etherscan.io/address/0x6b4c12696b8b1406100d24aeab0d0b64129185f1#code) accepts a recovered signer only if it holds the operation role, which the admin role grants.
- [The key 0x4fc4…00e7](https://etherscan.io/address/0x4fc46a125e282dcd7e1cdfdf2a226e6ca72000e7) is a plain account that holds both the operation role and the admin role.

## Reviewer notes

### Mechanism

Unverified UUPS implementation 0x6b4c…85f1 behind this EIP-1967 proxy. Two claim paths jump to one internal check (bytecode offset 11418): it requires the nonce unused ('Vesting: nonce already used') and the deadline not passed ('Vesting: signature expired'), hashes the struct with EIP-712, recovers the signer with OpenZeppelin ECDSA (the STATICCALL to the precompile forwards all gas, offset 15772), then reads mapping slot keccak(signer . 0xe5aa68d8…6fea) and reverts 'Vesting: invalid signature' unless it is set. 0xe5aa68d8…6fea is keccak(OPERATION_ROLE . 151), i.e. AccessControl _roles[OPERATION_ROLE].members at slot 151; OPERATION_ROLE = keccak('OPERATION_ROLE') = 0x20296b01…afdb. It then marks the nonce used and emits an event; the claim of 18 Sep 2026 transferred MON from the proxy to the claimant. getRoleAdmin(OPERATION_ROLE) is DEFAULT_ADMIN_ROLE, held by 0x4fc4…00e7, which also holds OPERATION_ROLE and is an account without code; it can call grantRole and revokeRole directly, so the rotation needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile is preceded by GAS (forwards all gas), offset 15771-15772.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation's code.
- Ruled out: a paused contract: paused() is false at the block.
- Ruled out: the other three addresses running this code are not part of this card.

### Questions

- Whose are the 722,906 MON the contract holds: beneficiaries' allocations, or the owner's, who also has a withdraw function? The card leaves whose money it is open.
- Are there holders of the operation role other than 0x4fc4…00e7? The role is not enumerable; only the RoleGranted logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
