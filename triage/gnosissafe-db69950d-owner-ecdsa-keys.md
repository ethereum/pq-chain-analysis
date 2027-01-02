---
id: gnosissafe-db69950d-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xdb69950d60358e321f4022073a5224ed1c460582"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdb69950d60358e321f4022073a5224ed1c460582#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5693159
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
  call: "0xdb69950d60358e321f4022073a5224ed1c460582"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xdb69950d60358e321f4022073a5224ed1c460582"
  fn: "getOwners()(address[])"
  is: ["0xeff25eb5c04fd7ac78376746bc310a07165838e2", "0x1fd65c136c6c7b2bbdb2e589590e7bed9f90d046", "0x85415b897413ab77afba61ac54559abb89a7950e", "0x65aea17b3f9fe30fc83e814931c63cd4c1940e65", "0xeb3b12a36efe2c50e3ef4a013039bdd249a76ef7", "0xf21ed5ecdb6c883964d4998f181bb5c36796d825"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xeff25eb5c04fd7ac78376746bc310a07165838e2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x1fd65c136c6c7b2bbdb2e589590e7bed9f90d046"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x85415b897413ab77afba61ac54559abb89a7950e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x65aea17b3f9fe30fc83e814931c63cd4c1940e65"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xeb3b12a36efe2c50e3ef4a013039bdd249a76ef7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xf21ed5ecdb6c883964d4998f181bb5c36796d825"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xdb69950d60358e321f4022073a5224ed1c460582"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xdb69950d60358e321f4022073a5224ed1c460582"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xdb69950d60358e321f4022073a5224ed1c460582"
  fn: "nonce()(uint256)"
  is: 26
  says: "the Safe has run 26 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xdb69950d60358e321f4022073a5224ed1c460582"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xdb69950d60358e321f4022073a5224ed1c460582"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdb69950d60358e321f4022073a5224ed1c460582"]
  is: 2530360311275
  says: "the Safe holds 2,530,360 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0xdb69950d60358e321f4022073a5224ed1c460582"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000024d253a3deb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010464758b24f972e990cdca02a9d3785ab710bb9ac319822c1364afa66f5c8d62d649e49603481148f5e61a385b7f97f2a86e60a2de68be7299604a5de8a0312c421bd6db23415b2febaf1ca5aa4bd7492a460de8139a7dc3eb8866001ae8c9f4484747d69d5f71c8f3c784b8440364a364f4532830df5cbfa5cd3afe9d37a7bc22ca1c487f653c2065c31d953e561d2648bb694a3f10751236a0949a79e47c876af561460db84c0325bc2b3503b3cb3f4221c324d73b89e00ed341de817f653cd7745f1c636ba4f6e9d2573e8a79e89ec9ca7c9147ea8bada52d3414d059f7ce1ec64e51674266df15df3e5b1e0c70600e97d5912208935ace1b0559e10d0069998e082e1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdb69950d60358e321f4022073a5224ed1c460582":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xdb69950d60358e321f4022073a5224ed1c460582"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000024d253a3deb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010464758b24f972e990cdca02a9d3785ab710bb9ac319822c1364afa66f5c8d62d649e49603481148f5e61a385b7f97f2a86e60a2de68be7299604a5de8a0312c421bd6db23415b2febaf1ca5aa4bd7492a460de8139a7dc3eb8866001ae8c9f4484747d69d5f71c8f3c784b8440364a364f4532830df5cbfa5cd3afe9d37a7bc22ca1c487f653c2065c31d953e561d2648bb694a3f10751236a0949a79e47c876af561460db84c0325bc2b3503b3cb3f4221c324d73b89e00ed341de817f653cd7745f1c636ba4f6e9d2573e8a79e89ec9ca7c9147ea8bada52d3414d059f7ce1ec64e51674266df15df3e5b1e0c70600e97d5912208935ace1b0559e10d0069998e082e1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xdb69950d60358e321f4022073a5224ed1c460582"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000024d253a3deb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010464758b24f972e990cdca02a9d3785ab710bb9ac319822c1364afa66f5c8d62d649e49603481148f5e61a385b7f97f2a86e60a2de68be7299604a5de8a0312c421bd6db23415b2febaf1ca5aa4bd7492a460de8139a7dc3eb8866001ae8c9f4484747d69d5f71c8f3c784b8440364a364f4532830df5cbfa5cd3afe9d37a7bc22ca1c487f653c2065c31d953e561d2648bb694a3f10751236a0949a79e47c876af561460db84c0325bc2b3503b3cb3f4221c324d73b89e00ed341de817f653cd7745f1c636ba4f6e9d2573e8a79e89ec9ca7c9147ea8bada52d3414d059f7ce1ec64e51674266df15df3e5b1e0c70600e97d5912208935ace1b0559e10d0069998e082e1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdb69950d60358e321f4022073a5224ed1c460582":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xdb69950d60358e321f4022073a5224ed1c460582"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000eff25eb5c04fd7ac78376746bc310a07165838e2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xdb69950d60358e321f4022073a5224ed1c460582"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xdb69950d60358e321f4022073a5224ed1c460582"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000eff25eb5c04fd7ac78376746bc310a07165838e2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdb69950d60358e321f4022073a5224ed1c460582"]
  is: 2066581243355
  says: "the Safe holds 2,066,581 aEthUSDT"
  for: [what, notes]
- id: taken-2
  call: "0xdb69950d60358e321f4022073a5224ed1c460582"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000000000001e129d745db000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104631569eb43bde45b0ec3c621d1aa6ca80768e758130daefb4083d8a54cb2ad6d50a0b74c210c634bc6996a29ad0bc75ddaf27a3613730691da43773b8a04fdd61b5520fb2a9e241562c65ac5077e1eb9ecd5a3f768fcbf7ea902427daed086003437fbf216e06425503c92c61f5759955c2dc694a41d6ebef2c97897b8959d91b71b9d2e29f48f82be1e501ef17267f1c1f2e062b2a61ce39b3953d38fd5270776cc64f3bc8f0b84f74cdde94187d17d755a36dbeb897ca3e95ad3ca481aa634b4c51b309b0975f18f52346ed8a7d7b289ceb8f3e21485c77b2a9aae6368eedbab091249437d4da3a63bd371c511ecb99459d52690d00258b70047e37b25633ecf59a41b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdb69950d60358e321f4022073a5224ed1c460582":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 2,066,581 aEthUSDT to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdb69950d60358e321f4022073a5224ed1c460582"]
  is: 1100000000199
  says: "the Safe holds 1,100,000 USDT"
  for: [what, notes]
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

This Safe runs any transaction that four of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 2,530,360 aEthUSDC, 2,066,581 aEthUSDT and 1,100,000 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xdb69950d60358e321f4022073a5224ed1c460582#readProxyContract) needs four of its six owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0xdb69950d60358e321f4022073a5224ed1c460582) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xdb69950d60358e321f4022073a5224ed1c460582: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 3 priced tokens = $5,693,159, of it $4,594,240 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 2,530,360 aEthUSDC ($2.5M), 2,066,581 aEthUSDT ($2.1M), 1,100,000 USDT ($1.1M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
