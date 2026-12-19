---
id: avsoperator-fb487f21-rotate-signer-before-migrating
format: 2
title: ether.fi AVS operator refuses signatures if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account takes real code, and ether.fi's multisig can set a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb487f216ca24162119c0c6ae015d680d7569c2f'
  name: AvsOperator
  project: etherfi
  code: verified
  code_url: https://etherscan.io/address/0xf4718766a7fc8c81f788669b0985fac03d064d29#code
  proxy_of: '0xf4718766a7fc8c81f788669b0985fac03d064d29'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2093bbb221f1d8c7c932c32ee28be6dee4a37a6a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new key with the manager's updateEcdsaSigner before the current signer key's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf4718766a7fc8c81f788669b0985fac03d064d29'
  file: src/AvsOperator.sol
  line: 105
  has: (address recovered, ) = ECDSA.tryRecover(_digestHash, _signature);
  says: isValidSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xf4718766a7fc8c81f788669b0985fac03d064d29'
  file: src/AvsOperator.sol
  line: 106
  has: 'return recovered == ecdsaSigner ? this.isValidSignature.selector : bytes4(0xffffffff);'
  says: the signature is valid only if the recovered address is the stored ecdsaSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf4718766a7fc8c81f788669b0985fac03d064d29'
  file: src/AvsOperator.sol
  lines:
  - 86
  - 88
  has: function updateEcdsaSigner(address _ecdsaSigner) external managerOnly {
  says: the manager can replace the stored ecdsaSigner
  for:
  - action
  - evidence-2
- id: team
  source: '0xf4718766a7fc8c81f788669b0985fac03d064d29'
  file: src/AvsOperator.sol
  line: 20
  has: address public ecdsaSigner;   // ECDSA signer that ether.fi owns
  says: the verified source names ether.fi as the holder of the signer key
  for:
  - action
  - project
  - what
- id: signer
  call: '0xfb487f216ca24162119c0c6ae015d680d7569c2f'
  fn: ecdsaSigner()(address)
  is: '0xF2E184F97dE7E842df0B09460Fcc445c90F3915d'
  says: the stored signer key at the block
  for:
  - evidence-1
  - what
- id: signercode
  code: '0xf2e184f97de7e842df0b09460fcc445c90f3915d'
  is: empty
  says: the signer key has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0xf2e184f97de7e842df0b09460fcc445c90f3915d'
  is: 0
  says: the signer key has sent no transaction
  for:
  - notes
- id: manager
  call: '0xfb487f216ca24162119c0c6ae015d680d7569c2f'
  fn: avsOperatorsManager()(address)
  is: '0x2093Bbb221f1d8C7c932c32ee28Be6dEe4a37A6a'
  says: the operator's manager is 0x2093bbb2
  for:
  - evidence-2
- id: mimpl
  storage: '0x2093bbb221f1d8c7c932c32ee28be6dee4a37a6a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a4c83200e0c9a61296c63333f2bd22559058852e'
  says: the manager runs implementation 0xa4c83200
  for:
  - notes
- id: msetter
  source: '0xa4c83200e0c9a61296c63333f2bd22559058852e'
  file: src/AvsOperatorManager.sol
  lines:
  - 255
  - 256
  has: function updateEcdsaSigner(uint256 _id, address _ecdsaSigner) external onlyAdmin {
  says: the manager's admin sets an operator's ecdsaSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyadmin
  source: '0xa4c83200e0c9a61296c63333f2bd22559058852e'
  file: src/AvsOperatorManager.sol
  lines:
  - 330
  - 332
  has: roleRegistry.onlyOperatingMultisig(msg.sender);
  says: the admin is whoever holds the operating multisig role in the RoleRegistry
  for:
  - action
  - evidence-2
  - justification
- id: avsdigest
  source: '0xa4c83200e0c9a61296c63333f2bd22559058852e'
  file: src/AvsOperatorManager.sol
  lines:
  - 315
  - 321
  has: Calculates the digest hash to be signed by an operator to register with an AVS
  says: operators sign AVS registrations
  for:
  - what
- id: rr
  call: '0x2093bbb221f1d8c7c932c32ee28be6dee4a37a6a'
  fn: roleRegistry()(address)
  is: '0x62247D29B4B9BECf4BB73E0c722cf6445cfC7cE9'
  says: the manager's RoleRegistry
  for:
  - evidence-2
- id: holder
  call: '0x62247d29b4b9becf4bb73e0c722cf6445cfc7ce9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9e4e6873d7e5b4630066665503d42d0314a7e21ea9ee5a05704b5b8c7148d3fb'
  - '0x2aCA71020De61bb532008049e1Bd41E451aE8AdC'
  is: 'true'
  says: 0x2aca7102 holds OPERATION_MULTISIG_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0x2aca71020de61bb532008049e1bd41e451ae8adc'
  fn: getThreshold()(uint256)
  is: '4'
  says: the role holder is a Safe with threshold 4
  for:
  - notes
- id: id1
  call: '0x2093bbb221f1d8c7c932c32ee28be6dee4a37a6a'
  fn: avsOperators(uint256)(address)
  args:
  - '1'
  is: '0xfB487f216CA24162119C0C6Ae015d680D7569C2f'
  says: this address is the manager's operator 1
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fb487f21, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ether.fi AVS operator 1 (row added for #2841; 19 identical operators are its copies, listed on
    #2841): isValidSignature accepts only an ECDSA signature from the stored ecdsaSigner, no other path. PQ-17 migration
    notice, re-rated LOW to INFORMATIONAL: the manager''s updateEcdsaSigner, callable by the OPERATION_MULTISIG_ROLE
    Safe, replaces it. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (AvsOperator.sol:104-106) only ECDSA-recovers and compares to ecdsaSigner; manager updateEcdsaSigner (onlyAdmin, operations multisig 0x2aca7102) can rotate it"
  claims: "024574683567ef7f0ceef82c3aac81df85bdbdd7ccc27188f337f0097c10ef0d"
related: []
---

## What happens

This ether.fi operator approves signatures, such as AVS registrations, by recovering an ECDSA signature and comparing it with one stored signer key. If that key's account takes real code, it refuses them until a new key is set; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xf4718766a7fc8c81f788669b0985fac03d064d29#code) recovers the signature with ECDSA and accepts it only if it matches the stored ecdsaSigner.
- [updateEcdsaSigner](https://etherscan.io/address/0xa4c83200e0c9a61296c63333f2bd22559058852e#code) in the operator's manager replaces the key; only ether.fi's operations multisig may call it.

## Reviewer notes

### Mechanism

The address is a beacon proxy; its code is AvsOperator. isValidSignature (AvsOperator.sol, lines 104-107) calls ECDSA.tryRecover on the digest and returns the ERC-1271 magic value only when the recovered address equals the stored ecdsaSigner, else 0xffffffff. The manager exposes calculateOperatorAVSRegistrationDigestHash, the digest an operator signs to register with an AVS through the AVS directory, which asks the operator contract through isValidSignature. ecdsaSigner is written only by updateEcdsaSigner (lines 86-88), managerOnly; avsOperatorsManager() is 0x2093bbb2, whose implementation 0xa4c83200 has updateEcdsaSigner(uint256,address) onlyAdmin (AvsOperatorManager.sol, lines 255-258), and onlyAdmin requires the RoleRegistry 0x62247d29 OPERATION_MULTISIG_ROLE, held at the block by 0x2aca7102 (a 4-of-7 Safe). This operator is avsOperators(1) of the manager.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isValidSignature only calls ECDSA.tryRecover and compares (lines 104-107).
- Ruled out: the key is already a contract or unset: ecdsaSigner() is 0xf2e184f97de7e842df0b09460fcc445c90f3915d, which has no code and nonce 0 at the block (it signs off-chain only).
- Ruled out: a fixed gas amount: OpenZeppelin tryRecover calls the precompile with all remaining gas, so nothing here breaks under the change with nobody migrating.
- Ruled out: copies: the manager's nextAvsOperatorId is 21, so ids 2 to 20 are other operators of the same beacon; their keys were not read for this card.
- Ruled out: a code-upgrade path also exists: the manager's owner can point the beacon at new code with upgradeEtherFiAvsOperator; the key setter is enough.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
