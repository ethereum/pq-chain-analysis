---
id: gnosissafe-3c98d617-owner-ecdsa-keys
format: 2
title: "Three forged owner keys control this 3-of-7 Safe, whose USDT is blocked"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys control it, while its USDT is blocked; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3024399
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
  call: "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb"
  fn: "getOwners()(address[])"
  is: ["0x34e85d64ad51df523e3b619de8b98aa00bae6b03", "0xe4691fcb986252b353a5c56f8144bd867fb333fb", "0xf489bd7bc0589ae10c6dd7f39eb429f3aace746e", "0x6c3cf1466095452119a01298022c16274144f737", "0xf4d7d52975a5d9d629668a063290c50bb2a429ce", "0x5360452d114eb47415d4ce62972ecc7f29d6a7f1", "0x8a1203c7fec8a3b0beb827084ad0b8ce9b2cfa94"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x34e85d64ad51df523e3b619de8b98aa00bae6b03"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xe4691fcb986252b353a5c56f8144bd867fb333fb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf489bd7bc0589ae10c6dd7f39eb429f3aace746e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x6c3cf1466095452119a01298022c16274144f737"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xf4d7d52975a5d9d629668a063290c50bb2a429ce"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x5360452d114eb47415d4ce62972ecc7f29d6a7f1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x8a1203c7fec8a3b0beb827084ad0b8ce9b2cfa94"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb"
  fn: "nonce()(uint256)"
  is: 86
  says: "the Safe has run 86 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: usdt-blocked
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "isBlackListed(address)(bool)"
  args: ["0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb"]
  is: true
  says: "Tether has blocked this address, so its USDT cannot move"
  for: [what, justification, notes]
- id: stuck
  call: "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002c0dedcf9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c30f8d5e07ee594723eafa361a7b6e7d836cdc164acb83553a266e3a7a7c14dbb45600b9a236b9d3e71d8f6f1ee8dadec9fe7697dc35a818ec9a65bf1fb290daf91b1617c74ddafc14c699706b844bb998722d893977bbbfafd0608a213043bb32c004e67619e9069ad5f6051fa575edb7cb336b7e872f7ed07f47b91159dba23d781c0b81df82bc7d2fc4479cd84ddd3a9260289c7c2ce43db35a2fe1febf04a7f4ef09079d24bf76cc593eb6e057281c20e8ea2121bb3c696cca23c50ec645f786891c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "while it is blocked, forged owner keys cannot send the USDT either"
  for: [what, evidence-3, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb"]
  is: 3027396000000
  says: "the Safe holds 3,027,396 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002c0dedcf9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c30f8d5e07ee594723eafa361a7b6e7d836cdc164acb83553a266e3a7a7c14dbb45600b9a236b9d3e71d8f6f1ee8dadec9fe7697dc35a818ec9a65bf1fb290daf91b1617c74ddafc14c699706b844bb998722d893977bbbfafd0608a213043bb32c004e67619e9069ad5f6051fa575edb7cb336b7e872f7ed07f47b91159dba23d781c0b81df82bc7d2fc4479cd84ddd3a9260289c7c2ce43db35a2fe1febf04a7f4ef09079d24bf76cc593eb6e057281c20e8ea2121bb3c696cca23c50ec645f786891c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0xdac17f958d2ee523a2206206994597c13d831ec7":
      stateDiff:
        "0x5cc0ba827e7183c008d30e2d3709c2d42bf709b9dd870cc40ead91f3930b6211": "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send (with the block lifted) all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002c0dedcf9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c30f8d5e07ee594723eafa361a7b6e7d836cdc164acb83553a266e3a7a7c14dbb45600b9a236b9d3e71d8f6f1ee8dadec9fe7697dc35a818ec9a65bf1fb290daf91b1617c74ddafc14c699706b844bb998722d893977bbbfafd0608a213043bb32c004e67619e9069ad5f6051fa575edb7cb336b7e872f7ed07f47b91159dba23d781c0b81df82bc7d2fc4479cd84ddd3a9260289c7c2ce43db35a2fe1febf04a7f4ef09079d24bf76cc593eb6e057281c20e8ea2121bb3c696cca23c50ec645f786891c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002c0dedcf9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c30f8d5e07ee594723eafa361a7b6e7d836cdc164acb83553a266e3a7a7c14dbb45600b9a236b9d3e71d8f6f1ee8dadec9fe7697dc35a818ec9a65bf1fb290daf91b1617c74ddafc14c699706b844bb998722d893977bbbfafd0608a213043bb32c004e67619e9069ad5f6051fa575edb7cb336b7e872f7ed07f47b91159dba23d781c0b81df82bc7d2fc4479cd84ddd3a9260289c7c2ce43db35a2fe1febf04a7f4ef09079d24bf76cc593eb6e057281c20e8ea2121bb3c696cca23c50ec645f786891c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0xdac17f958d2ee523a2206206994597c13d831ec7":
      stateDiff:
        "0x5cc0ba827e7183c008d30e2d3709c2d42bf709b9dd870cc40ead91f3930b6211": "0x0000000000000000000000000000000000000000000000000000000000000000"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000034e85d64ad51df523e3b619de8b98aa00bae6b03000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000034e85d64ad51df523e3b619de8b98aa00bae6b03000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/4eee9b7cb2d80da668f874b1b9c76323cf2d82eb/safe-cards/whose/group-46d3-6.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe obeys three of its seven owners, all ECDSA keys. A quantum attacker who derives three of them controls it. It holds above all 3,027,396 USDT, which Tether has blocked: they can't move today, but can once Tether lifts that.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb#readProxyContract) needs three of its seven owners, none with code.
- In a simulation, three test keys in the owners' places can't move the [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb) while it is blocked; with the block lifted they send all of it to a stranger.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x3c98d617db017f51c6a73a13e80e1fe14cd1d8eb: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $3,024,399
- No module and no guard at the block, so no other key set moves the money.
- Tether has blocked this Safe (check usdt-blocked). Its USDT, worth $3.0M, can't be moved by anyone who holds its keys until Tether lifts that. It holds next to nothing else.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDT $3.0M; $3.0M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list, and lifts the issuer's block for the run called taken, and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Three owners paid in $17.4M and took out $22.3M, 0x6c3cf146 the most. One former owner counts as owner. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x04294ca5 ($4.3M), 0x84cb986d ($3.8M), 0xeafc01e0 ($3.4M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
