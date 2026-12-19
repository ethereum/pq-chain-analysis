---
id: pudgypenguinsmiami2023-0f74a470-rotate-signer-before-migrating
format: 2
title: 'Pudgy Penguins Miami stake: repoint the signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the admin can repoint the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  name: PudgyPenguinsMiami2023
  code: verified
  code_url: https://etherscan.io/address/0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2#code
  copies: 2
  family: 04bb4f38159115621dba611b1afced86
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Point the registry id at a new signer key with update before moving the current signer's account to real
  code.
evidence_level: source
checks:
- id: stake-sig
  source: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  file: contracts/pudgyPenguins/PudgyPenguinsMiami2023.sol
  line: 154
  has: if (!(_verifySignature(msg.sender, _selectedAsset, _selectedAssetTokenID, _blockExpiry, _sig))) {
  says: stake requires the signature check to pass
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  file: contracts/pudgyPenguins/PudgyPenguinsMiami2023.sol
  line: 210
  has: require(ECDSA.recover(message, _sig) == getSignVerifier(), "Permission to call this function failed");
  says: the signature is recovered with ECDSA and compared with getSignVerifier()
  for:
  - evidence-1
  - justification
  - what
- id: registry-get
  source: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  file: contracts/pudgyPenguins/PudgyPenguinsMiami2023.sol
  line: 238
  has: address signVerifier = signVerifierRegistry.get(signVerifierId);
  says: getSignVerifier reads the signer from the registry at the stored id
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: registry
  call: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  fn: signVerifierRegistry()(address)
  is: '0x3a5aa1f0b5919f56c7a232cf2b29a4d6e1326ebe'
  says: the registry this contract reads
  for:
  - notes
- id: id
  call: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  fn: signVerifierId()(bytes32)
  is: '0x5c3aa0253576d2e18982cdb774a9fca10613a65d4bd8d2477670b8461bd1431e'
  says: the id it looks up in the registry
  for:
  - notes
- id: signer
  call: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  fn: getSignVerifier()(address)
  is: '0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a'
  says: the signer the registry returns at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a'
  is: 2976
  says: the signer key has sent 2,976 transactions, so it is in use
  for:
  - evidence-2
- id: staker
  call: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  fn: currentStaker()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: nobody holds the stake at the block
  for:
  - what
- id: stake
  call: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  fn: currentStake()(uint256)
  is: 0
  says: the recorded stake is zero at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: live
  call: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  from: '0x000000000000000000000000000000000000cafe'
  data: '0x950d37d4000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003b9ac9ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000413acebe42106b00f4ed688a49129c76462d6cdadbe87ce733b7144437080f9e5a463cdc47670f364442287ca220d24daa9d91569d7fbce66068301e45bf533b271c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2':
      stateDiff:
        '0x93be371628ba90461c1988f904614363a3d7c6cf8ba98ae973416a0339a040f5': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x3a5aa1f0b5919f56c7a232cf2b29a4d6e1326ebe':
      stateDiff:
        '0xe978deb59ebb33fc50213a5d3338cff335cec4aac8c7f6ee72621f67912eda5d': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: with a test collection eligible and the signer stubbed to a test key, a stake that key signs succeeds
  for:
  - what
- id: forged
  call: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  from: '0x000000000000000000000000000000000000cafe'
  data: '0x950d37d4000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003b9ac9ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000413acebe42106b00f4ed688a49129c76462d6cdadbe87ce733b7144437080f9e5a463cdc47670f364442287ca220d24daa9d91569d7fbce66068301e45bf533b271c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2':
      stateDiff:
        '0x93be371628ba90461c1988f904614363a3d7c6cf8ba98ae973416a0339a040f5': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Permission to call this function failed
  says: the same stake without the signer stub reverts on the signature check
  for:
  - what
- id: not-eligible
  call: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  from: '0x000000000000000000000000000000000000cafe'
  data: '0x950d37d4000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003b9ac9ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000413acebe42106b00f4ed688a49129c76462d6cdadbe87ce733b7144437080f9e5a463cdc47670f364442287ca220d24daa9d91569d7fbce66068301e45bf533b271c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xc415ac0f'
  says: without the stubs the test collection is not eligible and stake reverts AssetNotEligible
  for:
  - what
- id: pudgy
  call: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  fn: eligibleAssets(address)(bool)
  args:
  - '0xbd3531da5cf5857e7cfaa92426877b022e612cf8'
  is: false
  says: the Pudgy Penguins collection is not eligible at the block
  for:
  - notes
- id: lilpudgy
  call: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  fn: eligibleAssets(address)(bool)
  args:
  - '0x524cab2ec69124574082676e6f654a18df49a048'
  is: false
  says: the Lil Pudgys collection is not eligible at the block
  for:
  - notes
- id: admin-role
  call: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  is: true
  says: 0x5fe7…6c1 holds ADMIN_ROLE here
  for:
  - evidence-3
- id: default-admin
  call: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  is: true
  says: 0x5fe7…6c1 holds DEFAULT_ADMIN_ROLE here
  for:
  - notes
- id: admin-code
  code: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: update-src
  source: '0x3a5aa1f0b5919f56c7a232cf2b29a4d6e1326ebe'
  file: contracts/signVerifierRegistry/SignVerifierRegistry.sol
  line: 24
  has: function update(bytes32 id, address signVerifier) public onlyRole(id) {
  says: the registry's update replaces the signer of an id, for a holder of that id's role
  for:
  - action
  - evidence-3
- id: role
  call: '0x3a5aa1f0b5919f56c7a232cf2b29a4d6e1326ebe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5c3aa0253576d2e18982cdb774a9fca10613a65d4bd8d2477670b8461bd1431e'
  - '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  is: true
  says: the admin holds the role of this contract's id in the registry
  for:
  - action
  - evidence-3
- id: update-sim
  call: '0x3a5aa1f0b5919f56c7a232cf2b29a4d6e1326ebe'
  data: '0x4ae2ffc05c3aa0253576d2e18982cdb774a9fca10613a65d4bd8d2477670b8461bd1431e000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  is: 0x
  says: update of this id to a new signer, sent by the admin, succeeds at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setid-src
  source: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  file: contracts/pudgyPenguins/PudgyPenguinsMiami2023.sol
  line: 77
  has: function setSignVerifierId(bytes32 _signVerifierId) public onlyRole(ADMIN_ROLE) {
  says: an ADMIN_ROLE holder can set a new registry id
  for:
  - evidence-3
- id: setreg-src
  source: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  file: contracts/pudgyPenguins/PudgyPenguinsMiami2023.sol
  line: 90
  has: function setSignVerifierRegistry(address _signVerifierRegistry) public onlyRole(ADMIN_ROLE) {
  says: an ADMIN_ROLE holder can set a new registry
  for:
  - evidence-3
- id: setid-sim
  call: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  data: '0xf061ab2600000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  is: 0x
  says: setSignVerifierId sent by the admin succeeds at the block
  for:
  - evidence-3
  - justification
  - what
- id: eligible-sim
  call: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  data: '0xebb3bdf1000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  is: 0x
  says: setAssetEligibility sent by the admin succeeds at the block, so the admin can open staking for a collection
  for:
  - what
- id: return-src
  source: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  file: contracts/pudgyPenguins/PudgyPenguinsMiami2023.sol
  line: 176
  has: function returnStake() public onlyRole(ADMIN_ROLE) {
  says: an ADMIN_ROLE holder pays the stake back without a signature
  for:
  - notes
- id: no-eligible
  logs: '0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2'
  topic: '0x34b3b00845d59d7ebdd77f105f1304f7321073297bff0d68ca780ae3fbc1a751'
  from: 18751199
  count: 0
  says: 'no AssetEligibilityUpdated event from its creation to the block: no collection was ever made eligible'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0f74a470, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pudgy Penguins Miami 2023 staking: stake needs an ECDSA signature of the signer the registry returns
    (no code, 2,976 transactions), no ERC-1271; the admin can repoint the signer. Migration notice, PQ-17, INFORMATIONAL.
    Correction by the reader: the author''s open question (which collections are eligible) is answered with a logs
    check: no AssetEligibilityUpdated event from creation (block 18,751,199) to the block, so staking is dormant
    until the admin marks a collection; What happens rewritten to say so, question removed, card confirmed. Refuter
    agreed with the earlier text.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stake requires ECDSA.recover == registry signer (lines 154, 210, 238); signer has no code; admin update/setSignVerifierId sims succeed; zero eligibility logs show the path dormant"
  claims: "e35e9517d82255a67bf96456cb603bd4457ca3077be26b4b42b836f4d4680154"
related: []
---

## What happens

It accepts an ETH stake on an NFT only with an ECDSA signature of the signer its registry returns. No collection was ever made eligible, so staking is dormant until the admin marks one; it holds no stake or ETH. If that signer's account takes real code, staking fails until the admin repoints it.

## Evidence

- [stake](https://etherscan.io/address/0x0f74a4703b597412233c64d1f4e5880ee4a8b4d2#code) recovers the signature with ECDSA and compares it with the registry's signer.
- The signer at the block, [0xfc95…6c6a](https://etherscan.io/address/0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a), has no code; an EIP-7702 delegation keeps it working.
- The [admin](https://etherscan.io/address/0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1) holds the registry role that updates the signer, and can set a new registry or id here.

## Reviewer notes

### Mechanism

stake (lines 139-170) checks that the collection is eligible, that msg.value beats the current stake by minimumStakeIncrease percent (10 at the block), the signature's expiry block, then _verifySignature (line 210), which recovers the signature with ECDSA over the staker, collection, token id, expiry, this address and the staker's nonce, and requires it to equal getSignVerifier(). getSignVerifier (line 238) reads registry 0x3a5a…6ebe at the stored id; at the block it returns 0xfc95…6c6a, an account without code that has sent 2,976 transactions. Neither isValidSignature selector is in the code. A matching stake refunds the previous staker and records the new one. With a test collection marked eligible and the registry entry stubbed to a test key, a stake that key signs succeeds at the block; without the registry stub it reverts on the signature; without either it reverts AssetNotEligible. The admin 0x5fe7…6c1 (no code) holds ADMIN_ROLE and DEFAULT_ADMIN_ROLE here and the id's role in the registry: simulated update in the registry, setSignVerifierId and setAssetEligibility from it succeed. No AssetEligibilityUpdated event since creation (block 18,751,199): no collection was ever eligible, so the path is dormant and setAssetEligibility reopens it. returnStake (ADMIN_ROLE) pays the current stake back to the staker without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither the final nor the legacy isValidSignature selector is in the code.
- Ruled out: a closed path: with a collection marked eligible and the registry entry stubbed to a test key, a signed stake succeeds at the block, and the admin can mark collections eligible.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: a direct stake without a signature: stake is the only function that records a staker, and it always checks the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
