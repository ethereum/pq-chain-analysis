---
id: gnosissafe-05bc11f6-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-8 Safe"
status: confirmed
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 22126578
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
  call: "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"
  fn: "getOwners()(address[])"
  is: ["0x95373b57f09f48d41380e8e300629805fea81e7e", "0x58983b285f1038b4f35b1460c3c920a68ec64be9", "0x203aece710b284dba1e2497e0e7e4bb0036ad859", "0x26206caca89d7047dad7e3a15f18f0614a4b82d2", "0x163cf0afe22c86b32a47325823169b270faaba1c", "0x727b479ab37ee9409f26a6c7c3f934b1bce48285", "0x02bcd2a0d734700a0c1d4bcf7e2cfdbf4547d9c5", "0x1a1df9c4b418daa150ba64dc25358a182b82e72e"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x95373b57f09f48d41380e8e300629805fea81e7e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x58983b285f1038b4f35b1460c3c920a68ec64be9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x203aece710b284dba1e2497e0e7e4bb0036ad859"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x26206caca89d7047dad7e3a15f18f0614a4b82d2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x163cf0afe22c86b32a47325823169b270faaba1c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x727b479ab37ee9409f26a6c7c3f934b1bce48285"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x02bcd2a0d734700a0c1d4bcf7e2cfdbf4547d9c5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x1a1df9c4b418daa150ba64dc25358a182b82e72e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"
  fn: "nonce()(uint256)"
  is: 98
  says: "the Safe has run 98 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"]
  is: 14469226065128928822844
  says: "the Safe holds 14,469 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000031060d95cfd50dbc63c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001045c2db4dec70263339c45275210be2359691db4778d57a7d44132db66383626217590baa70ba58228a8041bb8c775aa2e3ac358e39a5a96d95f7022d7cc97eec91c4a262070ed8cb5c262f80db63f7d99a0e914a824d028f01e76db1c5fe7c9754634450e6779f555ac35d3de2d7f963bdd7db3a19217f4bec42142a889e8aacac91b56c4a5b0596dead9c3cd2a69b83967f3d2ee977572d987720fbcd8dc1e88a351047606c500244358cc4b0ad27d9ecea28c2e200469124f71d6466af722a9a86e1cc5ff50716e8c102f12fd299b722d3834c2a8efb2cda08a9f9844c092224865a7044d8d1f814b54ca5296a4546533c0a162c8c901cd58539ba89c1c62c0a1c2eb1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000031060d95cfd50dbc63c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001045c2db4dec70263339c45275210be2359691db4778d57a7d44132db66383626217590baa70ba58228a8041bb8c775aa2e3ac358e39a5a96d95f7022d7cc97eec91c4a262070ed8cb5c262f80db63f7d99a0e914a824d028f01e76db1c5fe7c9754634450e6779f555ac35d3de2d7f963bdd7db3a19217f4bec42142a889e8aacac91b56c4a5b0596dead9c3cd2a69b83967f3d2ee977572d987720fbcd8dc1e88a351047606c500244358cc4b0ad27d9ecea28c2e200469124f71d6466af722a9a86e1cc5ff50716e8c102f12fd299b722d3834c2a8efb2cda08a9f9844c092224865a7044d8d1f814b54ca5296a4546533c0a162c8c901cd58539ba89c1c62c0a1c2eb1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000031060d95cfd50dbc63c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001045c2db4dec70263339c45275210be2359691db4778d57a7d44132db66383626217590baa70ba58228a8041bb8c775aa2e3ac358e39a5a96d95f7022d7cc97eec91c4a262070ed8cb5c262f80db63f7d99a0e914a824d028f01e76db1c5fe7c9754634450e6779f555ac35d3de2d7f963bdd7db3a19217f4bec42142a889e8aacac91b56c4a5b0596dead9c3cd2a69b83967f3d2ee977572d987720fbcd8dc1e88a351047606c500244358cc4b0ad27d9ecea28c2e200469124f71d6466af722a9a86e1cc5ff50716e8c102f12fd299b722d3834c2a8efb2cda08a9f9844c092224865a7044d8d1f814b54ca5296a4546533c0a162c8c901cd58539ba89c1c62c0a1c2eb1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000095373b57f09f48d41380e8e300629805fea81e7e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000095373b57f09f48d41380e8e300629805fea81e7e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  fn: "getUserSuppliedAssets(uint256,address)(uint256)"
  args: [7, "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"]
  is: 2169929479261
  says: "the Safe has 2,169,929 USDC in Aave v4"
  for: [what, notes]
- id: taken-2
  call: "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"
  data: "0x6a76120200000000000000000000000094e7a5dcbe816e498b89ab752661904e2f56c4850000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000640ad58d2f0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000001f939e0345d00000000000000000000000005bc11f64c6515bb384b05bfd3e0d0424fa65aa4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104e027055af3e7b04bd3e5c93c2f426329a2e1fcf800237e76f5feb6e7e3ef3e8e349a3955aec3ed0828740c40c1755cf8d4e434c7fcad8e2f0272662cd1a679991b80cbe65a67809070da637a7f82ccb1fecfc240f63343e3b3ccbcf6751706f39f12d3ae0e5f929f9730145b4738fa844bc0c645203926d23036be6b253d2024441c131c207c259e9f641c6460fed532eec35d3f4047a64211ebeaf34c5cdc6f8413624f82bc450a2d41c26b79be422ca4ea4d11809a072aba9b09cd89e1830a6a491cc9012abf2282f6a413075ada152addbcdb061d0f15ecca09454c3415f21ee3cc30b413afc70309d570d45626c52c761bb318e8c10d16eb9884b96b30e9238d1a1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also take 2,169,929 USDC out of Aave v4"
  for: [what, notes]
- id: holds-3
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  fn: "getUserSuppliedAssets(uint256,address)(uint256)"
  args: [8, "0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4"]
  is: 1899727599758
  says: "the Safe has 1,899,728 USDT in Aave v4"
  for: [what, notes]
- id: held-today
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/98167a8c6cc62f9a84cdd898d841d091996e0f12/safe-owner-payments/held-today/shares.tsv"
  says: "the owners' share of what this Safe holds now: 79.6%, 83.2% and 73.0%"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2cad3-e7c1-7475-b41c-3c6a5ea25a39, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the 4-of-8 Safe has eight plain ECDSA owners, no module or guard, and runs Safe 1.3.0 (singleton 0xd9db270c): its code holds legacy selector 0x20c13b0b and not 0x1626ba7e, so the action's isValidSignature(bytes,bytes) fits. The run sends all 14,469 stETH to a stranger; the Safe also has 2,169,929 USDC and 1,899,728 USDT in Aave v4 (both position checks pass), and a simulation takes the USDC out of Aave v4 with test keys. Whose mixed: owners paid in $31.7M and took out $9.1M, others left $181M; owners can swap in place."
  claims: "f76d269350be3ea9a32ea21254074d6fb5b92cf38761912c9f121910d7bbd433"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mixed holds: held-today gives owners 80/83/73% of $22.2M, over 1% in all three, 17-27% not theirs; payer 0x75e89d59 $131M and owners' $31.9M/$9.1M reproduce on Etherscan."
  claims: "d7af1ba483520cceb9cd290c36892a033ac897bdb8e9db00fb136afe98fd97d4"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sentence matches the row (0.7958/0.8325/0.7301 = 79.6, 83.2, 73.0%); untied 17-27% under all three, so mixed holds; the $183.6M 'other' sum equals the old three lines added; nothing else changed."
  claims: "1fc0578c68050ca60610f6a0daeefb723191f36580c948c94b38a3072be5e021"
related: []
---

## What happens

This Safe runs any transaction that four of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 14,469 stETH and 2,169,929 USDC in Aave v4.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4#readProxyContract) needs four of its eight owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x05bc11f64c6515bb384b05bfd3e0d0424fa65aa4: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.04 ETH + 2 priced tokens = $22,126,578
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 14,469 stETH ($22.1M), 2,169,929 USDC in Aave v4 ($2.2M), 1,899,728 USDT in Aave v4 ($1.9M), 681 stkAAVE ($62k). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. The owners' accounts paid in $31.7M and took out $9.1M. Other accounts left $183.6M, the largest 0x75e89d59 with $130.9M. Of what it holds now, 79.6%, 83.2% and 73.0% is the owners', by three accountings: in proportion, newest money first, and owners' withdrawals from their own part (held-today). So part is the owners' own and part isn't shown to be.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` kept: 0xbc43dbb1 and 0x36e4467c left out of the owners' side, because less than half of the ETH a signer ran the Safe with was theirs (#6921).
- 2027-01-01: the owners' share of today's holdings added, by the census's rulings on #6921; `mixed` stands.
