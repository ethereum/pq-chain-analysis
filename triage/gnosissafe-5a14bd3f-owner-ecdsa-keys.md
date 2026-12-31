---
id: gnosissafe-5a14bd3f-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can take the money of this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 725543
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
  call: "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"
  fn: "getOwners()(address[])"
  is: ["0x5f3b9b7ce9f1922bcc449074a83fe2187c405acc", "0xadde18968ed03080262defd572e7a9c6b0f05a05", "0x8e0a538081ba1d7f41b7c594f0a2afe7ae558494", "0x5082d698b9782d5f8cb4958685f7c410a4d6fdc9", "0x746d6a9f789999799ae7f5d62aa70422f86826b6"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x5f3b9b7ce9f1922bcc449074a83fe2187c405acc"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xadde18968ed03080262defd572e7a9c6b0f05a05"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x8e0a538081ba1d7f41b7c594f0a2afe7ae558494"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x5082d698b9782d5f8cb4958685f7c410a4d6fdc9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x746d6a9f789999799ae7f5d62aa70422f86826b6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"
  fn: "nonce()(uint256)"
  is: 1245
  says: "the Safe has run 1,245 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"]
  is: 4270843134421
  says: "the Safe holds 4,270,843 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003e2621681d50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c36eb6c2a04a61e0e50d4969937a55377e770024a23ed869eb6a4e9d12efde2596264c0d6cc08e8bc392f00499b6feec3a5cb5203db7e658f240b362b4def6287c1ce74fd0feed7fa3eee206aafb28ff237829b6be50fe58edfbaaedbae94a6dca081d3a0cce752f678bd349cda797c5eea3642eefc10a31109f6c8542456ce4a46b1cb329a29e43b7521f5ae73c97460a49edca7c1585915c9ee2612f99bcbdddd96017e52e4e4dae84c339e5800ff1c7aecd54052556a1f2c012391941b27562172d1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003e2621681d50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c36eb6c2a04a61e0e50d4969937a55377e770024a23ed869eb6a4e9d12efde2596264c0d6cc08e8bc392f00499b6feec3a5cb5203db7e658f240b362b4def6287c1ce74fd0feed7fa3eee206aafb28ff237829b6be50fe58edfbaaedbae94a6dca081d3a0cce752f678bd349cda797c5eea3642eefc10a31109f6c8542456ce4a46b1cb329a29e43b7521f5ae73c97460a49edca7c1585915c9ee2612f99bcbdddd96017e52e4e4dae84c339e5800ff1c7aecd54052556a1f2c012391941b27562172d1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003e2621681d50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c36eb6c2a04a61e0e50d4969937a55377e770024a23ed869eb6a4e9d12efde2596264c0d6cc08e8bc392f00499b6feec3a5cb5203db7e658f240b362b4def6287c1ce74fd0feed7fa3eee206aafb28ff237829b6be50fe58edfbaaedbae94a6dca081d3a0cce752f678bd349cda797c5eea3642eefc10a31109f6c8542456ce4a46b1cb329a29e43b7521f5ae73c97460a49edca7c1585915c9ee2612f99bcbdddd96017e52e4e4dae84c339e5800ff1c7aecd54052556a1f2c012391941b27562172d1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005f3b9b7ce9f1922bcc449074a83fe2187c405acc000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005f3b9b7ce9f1922bcc449074a83fe2187c405acc000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"]
  is: [266106119976743, 168996618650113, 46549338531048, 8500, 8100, 1338430341310739044]
  says: "Aave counts $2.7M of this Safe's deposits and $1.7M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"]
  is: 5560009511
  says: "the Safe holds 55.60 aEthWBTC"
  for: [what, notes]
- id: taken-2
  call: "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000000000000000052d9c0c90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c391781b01eaa403e3755b7adda329c0c4183c702c1f04854763c40003975254275449c0bcac75717300b31af54edb39c0ad5e1f9cd4be21f0d2de581b038c50541cea0523a4c18fb2c76e14ae3548ff9790238e0809b348f80949165681b2564c8540d819a5e1d2d237bacc636fb007826ed9d7bb6269f120b53e82582f4114a8821bac74395ee7ade719d1ae10e91668a8f09f61dccc152ba3a5ba3b9ea4e3b3b7880f3bbc7d994f5f64e09cc7a9c87b41fe25791efe1da103b39dfb4bef5971e9971b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send 13.90 aEthWBTC to a stranger"
  for: [what, notes]
- id: holds-note-1
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"]
  is: 326020008397722633041
  says: "the Safe holds 326 stETH"
  for: [notes]
- id: holds-note-2
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"]
  is: 134812533597
  says: "the Safe holds 134,813 USDT"
  for: [notes]
- id: holds-note-3
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"]
  is: 60139761265356621861
  says: "the Safe holds 60.14 ETH"
  for: [notes]
- id: signer-funded
  tx: "0x1ca91dc86a0f21324aba7ff66f0881f3c964e48b412e88d06daec88bcfb8f3fe"
  to: "0xa26083f4f206a5b5b285349e9a8b7a84647176f2"
  ok: true
  says: "Safe 0xa26083f4 sent owner 0x5082d698 3 ETH in block 13,347,579"
  for: [notes, whose]
- id: signer-ran
  tx: "0xc50909aeb353b077805ab31ec70917743bdf29c5e049a5b86f15e504ba170c00"
  to: "0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26"
  ok: true
  says: "that owner first ran this Safe in block 14,324,778"
  for: [notes, whose]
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

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take what it holds, above all 4,270,843 aEthUSDC and 55.60 aEthWBTC, less the $1.7M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26#readProxyContract) needs three of its five owners; one of them carries an EIP-7702 delegation.
- In a simulation, three test keys in the owners' places make the Safe send all its [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x5a14bd3f2bf84c3690d653f1d40cfb7a8a9b3c26: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 60.14 ETH + 4 priced tokens = $725,543
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 4,270,843 aEthUSDC ($4.3M), 55.60 aEthWBTC ($2.7M), 326 stETH ($0.5M), 134,813 USDT ($0.1M), 60.14 ETH ($92k). It owes $1.7M to Aave. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $2.7M of deposits against $1.7M of debt, so $1.0M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here beyond the checks. Safe 0xa26083f4 left $21.7M, about two fifths of what others left. It had sent owner 0x5082d698 3.0 of the 3.9 ETH that owner had received when it first ran this Safe; the owner has run it 446 times since, and later got more ETH from others. Such a payer counts as an owner (census rulings on #6709 and #6753). Services paid in much of the rest, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2026-12-31: `whose` set to mixed: a payer funded a signer who then ran the Safe (#6715).
