---
id: gnosissafe-971b4533-owner-ecdsa-keys
format: 2
title: "Six forged owner keys can empty this 6-of-10 Safe"
status: confirmed
severity: MEDIUM
justification: "Six forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x971b4533edbfcfe34e0f6ea053d33231a814fd96"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x971b4533edbfcfe34e0f6ea053d33231a814fd96#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1403583
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0x971b4533edbfcfe34e0f6ea053d33231a814fd96"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "six owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x971b4533edbfcfe34e0f6ea053d33231a814fd96"
  fn: "getOwners()(address[])"
  is: ["0x752515a3a1091b9f1c04416cf79d1f14d2340085", "0xbbf8be08d352be3ca623f33c8fef1ab00133caef", "0xb06b15ee3378a6d5775cb65724cc3000d858613c", "0xf19917c5fc6fa6e49a6c041b93f8064f43ab5c4c", "0x0087f67b6b0995d3e7d21f2b94ef92f4582868ad", "0x6a6ed52cc8f3c39cb40041a0106442ffda3d0459", "0xe2695997c82c932a08e9b88144e90be72a0d66a3", "0x468f178672c86bfa02e5e1b0413c3ccf55a37409", "0x5d95baebb8412ad827287240a5c281e3bb30d27e", "0xc712d0d121aedd63810942040caec66f61d3c96f"]
  says: "the ten owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x752515a3a1091b9f1c04416cf79d1f14d2340085"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xbbf8be08d352be3ca623f33c8fef1ab00133caef"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb06b15ee3378a6d5775cb65724cc3000d858613c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xf19917c5fc6fa6e49a6c041b93f8064f43ab5c4c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x0087f67b6b0995d3e7d21f2b94ef92f4582868ad"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x6a6ed52cc8f3c39cb40041a0106442ffda3d0459"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xe2695997c82c932a08e9b88144e90be72a0d66a3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x468f178672c86bfa02e5e1b0413c3ccf55a37409"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x5d95baebb8412ad827287240a5c281e3bb30d27e"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0xc712d0d121aedd63810942040caec66f61d3c96f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x971b4533edbfcfe34e0f6ea053d33231a814fd96"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x971b4533edbfcfe34e0f6ea053d33231a814fd96"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x971b4533edbfcfe34e0f6ea053d33231a814fd96"
  fn: "nonce()(uint256)"
  is: 172
  says: "the Safe has run 172 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x971b4533edbfcfe34e0f6ea053d33231a814fd96"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x971b4533edbfcfe34e0f6ea053d33231a814fd96"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x971b4533edbfcfe34e0f6ea053d33231a814fd96"]
  is: 911658115622134676221
  says: "the Safe holds 912 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0x971b4533edbfcfe34e0f6ea053d33231a814fd96"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000316bcc41fc9354fafd0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186da6a04c5590596f19aeb606088f3f7993e200a47c90db324c42977db9a9a7cb724234aae3e71994064d286122e6d773cc7075347ed0c724cd4be57237e6131f41bd4a5b0c22cfb1bd0c549fb37aa8a7a6e751fea3d3cd06de3916324363e3575d902e46d1d2f4e93363d61c1c8d90a46ff1aefcf6348082bbb717823f71a122fdd1bf90128b870c661e060b7ee07eab566a3a08142eda63d86274f1f229337714ff9694ac7942d757f0e50b1bd14fc4f4f24dfe463c655adf6f6ad32996e75bc765f1bf9ea24b61c94f8217c5c3236502bb516bf379f5b307330835061833dffb006ae57731382dbfc42ae093e0bdc6270881ea90a809d1f2dface895e3c29731a06fa1b1f916924ce043f2cfafd8f186377be05cd9db012884f7a12f1146e19fa3a06aa4f6827b70f57288eb530e5d3f7897e1effc6301157a03271d72456391b167d8b1beae0d97dcc81a82fe38e0a25a98f07f6f5768d22d89bcd75ce1c3fdd348171274672e41b33652d9231f4afe4e22b3e5d2e31cb6dd5d8fbf4131275c9916545371c0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x971b4533edbfcfe34e0f6ea053d33231a814fd96":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa965ead33b6bacab1f70cebe7f17267afe197c23798e76380a8fc0f5537ce6a1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with six test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x971b4533edbfcfe34e0f6ea053d33231a814fd96"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000316bcc41fc9354fafd0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186da6a04c5590596f19aeb606088f3f7993e200a47c90db324c42977db9a9a7cb724234aae3e71994064d286122e6d773cc7075347ed0c724cd4be57237e6131f41bd4a5b0c22cfb1bd0c549fb37aa8a7a6e751fea3d3cd06de3916324363e3575d902e46d1d2f4e93363d61c1c8d90a46ff1aefcf6348082bbb717823f71a122fdd1bf90128b870c661e060b7ee07eab566a3a08142eda63d86274f1f229337714ff9694ac7942d757f0e50b1bd14fc4f4f24dfe463c655adf6f6ad32996e75bc765f1bf9ea24b61c94f8217c5c3236502bb516bf379f5b307330835061833dffb006ae57731382dbfc42ae093e0bdc6270881ea90a809d1f2dface895e3c29731a06fa1b1f916924ce043f2cfafd8f186377be05cd9db012884f7a12f1146e19fa3a06aa4f6827b70f57288eb530e5d3f7897e1effc6301157a03271d72456391b167d8b1beae0d97dcc81a82fe38e0a25a98f07f6f5768d22d89bcd75ce1c3fdd348171274672e41b33652d9231f4afe4e22b3e5d2e31cb6dd5d8fbf4131275c9916545371c0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x971b4533edbfcfe34e0f6ea053d33231a814fd96"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000316bcc41fc9354fafd0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186da6a04c5590596f19aeb606088f3f7993e200a47c90db324c42977db9a9a7cb724234aae3e71994064d286122e6d773cc7075347ed0c724cd4be57237e6131f41bd4a5b0c22cfb1bd0c549fb37aa8a7a6e751fea3d3cd06de3916324363e3575d902e46d1d2f4e93363d61c1c8d90a46ff1aefcf6348082bbb717823f71a122fdd1bf90128b870c661e060b7ee07eab566a3a08142eda63d86274f1f229337714ff9694ac7942d757f0e50b1bd14fc4f4f24dfe463c655adf6f6ad32996e75bc765f1bf9ea24b61c94f8217c5c3236502bb516bf379f5b307330835061833dffb006ae57731382dbfc42ae093e0bdc6270881ea90a809d1f2dface895e3c29731a06fa1b1f916924ce043f2cfafd8f186377be05cd9db012884f7a12f1146e19fa3a06aa4f6827b70f57288eb530e5d3f7897e1effc6301157a03271d72456391b167d8b1beae0d97dcc81a82fe38e0a25a98f07f6f5768d22d89bcd75ce1c3fdd348171274672e41b33652d9231f4afe4e22b3e5d2e31cb6dd5d8fbf4131275c9916545371c0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x971b4533edbfcfe34e0f6ea053d33231a814fd96":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x971b4533edbfcfe34e0f6ea053d33231a814fd96"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000752515a3a1091b9f1c04416cf79d1f14d2340085000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x971b4533edbfcfe34e0f6ea053d33231a814fd96"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x971b4533edbfcfe34e0f6ea053d33231a814fd96"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000752515a3a1091b9f1c04416cf79d1f14d2340085000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  note: "tools/verify_card.py, another model, from --prepare: getThreshold 6 and ten owners with no code or a 7702 delegation, ecrecover in checkNSignatures and the override run sending all 912 ETH settle it; reading gives owners 35-68%"
  claims: "c1b3500364b1e619853c0a45919f7c00842c72281dd3825e63482a4655d91921"
related: []
---

## What happens

This Safe runs any transaction that six of its ten owners sign. All ten owners are ECDSA keys. A quantum attacker who derives six of them can take all it holds, above all 912 ETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x971b4533edbfcfe34e0f6ea053d33231a814fd96#readProxyContract) needs six of its ten owners; two of them carry an EIP-7702 delegation.
- In a simulation, six test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0x971b4533edbfcfe34e0f6ea053d33231a814fd96) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 6 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x971b4533edbfcfe34e0f6ea053d33231a814fd96: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 911.66 ETH + 2 priced tokens = $1,403,583
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: ETH $1.40M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Four owners paid in $282k and took out $261k, 0x5d95baeb the most. 0xd7836809, a wallet contract tied to the owners, paid in $1.1M; where that came from isn't read, so it doesn't count as theirs. Five former owners count as owners. Of what it holds today, 35 to 68% is the owners' by three ways of counting. The rest came from other accounts, the most from 0xd7836809 ($1.1M), 0x3f562a45 ($345k), 0xb05e9e74 ($148k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
