---
id: safe-aed23c41-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1555402
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the Allowance Module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03"
  fn: "getOwners()(address[])"
  is: ["0x7eb4c80bdd56905fb44cc3c854f8068b25b022a6", "0xd6eb1e7d7a98da7ca1a9aed5cd2b902af7efeaf7", "0x94ef8c22336cc0fcc13cc1df9e15573eea576937", "0xf9a25eb324084677db3871a35068926052d69719", "0x8bf7a1b8a7a9e8cd3ea76ae260dd82ca2f4f421e", "0xeaccef9ffd5ef883c5c1013dfb58cad30daf9307"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x7eb4c80bdd56905fb44cc3c854f8068b25b022a6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xd6eb1e7d7a98da7ca1a9aed5cd2b902af7efeaf7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x94ef8c22336cc0fcc13cc1df9e15573eea576937"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xf9a25eb324084677db3871a35068926052d69719"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x8bf7a1b8a7a9e8cd3ea76ae260dd82ca2f4f421e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xeaccef9ffd5ef883c5c1013dfb58cad30daf9307"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03"
  fn: "nonce()(uint256)"
  is: 41
  says: "the Safe has run 41 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the Allowance Module"
  for: [what, action, notes]
- id: delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0xeb37abe0000000000000000000000000aed23c41e44de3c5a4a0a6d1f035b4b055665e0300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000032"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d460c64d9e17964ade29ab21965a7c38a25514a3"
  says: "every delegate the Allowance Module lists for this Safe"
  for: [what, notes]
- id: delegate-1
  code: "0xd460c64d9e17964ade29ab21965a7c38a25514a3"
  is: empty
  says: "this delegate has no code: a plain key"
  for: [what, action, notes]
- id: allowance-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03", "0xd460c64d9e17964ade29ab21965a7c38a25514a3", "0x0000000000000000000000000000000000000000"]
  is: [20000000000000000000, 0, 43200, 29956174, 1]
  says: "0xd460c64d may send 20 ETH a month (30 days)"
  for: [what, action, notes]
- id: allowance-1-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000aed23c41e44de3c5a4a0a6d1f035b4b055665e030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000001158e460913d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d460c64d9e17964ade29ab21965a7c38a25514a300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd460c64d9e17964ade29ab21965a7c38a25514a3"
  is: "0x"
  says: "that key alone sends 20 ETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-other
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000aed23c41e44de3c5a4a0a6d1f035b4b055665e030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000001158e460913d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d460c64d9e17964ade29ab21965a7c38a25514a300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [what, notes]
- id: allowance-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03"]
  is: 1010338301926895588866
  says: "the Safe holds 1,010 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000036c542b499cbf9160200000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c358441e2a315e9b6ef18f6b0690c8d692e5c64579bfea17ed59202156f9df22cb344b26615caf38a0c93f7ce6a8d39b310a0971283d547b5216b55c5120c77cdb1b9dddc764b61e572e9654b6e576bbe66bd3ae06a42ddf8236a4ac67c2f0295b3c36042b90e03145e0c9f0483e742f937f014f2add567f16befc32f7daff6a15a71b9ccb229613d84b359abc0eb72d60aacdfd4a774ada503849f6f30f8829d89b761e59ad8844f80913792edfcdb4a1928b353e3e6fc2cdb1741a3c66f434ec4de11b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000036c542b499cbf9160200000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c358441e2a315e9b6ef18f6b0690c8d692e5c64579bfea17ed59202156f9df22cb344b26615caf38a0c93f7ce6a8d39b310a0971283d547b5216b55c5120c77cdb1b9dddc764b61e572e9654b6e576bbe66bd3ae06a42ddf8236a4ac67c2f0295b3c36042b90e03145e0c9f0483e742f937f014f2add567f16befc32f7daff6a15a71b9ccb229613d84b359abc0eb72d60aacdfd4a774ada503849f6f30f8829d89b761e59ad8844f80913792edfcdb4a1928b353e3e6fc2cdb1741a3c66f434ec4de11b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000036c542b499cbf9160200000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c358441e2a315e9b6ef18f6b0690c8d692e5c64579bfea17ed59202156f9df22cb344b26615caf38a0c93f7ce6a8d39b310a0971283d547b5216b55c5120c77cdb1b9dddc764b61e572e9654b6e576bbe66bd3ae06a42ddf8236a4ac67c2f0295b3c36042b90e03145e0c9f0483e742f937f014f2add567f16befc32f7daff6a15a71b9ccb229613d84b359abc0eb72d60aacdfd4a774ada503849f6f30f8829d89b761e59ad8844f80913792edfcdb4a1928b353e3e6fc2cdb1741a3c66f434ec4de11b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007eb4c80bdd56905fb44cc3c854f8068b25b022a6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007eb4c80bdd56905fb44cc3c854f8068b25b022a6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/368c9a00388d6734fc673bd23859b54980a4a1e4/safe-cards/whose/group-b2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d5ac-5df6-745c-addc-55cae3f229e9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getThreshold 3, six code-less owners, the Allowance Module delegate's 20 ETH a month, ecrecover in checkNSignatures and the run sending all 1,010 ETH settle it; owners about 5%"
  claims: "3bb640aa3e51bd16a4b2db0fdfc7214c87494f28790a47084b090955e3d753bb"
related: []
---

## What happens

This Safe obeys three of its six owners, all ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,010 ETH. One more key can also send 20 ETH a month alone, through the Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xaed23c41e44de3c5a4a0a6d1f035b4b055665e03: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 1,010.34 ETH + 1 priced token = $1,555,402
- The Allowance Module is a second way in, with one delegate (checks allowance-…). Swapping the owners leaves the delegates their limits. No guard is set.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: ETH $1.56M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Three owners paid in $169k and took out $894k, 0xf9a25eb3 the most. No owner was ever removed. Of what it holds today, about 5% is the owners' by three ways of counting. The rest came from other accounts, the most from 0xa0713ef8 ($775k), 0x9696f59e ($596k), 0xdfd5293d ($441k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
