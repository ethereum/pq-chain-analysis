---
id: safeproxy-ecbaba89-owner-ecdsa-keys
format: 2
title: "Five forged owner keys can empty this 5-of-8 Safe"
status: confirmed
severity: MEDIUM
justification: "Five forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xecbaba89323e2344093ee9a3b2495a15adad005a"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xecbaba89323e2344093ee9a3b2495a15adad005a#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 234767345
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0xecbaba89323e2344093ee9a3b2495a15adad005a"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xecbaba89323e2344093ee9a3b2495a15adad005a"
  fn: "getOwners()(address[])"
  is: ["0x1988039012cd873556b3f9f85768d210dcff2d98", "0xf03687e3f51c01f6b3e1d402c6c6ae9cff47ea37", "0xf47f20d3a7217d327ab0b12c45c973680b7c3a70", "0x7c6c54e4fbd9290e816a2dd1d66fb7750461bfa7", "0x5e7dbcb870f8b6dbc3bc3473f9a0777e36e3537a", "0x76a0c326ab37ba88f53378a71ef935ab389bbe86", "0x3096e1a66283682570bffa2b1cdbe99aaedf2c98", "0xa08f4d2b72053bf919ea7b41725224895401e0f9"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x1988039012cd873556b3f9f85768d210dcff2d98"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xf03687e3f51c01f6b3e1d402c6c6ae9cff47ea37"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf47f20d3a7217d327ab0b12c45c973680b7c3a70"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x7c6c54e4fbd9290e816a2dd1d66fb7750461bfa7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x5e7dbcb870f8b6dbc3bc3473f9a0777e36e3537a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x76a0c326ab37ba88f53378a71ef935ab389bbe86"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x3096e1a66283682570bffa2b1cdbe99aaedf2c98"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0xa08f4d2b72053bf919ea7b41725224895401e0f9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xecbaba89323e2344093ee9a3b2495a15adad005a"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xecbaba89323e2344093ee9a3b2495a15adad005a"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xecbaba89323e2344093ee9a3b2495a15adad005a"
  fn: "nonce()(uint256)"
  is: 2
  says: "the Safe has run 2 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xecbaba89323e2344093ee9a3b2495a15adad005a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xecbaba89323e2344093ee9a3b2495a15adad005a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xecbaba89323e2344093ee9a3b2495a15adad005a"]
  is: 234999995200000
  says: "the Safe holds 234,999,995 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0xecbaba89323e2344093ee9a3b2495a15adad005a"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000d5bb333c7200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145f91cb153994de3a06bf1395e0de45f8b62a1861506fd97707b61fc3c0883768b1303487cfb89d950aa71b7984b4aae3dfdc42caf1e6eef94b0d16b81aedca1281b77e00bac283e04175dde727823d0ac5489bd9ec2305359c06c2bab9e72ae1bc51e3190a556c7fb7ce2c955417c62d121ca9d2ee84bfd597cc5cad46b3badfcc91c7a1f7d7fb1cff19c4171d2380c4060312e57c911c61586cb99a1437ef1c4aa5a44bf17d6aa339c83b6beb638706b71870af29174c9379a013c1be8d584f25b3b1cfebb7757ef228f5c383e5f9ea5d741b5c1b9372fc40d331a239f06b81638fddd77052df692f9892a2fa8c80355743902cdc94a84b065a35671f0773295b417c01c906a84042328773c0a8a1a49aa97dd0ad8cec2643f975cb9fca0e8575d2069ba520ffc9d6e40c93501c3ffb435101724dc6b0ea3be04053dc7af600feef7b3361b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xecbaba89323e2344093ee9a3b2495a15adad005a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with five test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xecbaba89323e2344093ee9a3b2495a15adad005a"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000d5bb333c7200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145f91cb153994de3a06bf1395e0de45f8b62a1861506fd97707b61fc3c0883768b1303487cfb89d950aa71b7984b4aae3dfdc42caf1e6eef94b0d16b81aedca1281b77e00bac283e04175dde727823d0ac5489bd9ec2305359c06c2bab9e72ae1bc51e3190a556c7fb7ce2c955417c62d121ca9d2ee84bfd597cc5cad46b3badfcc91c7a1f7d7fb1cff19c4171d2380c4060312e57c911c61586cb99a1437ef1c4aa5a44bf17d6aa339c83b6beb638706b71870af29174c9379a013c1be8d584f25b3b1cfebb7757ef228f5c383e5f9ea5d741b5c1b9372fc40d331a239f06b81638fddd77052df692f9892a2fa8c80355743902cdc94a84b065a35671f0773295b417c01c906a84042328773c0a8a1a49aa97dd0ad8cec2643f975cb9fca0e8575d2069ba520ffc9d6e40c93501c3ffb435101724dc6b0ea3be04053dc7af600feef7b3361b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xecbaba89323e2344093ee9a3b2495a15adad005a"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000d5bb333c7200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145f91cb153994de3a06bf1395e0de45f8b62a1861506fd97707b61fc3c0883768b1303487cfb89d950aa71b7984b4aae3dfdc42caf1e6eef94b0d16b81aedca1281b77e00bac283e04175dde727823d0ac5489bd9ec2305359c06c2bab9e72ae1bc51e3190a556c7fb7ce2c955417c62d121ca9d2ee84bfd597cc5cad46b3badfcc91c7a1f7d7fb1cff19c4171d2380c4060312e57c911c61586cb99a1437ef1c4aa5a44bf17d6aa339c83b6beb638706b71870af29174c9379a013c1be8d584f25b3b1cfebb7757ef228f5c383e5f9ea5d741b5c1b9372fc40d331a239f06b81638fddd77052df692f9892a2fa8c80355743902cdc94a84b065a35671f0773295b417c01c906a84042328773c0a8a1a49aa97dd0ad8cec2643f975cb9fca0e8575d2069ba520ffc9d6e40c93501c3ffb435101724dc6b0ea3be04053dc7af600feef7b3361b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xecbaba89323e2344093ee9a3b2495a15adad005a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xecbaba89323e2344093ee9a3b2495a15adad005a"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001988039012cd873556b3f9f85768d210dcff2d98000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xecbaba89323e2344093ee9a3b2495a15adad005a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xecbaba89323e2344093ee9a3b2495a15adad005a"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001988039012cd873556b3f9f85768d210dcff2d98000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x1b402de4107b53b52e252739583f7605b25a2d9e"
  fn: "getOwners()(address[])"
  is: ["0x1988039012cd873556b3f9f85768d210dcff2d98", "0xf03687e3f51c01f6b3e1d402c6c6ae9cff47ea37", "0xf47f20d3a7217d327ab0b12c45c973680b7c3a70", "0x7c6c54e4fbd9290e816a2dd1d66fb7750461bfa7", "0x5e7dbcb870f8b6dbc3bc3473f9a0777e36e3537a", "0x76a0c326ab37ba88f53378a71ef935ab389bbe86", "0x3096e1a66283682570bffa2b1cdbe99aaedf2c98", "0xa08f4d2b72053bf919ea7b41725224895401e0f9"]
  says: "Safe 0x1b402de4 has 8 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x1b402de4107b53b52e252739583f7605b25a2d9e"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "and needs 5 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1b402de4107b53b52e252739583f7605b25a2d9e"]
  is: 65000000000000
  says: "what 0x1b402de4 holds in USDT, the group's largest holding"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 5-of-8 Safe, eight plain ECDSA owners; five test keys send all 234,999,995 USDT, refused with real owners or one key short; no modules or guard; swapOwner is a self-call; operator whose reading in Checks."
  claims: "7a9601810947e2982761f77c70df269def374df9fa69b0ac4e0728022e230b8c"
related: []
---

## What happens

This Safe runs any transaction that five of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives five of them can take all it holds, above all 234,999,995 USDT. Five of the same keys also open one more Safe; the two hold about $300 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xecbaba89323e2344093ee9a3b2495a15adad005a#readProxyContract) needs five of its eight owners, none with code.
- In a simulation, five test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0xecbaba89323e2344093ee9a3b2495a15adad005a) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 5 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xecbaba89323e2344093ee9a3b2495a15adad005a: verified, name SafeProxy
- value at block 26,738,500: 0.00 ETH + 1 priced token = $234,767,345
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: USDT worth $234,767,345.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x1b402de4 $64.9M. With this one's $234.8M, $299.7M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. The owners' accounts paid in $234.8M and took out nothing. No other account paid in. So the money is read as the owners' own.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
