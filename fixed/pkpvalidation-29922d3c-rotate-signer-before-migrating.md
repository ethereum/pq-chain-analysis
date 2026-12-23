---
id: pkpvalidation-29922d3c-rotate-signer-before-migrating
format: 2
title: The PKP validator key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The stored validator must be replaced before its account takes real code, or its attestations stop
  opening positions.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29922d3ccb86516f6c24f89f1eb3068655ca7fa0'
  name: PKPValidation
  project: diamond-hands-protocol
  code: verified
  code_url: https://etherscan.io/address/0x33edb8fc689435808682c2cebf6a180f9f063cec#code
  proxy_of: '0x33edb8fc689435808682c2cebf6a180f9f063cec'
  copies: 2
  family: 5f41cb3e83a27ae54b33cac4df4262e6
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 52
impact: liveness
action: Register a replacement validator with addValidator for each version that names the key, before its account
  takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x29922d3ccb86516f6c24f89f1eb3068655ca7fa0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000033edb8fc689435808682c2cebf6a180f9f063cec'
  says: this proxy runs the PKPValidation code the source checks below read
  for:
  - notes
- id: admin
  call: '0x29922d3ccb86516f6c24f89f1eb3068655ca7fa0'
  fn: adminModule()(address)
  is: '0x0023b71b586795ee5fa4e83e384345c1ec8bb946'
  says: the registry names this AdminModule at the block
  for:
  - action
- id: admincode
  code: '0x0023b71b586795ee5fa4e83e384345c1ec8bb946'
  is: contract
  says: the AdminModule is a deployed contract, not an empty address
  for:
  - action
- id: adminver
  call: '0x0023b71b586795ee5fa4e83e384345c1ec8bb946'
  fn: VERSION()(string)
  is: 1.0.5
  says: the AdminModule answers its version, so its logic runs
  for:
  - notes
- id: allowed
  call: '0x0023b71b586795ee5fa4e83e384345c1ec8bb946'
  fn: allowedTargets(address)(bool)
  args:
  - '0x29922d3ccb86516f6c24f89f1eb3068655ca7fa0'
  is: true
  says: the AdminModule allows this registry as a generic-operation target
  for:
  - action
- id: delay
  call: '0x0023b71b586795ee5fa4e83e384345c1ec8bb946'
  fn: operationDelay()(uint256)
  is: 86400
  says: a generic admin operation waits a day after it is proposed
  for:
  - notes
- id: sigs
  call: '0x0023b71b586795ee5fa4e83e384345c1ec8bb946'
  fn: requiredSignatures()(uint256)
  is: 3
  says: and needs three signatures
  for:
  - notes
- id: validator
  call: '0x29922d3ccb86516f6c24f89f1eb3068655ca7fa0'
  fn: validatorForVersion(uint256)(address)
  args:
  - 3
  is: '0x19524ae4e514a0f08a542596c2da0b2262c61f48'
  says: version 3's validator is that account at the block
  for:
  - evidence-2
  - justification
  - what
- id: v4
  call: '0x29922d3ccb86516f6c24f89f1eb3068655ca7fa0'
  fn: validatorForVersion(uint256)(address)
  args:
  - 4
  is: '0x19524ae4e514a0f08a542596c2da0b2262c61f48'
  says: version 4 names the same validator
  for:
  - notes
- id: v5
  call: '0x29922d3ccb86516f6c24f89f1eb3068655ca7fa0'
  fn: validatorForVersion(uint256)(address)
  args:
  - 5
  is: '0x19524ae4e514a0f08a542596c2da0b2262c61f48'
  says: version 5 names the same validator
  for:
  - notes
- id: keycode
  code: '0x19524ae4e514a0f08a542596c2da0b2262c61f48'
  is: empty
  says: the validator has no code, so its signatures recover today
  for:
  - evidence-2
  - justification
  - what
- id: keynonce
  nonce: '0x19524ae4e514a0f08a542596c2da0b2262c61f48'
  is: 0
  says: 'it has never sent a transaction: it signs off chain'
  for:
  - notes
- id: stored
  source: '0x33edb8fc689435808682c2cebf6a180f9f063cec'
  file: src/libraries/PKPValidation.sol
  line: 185
  has: address validatorAddress = validatorForVersion[version];
  says: the check reads the validator stored for the version
  for:
  - evidence-1
  - what
- id: compare
  source: '0x33edb8fc689435808682c2cebf6a180f9f063cec'
  file: src/libraries/PKPValidation.sol
  line: 212
  has: return recoveredSigner == validatorAddress;
  says: it returns true only when the recovery equals that validator
  for:
  - evidence-1
  - what
- id: recover
  source: '0x33edb8fc689435808682c2cebf6a180f9f063cec'
  file: src/libraries/PKPValidation.sol
  line: 258
  has: (address recovered, ECDSA.RecoverError err, ) = ECDSA.tryRecover(
  says: the signature is recovered through the ECDSA library
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x33edb8fc689435808682c2cebf6a180f9f063cec'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, given all gas
  for:
  - notes
- id: zeroerr
  source: '0x33edb8fc689435808682c2cebf6a180f9f063cec'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that yields no address becomes InvalidSignature
  for:
  - notes
- id: addvalidator
  source: '0x33edb8fc689435808682c2cebf6a180f9f063cec'
  file: src/libraries/PKPValidation.sol
  lines:
  - 134
  - 141
  has: validatorForVersion[version] = validator;
  says: addValidator writes the validator for a version
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyadmin
  source: '0x33edb8fc689435808682c2cebf6a180f9f063cec'
  file: src/libraries/PKPValidation.sol
  line: 108
  has: if (msg.sender != adminModule) revert NotAdminModule();
  says: only the AdminModule can call the setter
  for:
  - action
  - evidence-2
  - what
- id: govnote
  source: '0x33edb8fc689435808682c2cebf6a180f9f063cec'
  file: src/libraries/PKPValidation.sol
  lines:
  - 17
  - 20
  has: validator registration and implementation upgrades both flow through the AdminModule
  says: the source says registration flows through the AdminModule
  for:
  - notes
- id: no1271
  selector: '0x33edb8fc689435808682c2cebf6a180f9f063cec'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry for a signer with real code
  for:
  - notes
- id: pmcalls
  source: '0x2e7170d6fb15a876db726732e72e63109bcb916d'
  file: src/core/PositionManager.sol
  lines:
  - 319
  - 320
  has: verifyPKPValidatorSignature
  says: createPosition calls this registry's signature check
  for:
  - what
- id: pmrevert
  source: '0x2e7170d6fb15a876db726732e72e63109bcb916d'
  file: src/core/PositionManager.sol
  line: 328
  has: if (!ok) revert PositionManagerErrors.ValidationFailed();
  says: createPosition reverts when the check returns false
  for:
  - justification
  - what
- id: pmslot
  storage: '0x12a1836e56139ccad8722b89519d84233efc224b'
  slot: 10
  is: '0x00000000000000000000000029922d3ccb86516f6c24f89f1eb3068655ca7fa0'
  says: the PositionManager holds this registry in slot 10
  for:
  - notes
- id: attest
  call: '0x29922d3ccb86516f6c24f89f1eb3068655ca7fa0'
  fn: verifyPKPValidatorSignature(bytes32,bytes,uint256,string,string,address)(bool)
  args:
  - '0x0000000000000000000000005809b13cc4bbd5c6011f69dcc2c4fd9aebf15b3d'
  - '0xff4a61c80ab7a8e7a90ec94350e6bd6717b9cbf6d560f350b191222b0eeca9bc7e4564f29a50d6437751716e42e9a0156db05ecd12132a71c55c20b8b783a5aa1c'
  - 3
  - bc1qmk2zygjycrfttlp3crg90e0y5pqq6hs4gxvzxx
  - bcrt1qmk2zygjycrfttlp3crg90e0y5pqq6hs4qfwu2u
  - '0x94a86db26e78eeedf25de56975fb15c039174932'
  from: '0x94a86db26e78eeedf25de56975fb15c039174932'
  is: true
  says: the attestation of a real createPosition verifies at the block
  for:
  - notes
- id: zero
  call: '0x29922d3ccb86516f6c24f89f1eb3068655ca7fa0'
  fn: verifyPKPValidatorSignature(bytes32,bytes,uint256,string,string,address)(bool)
  args:
  - '0x0000000000000000000000005809b13cc4bbd5c6011f69dcc2c4fd9aebf15b3d'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  - 3
  - bc1qmk2zygjycrfttlp3crg90e0y5pqq6hs4gxvzxx
  - bcrt1qmk2zygjycrfttlp3crg90e0y5pqq6hs4qfwu2u
  - '0x94a86db26e78eeedf25de56975fb15c039174932'
  from: '0x94a86db26e78eeedf25de56975fb15c039174932'
  is: false
  says: a signature that recovers nothing is refused, as real code gives
  for:
  - what
- id: tx
  tx: '0x89ffab2f7bab60c6ca9ee53dd0f7439d15220c475a33c69f9e85efd300c6e9d7'
  to: '0x12a1836e56139ccad8722b89519d84233efc224b'
  ok: true
  says: a real createPosition succeeded in block 26,348,309
  for:
  - notes
- id: gas
  bytecode: '0x33edb8fc689435808682c2cebf6a180f9f063cec'
  has: 60015afa
  says: the recovery gets all remaining gas, not a fixed amount
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing when the recovered account has real code
  for:
  - evidence-3
  - what
- id: team
  source: '0x2e7170d6fb15a876db726732e72e63109bcb916d'
  file: src/core/PositionManager.sol
  line: 36
  has: '@author Diamond Hands Protocol'
  says: the PositionManager that uses this registry names the team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-29922d3c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PKPValidation at 0x29922d3c (ERC-1967 proxy to the verified implementation): verifyPKPValidatorSignature
    recovers with ECDSA and returns true only when the recovered address equals validatorForVersion[version], a
    stored value that the AdminModule replaces with addValidator (no write-once guard); the validator for versions
    3 to 5 is 0x19524ae4..., an account with no code, and the only caller is the PositionManager''s createPosition,
    which reverts ValidationFailed on false. Kept PQ-17, INFORMATIONAL, impact liveness: the signature is checked
    in the call that consumes it and there is no direct-call alternative, so the key''s holder must rotate it before
    its account takes real code; nothing is held at this address. Fix: register a replacement validator with addValidator.
    Open question: which versions name a validator, which only the ValidatorAdded logs show; the card stays a candidate.
    The refuter agreed.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the source lines for the stored validator lookup, the recovery and the comparison, the onlyAdminModule addValidator without a write-once guard, the validator for versions 3 to 5 and its empty code, the AdminModule reads, a real attestation returning true and a zero signature false, the PositionManager's registry getter, the proxy implementation slot and the all-gas recovery. PQ-17 INFORMATIONAL follows: a stored validator with a live setter whose migration stops attestations."
  claims: "924daf49eceb447e4627b42732662010c35cae464497931054ac75ad8db35bc8"
related: []
---

## What happens

A borrower's createPosition passes only when PKPValidation accepts the validator's signature, which must recover to the validator stored for the version. If that account takes real code, its attestations are refused until a replacement is registered; an EIP-7702 delegation still works.

## Evidence

- [The registry](https://etherscan.io/address/0x33edb8fc689435808682c2cebf6a180f9f063cec#code) recovers the signature with ECDSA and accepts it only when it equals the validator stored for the version.
- [addValidator](https://etherscan.io/address/0x33edb8fc689435808682c2cebf6a180f9f063cec#code) replaces it and only the AdminModule can call it; version 3 names 0x1952…1f48, which has no code.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) returns nothing for an account with real code; a 7702 delegation still recovers.

## Reviewer notes

### Mechanism

0x29922d3c…7fa0 is an EIP-1967 proxy of PKPValidation 0x33edb8fc…3cec. The PositionManager 0x12a1836e…224b holds it in slot 10 (PositionManager.sol 92); createPosition (0x7a7164a6) calls verifyPKPValidatorSignature (319-327) and reverts ValidationFailed on false (328). verifyPKPValidatorSignature (PKPValidation.sol 170-213) builds the personal_sign message from the PKP id, the version's CID, the BTC addresses and the borrower, recovers through _recoverSigner (241-266) and ECDSA.tryRecover (258) to ecrecover (ECDSA.sol 148), and returns whether the recovery equals validatorForVersion[version] (185, 212). validatorForVersion is written only by addValidator (134-144), gated on msg.sender == adminModule (108); its adminModule is 0x0023b71b…b946, a live proxy (VERSION 1.0.5) that allows this registry as a target, with 3 signatures and a 24h delay. Versions 3, 4 and 5 name 0x19524ae4…1f48, an account with no code and nonce 0. Tx 0x89ffab2f…6e9d7 (block 26,348,309) called createPosition with version 3 and succeeded; its attestation returns true at the block, and a signature that recovers nothing returns false. Under EIP-8151 ecrecover returns empty output once the recovered account has real code, so _recoverSigner gives address(0) and createPosition reverts; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed or capped gas amount on the recovery: the runtime gives the precompile all remaining gas (60015afa), so a higher recovery price cannot make it fail.
- Ruled out: Another party's signature re-checked after it relied on it: the registry is called inside the same createPosition call that uses the attestation (319-328), so this is not a voided-by-migration finding.
- Ruled out: An ERC-1271 path for a validator whose account has real code: the code has no such entry, and any recovery error yields address(0).
- Ruled out: The validator unset or already an account with real code: version 3 names 0x19524ae4 at the block, and that account has no code.
- Ruled out: The path closed for good: addValidator is open to the AdminModule, a live contract that allows this registry as a target, so a replacement can be registered.
- Ruled out: A sender-gas-limits finding: a separate row covers this address's createPosition gas limit; the record has no replay, so this card makes no gas claim.
- Ruled out: A rated severity: the filed card said LOW, but a card that breaks only when a key holder moves its account to real code is a migration notice, INFORMATIONAL.
- Ruled out: The other address with this code: this card's facts and state are this address's; the copy is its own row.

### Questions

- Which versions name this validator? Only the ValidatorAdded events show the full set; versions 3, 4 and 5 are read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
