---
id: safe-8e86e533-signed-shortcut-lost
format: 2
title: Safe 1.4.0 owner whose account takes real code loses its ECDSA confirmation
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the owner's account takes real code; it can still confirm by its own call or
  approveHash.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e86e5331d3a020909c9e42ea9051675555f5e49'
  name: Safe
  code: verified
  code_url: https://etherscan.io/address/0xc962e67d9490e154d81181879ddf4cd3b65d2132#code
  proxy_of: '0xc962e67d9490e154d81181879ddf4cd3b65d2132'
  copies: 1
value:
  usd: 7
  basis: held
activity: {}
impact: liveness
action: Before the owner's account takes real code, have it confirm by its own call or approveHash, or swap it out
  with swapOwner.
evidence_level: source
checks:
- id: version
  call: '0x8e86e5331d3a020909c9e42ea9051675555f5e49'
  fn: VERSION()(string)
  is: 1.4.0
  says: the code that runs here answers Safe version 1.4.0
  for:
  - notes
- id: exec
  source: '0xc962e67d9490e154d81181879ddf4cd3b65d2132'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' confirmations
  for:
  - what
- id: ecdsa
  source: '0xc962e67d9490e154d81181879ddf4cd3b65d2132'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an entry with v 27 or 28 is recovered with ecrecover, with no check of the signer's code
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0xc962e67d9490e154d81181879ddf4cd3b65d2132'
  file: contracts/Safe.sol
  line: 331
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: each confirming address must be a stored owner, in ascending order
  for:
  - evidence-1
  - what
- id: approved
  source: '0xc962e67d9490e154d81181879ddf4cd3b65d2132'
  file: contracts/Safe.sol
  line: 321
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: a v=1 entry counts an owner that sends the transaction or approved the hash, without ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approvehash
  source: '0xc962e67d9490e154d81181879ddf4cd3b65d2132'
  file: contracts/Safe.sol
  lines:
  - 342
  - 344
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: approveHash lets an owner approve a hash by its own call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: legacy
  source: '0xc962e67d9490e154d81181879ddf4cd3b65d2132'
  file: contracts/Safe.sol
  line: 315
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a v=0 entry asks the owner through isValidSignature, without ecrecover
  for:
  - evidence-1
  - what
- id: magic
  source: '0xc962e67d9490e154d81181879ddf4cd3b65d2132'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value asked is the legacy isValidSignature(bytes,bytes) one
  for:
  - evidence-1
  - what
- id: nofinal
  bytecode: '0xc962e67d9490e154d81181879ddf4cd3b65d2132'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 magic value is absent from the singleton
  for:
  - notes
- id: approve-call
  call: '0x8e86e5331d3a020909c9e42ea9051675555f5e49'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x6090a54179583e92b66602a2600e791949aacb29'
  is: ''
  says: the owner can approve a hash by a direct call at the block
  for:
  - action
  - justification
- id: approve-other
  call: '0x8e86e5331d3a020909c9e42ea9051675555f5e49'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: GS030
  says: an address that is not an owner cannot approve
  for:
  - notes
- id: swap
  source: '0xc962e67d9490e154d81181879ddf4cd3b65d2132'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {
  says: swapOwner replaces an owner and is restricted by authorized
  for:
  - action
- id: selfauth
  source: '0xc962e67d9490e154d81181879ddf4cd3b65d2132'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: authorized functions run only as a call from the Safe itself
  for:
  - action
- id: owners
  call: '0x8e86e5331d3a020909c9e42ea9051675555f5e49'
  fn: getOwners()(address[])
  is:
  - '0x6090a54179583e92b66602a2600e791949aacb29'
  says: the Safe has one owner
  for:
  - evidence-2
  - what
- id: threshold
  call: '0x8e86e5331d3a020909c9e42ea9051675555f5e49'
  fn: getThreshold()(uint256)
  is: 1
  says: one confirmation is needed
  for:
  - evidence-2
  - what
- id: safenonce
  call: '0x8e86e5331d3a020909c9e42ea9051675555f5e49'
  fn: nonce()(uint256)
  is: 53
  says: the Safe's nonce is 53
  for:
  - evidence-2
- id: ownercode
  code: '0x6090a54179583e92b66602a2600e791949aacb29'
  is: empty
  says: the owner has no code
  for:
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x6090a54179583e92b66602a2600e791949aacb29'
  is: 0
  says: the owner has nonce 0
  for:
  - evidence-2
- id: guard
  storage: '0x8e86e5331d3a020909c9e42ea9051675555f5e49'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x0'
  says: no transaction guard is set
  for:
  - evidence-2
- id: modules
  call: '0x8e86e5331d3a020909c9e42ea9051675555f5e49'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - - '0x638bb8934ae7c5b0009d03e04b0bcd1607faa72b'
  - '0x0000000000000000000000000000000000000001'
  says: one module is enabled
  for:
  - evidence-3
- id: modclone
  code: '0x638bb8934ae7c5b0009d03e04b0bcd1607faa72b'
  is: contract
  bytes: 45
  says: the module is a 45-byte clone
  for:
  - evidence-3
- id: modimpl
  bytecode: '0x638bb8934ae7c5b0009d03e04b0bcd1607faa72b'
  has: bb8626f6dca9d537c5413dc9bbd012ab1d9e972c
  says: the clone delegates to 0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c
  for:
  - evidence-3
- id: modexec
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: src/WaymontSafeTimelockedRecoveryModule.sol
  lines:
  - 91
  - 107
  has: if (safe.execTransactionFromModule(to, value, data, operation)) emit ExecutionSuccess(txHash);
  says: the module's execTransaction checks its own signers, a timelock, and then executes through the Safe
  for:
  - evidence-3
- id: modqueue
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: src/WaymontSafeTimelockedRecoveryModule.sol
  lines:
  - 127
  - 131
  has: require(isOwner(signer), "Invalid signature.");
  says: queueSignature accepts only the module's own signers, recovered with ecrecover
  for:
  - evidence-3
- id: modsigners
  call: '0x638bb8934ae7c5b0009d03e04b0bcd1607faa72b'
  fn: getOwners()(address[])
  is:
  - '0x706973ecac6c5c449a9d98f990f8d3c9244ac3e5'
  - '0x854903dd04bbd5e24cdb7227cfae37babb75864b'
  - '0xc08371cdb8aec96a66bdfa1cfcfb12373910f298'
  says: the module has three recovery signers of its own, not the Safe owner
  for:
  - evidence-3
- id: modthreshold
  call: '0x638bb8934ae7c5b0009d03e04b0bcd1607faa72b'
  fn: getThreshold()(uint256)
  is: 2
  says: two recovery signers must sign
  for:
  - evidence-3
- id: modtimelock
  call: '0x638bb8934ae7c5b0009d03e04b0bcd1607faa72b'
  fn: signingTimelock()(uint256)
  is: 345600
  says: the recovery timelock is 345,600 seconds (four days)
  for:
  - evidence-3
- id: modsafe
  call: '0x638bb8934ae7c5b0009d03e04b0bcd1607faa72b'
  fn: safe()(address)
  is: '0x8e86e5331d3a020909c9e42ea9051675555f5e49'
  says: the module serves this Safe
  for:
  - evidence-3
- id: modnonce
  call: '0x638bb8934ae7c5b0009d03e04b0bcd1607faa72b'
  fn: nonce()(uint256)
  is: 0
  says: the module has never executed a recovery
  for:
  - notes
- id: modguardian
  call: '0x638bb8934ae7c5b0009d03e04b0bcd1607faa72b'
  fn: policyGuardianSigner()(address)
  is: '0x5b34e701393b197d267e6619d01711121f3e87ce'
  says: a policy guardian signer must also approve recoveries
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8e86e5331d3a020909c9e42ea9051675555f5e49'
  is: '3879020361353574'
  says: the Safe holds 0.0039 ETH
  for:
  - notes
- id: c1slot
  storage: '0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a'
  slot: '0x0'
  is: '0x000000000000000000000000c962e67d9490e154d81181879ddf4cd3b65d2132'
  says: copy 0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a runs the same singleton
  for:
  - notes
- id: c1owners
  call: '0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a'
  fn: getOwners()(address[])
  is:
  - '0x51e5191af6b30ec64cb7650ca14d79a23c8cd568'
  - '0xb7a526e45d9e73a191528de630ab3fa941e8dd99'
  - '0x27a8485c2af7c48cd32937be1cdaeed9cba18fce'
  - '0xba5d6c1d68a2756a4ba1e858a27533c2368a0e5b'
  - '0x5022b51fda0de942ebadadd6ec6b0e727694252d'
  says: copy 0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a has 5 owner(s)
  for:
  - notes
- id: c1thr
  call: '0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a'
  fn: getThreshold()(uint256)
  is: 3
  says: copy 0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a needs 3
  for:
  - notes
- id: c1o1
  code: '0x51e5191af6b30ec64cb7650ca14d79a23c8cd568'
  is: empty
  says: owner 0x51e5191af6b30ec64cb7650ca14d79a23c8cd568 of copy 0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a has
    no code
  for:
  - notes
- id: c1o2
  code: '0xb7a526e45d9e73a191528de630ab3fa941e8dd99'
  is: empty
  says: owner 0xb7a526e45d9e73a191528de630ab3fa941e8dd99 of copy 0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a has
    no code
  for:
  - notes
- id: c1o3
  code: '0x27a8485c2af7c48cd32937be1cdaeed9cba18fce'
  is: empty
  says: owner 0x27a8485c2af7c48cd32937be1cdaeed9cba18fce of copy 0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a has
    no code
  for:
  - notes
- id: c1o4
  code: '0xba5d6c1d68a2756a4ba1e858a27533c2368a0e5b'
  is: empty
  says: owner 0xba5d6c1d68a2756a4ba1e858a27533c2368a0e5b of copy 0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a has
    no code
  for:
  - notes
- id: c1o5
  code: '0x5022b51fda0de942ebadadd6ec6b0e727694252d'
  is: empty
  says: owner 0x5022b51fda0de942ebadadd6ec6b0e727694252d of copy 0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a has
    no code
  for:
  - notes
- id: c2slot
  storage: '0x6adea326faea1b688af33df59e18f7a819bcaa4f'
  slot: '0x0'
  is: '0x000000000000000000000000c962e67d9490e154d81181879ddf4cd3b65d2132'
  says: copy 0x6adea326faea1b688af33df59e18f7a819bcaa4f runs the same singleton
  for:
  - notes
- id: c2owners
  call: '0x6adea326faea1b688af33df59e18f7a819bcaa4f'
  fn: getOwners()(address[])
  is:
  - '0xe68b4739a7bb014676855cab36a43f1f4fe36042'
  says: copy 0x6adea326faea1b688af33df59e18f7a819bcaa4f has 1 owner(s)
  for:
  - notes
- id: c2thr
  call: '0x6adea326faea1b688af33df59e18f7a819bcaa4f'
  fn: getThreshold()(uint256)
  is: 1
  says: copy 0x6adea326faea1b688af33df59e18f7a819bcaa4f needs 1
  for:
  - notes
- id: c2o1
  code: '0xe68b4739a7bb014676855cab36a43f1f4fe36042'
  is: empty
  says: owner 0xe68b4739a7bb014676855cab36a43f1f4fe36042 of copy 0x6adea326faea1b688af33df59e18f7a819bcaa4f has
    no code
  for:
  - notes
- id: c3slot
  storage: '0x5e00afdd6c70f2cf24a72c2aec1653b1eb65e96e'
  slot: '0x0'
  is: '0x000000000000000000000000c962e67d9490e154d81181879ddf4cd3b65d2132'
  says: copy 0x5e00afdd6c70f2cf24a72c2aec1653b1eb65e96e runs the same singleton
  for:
  - notes
- id: c3owners
  call: '0x5e00afdd6c70f2cf24a72c2aec1653b1eb65e96e'
  fn: getOwners()(address[])
  is:
  - '0x79d15aa28ade3c262ace94a189757cc21135f711'
  says: copy 0x5e00afdd6c70f2cf24a72c2aec1653b1eb65e96e has 1 owner(s)
  for:
  - notes
- id: c3thr
  call: '0x5e00afdd6c70f2cf24a72c2aec1653b1eb65e96e'
  fn: getThreshold()(uint256)
  is: 1
  says: copy 0x5e00afdd6c70f2cf24a72c2aec1653b1eb65e96e needs 1
  for:
  - notes
- id: c3o1
  code: '0x79d15aa28ade3c262ace94a189757cc21135f711'
  is: empty
  says: owner 0x79d15aa28ade3c262ace94a189757cc21135f711 of copy 0x5e00afdd6c70f2cf24a72c2aec1653b1eb65e96e has
    no code
  for:
  - notes
- id: c4slot
  storage: '0x8485f8089365b2f7bf46f0713fcb7db5f35220d2'
  slot: '0x0'
  is: '0x000000000000000000000000c962e67d9490e154d81181879ddf4cd3b65d2132'
  says: copy 0x8485f8089365b2f7bf46f0713fcb7db5f35220d2 runs the same singleton
  for:
  - notes
- id: c4owners
  call: '0x8485f8089365b2f7bf46f0713fcb7db5f35220d2'
  fn: getOwners()(address[])
  is:
  - '0x153840b8c58c70b02231b8b21b22768f7f81b770'
  says: copy 0x8485f8089365b2f7bf46f0713fcb7db5f35220d2 has 1 owner(s)
  for:
  - notes
- id: c4thr
  call: '0x8485f8089365b2f7bf46f0713fcb7db5f35220d2'
  fn: getThreshold()(uint256)
  is: 1
  says: copy 0x8485f8089365b2f7bf46f0713fcb7db5f35220d2 needs 1
  for:
  - notes
- id: c4o1
  code: '0x153840b8c58c70b02231b8b21b22768f7f81b770'
  is: empty
  says: owner 0x153840b8c58c70b02231b8b21b22768f7f81b770 of copy 0x8485f8089365b2f7bf46f0713fcb7db5f35220d2 has
    no code
  for:
  - notes
- id: c5slot
  storage: '0x85a5c7368167c974f3e4b7cc912b96c361fb5377'
  slot: '0x0'
  is: '0x000000000000000000000000c962e67d9490e154d81181879ddf4cd3b65d2132'
  says: copy 0x85a5c7368167c974f3e4b7cc912b96c361fb5377 runs the same singleton
  for:
  - notes
- id: c5owners
  call: '0x85a5c7368167c974f3e4b7cc912b96c361fb5377'
  fn: getOwners()(address[])
  is:
  - '0xf101d38fea245fac8168765a4936dacf9faaac9a'
  says: copy 0x85a5c7368167c974f3e4b7cc912b96c361fb5377 has 1 owner(s)
  for:
  - notes
- id: c5thr
  call: '0x85a5c7368167c974f3e4b7cc912b96c361fb5377'
  fn: getThreshold()(uint256)
  is: 1
  says: copy 0x85a5c7368167c974f3e4b7cc912b96c361fb5377 needs 1
  for:
  - notes
- id: c5o1
  code: '0xf101d38fea245fac8168765a4936dacf9faaac9a'
  is: empty
  says: owner 0xf101d38fea245fac8168765a4936dacf9faaac9a of copy 0x85a5c7368167c974f3e4b7cc912b96c361fb5377 has
    no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8e86e533, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: Safe 1.4.0 (singleton 0xc962...2132) whose sole owner 0x6090...cb29 has
    no code (threshold 1). The Safe recovers owners by ECDSA with no code check; an owner with real code loses only
    that route and keeps its own call (v=1) and approveHash (simulated); v=0 uses only legacy isValidSignature.
    INFORMATIONAL PQ-19, liveness. It carries the Safe owner notice for the 6 of 123 family copies whose owners
    have no code (the rest have Waymont owner contracts). Its Waymont recovery module checks only its own signers.
    Consistent with safel2-f4ac5a5d and gnosissafe-0a4fd9eb. Refuter agreed with no objection.'
related: []
---

## What happens

This Safe has one owner, without code, and acts on that owner's ECDSA signature, its own call, approveHash, or legacy isValidSignature(bytes,bytes). If the owner's account takes real code, its ECDSA signature stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xc962e67d9490e154d81181879ddf4cd3b65d2132#code) recovers ECDSA with no code check; it also counts the sender, approveHash and legacy ERC-1271.
- The [wallet](https://etherscan.io/address/0x8e86e5331d3a020909c9e42ea9051675555f5e49) has one owner without code (nonce 0), needs one confirmation, has Safe nonce 53 and no guard.
- Its [recovery module](https://etherscan.io/address/0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c#code) lets two of its three signers and a guardian act after four days; it never checks the owner's key.

## Reviewer notes

### Mechanism

The 171-byte SafeProxy delegates every call to slot 0 (SafeProxy.sol 42), the Safe 1.4.0 singleton 0xc962e67d9490e154d81181879ddf4cd3b65d2132. execTransaction calls checkSignatures (Safe.sol 172); checkNSignatures (274-334) reads threshold-many (1) entries: v=0 asks the owner in r through legacy isValidSignature(bytes,bytes), magic 0x20c13b0b (315; 0x1626ba7e is absent from the singleton); v=1 accepts the owner in r if it is msg.sender or called approveHash (321, 342-344); other v go to ecrecover (325, 329). The address must be a stored owner (331). Under EIP-8151 an owner with real code recovers to nothing on the ecrecover branches only. swapOwner (OwnerManager.sol 99) is authorized (SelfAuthorized.sol 10). The one module, 0x638bb8934ae7c5b0009d03e04b0bcd1607faa72b, is a clone of WaymontSafeTimelockedRecoveryModule: queueSignature recovers its own signers with ecrecover (127-131); execTransaction checks two of its three signers, a policy guardian signer 0x5b34e701393b197d267e6619d01711121f3e87ce and a 345,600-second timelock, then calls execTransactionFromModule (91-107). Its nonce is 0. At the block: one owner without code (nonce 0), threshold 1, Safe nonce 53, no guard, 0.0039 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored-key rotation issue: the owner with real code still confirms by its own call or approveHash (321, 342-344), so the code shows a lost signed shortcut, as the filed Safe owner notices gnosissafe-0a4fd9eb and safel2-f4ac5a5d say.
- Ruled out: an automatic ERC-1271 fallback: the ecrecover branches check no code size; a v=0 entry asks only the legacy isValidSignature(bytes,bytes).
- Ruled out: the module checking the owner's key: it checks only its own three signers; their ECDSA-only queueSignature is the module's own issue, not judged here.
- Ruled out: other copies of this singleton whose owners have no code, read at the block: 0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a (five owners, threshold 3), 0x6adea326faea1b688af33df59e18f7a819bcaa4f, 0x5e00afdd6c70f2cf24a72c2aec1653b1eb65e96e, 0x8485f8089365b2f7bf46f0713fcb7db5f35220d2 and 0x85a5c7368167c974f3e4b7cc912b96c361fb5377 (one owner each, threshold 1); the same notice applies to them.
- Ruled out: the owner's quantum exposure is a separate wallet-owner-keys issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
