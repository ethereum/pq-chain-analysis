---
id: gnosissafe-b8981d01-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xb8981d01a9106585f540016e2059ee5873518ceb"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb8981d01a9106585f540016e2059ee5873518ceb#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 17534615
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
  call: "0xb8981d01a9106585f540016e2059ee5873518ceb"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xb8981d01a9106585f540016e2059ee5873518ceb"
  fn: "getOwners()(address[])"
  is: ["0xcfd49f3db499a19a418f7eafcd1cce8bb013bfa7", "0x955d4cb9a429e1936e82fa70888bcfd3bdd8206f", "0x595188a359f004d6498b6b613067e39d77a7e9fa", "0x338581275adfd50d1682b0dd704308336fe6b83c", "0x640a62aad65bdebd9e17c8522c75be5f651266e6", "0xefa6a1de8adcc05a96acba3a6790a1e444a6d60b"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xcfd49f3db499a19a418f7eafcd1cce8bb013bfa7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x955d4cb9a429e1936e82fa70888bcfd3bdd8206f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x595188a359f004d6498b6b613067e39d77a7e9fa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x338581275adfd50d1682b0dd704308336fe6b83c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x640a62aad65bdebd9e17c8522c75be5f651266e6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xefa6a1de8adcc05a96acba3a6790a1e444a6d60b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xb8981d01a9106585f540016e2059ee5873518ceb"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xb8981d01a9106585f540016e2059ee5873518ceb"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xb8981d01a9106585f540016e2059ee5873518ceb"
  fn: "nonce()(uint256)"
  is: 25
  says: "the Safe has run 25 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xb8981d01a9106585f540016e2059ee5873518ceb"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xb8981d01a9106585f540016e2059ee5873518ceb"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb8981d01a9106585f540016e2059ee5873518ceb"]
  is: 5524597214221
  says: "the Safe holds 5,524,597 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0xb8981d01a9106585f540016e2059ee5873518ceb"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000005064ba78c0d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3c9c4409abd1fb46d0bab8a0e37d86f1977fe1b35f91f989830dfd1f679248cd16030282d995ae1a9d0763e2d3166e86084e97a1a6fbaf93316535c36e53a90ee1c0aeb3cefdc0400f13f57b88edf602ad3ee47be3eee458a020f478b9bdd2c563f66af2f3585481946f966ac2994633903b12a8a6f2edfc84910d4fcb0219272131ccfb0601bab5431b3c6af7d6a6c8a9fc68e2b20e9cab9318df02b944dc7a563b53d4dee56fc22d9f91dca153047cd63d5a6d06788f10ff2665352add53f4210301b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb8981d01a9106585f540016e2059ee5873518ceb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb8981d01a9106585f540016e2059ee5873518ceb"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000005064ba78c0d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3c9c4409abd1fb46d0bab8a0e37d86f1977fe1b35f91f989830dfd1f679248cd16030282d995ae1a9d0763e2d3166e86084e97a1a6fbaf93316535c36e53a90ee1c0aeb3cefdc0400f13f57b88edf602ad3ee47be3eee458a020f478b9bdd2c563f66af2f3585481946f966ac2994633903b12a8a6f2edfc84910d4fcb0219272131ccfb0601bab5431b3c6af7d6a6c8a9fc68e2b20e9cab9318df02b944dc7a563b53d4dee56fc22d9f91dca153047cd63d5a6d06788f10ff2665352add53f4210301b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xb8981d01a9106585f540016e2059ee5873518ceb"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000005064ba78c0d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3c9c4409abd1fb46d0bab8a0e37d86f1977fe1b35f91f989830dfd1f679248cd16030282d995ae1a9d0763e2d3166e86084e97a1a6fbaf93316535c36e53a90ee1c0aeb3cefdc0400f13f57b88edf602ad3ee47be3eee458a020f478b9bdd2c563f66af2f3585481946f966ac2994633903b12a8a6f2edfc84910d4fcb0219272131ccfb0601bab5431b3c6af7d6a6c8a9fc68e2b20e9cab9318df02b944dc7a563b53d4dee56fc22d9f91dca153047cd63d5a6d06788f10ff2665352add53f4210301b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb8981d01a9106585f540016e2059ee5873518ceb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xb8981d01a9106585f540016e2059ee5873518ceb"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfd49f3db499a19a418f7eafcd1cce8bb013bfa7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb8981d01a9106585f540016e2059ee5873518ceb"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xb8981d01a9106585f540016e2059ee5873518ceb"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfd49f3db499a19a418f7eafcd1cce8bb013bfa7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb8981d01a9106585f540016e2059ee5873518ceb"]
  is: 8302858445195
  says: "the Safe holds 8,302,858 USDT"
  for: [what, notes]
- id: taken-2
  call: "0xb8981d01a9106585f540016e2059ee5873518ceb"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000000000000078d28eda18b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3628e75d653ce4106d03595a8a9b8bd307ff31e96e7e5870fa77252483ac9b81305d78de3576f97181c7b9fb4837ef843aa0e13d39f12bbf84711a82a0bcd3acb1c275ee8034788655d1104816e2fdd162310371aaa25889e82a1d884fcc633068166b52400904546c448f8d9a060220cbe267e628b5530409598ea341c977e945e1b8edba69ce6e6b5bb643aa1ff24349598a59026469ba6d40483844f0a3850814c126280de14f3992711c4e4458d903b252b784503aaa597410872c9b75ad8435f1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb8981d01a9106585f540016e2059ee5873518ceb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 8,302,858 USDT to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb8981d01a9106585f540016e2059ee5873518ceb"]
  is: 4404315848
  says: "the Safe holds 44.04 WBTC"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Three test owner keys send all 5,524,597 aEthUSDC at the block; the real Safe refuses it, one key fewer fails, and no module or guard is set."
  claims: "bc7e88e8e125826b0bb7b9b83ffcb41e26cef4137bfcb35a02627b1901ce9328"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: New holds-1, holds-3 and taken-2 (8,302,858 USDT) pass; the front now ranks USDT $8.3M, aEthUSDC $5.5M, WBTC $2.1M (stETH $1.6M below), fixing the old omission; value $12.0M fits; mixed, MEDIUM."
  claims: "fc54ff4e5aa77474289691581ea7f743360708886af7cbd564f4350f4e24b5c5"
related: []
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 8,302,858 USDT, 5,524,597 aEthUSDC and 44.04 WBTC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xb8981d01a9106585f540016e2059ee5873518ceb#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0xb8981d01a9106585f540016e2059ee5873518ceb) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xb8981d01a9106585f540016e2059ee5873518ceb: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 4 priced tokens = $17,534,615, of it $5,523,166 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 8,302,858 USDT ($8.3M), 5,524,597 aEthUSDC ($5.5M), 44.04 WBTC ($2.1M), 1,050 stETH ($1.6M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. The owners' accounts paid in $5.4M and took out $6.2M, $5.0M of it in BUSD. So the owners' side has nothing left. Other accounts left $28.0M, the largest 0xbe091276 with $11.8M, and nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: read and confirmed for #6709.
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` left open and the card back to a candidate: the first count had missed tokens the Safe paid back (BUSD), and the owners' side has nothing left (#6921).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
