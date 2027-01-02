---
id: gnosissafe-e7283ac7-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe7283ac7ca9fcac73ae9b4413de54a82cb184247#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2006774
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
  call: "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"
  fn: "getOwners()(address[])"
  is: ["0xc9f4eff328716452bc06f6f712e7a34ae3bcf129", "0x94565049154cb77b16890d0a41831b52d5354b58", "0x49b11fd33c85ecbd50b0c25f0d388d06583005b2", "0x9e596d1a351b24c257b6f1eed06fefab378b4611", "0xc227b8ad1db0acbb7e05ac558d5495998464ef95"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc9f4eff328716452bc06f6f712e7a34ae3bcf129"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x94565049154cb77b16890d0a41831b52d5354b58"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x49b11fd33c85ecbd50b0c25f0d388d06583005b2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x9e596d1a351b24c257b6f1eed06fefab378b4611"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xc227b8ad1db0acbb7e05ac558d5495998464ef95"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"
  fn: "nonce()(uint256)"
  is: 23
  says: "the Safe has run 23 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xc21b08c16458202593d4d9b26b9984ee67b38bbd"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"]
  is: 980475308471207054038753
  says: "the Safe holds 980,475 senPYUSDPRIMEv2"
  for: [what, evidence-3]
- id: taken
  call: "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"
  data: "0x6a761202000000000000000000000000c21b08c16458202593d4d9b26b9984ee67b38bbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000cf9fac4821bd82f056e10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c374770859a54d2e397751ad9042a125e397e38f96d34440b09d92530989f2c3172f4ba1d1b3e68346e8b612a55b8d146430f0cffdb1bcec08cc88424ab8e2b1551b9bc83756df832d35d27bdef0e8a0d0e098b4173db91e612f7b38b7e0bb97a9c66f4dbbd6c1edd7b81d6f7924f565ee4f6015403fa2630a29f5c306aec2e9bee41b1e5edb7b3c6d375dd29f9d7bf83ce327d12def74749729af8b69a09b1cf3d2a56c940dde9212079f3ab57083320909fd1643c054749bb9e80fc13448a5d66efe1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the senPYUSDPRIMEv2 to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"
  data: "0x6a761202000000000000000000000000c21b08c16458202593d4d9b26b9984ee67b38bbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000cf9fac4821bd82f056e10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c374770859a54d2e397751ad9042a125e397e38f96d34440b09d92530989f2c3172f4ba1d1b3e68346e8b612a55b8d146430f0cffdb1bcec08cc88424ab8e2b1551b9bc83756df832d35d27bdef0e8a0d0e098b4173db91e612f7b38b7e0bb97a9c66f4dbbd6c1edd7b81d6f7924f565ee4f6015403fa2630a29f5c306aec2e9bee41b1e5edb7b3c6d375dd29f9d7bf83ce327d12def74749729af8b69a09b1cf3d2a56c940dde9212079f3ab57083320909fd1643c054749bb9e80fc13448a5d66efe1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"
  data: "0x6a761202000000000000000000000000c21b08c16458202593d4d9b26b9984ee67b38bbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000cf9fac4821bd82f056e10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c374770859a54d2e397751ad9042a125e397e38f96d34440b09d92530989f2c3172f4ba1d1b3e68346e8b612a55b8d146430f0cffdb1bcec08cc88424ab8e2b1551b9bc83756df832d35d27bdef0e8a0d0e098b4173db91e612f7b38b7e0bb97a9c66f4dbbd6c1edd7b81d6f7924f565ee4f6015403fa2630a29f5c306aec2e9bee41b1e5edb7b3c6d375dd29f9d7bf83ce327d12def74749729af8b69a09b1cf3d2a56c940dde9212079f3ab57083320909fd1643c054749bb9e80fc13448a5d66efe1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c9f4eff328716452bc06f6f712e7a34ae3bcf129000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c9f4eff328716452bc06f6f712e7a34ae3bcf129000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0x9ebf0c19bf7dfe859820cc09e846114b53814e52"
  fn: "getUserSuppliedAssets(uint256,address)(uint256)"
  args: [0, "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"]
  is: 3405342931720046927878980
  says: "the Safe has 3,405,343 RLUSD in Aave v4"
  for: [what, notes]
- id: taken-2
  call: "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"
  data: "0x6a7612020000000000000000000000009ebf0c19bf7dfe859820cc09e846114b53814e520000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000640ad58d2f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002d11c029e8745f0f71b44000000000000000000000000e7283ac7ca9fcac73ae9b4413de54a82cb1842470000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c367ab9194c5766e306c33b670788052e170849927c148d94d69264980f56f6f045387661f9557b606b43a29017419b10096784b74414f7afa4a43ec58aa12121f1b501ccac870d27910903a01651368a475bcaec83c29acdd69b8140e5445e607b952112bceacc089e591637a10fca7b99800e45fd35da1b30afad17cc39a1e46fc1ce8fe9c4ffd3825dce03a3a8b11c76ab82e89f4fd2d9b167921e284641600538b020b3b99ff32896e99f37340078cd7f7cd23bdc4c58c18d502fb15f592bdf9101c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe7283ac7ca9fcac73ae9b4413de54a82cb184247":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also take 3,405,343 RLUSD out of Aave v4"
  for: [what, notes]
- id: holds-note-1
  call: "0xc43c6bfeda065fe2c4c11765bf838789bd0bb5de"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe7283ac7ca9fcac73ae9b4413de54a82cb184247"]
  is: 1501373566964788639615283
  says: "the Safe holds 1,501,374 RED"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 3,405,343 RLUSD in Aave v4 and 980,475 senPYUSDPRIMEv2.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xe7283ac7ca9fcac73ae9b4413de54a82cb184247#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [senPYUSDPRIMEv2](https://etherscan.io/address/0xc21b08c16458202593d4d9b26b9984ee67b38bbd?a=0xe7283ac7ca9fcac73ae9b4413de54a82cb184247) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xe7283ac7ca9fcac73ae9b4413de54a82cb184247: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.33 ETH + 0 priced tokens = $2,006,774, of it $2,006,267 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 3,405,343 RLUSD in Aave v4 ($3.4M), 980,475 senPYUSDPRIMEv2 ($2.0M), 1,501,374 RED ($0.1M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
