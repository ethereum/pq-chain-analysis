---
id: gnosissafe-d50f074e-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xd50f074ec5c7997ce1daacb513ec194c480878af"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd50f074ec5c7997ce1daacb513ec194c480878af#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 67690749
  whose:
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
  call: "0xd50f074ec5c7997ce1daacb513ec194c480878af"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xd50f074ec5c7997ce1daacb513ec194c480878af"
  fn: "getOwners()(address[])"
  is: ["0x0f41ff54f716d2d6ee4363a1da2e2803db1a7b3f", "0x3636d48d8e3c46a6b6a94fa6e940c724f5b53664", "0xa36b2affa9f54a09425f94f399c4536ecb86a16f", "0x08a564c4895bbe4d9c640c9d7f678c6fb7178e17", "0x1498af73c97ce0346a0951c098812834a47c6362", "0x0ea074656c50866d2a81e05d63879ad08fdd60c6", "0x06c230216e735cc072fddc8570810ed977797290"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x0f41ff54f716d2d6ee4363a1da2e2803db1a7b3f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x3636d48d8e3c46a6b6a94fa6e940c724f5b53664"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xa36b2affa9f54a09425f94f399c4536ecb86a16f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x08a564c4895bbe4d9c640c9d7f678c6fb7178e17"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x1498af73c97ce0346a0951c098812834a47c6362"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x0ea074656c50866d2a81e05d63879ad08fdd60c6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x06c230216e735cc072fddc8570810ed977797290"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xd50f074ec5c7997ce1daacb513ec194c480878af"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xd50f074ec5c7997ce1daacb513ec194c480878af"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xd50f074ec5c7997ce1daacb513ec194c480878af"
  fn: "nonce()(uint256)"
  is: 141
  says: "the Safe has run 141 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xd50f074ec5c7997ce1daacb513ec194c480878af"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xd50f074ec5c7997ce1daacb513ec194c480878af"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd50f074ec5c7997ce1daacb513ec194c480878af"]
  is: 9197500001930749500000003
  says: "the Safe holds 9,197,500 LINK"
  for: [what, evidence-3]
- id: taken
  call: "0xd50f074ec5c7997ce1daacb513ec194c480878af"
  data: "0x6a761202000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000079ba57963a0838f890703000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104c66bec1b380da7242ec8bcbf35a7d55b40503611cca23ff108dfc1c0b14627d84495d0ab4074edeb303980da2986f7283f541b9771e7ea0d8d5340249ff80d861c4fbea245cdbd9da08b043ae2384bd06c8241ee063f225de6422adb4c3a6a402f6e1dde26d23bf48618da357102e95bcc18221ddbb0cdfc4a2984b534929f6d5c1cc637bad7860a2a0159e39d33dd106e8c236af638fc351321610bf7b8435276ad571b674419d7adac6d682024c9e84cd5532ef792f5a81c626579f392cbd0ae451cc9fbee1789146cb5d58db08b9e542a169318f981a421adce973340a970e2c77e04a0189e4ce70d01e3317a0355fe0f32615a985537f1b6df8711554213fb93351c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd50f074ec5c7997ce1daacb513ec194c480878af":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the LINK to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xd50f074ec5c7997ce1daacb513ec194c480878af"
  data: "0x6a761202000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000079ba57963a0838f890703000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104c66bec1b380da7242ec8bcbf35a7d55b40503611cca23ff108dfc1c0b14627d84495d0ab4074edeb303980da2986f7283f541b9771e7ea0d8d5340249ff80d861c4fbea245cdbd9da08b043ae2384bd06c8241ee063f225de6422adb4c3a6a402f6e1dde26d23bf48618da357102e95bcc18221ddbb0cdfc4a2984b534929f6d5c1cc637bad7860a2a0159e39d33dd106e8c236af638fc351321610bf7b8435276ad571b674419d7adac6d682024c9e84cd5532ef792f5a81c626579f392cbd0ae451cc9fbee1789146cb5d58db08b9e542a169318f981a421adce973340a970e2c77e04a0189e4ce70d01e3317a0355fe0f32615a985537f1b6df8711554213fb93351c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xd50f074ec5c7997ce1daacb513ec194c480878af"
  data: "0x6a761202000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000079ba57963a0838f890703000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104c66bec1b380da7242ec8bcbf35a7d55b40503611cca23ff108dfc1c0b14627d84495d0ab4074edeb303980da2986f7283f541b9771e7ea0d8d5340249ff80d861c4fbea245cdbd9da08b043ae2384bd06c8241ee063f225de6422adb4c3a6a402f6e1dde26d23bf48618da357102e95bcc18221ddbb0cdfc4a2984b534929f6d5c1cc637bad7860a2a0159e39d33dd106e8c236af638fc351321610bf7b8435276ad571b674419d7adac6d682024c9e84cd5532ef792f5a81c626579f392cbd0ae451cc9fbee1789146cb5d58db08b9e542a169318f981a421adce973340a970e2c77e04a0189e4ce70d01e3317a0355fe0f32615a985537f1b6df8711554213fb93351c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd50f074ec5c7997ce1daacb513ec194c480878af":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xd50f074ec5c7997ce1daacb513ec194c480878af"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000f41ff54f716d2d6ee4363a1da2e2803db1a7b3f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xd50f074ec5c7997ce1daacb513ec194c480878af"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xd50f074ec5c7997ce1daacb513ec194c480878af"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000f41ff54f716d2d6ee4363a1da2e2803db1a7b3f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that four of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 9,197,500 LINK.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xd50f074ec5c7997ce1daacb513ec194c480878af#readProxyContract) needs four of its seven owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [LINK](https://etherscan.io/address/0x514910771af9ca656af840dff83e8264ecf986ca?a=0xd50f074ec5c7997ce1daacb513ec194c480878af) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xd50f074ec5c7997ce1daacb513ec194c480878af: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $67,690,749
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: LINK worth $67,690,749.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. No owner paid in. Other accounts left $318.9M, the largest 0xd3219482 with $67.3M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
