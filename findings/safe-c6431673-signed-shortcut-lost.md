---
id: safe-c6431673-signed-shortcut-lost
format: 2
title: Safe owner's ECDSA signature stops counting once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; approveHash stays open, but ERC-4337 validation
  leaves no vouch.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  name: Safe
  code: verified
  code_url: https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code
  proxy_of: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Have the owner approve Safe transactions on chain with approveHash, or send them itself, before its account
  takes real code.
evidence_level: source
checks:
- id: code
  code: '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  is: contract
  bytes: 158
  says: the address is a 158-byte contract at the block
  for:
  - notes
- id: slot0
  storage: '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  slot: '0x0'
  is: '0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a'
  says: slot 0 holds the Safe 1.4.1 singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
  for:
  - notes
- id: version
  call: '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  fn: VERSION()(string)
  is: 1.4.1
  says: the code that runs here answers Safe version 1.4.1
  for:
  - notes
- id: owners
  call: '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  fn: getOwners()(address[])
  is:
  - '0x59744353b364F1fCfb08b434fa8a96078dC0702e'
  says: the Safe has one owner, 0x59744353b364F1fCfb08b434fa8a96078dC0702e
  for:
  - evidence-2
  - what
- id: threshold
  call: '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  fn: getThreshold()(uint256)
  is: 1
  says: one owner signature is enough
  for:
  - evidence-2
- id: safe-nonce
  call: '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  fn: nonce()(uint256)
  is: 0
  says: the Safe has executed no Safe transaction
  for:
  - notes
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  - 0
  is: 1
  says: the EntryPoint has processed one user operation for this Safe
  for:
  - notes
- id: ocode
  code: '0x59744353b364f1fcfb08b434fa8a96078dc0702e'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
  - what
- id: ononce
  nonce: '0x59744353b364f1fcfb08b434fa8a96078dc0702e'
  is: 0
  says: the owner's account has sent no transaction
  for:
  - notes
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the signatures before executing
  for:
  - what
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ECDSA owner signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: ethsign
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 325
  has: currentOwner = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", dataHash)), v - 4,
    r, s);
  says: the eth_sign branch also recovers the signer with ecrecover
  for:
  - notes
- id: gs026
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered address must be a stored owner, or the check reverts GS026
  for:
  - evidence-1
  - justification
  - what
- id: v1
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 321
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: a v=1 entry counts an owner that sends the transaction or approved the hash
  for:
  - action
  - evidence-2
  - what
- id: v0
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a v=0 entry asks the owner contract through ERC-1271 isValidSignature
  for:
  - notes
- id: approve
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  lines:
  - 342
  - 345
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: approveHash lets an owner approve a hash by its own call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: module
  call: '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0x75cf11467937ce3F2f357CE24ffc3DBF8fD5c226'
  is: true
  says: the Safe4337Module 0x75cf11467937ce3f2f357ce24ffc3dbf8fd5c226 is enabled
  for:
  - evidence-3
- id: modules
  call: '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - - '0x088f6cfD8BB1dDb1BB069CCb3fc1A98927D233f2'
    - '0x75cf11467937ce3F2f357CE24ffc3DBF8fD5c226'
  - '0x0000000000000000000000000000000000000001'
  says: 'two modules are enabled: the recovery module and the 4337 module'
  for:
  - notes
- id: fallback
  storage: '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  slot: '0x6c9a6c4a39284e37ed1cf53d337577d14212a4870fb976a4366c693b939918d5'
  is: '0x00000000000000000000000075cf11467937ce3f2f357ce24ffc3dbf8fd5c226'
  says: the fallback handler is the Safe4337Module 0x75cf11467937ce3f2f357ce24ffc3dbf8fd5c226
  for:
  - evidence-3
- id: entrypoint
  call: '0x75cf11467937ce3f2f357ce24ffc3dbf8fd5c226'
  fn: SUPPORTED_ENTRYPOINT()(address)
  is: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  says: the module validates for the ERC-4337 EntryPoint v0.7
  for:
  - notes
- id: mod-gate
  source: '0x75cf11467937ce3f2f357ce24ffc3dbf8fd5c226'
  file: contracts/Safe4337Module.sol
  line: 123
  has: if (_msgSender() != SUPPORTED_ENTRYPOINT) {
  says: only the EntryPoint can call the module's validation
  for:
  - evidence-3
  - what
- id: mod-validate
  source: '0x75cf11467937ce3f2f357ce24ffc3dbf8fd5c226'
  file: contracts/Safe4337Module.sol
  lines:
  - 133
  - 137
  has: function validateUserOp(
  says: the module's validateUserOp runs only for the supported EntryPoint
  for:
  - evidence-3
- id: mod-call
  source: '0x75cf11467937ce3f2f357ce24ffc3dbf8fd5c226'
  file: contracts/Safe4337Module.sol
  line: 225
  has: try ISafe(payable(userOp.sender)).checkSignatures(keccak256(operationData), operationData, signatures) {
  says: user-operation validation calls the Safe's checkSignatures on the SafeOp hash
  for:
  - evidence-3
  - justification
  - what
- id: approve-call
  call: '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x59744353b364F1fCfb08b434fa8a96078dC0702e'
  is: ''
  says: the owner can approve a hash by a direct call at the block
  for:
  - action
  - what
- id: approve-other
  call: '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: GS030
  says: an address that is not an owner cannot approve
  for:
  - notes
- id: v1-owner
  call: '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  fn: execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)(bool)
  args:
  - '0x59744353b364F1fCfb08b434fa8a96078dC0702e'
  - 0
  - 0x
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x00000000000000000000000059744353b364f1fcfb08b434fa8a96078dc0702e000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x59744353b364F1fCfb08b434fa8a96078dC0702e'
  is: true
  says: an approval of type v=1 sent by the owner itself executes, with no ECDSA signature
  for:
  - notes
- id: v1-other
  call: '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  fn: execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)(bool)
  args:
  - '0x59744353b364F1fCfb08b434fa8a96078dC0702e'
  - 0
  - 0x
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x00000000000000000000000059744353b364f1fcfb08b434fa8a96078dc0702e000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: GS025
  says: the same v=1 entry sent by anyone else is refused
  for:
  - notes
- id: own-call
  call: '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  fn: execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)(bool)
  args:
  - '0x59744353b364F1fCfb08b434fa8a96078dC0702e'
  - 0
  - 0x
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x00000000000000000000000059744353b364f1fcfb08b434fa8a96078dc0702e000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x59744353b364F1fCfb08b434fa8a96078dC0702e'
  override:
    '0x59744353b364f1fcfb08b434fa8a96078dc0702e':
      code: '0x00'
  is: true
  says: the owner's own call executes while its account holds a stub of real code
  for:
  - action
- id: ecdsa-bad
  call: '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  fn: execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)(bool)
  args:
  - '0x59744353b364F1fCfb08b434fa8a96078dC0702e'
  - 0
  - 0x
  - 0
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: GS026
  says: an ECDSA signature that does not recover to an owner is refused GS026
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  is: '0'
  says: the Safe holds no ETH at the block
  for:
  - notes
- id: guard
  storage: '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: 0
  says: no transaction guard is set
  for:
  - notes
- id: gcount
  call: '0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2'
  fn: guardiansCount(address)(uint256)
  args:
  - '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  is: 0
  says: the social recovery module has no guardians for this Safe
  for:
  - notes
- id: gthr
  call: '0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2'
  fn: threshold(address)(uint256)
  args:
  - '0xc6431673ebd96767d6a3038823293605b7d0b9c1'
  is: 0
  says: the social recovery module's threshold for this Safe is zero
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c6431673, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Safe 1.4.1 proxy (158 bytes, singleton 0x41675c09 verified; one owner 0x59744353 with no code and
    nonce 0, threshold 1; no Safe transaction, no guard; enables Safe4337Module 0x75cf1146 as fallback handler and
    a recovery module with no guardians): checkNSignatures (Safe.sol 274-334) recovers an ECDSA owner signature
    with ecrecover (lines 325, 329) and requires a stored owner (GS026); a v=1 entry accepts the owner that sends
    the transaction or approved the hash (approveHash), and a v=0 entry asks a contract owner through ERC-1271.
    The ERC-4337 module''s validateUserOp (onlySupportedEntryPoint) checks the Safe''s signatures during bundler
    validation; the owner''s account cannot vouch there (unfixed: no-vouch). An owner whose account takes real code
    loses its ECDSA signature; an EIP-7702 delegation keeps recovering; approveHash stays open. Holds no ETH; EntryPoint
    nonce 1. PQ-19 INFORMATIONAL, impact liveness, confirmed (source). Refuter agreed with no objection; no correction.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: checkNSignatures recovers an owner with ecrecover and requires a stored owner, approveHash stays open, and the Safe4337Module validates via the EntryPoint only."
  claims: "9de357229e2d2f7aeb302e45e0c88115555ef2a81daf32e83b28c1b878d84dff"
related: []
---

## What happens

This Safe has one owner with no code. It recovers the owner's ECDSA signature with ecrecover for its transactions and ERC-4337 validation. The signature fails once the owner's account has real code; an EIP-7702 delegation works. The owner can call approveHash; bundler validation leaves no vouch.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers an owner's ECDSA signature with ecrecover and requires the result to be a stored owner.
- The [Safe](https://etherscan.io/address/0xc6431673ebd96767d6a3038823293605b7d0b9c1#readContract) has one owner with no code and threshold one; approveHash records an owner's approval for the v=1 branch.
- The Safe enables the [ERC-4337 module](https://etherscan.io/address/0x75cf11467937ce3f2f357ce24ffc3dbf8fd5c226#code) as its fallback handler; its validation, callable only by the EntryPoint, checks the Safe's signatures.

## Reviewer notes

### Mechanism

The address is a Safe proxy: slot 0 holds the Safe 1.4.1 singleton 0x41675c099f32341bf84bfc5382af534df5c7461a (VERSION 1.4.1); calls are delegate-called to it. execTransaction (Safe.sol 139-172) calls checkSignatures (257-263) and checkNSignatures (274-334). A v=27/28 or v>30 entry recovers the signer with ecrecover (325, 329) and requires a stored owner in ascending order (331); a v=1 entry accepts the owner named in r when it is msg.sender or approvedHashes[owner][hash] is set (321), and approveHash (342-345) sets that mapping; a v=0 entry asks the owner contract through ERC-1271 isValidSignature (315). The Safe has one owner (0x5974…702e, no code, nonce 0), threshold 1, no Safe transaction (nonce 0) and no guard. It enables the Safe4337Module 0x75cf…c226, also its fallback handler, and a recovery module 0x088f…33f2 with no guardians. The module's validateUserOp (onlySupportedEntryPoint, Safe4337Module.sol 122-137) calls the Safe's checkSignatures during ERC-4337 validation (225); the EntryPoint nonce for the Safe is 1. Under EIP-8151 an owner with real code recovers nothing on the ecrecover branches; a 7702 delegation still recovers. A vouch needs the signer's code to run first; the bundler's validation calls the Safe from the EntryPoint, not the owner, so the owner cannot vouch there (unfixed: no-vouch).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 fallback for ECDSA signatures: the v=27/28 and v>30 branches (Safe.sol 325, 329) do not test the signer's code; only a v=0 entry asks the owner through isValidSignature (315).
- Ruled out: a lock: approveHash (342-345) and a v=1 entry (321) stay open to the owner; at the block approveHash and a v=1 execTransaction succeed from the owner and revert GS030/GS025 from another sender.
- Ruled out: the owner's own call with real code: execTransaction with a v=1 entry from the owner succeeds while its account holds a stub of real code (0x00).
- Ruled out: a direct setter of the owner key: owners change only through a Safe transaction (swapOwner and addOwnerWithThreshold are authorized, msg.sender == the Safe), and the enabled recovery module has no guardians (count 0).
- Ruled out: a fixed gas amount: the singleton calls the precompile with GAS (5afa), not a constant; no replay of this address is listed.
- Ruled out: another signed path or a guard: checkNSignatures is the only recovery; no guard is set (slot 0); the modules are the 4337 module and the recovery module.
- Ruled out: an unused implementation: an initialized Safe proxy with one owner, threshold 1 and one user operation validated through the EntryPoint (nonce 1); it holds no ETH.
- Ruled out: the other copies of the Safe 1.4.1 code: each proxy has its own owners; this card is this address's alone.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
