---
id: servicemanager-f6f4a30e-rotate-signer-before-migrating
format: 2
title: ServiceManager attestations stop if its operator key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code; the operator or the owner can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf6f4a30eef7cf51ed4ee1415fb3bfdaf3694b0d2'
  name: ServiceManager
  code: verified
  code_url: https://etherscan.io/address/0x7fc138988d13ded38fa22abc4e15e855c92b092e#code
  proxy_of: '0x7fc138988d13ded38fa22abc4e15e855c92b092e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7153803c06d6a36d6d91aeb3c1ed8e5b934df601'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the signing key with rotatePredicateSigningKey, or the owner's registerOperatorOverride, before
  its account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7fc138988d13ded38fa22abc4e15e855c92b092e'
  file: src/ServiceManager.sol
  lines:
  - 360
  - 361
  has: 'address recoveredSigner = ECDSA.recover(messageHash, signatures[i]); require(recoveredSigner == signerAddresses[i],
    "Predicate.validateSignatures: Invalid signature");'
  says: each signature is recovered with ECDSA and must equal the listed signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x7fc138988d13ded38fa22abc4e15e855c92b092e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: registered
  source: '0x7fc138988d13ded38fa22abc4e15e855c92b092e'
  file: src/ServiceManager.sol
  lines:
  - 362
  - 366
  has: address operator = signingKeyToOperator[recoveredSigner]; require( operators[operator].status == OperatorStatus.REGISTERED,
  says: the recovered key's operator must be registered
  for:
  - evidence-1
  - what
- id: policy-thr
  source: '0x7fc138988d13ded38fa22abc4e15e855c92b092e'
  file: src/ServiceManager.sol
  lines:
  - 349
  - 353
  has: uint256 numSignaturesRequired = policyIdToThreshold[_task.policyID];
  says: the number of signatures required is the policy's threshold
  for:
  - evidence-2
  - what
- id: nest-policy
  call: '0xf6f4a30eef7cf51ed4ee1415fb3bfdaf3694b0d2'
  fn: policyIdToThreshold(string)(uint256)
  args:
  - x-nest-prod-006
  is: 1
  says: Nest's policy needs one signature
  for:
  - evidence-2
  - what
- id: nest-manager
  call: '0xfc0c4222b3a0c9b060c0b959dec62442036b9035'
  fn: getPredicateManager()(address)
  is: '0xf6f4a30eef7cf51ed4ee1415fb3bfdaf3694b0d2'
  says: the Nest deposit contract uses this ServiceManager
  for:
  - what
  - whose
- id: nest-client
  call: '0xf6f4a30eef7cf51ed4ee1415fb3bfdaf3694b0d2'
  fn: clientToPolicyID(address)(string)
  args:
  - '0xfc0c4222b3a0c9b060c0b959dec62442036b9035'
  is: x-nest-prod-006
  says: the Nest deposit contract's policy here is x-nest-prod-006
  for:
  - what
- id: tx
  tx: '0xf92f1462dd0765c8e89640feead06f8ff688f41d9648b25a6e55e57056daf81e'
  to: '0xfc0c4222b3a0c9b060c0b959dec62442036b9035'
  ok: true
  says: a deposit call to the Nest contract that succeeded and emitted a TaskValidated event here
  for:
  - evidence-2
  - what
  - whose
- id: nest-deposit
  selector: '0xf6f0111ff93f4c44e10613eb1677ce3175561588'
  fn: deposit(address,uint256,address,address,(string,uint256,address[],bytes[]))
  says: the Nest implementation has a deposit function taking an attestation; the cited transaction calls it (0xa46ea103)
  for:
  - evidence-2
  - what
- id: logs
  logs: '0xf6f4a30eef7cf51ed4ee1415fb3bfdaf3694b0d2'
  topic: '0xb4c99a6d727df238766e771095ad097c0bf9c2aef920b56b65c0ac529f36f2db'
  topics:
  - null
  - '0x000000000000000000000000fc0c4222b3a0c9b060c0b959dec62442036b9035'
  from: 26435000
  to: 26436999
  count: 3
  has: 5f936c12e43181662e85814b0cfd10334a33e5a1
  says: three tasks for Nest were validated in these blocks, signed by key 0x5f936c12…e5a1
  for:
  - evidence-2
  - what
  - whose
- id: key-op
  call: '0xf6f4a30eef7cf51ed4ee1415fb3bfdaf3694b0d2'
  fn: signingKeyToOperator(address)(address)
  args:
  - '0x5f936c12e43181662e85814b0cfd10334a33e5a1'
  is: '0x5f936c12e43181662e85814b0cfd10334a33e5a1'
  says: the signing key is registered as its own operator
  for:
  - action
  - evidence-2
  - what
- id: key-status
  call: '0xf6f4a30eef7cf51ed4ee1415fb3bfdaf3694b0d2'
  fn: operators(address)(uint256,uint8)
  args:
  - '0x5f936c12e43181662e85814b0cfd10334a33e5a1'
  is:
  - 0
  - 1
  says: that operator's status is REGISTERED
  for:
  - evidence-2
  - what
- id: key-code
  code: '0x5f936c12e43181662e85814b0cfd10334a33e5a1'
  is: empty
  says: the signing key has no code at the block
  for:
  - what
- id: key-nonce
  nonce: '0x5f936c12e43181662e85814b0cfd10334a33e5a1'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - what
- id: rotate
  source: '0x7fc138988d13ded38fa22abc4e15e855c92b092e'
  file: src/ServiceManager.sol
  lines:
  - 136
  - 153
  has: delete signingKeyToOperator[_oldSigningKey]; signingKeyToOperator[_newSigningKey] = msg.sender;
  says: rotatePredicateSigningKey replaces an operator's key with a new one
  for:
  - action
  - evidence-3
  - justification
- id: rotate-who
  source: '0x7fc138988d13ded38fa22abc4e15e855c92b092e'
  file: src/ServiceManager.sol
  lines:
  - 141
  - 143
  has: msg.sender == signingKeyToOperator[_oldSigningKey],
  says: only the key's registered operator can rotate it
  for:
  - action
  - evidence-3
  - justification
- id: override
  source: '0x7fc138988d13ded38fa22abc4e15e855c92b092e'
  file: src/ServiceManager.sol
  lines:
  - 161
  - 171
  has: function registerOperatorOverride(address _operator, address _operatorSigningKey) external onlyOwner {
  says: the owner can map a new signing key to an operator
  for:
  - action
  - evidence-3
  - justification
- id: owner
  call: '0xf6f4a30eef7cf51ed4ee1415fb3bfdaf3694b0d2'
  fn: owner()(address)
  is: '0x8a3c2193521cf895d77c8dedb290fc5e19126fde'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
- id: safe-thr
  call: '0x8a3c2193521cf895d77c8dedb290fc5e19126fde'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs two signatures
  for:
  - evidence-3
- id: safe-owners
  call: '0x8a3c2193521cf895d77c8dedb290fc5e19126fde'
  fn: getOwners()(address[])
  is:
  - '0xa283ad6f064227944061442ba4975aad315985e5'
  - '0x949a718aca94eb060abb4c59b05995e257666f7f'
  - '0xfb37a6bc0dc1c52900a8e50a2d6d1b7a59cea02c'
  - '0x110b66ea6f97c0391eeffdd19cd0cfd73e9871fa'
  says: the Safe has four owners
  for:
  - evidence-3
- id: thr0
  call: '0xf6f4a30eef7cf51ed4ee1415fb3bfdaf3694b0d2'
  fn: thresholdStake()(uint256)
  is: 0
  says: the stake threshold is 0, so no operator can fall below it
  for:
  - notes
- id: nest-unpaused
  call: '0xfc0c4222b3a0c9b060c0b959dec62442036b9035'
  fn: paused()(bool)
  is: false
  says: the Nest deposit contract is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f6f4a30e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-59, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: Predicate ServiceManager''s validateSignatures checks operator attestations
    by ECDSA only; the key can rotate itself (rotatePredicateSigningKey) or the 2-of-4 owner Safe can override it.
    Live: Nest''s policy needs one signature from a registered key that approved deposits days before the block;
    Nest not paused, stake threshold 0 (refuter''s reads, added to the notes). Not a duplicate of the PQ-5 card,
    now linked in related. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateSignatures recovers operator attestations by ECDSA only; key rotation and owner override exist; step 6: live, Nest unpaused, threshold 0; a different issue from the PQ-5 forging card"
  claims: "c86a7e2f30d593355ab0794cf178d5824e5ace54028e11adb5e712823f04a3f2"
related: [servicemanager-f6f4a30e-avs-ecdsa-signers]
---

## What happens

This contract approves deposit tasks for the Nest deposit contract when a registered operator key signs them, checked with ECDSA alone. If that key's account moves to real code, its signatures fail and those tasks stop until the key is replaced. An EIP-7702 delegation keeps working.

## Evidence

- [validateSignatures](https://etherscan.io/address/0x7fc138988d13ded38fa22abc4e15e855c92b092e#code) recovers each signature with ECDSA and requires its key's operator to be registered.
- A [Nest deposit](https://etherscan.io/tx/0xf92f1462dd0765c8e89640feead06f8ff688f41d9648b25a6e55e57056daf81e) was approved by key 0x5f93…e5a1, registered as its own operator; Nest's policy needs one signature.
- [rotatePredicateSigningKey](https://etherscan.io/address/0x7fc138988d13ded38fa22abc4e15e855c92b092e#code) lets the operator swap its key; the owner, a 2-of-4 Safe, can add one with registerOperatorOverride.

## Reviewer notes

### Mechanism

A client contract calls validateSignatures(task, signerAddresses, signatures) (lines 336-385). Guards, read at the block: the task's quorumThresholdCount must be nonzero and equal policyIdToThreshold[policyID] (lines 341, 349-353); the task must not be expired or spent (lines 346-347, per task id). Nest's policy x-nest-prod-006 has threshold 1. For each required signature, ECDSA.recover (OpenZeppelin, ecrecover at ECDSA.sol line 148) must return the sorted signerAddresses[i], and signingKeyToOperator of that key must be REGISTERED (lines 360-366). There is no pause and no ERC-1271 branch. Key 0x5f936c12…e5a1 maps to itself as operator, status REGISTERED, and signed three Nest tasks in blocks 26,435,000-26,436,999: the path is live. Status setters: deregisterOperatorFromAVS (owner) and updateOperatorsForQuorum (anyone; recomputes status against thresholdStake, 0 at the block). allowRegistrations is false, which gates only new self-registration. Key replacement: rotatePredicateSigningKey (lines 136-153) must be sent by the registered operator itself, here the key's own address; registerOperatorOverride (line 161, onlyOwner) maps a new key to an operator. The owner is a Safe 1.3.0 with threshold 2; it also owns the ProxyAdmin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a duplicate of the quantum-exposure card servicemanager-f6f4a30e-avs-ecdsa-signers: that card is about a quantum attacker forging the attester key; this one is about the key holder's own account moving to real code under EIP-8151, a different issue (link the two in related).
- Ruled out: an ERC-1271 or code-size path for a signer with code: validateSignatures has none (lines 356-370).
- Ruled out: a path closed or paused: the contract has no pause; Nest's policy x-nest-prod-006 has threshold 1, the signing key is REGISTERED, and TaskValidated logs show three approvals for Nest in blocks 26,435,000-26,436,999.
- Ruled out: the key already having code: 0x5f936c12…e5a1 has no code and nonce 0 (it never sent a transaction; it signs off chain), so it is presumed live.
- Ruled out: breaking by itself under EIP-8151: ECDSA.recover forwards all gas to the precompile, no fixed gas amount; no replay of this contract is in the dossier.
- Ruled out: a dormant or closed path: the Nest deposit contract is not paused and the stake threshold is 0, so no stake update can deregister the operator; the signed path is live at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
