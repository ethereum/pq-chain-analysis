---
id: gnosissafe-245cc372-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-8 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x245cc372c84b3645bf0ffe6538620b04a217988b#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1087664
  whose:
  basis: held
activity:
  txs_90d: 31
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
  call: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  fn: "getOwners()(address[])"
  is: ["0xb7eb90494b0312407afb40f2b5f203a038e9d1e8", "0x680ff9bd827abe38212fc7d447fb8545eea47ff3", "0xf0be8f756389c2d22dd644cc9a3c979f568f3454", "0x746c8c5edb4f568f3d88e3db2adefe0dfe9a1c02", "0x7f7500fe67f6992549376ed9c89360a236468508", "0xcb4524b63f2c532ff52fcbbbcd3c137d32c1d966", "0xd8eb6d9b93b6cbb39abf62b719bbcccd2b16f56b", "0x131bd1a2827cceb2945b2e3b91ee1bf736ccbf80"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xb7eb90494b0312407afb40f2b5f203a038e9d1e8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x680ff9bd827abe38212fc7d447fb8545eea47ff3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf0be8f756389c2d22dd644cc9a3c979f568f3454"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x746c8c5edb4f568f3d88e3db2adefe0dfe9a1c02"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x7f7500fe67f6992549376ed9c89360a236468508"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xcb4524b63f2c532ff52fcbbbcd3c137d32c1d966"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xd8eb6d9b93b6cbb39abf62b719bbcccd2b16f56b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x131bd1a2827cceb2945b2e3b91ee1bf736ccbf80"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  fn: "nonce()(uint256)"
  is: 2020
  says: "the Safe has run 2,020 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x64aa3364f17a4d01c6f1751fd97c2bd3d7e7f1d5"
  fn: "balanceOf(address)(uint256)"
  args: ["0x245cc372c84b3645bf0ffe6538620b04a217988b"]
  is: 3735961734760505
  says: "the Safe holds 3,735,962 OHM"
  for: [what, evidence-3]
- id: taken
  call: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  data: "0x6a76120200000000000000000000000064aa3364f17a4d01c6f1751fd97c2bd3d7e7f1d50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000d45d6601848390000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001049aca196ddfd505288f66c2beaa1099f9d0630362b4474fbbaa248a70990f331b07230ec74bb518b6a1ad6ef5f72d6b1ce7048af7535802fdb883c189db727ec31cdbca570a7b6c19b819fa5463249f2a1ecbafca037ea2ada8204bfcdf016430a62dde3efecd26b0ae98f9b0b1fa374426b2d2dc10bd021f1b9187b3ac5756aad51b6f076a68f44375f731e01bcb210d8f100d4945d9c327312d0f96b31a8a4e29a70c3dee3cb66c26d8c55b2f8ebf37bbd1afd7c15936f39464103bee1a90edcca01bdc618271c1bb0d9cb5011e99ca00802aac13089cebbd544e3fdf38ac057192687eabee3f157346f1c44a59fac8e11559c04fe4c43296c93eb37490093de9f9d21b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x245cc372c84b3645bf0ffe6538620b04a217988b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the OHM to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  data: "0x6a76120200000000000000000000000064aa3364f17a4d01c6f1751fd97c2bd3d7e7f1d50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000d45d6601848390000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001049aca196ddfd505288f66c2beaa1099f9d0630362b4474fbbaa248a70990f331b07230ec74bb518b6a1ad6ef5f72d6b1ce7048af7535802fdb883c189db727ec31cdbca570a7b6c19b819fa5463249f2a1ecbafca037ea2ada8204bfcdf016430a62dde3efecd26b0ae98f9b0b1fa374426b2d2dc10bd021f1b9187b3ac5756aad51b6f076a68f44375f731e01bcb210d8f100d4945d9c327312d0f96b31a8a4e29a70c3dee3cb66c26d8c55b2f8ebf37bbd1afd7c15936f39464103bee1a90edcca01bdc618271c1bb0d9cb5011e99ca00802aac13089cebbd544e3fdf38ac057192687eabee3f157346f1c44a59fac8e11559c04fe4c43296c93eb37490093de9f9d21b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  data: "0x6a76120200000000000000000000000064aa3364f17a4d01c6f1751fd97c2bd3d7e7f1d50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000d45d6601848390000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001049aca196ddfd505288f66c2beaa1099f9d0630362b4474fbbaa248a70990f331b07230ec74bb518b6a1ad6ef5f72d6b1ce7048af7535802fdb883c189db727ec31cdbca570a7b6c19b819fa5463249f2a1ecbafca037ea2ada8204bfcdf016430a62dde3efecd26b0ae98f9b0b1fa374426b2d2dc10bd021f1b9187b3ac5756aad51b6f076a68f44375f731e01bcb210d8f100d4945d9c327312d0f96b31a8a4e29a70c3dee3cb66c26d8c55b2f8ebf37bbd1afd7c15936f39464103bee1a90edcca01bdc618271c1bb0d9cb5011e99ca00802aac13089cebbd544e3fdf38ac057192687eabee3f157346f1c44a59fac8e11559c04fe4c43296c93eb37490093de9f9d21b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x245cc372c84b3645bf0ffe6538620b04a217988b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b7eb90494b0312407afb40f2b5f203a038e9d1e8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b7eb90494b0312407afb40f2b5f203a038e9d1e8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xc36442b4a4522e871399cd717abdd847ab11fe88"
  fn: "ownerOf(uint256)(address)"
  args: [954195]
  is: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  says: "the Safe owns Uniswap position 954195, its largest"
  for: [what, notes]
- id: taken-2
  call: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  data: "0x6a761202000000000000000000000000c36442b4a4522e871399cd717abdd847ab11fe880000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000006423b872dd000000000000000000000000245cc372c84b3645bf0ffe6538620b04a217988b000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000000000000000000e8f53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104224dae60751441572abdb6f830fa0de8d04f4cdea09dbda6da693ccfeae545aa3bf04d8d60a29d37b84ac85db8775716e913fbe35c43a96c4768340f38ffe8601c040ea58e3cbe344f06fda48fda32b214b66c05f9c11b902bb89f13b11f5f45c53c62aff3f8b7c5d4e49ccef1f2664b08319f255cfae4a2eabb609ee319ef7fd01bcb1cd63e64d7808a04c705375b81d5712f9b6fe45b1e895bd3d0e1984e1d342227533e1789c04627a222104d55b7b5773af30c65a4579717fb4b0940a43271591b67584347f31ee5ba36ce3f0e102543f9cfaedd88ea34ae2a58720ea30d6cf3e9749a388f52b0abbbf6d5d891e55126d27e154467e7ec56045e5c398045717db81b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x245cc372c84b3645bf0ffe6538620b04a217988b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send its Uniswap position 954195 to a stranger"
  for: [what, notes]
- id: position-954195
  call: "0xc36442b4a4522e871399cd717abdd847ab11fe88"
  data: "0x0c49ccbe00000000000000000000000000000000000000000000000000000000000e8f53000000000000000000000000000000000000000000000003cd5bb0ef46baf3eb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400"
  from: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  is: "0x000000000000000000000000000000000000000000000000000207ede7a96a4b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the Safe can take 571,668 OHM out of its Uniswap position 954195"
  for: [what, notes]
- id: position-562564
  call: "0xc36442b4a4522e871399cd717abdd847ab11fe88"
  data: "0x0c49ccbe000000000000000000000000000000000000000000000000000000000008958400000000000000000000000000000000000000000000000004ce809207b05cc3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400"
  from: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  is: "0x00000000000000000000000000000000000000000000000000006ad9ef7643a90000000000000000000000000000000000000000000000375a7e2fd83cf2acbf"
  says: "the Safe can take 117,484 OHM and 1,021 WETH out of its Uniswap position 562564"
  for: [what, notes]
- id: position-1414398
  call: "0xc36442b4a4522e871399cd717abdd847ab11fe88"
  data: "0x0c49ccbe00000000000000000000000000000000000000000000000000000000001594fe000000000000000000000000000000000000000000000000e9ea8e0213456faa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400"
  from: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  is: "0x000000000000000000000000000000000000000000000000000008fe333b5e8d000000000000000000000000000000000000000000001287613735acc1d869e6"
  says: "the Safe can take 9,888 OHM and 87,500 sUSDe out of its Uniswap position 1414398"
  for: [what, notes]
- id: position-1327814
  call: "0xc36442b4a4522e871399cd717abdd847ab11fe88"
  data: "0x0c49ccbe00000000000000000000000000000000000000000000000000000000001442c600000000000000000000000000000000000000000000000000d377ea85bf78f1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400"
  from: "0x245cc372c84b3645bf0ffe6538620b04a217988b"
  is: "0x00000000000000000000000000000000000000000000000000000125478c71cf00000000000000000000000000000000000000000000000172c67d3847dd95fe"
  says: "the Safe can take 1,260 OHM and 26.7 WETH out of its Uniswap position 1327814"
  for: [what, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: eip-8151-impact
  who: Claude (source of 1.3.0 read, two real transactions replayed four ways; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-12
reviews:
- who: r-245cc372, the row's refuter
  date: 2026-11-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: claude-main, the reader who settled the row (also its author)
  date: 2026-11-22
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: A Safe 1.3.0 proxy, 4 of 8 owners, none with code, no module; about 1.37M USD at the address (the
    first study''s 58.2M was not this address''s own). MEDIUM, PQ-12: four forged owner keys move everything; owners
    can be swapped for signer contracts answering the legacy isValidSignature(bytes,bytes). Author A-245cc372; refuter
    R-245cc372 agreed with no objection and noted that the card undercounted exposure. The reader recovered the
    four approvals of transaction 0x2f92f80f itself (three ECDSA signatures: 0x680ff9bd, 0xb7eb9049, 0xf0be8f75;
    one approval by the sender) and corrected the card: seven of the eight public keys are on-chain, not five. Whose
    funds and activity stay as the tool states them.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: four owner approvals are needed, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "bec95835b6d7d0758a25b88f6024d1cf65779a82394978ea7c47e0af8e1fcd93"
related: []
---

## What happens

This Safe runs any transaction that four of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 3,735,962 OHM and Uniswap positions worth $11.0M.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x245cc372c84b3645bf0ffe6538620b04a217988b#readProxyContract) needs four of its eight owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [OHM](https://etherscan.io/address/0x64aa3364f17a4d01c6f1751fd97c2bd3d7e7f1d5?a=0x245cc372c84b3645bf0ffe6538620b04a217988b) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x245cc372c84b3645bf0ffe6538620b04a217988b: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 2.00 ETH + 8 priced tokens = $1,087,664
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 3,735,962 OHM ($49.7M), Uniswap positions worth $11.0M (four of its 13 hold liquidity, together 700,300 OHM, 1,048 WETH and 87,500 sUSDe), 589 weETH ($1.0M), 1.07 WBTC ($51k). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. None of today's owners paid in, and they took out $11k. 0xd7c4208a, an owner until block 12,214,574, paid in $155k and took out $214k. 0x3dc70606 left $5k, and it had sent ETH to an owner who then ran the Safe. Others left $158.8M: 0xbe731507 $55.3M and 0x7fc7c91d $20.9M the most. That leaves out the treasury contract 0x9a315bdf, which paid only in the Safe's own calls: 570.2M DAI and other tokens, with 240.2M DAI sent back. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or held for others? The chain does not show it. The rating doesn't depend on it.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: written again at block 26,738,500, with a check for each owner and a run with test keys (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` left open and the card back to a candidate: the old value rested on a count of signatures, not on who paid in (#6921).
- 2026-12-31: a check for each Uniswap position that holds liquidity, and the treasury contract that paid in named (#6964).
- 2027-01-01: who owned the wallet at each payment read; the sentence on owners corrected (#209).
