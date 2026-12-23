---
id: contract-a449756d-rotate-signer-before-migrating
format: 2
title: Signed-root contract stops accepting its signer if that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the admin can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa449756da6ad95a0c1bd6958a017bc42baeeca71'
  code: bytecode
  code_url: https://etherscan.io/address/0xa449756da6ad95a0c1bd6958a017bc42baeeca71#code
  copies: 2
  family: 4f0b3dde267f7a745b0cb9949acec943
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Add a new root signer with setRootSigner and remove the old key before that key's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xa449756da6ad95a0c1bd6958a017bc42baeeca71'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: eip191
  bytecode: '0xa449756da6ad95a0c1bd6958a017bc42baeeca71'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed digest carries the EIP-191 personal-message prefix
  for:
  - what
- id: gate
  call: '0xa449756da6ad95a0c1bd6958a017bc42baeeca71'
  data: '0x672add6a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000012d687000000000000000000000000000000000000000000000000000000000074cbb11b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: ''
  reverts_with: '0xea3b9cd6'
  says: the signed function reverts for a signature whose signer holds no root-signer role
  for:
  - evidence-1
  - what
- id: role-slot
  bytecode: '0xa449756da6ad95a0c1bd6958a017bc42baeeca71'
  has: d9819d2eff81926ff40d16c65c406bd67ecb373e4a52baee397fc4cba8c726a7
  says: the code holds the storage slot of the root-signer role's members (the hash of the role and slot 0) as a
    constant
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0xa449756da6ad95a0c1bd6958a017bc42baeeca71'
  slot: '0x44369b1ea284e2333f4424984e391db7191a48eb74b7fd314e0a4cf144800da3'
  is: 1
  says: that role's member slot for the deployer's key is set
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xa449756da6ad95a0c1bd6958a017bc42baeeca71'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: signer-role
  call: '0xa449756da6ad95a0c1bd6958a017bc42baeeca71'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9721cc033e75a14b17744438199eb7e5a4887d1cdeda80465ba32d0bfd387817'
  - '0x24b8185347f64e40d749dea247c9b9fee086524a'
  is: true
  says: the deployer's key holds the root-signer role
  for:
  - what
- id: admin-has
  call: '0xa449756da6ad95a0c1bd6958a017bc42baeeca71'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x24b8185347f64e40d749dea247c9b9fee086524a'
  is: true
  says: the deployer's key holds the admin role
  for:
  - justification
  - what
- id: deployer-plain
  code: '0x24b8185347f64e40d749dea247c9b9fee086524a'
  is: empty
  says: the deployer's key is a plain account with no code
  for:
  - evidence-2
  - what
- id: deploy-tx
  tx: '0x0a93e8c82c2fe0ea09dac37efad073a43854416d9077ddb67ef750dbe1dd5f65'
  ok: true
  says: the transaction that created the contract succeeded
  for:
  - evidence-2
- id: grants
  logs: '0xa449756da6ad95a0c1bd6958a017bc42baeeca71'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 26182032
  to: 26182032
  count: 3
  says: the creation block holds three role grants by the contract
  for:
  - evidence-2
  - what
- id: paused
  call: '0xa449756da6ad95a0c1bd6958a017bc42baeeca71'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: setter-fn
  selector: '0xa449756da6ad95a0c1bd6958a017bc42baeeca71'
  fn: setRootSigner(address,bool)
  says: the code has setRootSigner
  for:
  - action
- id: setter-ok
  call: '0xa449756da6ad95a0c1bd6958a017bc42baeeca71'
  fn: setRootSigner(address,bool)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - true
  from: '0x24b8185347f64e40d749dea247c9b9fee086524a'
  is: true
  says: the deployer's key can call setRootSigner
  for:
  - action
  - justification
- id: setter-gated
  call: '0xa449756da6ad95a0c1bd6958a017bc42baeeca71'
  fn: setRootSigner(address,bool)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - true
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: '0xe2517d3f'
  says: another caller is refused
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a449756d, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Signed-root contract stops accepting its signer if that account takes real code. It accepts a signature
    only from an account that holds its root-signer role, checked with ECDSA. A root signer whose account takes
    real code stops counting; an EIP-7702 delegation keeps working. The deployer''s key holds that role and the
    admin role; the contract is not paused. Add a new root signer with setRootSigner and remove the old key before
    that key''s account takes real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

It accepts a signature only from an account that holds its root-signer role, checked with ECDSA. A root signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The deployer's key holds that role and the admin role; the contract is not paused.

## Evidence

- [Bytecode](https://etherscan.io/address/0xa449756da6ad95a0c1bd6958a017bc42baeeca71#code) calls the ecrecover precompile with all gas and rejects a recovered account that lacks the root-signer role.
- [Deployment transaction](https://etherscan.io/tx/0x0a93e8c82c2fe0ea09dac37efad073a43854416d9077ddb67ef750dbe1dd5f65) granted the root-signer and admin roles to the deployer's key.

## Reviewer notes

### Mechanism

The code is unverified; read from bytecode. The function with selector 0x672add6a takes (uint64 epoch, three words, bytes signature, a word, bytes32[] proof). When the epoch is not stored yet it builds a digest (selector 0xbc31deb6 returns it: ROOT_DOMAIN, chain id, this address, epoch, the three words), applies the EIP-191 prefix, recovers the signer with the ecrecover precompile (PUSH1 1, GAS, STATICCALL) and requires the recovered account to be a member of the role stored at slot keccak(ROOT_SIGNER_ROLE . 0), then stores the epoch data and checks the Merkle proof. Otherwise it reverts with 0xea3b9cd6. A run with a state override (not a re-runnable check) giving a test key the role passed this gate and failed later on the empty proof (0x09bde339); without the override it reverted 0xea3b9cd6. setRootSigner(address,bool) needs the DEFAULT_ADMIN role (0x00), as do grantRole and revokeRole for the root-signer role (its role admin is 0x00). At the block the deployer's key holds both roles and is a plain account (nonce 98).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: the code holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b); its other STATICCALLs go to the token's balanceOf.
- Ruled out: key-state: the role holder is a plain account with no code; the role is set.
- Ruled out: setter: setRootSigner succeeds from the deployer and reverts for another caller (AccessControlUnauthorizedAccount).
- Ruled out: gas: the precompile gets all remaining gas (GAS opcode), no fixed amount.
- Ruled out: direct-path: the only writer of the epoch data in the bytecode is the signed function; no unsigned way found.
- Ruled out: rechecked-later: the signature is checked once, when the epoch data is stored; no later re-check found.
- Ruled out: copies: the tool lists one more address running this code; not read here.

### Questions

- Is the code verified anywhere? Until it is, the reading of the role gate rests on bytecode and a state-override run that a check cannot repeat.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
