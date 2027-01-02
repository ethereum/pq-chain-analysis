---
id: gnosissafe-705199fe-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-10 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 19708172
  whose:
  basis: held
activity:
  txs_90d: 10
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
  call: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  fn: "getOwners()(address[])"
  is: ["0x2149ea7bd59c0e3fc1c7f162efd8721e2d399e3d", "0x96a670afc529bad89a48919e7ce383c9dad11620", "0x3dd4b4dbe6aee6f49a65f0c1ac508deff761c195", "0x2f10e2358594fd72c7d9e2eea137ef1222c03bd5", "0x18c04b30c3bc7f49b9cb7483da349d757b50b54a", "0x828424517f9f04015db02169f4026d57b2b07229", "0x2cdd560058d5ac32dc416aaa09eaf93230c0b7b3", "0x3cc3a225769900e003e264dd4cb43e90896bc21a", "0xd367f8322b64f29faf71ddb5c1877dc9ed6ec644", "0xe3df2cceac61b1afa311372ecc5b40a3a6585a9e"]
  says: "the ten owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x2149ea7bd59c0e3fc1c7f162efd8721e2d399e3d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x96a670afc529bad89a48919e7ce383c9dad11620"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x3dd4b4dbe6aee6f49a65f0c1ac508deff761c195"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x2f10e2358594fd72c7d9e2eea137ef1222c03bd5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x18c04b30c3bc7f49b9cb7483da349d757b50b54a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x828424517f9f04015db02169f4026d57b2b07229"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x2cdd560058d5ac32dc416aaa09eaf93230c0b7b3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x3cc3a225769900e003e264dd4cb43e90896bc21a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0xd367f8322b64f29faf71ddb5c1877dc9ed6ec644"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0xe3df2cceac61b1afa311372ecc5b40a3a6585a9e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  fn: "nonce()(uint256)"
  is: 217
  says: "the Safe has run 217 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xd5f7838f5c461feff7fe49ea5ebaf7728bb0adfa"
  fn: "balanceOf(address)(uint256)"
  args: ["0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"]
  is: 8999994000000000000000
  says: "the Safe holds 9,000 mETH"
  for: [what, evidence-3]
- id: taken
  call: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  data: "0x6a761202000000000000000000000000d5f7838f5c461feff7fe49ea5ebaf7728bb0adfa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000001e7e401cafcf6f900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c398213de92701f0b837845608ceeabf924f6c787b22bacb05d8deca237a1daaa268b293bdeb4cca9a060593d971cc65801a7338588f759c642064f4d208248e0e1c4f3aba247318c4080b5316be83fa70844d532a7b345d7ab42f555c4a46728e962dd081cce0cce24cb7272db1b7cdd68e119da6be141a374b3d85eef343952dea1b392834a94db039aa4310d85be489e3fff6c219a82cc1bd460848c7ae945cb79f5763d003add2d6ef3453558d6f2720f7678288903a420bfa0cbcce23060c149a1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the mETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  data: "0x6a761202000000000000000000000000d5f7838f5c461feff7fe49ea5ebaf7728bb0adfa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000001e7e401cafcf6f900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c398213de92701f0b837845608ceeabf924f6c787b22bacb05d8deca237a1daaa268b293bdeb4cca9a060593d971cc65801a7338588f759c642064f4d208248e0e1c4f3aba247318c4080b5316be83fa70844d532a7b345d7ab42f555c4a46728e962dd081cce0cce24cb7272db1b7cdd68e119da6be141a374b3d85eef343952dea1b392834a94db039aa4310d85be489e3fff6c219a82cc1bd460848c7ae945cb79f5763d003add2d6ef3453558d6f2720f7678288903a420bfa0cbcce23060c149a1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  data: "0x6a761202000000000000000000000000d5f7838f5c461feff7fe49ea5ebaf7728bb0adfa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000001e7e401cafcf6f900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c398213de92701f0b837845608ceeabf924f6c787b22bacb05d8deca237a1daaa268b293bdeb4cca9a060593d971cc65801a7338588f759c642064f4d208248e0e1c4f3aba247318c4080b5316be83fa70844d532a7b345d7ab42f555c4a46728e962dd081cce0cce24cb7272db1b7cdd68e119da6be141a374b3d85eef343952dea1b392834a94db039aa4310d85be489e3fff6c219a82cc1bd460848c7ae945cb79f5763d003add2d6ef3453558d6f2720f7678288903a420bfa0cbcce23060c149a1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002149ea7bd59c0e3fc1c7f162efd8721e2d399e3d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002149ea7bd59c0e3fc1c7f162efd8721e2d399e3d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x3c3a81e81dc49a522a592e7622a7e711c06bf354"
  fn: "balanceOf(address)(uint256)"
  args: ["0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"]
  is: 23528114070000000000000000
  says: "the Safe holds 23,528,114 MNT"
  for: [what, notes]
- id: taken-2
  call: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  data: "0x6a7612020000000000000000000000003c3a81e81dc49a522a592e7622a7e711c06bf3540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000001376459e94de1639cf00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c336f47bea3021cd053c84a03678b0a2197e7eeeb3cd5f1c2353367205b39969df7759ffdb7dcf93c7e3d1573b2ca9337ab9440ced331ba69b7d541b6a25181a3c1b6478112d275f0cd1c0315e611a548815bb4bbb69fb66421579bbb6f3f6b7e5877fec889eb744689f32b690fd7e2dcbdbc13864df3cfcb0273f26b55f261169e31b865127f6285668b8940246dd793ce07d53bfcfee07f1bd475dda6a2bed59280c6e50d0a8da950ce9ce4e6a31ac76226e7b95a7b8dc5fc32315b58c51808b14ce1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 23,528,114 MNT to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"]
  is: 2499999410100000000000
  says: "the Safe holds 2,500 ETH"
  for: [what, notes]
- id: paid-by-1
  tx: "0x41d305affe58f051d8b46e6ed33692c40e410c0858d095329e23d36ddecaf35f"
  to: "0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1"
  ok: true
  says: "owner 0x18c04b30 sent 20,000 ETH into the Safe with this transaction"
  for: [whose, notes]
- id: paid-by-2
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000018c04b30c3bc7f49b9cb7483da349d757b50b54a", "0x000000000000000000000000705199fe234a7a2f1bc8b95dd7d08284c8f467f1"]
  from: 16816767
  to: 16816767
  min: 1
  has: "00000000000000000000000000000000000000000000000000000d08eb1632c0"
  says: "owner 0x18c04b30 paid 14,331,955 USDT into the Safe"
  for: [whose, notes]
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
- who: r-705199fe, the row's refuter
  date: 2026-11-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-22
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: A Safe needing 3 of its 10 owners, all code-less ECDSA keys, nine with public keys on-chain. MEDIUM,
    PQ-12: three forged owner keys empty it; the fix is swapOwner to post-quantum signer contracts. It also holds
    one owner seat in the Safe 0xcde525bd… (threshold 3, about 36.2M USD): the two findings are linked at filing.
    Author A-705199fe; refuter R-705199fe re-ran 48 checks and agreed with no objection; the reader changed nothing.
    Whose funds stay not established.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: three owner approvals are needed, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "215c5e97342b65f5db0ed1773d3387732ed7a6b4ce37a2c029acb59f6908999b"
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-10 Safe, ten plain ECDSA owners; three test keys send all 9,000 mETH and 23,528,114 MNT to a stranger, refused with real owners or one key short; no modules or guard; swapOwner is a self-call; the front's holdings match the balance checks; mixed whose reading in Checks ($106.8M owners in, $43.5M out, against $543.6M others) with owner payments checked."
  claims: "7fff8ef0090dd6c56f85dff563f371ae58d6bab45dad3d227e70fecd0d38dec5"
related: [gnosissafe-cde525bd-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its ten owners sign. All ten owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 9,000 mETH, 23,528,114 MNT and 2,500 ETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1#readProxyContract) needs three of its ten owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [mETH](https://etherscan.io/address/0xd5f7838f5c461feff7fe49ea5ebaf7728bb0adfa?a=0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x705199fe234a7a2f1bc8b95dd7d08284c8f467f1: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 2,500.00 ETH + 6 priced tokens = $19,708,172
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 9,000 mETH ($15.3M), 23,528,114 MNT ($4.3M), 2,500 ETH ($3.8M), 7,934,812 ENA ($0.9M), 532,624 USDT ($0.5M), 92,580 USDC ($93k). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: Etherscan's full lists up to block 26,738,500, replayed in order at that block's prices, not re-run here. The owners paid in $106.8M and took out $43.6M, but what they left was paid on since. Others left $543.6M, the most 0xf89d7b9c ($146.2M), 0x18e29605 ($100.7M) and 0x9642b23e ($78.2M). None of the three gave an owner the ETH for a run. Of what the Safe holds now, under 0.1% is the owners', by three accountings: in proportion, newest money first, and owners' withdrawals from their own part. Under 1% shows no owners' share.

### Questions

- Whose money is it: the owners' own, or held for others? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: written again at block 26,738,500, with a check for each owner and a run with test keys (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` changed from users to mixed, now with a reading of who paid in (#6921).
- 2027-01-01: `whose` left open and the card back to a candidate: the owners' share of what it holds now is under 1% (#6921).
