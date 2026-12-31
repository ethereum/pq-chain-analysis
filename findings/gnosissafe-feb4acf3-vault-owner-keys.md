---
id: gnosissafe-feb4acf3-vault-owner-keys
format: 2
title: "Six forged keys can empty Yearn vaults after a seven-day wait"
status: confirmed
severity: MEDIUM
justification: "Six forged keys order the money out seven days later; the owners can swap signers after a three-day wait."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfeb4acf3df3cdea7399794d0869ef76a6efaff52#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 44396643
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the Safe name itself the executor's oracle, then propose and, after three days, run each owner's swap for a post-quantum signer."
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
  call: "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "six owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"
  fn: "getOwners()(address[])"
  is: ["0xf5d3dbda5f41a0e26d71b948e29522398e71cfae", "0xea6c0837fef621e77329f85820f503ca09f2b3a9", "0x383965940c950008a4b67bfaa477fdf6ac91a7f7", "0x2b888954421b424c5d3d9ce9bb67c9bd47537d12", "0xfe45baf0f18c207152a807c1b05926583cfe2e4b", "0x962228a90eac69238c7d1f216d80037e61ea9255", "0x70af5a3368606c6557d2b3ce2eec8796b914eaa3", "0x5db9926c93085a92f14a85dabf6ff27b07362cae", "0x700f1a984c962b447ccdb95c4c2d8074c65098a3"]
  says: "the nine owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xf5d3dbda5f41a0e26d71b948e29522398e71cfae"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xea6c0837fef621e77329f85820f503ca09f2b3a9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x383965940c950008a4b67bfaa477fdf6ac91a7f7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x2b888954421b424c5d3d9ce9bb67c9bd47537d12"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xfe45baf0f18c207152a807c1b05926583cfe2e4b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x962228a90eac69238c7d1f216d80037e61ea9255"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0x70af5a3368606c6557d2b3ce2eec8796b914eaa3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-8
  code: "0x5db9926c93085a92f14a85dabf6ff27b07362cae"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-9
  code: "0x700f1a984c962b447ccdb95c4c2d8074c65098a3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-1-live
  nonce: "0xf5d3dbda5f41a0e26d71b948e29522398e71cfae"
  min: 29
  says: "this key has sent 29 transactions, so it is live"
  for: [action, notes]
- id: owner-2-live
  nonce: "0xea6c0837fef621e77329f85820f503ca09f2b3a9"
  min: 1
  says: "this key has sent 1 transaction, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0x383965940c950008a4b67bfaa477fdf6ac91a7f7"
  min: 306
  says: "this key has sent 306 transactions, so it is live"
  for: [action, notes]
- id: owner-4-live
  nonce: "0x2b888954421b424c5d3d9ce9bb67c9bd47537d12"
  min: 332
  says: "this key has sent 332 transactions, so it is live"
  for: [action, notes]
- id: owner-5-live
  nonce: "0xfe45baf0f18c207152a807c1b05926583cfe2e4b"
  min: 263
  says: "this key has sent 263 transactions, so it is live"
  for: [action, notes]
- id: owner-6-live
  nonce: "0x962228a90eac69238c7d1f216d80037e61ea9255"
  min: 1853
  says: "this key has sent 1,853 transactions, so it is live"
  for: [action, notes]
- id: owner-7-live
  nonce: "0x70af5a3368606c6557d2b3ce2eec8796b914eaa3"
  min: 2
  says: "this key has sent 2 transactions, so it is live"
  for: [action, notes]
- id: owner-8-live
  nonce: "0x5db9926c93085a92f14a85dabf6ff27b07362cae"
  min: 4
  says: "this key has sent 4 transactions, so it is live"
  for: [action, notes]
- id: owner-9-live
  nonce: "0x700f1a984c962b447ccdb95c4c2d8074c65098a3"
  min: 27
  says: "this key has sent 27 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"
  fn: "nonce()(uint256)"
  is: 2316
  says: "the Safe has run 2,316 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xbe01dadf8c85277ab8db9ceaa1cb5a5f24426cc7", "0x991c8581df1bb51672e958a7fdcbe74288a1acac", "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "the modules enabled on the Safe"
  for: [notes]
- id: guard
  storage: "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x000000000000000000000000e1c90a1f8a9553b31110dd6feead76e79a6ed419"
  says: "the guard that checks each transaction of the Safe"
  for: [notes]
- id: vault-1
  call: "0x182863131f9a4630ff9e27830d945b1413e347e8"
  fn: "name()(string)"
  is: "USDS-1 yVault"
  says: "the vault 0x18286313 is USDS-1 yVault"
  for: [what]
- id: vault-1-add
  call: "0x182863131f9a4630ff9e27830d945b1413e347e8"
  fn: "roles(address)(uint256)"
  args: ["0x88ba032be87d5ef1fbe87336b7090767f367bf73"]
  is: 143
  says: "the timelock may add a strategy there (the lowest bit)"
  for: [what, evidence-2, notes]
- id: vault-1-lend
  call: "0x182863131f9a4630ff9e27830d945b1413e347e8"
  fn: "roles(address)(uint256)"
  args: ["0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"]
  is: 16374
  says: "this Safe may move money between strategies there (bits 64 and 128)"
  for: [what, notes]
- id: vault-2
  call: "0xbe53a109b494e5c9f97b9cd39fe969be68bf6204"
  fn: "name()(string)"
  is: "USDC-1 yVault"
  says: "the vault 0xbe53a109 is USDC-1 yVault"
  for: [what]
- id: vault-2-add
  call: "0xbe53a109b494e5c9f97b9cd39fe969be68bf6204"
  fn: "roles(address)(uint256)"
  args: ["0x88ba032be87d5ef1fbe87336b7090767f367bf73"]
  is: 143
  says: "the timelock may add a strategy there (the lowest bit)"
  for: [what, evidence-2, notes]
- id: vault-2-lend
  call: "0xbe53a109b494e5c9f97b9cd39fe969be68bf6204"
  fn: "roles(address)(uint256)"
  args: ["0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"]
  is: 16374
  says: "this Safe may move money between strategies there (bits 64 and 128)"
  for: [what, notes]
- id: vault-3
  call: "0x696d02db93291651ed510704c9b286841d506987"
  fn: "name()(string)"
  is: "USD yVault"
  says: "the vault 0x696d02db is USD yVault"
  for: [what]
- id: vault-3-add
  call: "0x696d02db93291651ed510704c9b286841d506987"
  fn: "roles(address)(uint256)"
  args: ["0x88ba032be87d5ef1fbe87336b7090767f367bf73"]
  is: 143
  says: "the timelock may add a strategy there (the lowest bit)"
  for: [what, evidence-2, notes]
- id: vault-3-lend
  call: "0x696d02db93291651ed510704c9b286841d506987"
  fn: "roles(address)(uint256)"
  args: ["0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"]
  is: 16374
  says: "this Safe may move money between strategies there (bits 64 and 128)"
  for: [what, notes]
- id: vault-4
  call: "0x9f4330700a36b29952869fac9b33f45eedd8a3d8"
  fn: "name()(string)"
  is: "Yearn BOLD"
  says: "the vault 0x9f433070 is Yearn BOLD"
  for: [what]
- id: vault-4-add
  call: "0x9f4330700a36b29952869fac9b33f45eedd8a3d8"
  fn: "roles(address)(uint256)"
  args: ["0x88ba032be87d5ef1fbe87336b7090767f367bf73"]
  is: 143
  says: "the timelock may add a strategy there (the lowest bit)"
  for: [what, evidence-2, notes]
- id: vault-4-lend
  call: "0x9f4330700a36b29952869fac9b33f45eedd8a3d8"
  fn: "roles(address)(uint256)"
  args: ["0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"]
  is: 16374
  says: "this Safe may move money between strategies there (bits 64 and 128)"
  for: [what, notes]
- id: vault-5
  call: "0xc56413869c6cdf96496f2b1ef801fedbdfa7ddb0"
  fn: "name()(string)"
  is: "WETH-1 yVault"
  says: "the vault 0xc5641386 is WETH-1 yVault"
  for: [what]
- id: vault-5-add
  call: "0xc56413869c6cdf96496f2b1ef801fedbdfa7ddb0"
  fn: "roles(address)(uint256)"
  args: ["0x88ba032be87d5ef1fbe87336b7090767f367bf73"]
  is: 143
  says: "the timelock may add a strategy there (the lowest bit)"
  for: [what, evidence-2, notes]
- id: vault-5-lend
  call: "0xc56413869c6cdf96496f2b1ef801fedbdfa7ddb0"
  fn: "roles(address)(uint256)"
  args: ["0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"]
  is: 16374
  says: "this Safe may move money between strategies there (bits 64 and 128)"
  for: [what, notes]
- id: vault-6
  call: "0x310b7ea7475a0b449cfd73be81522f1b88efafaa"
  fn: "name()(string)"
  is: "USDT-1 yVault"
  says: "the vault 0x310b7ea7 is USDT-1 yVault"
  for: [what]
- id: vault-6-add
  call: "0x310b7ea7475a0b449cfd73be81522f1b88efafaa"
  fn: "roles(address)(uint256)"
  args: ["0x88ba032be87d5ef1fbe87336b7090767f367bf73"]
  is: 143
  says: "the timelock may add a strategy there (the lowest bit)"
  for: [what, evidence-2, notes]
- id: vault-6-lend
  call: "0x310b7ea7475a0b449cfd73be81522f1b88efafaa"
  fn: "roles(address)(uint256)"
  args: ["0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"]
  is: 16374
  says: "this Safe may move money between strategies there (bits 64 and 128)"
  for: [what, notes]
- id: timelock-wait
  call: "0x88ba032be87d5ef1fbe87336b7090767f367bf73"
  fn: "getMinDelay()(uint256)"
  is: 604800
  says: "an order waits seven days in the timelock"
  for: [what, notes]
- id: timelock-order
  call: "0x88ba032be87d5ef1fbe87336b7090767f367bf73"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"]
  is: true
  says: "this Safe may order changes in the timelock"
  for: [what, evidence-2, notes]
- id: timelock-run
  call: "0x88ba032be87d5ef1fbe87336b7090767f367bf73"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"]
  is: true
  says: "this Safe may run changes in the timelock"
  for: [what, evidence-2, notes]
- id: other-canceller
  call: "0x88ba032be87d5ef1fbe87336b7090767f367bf73"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783", "0x16388463d60ffe0661cf7f1f31a7d658ac790ff7"]
  is: true
  says: "a second Safe can cancel an order while it waits"
  for: [what, notes]
- id: canceller-keys
  call: "0x16388463d60ffe0661cf7f1f31a7d658ac790ff7"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the second Safe needs three approvals"
  for: [notes]
- id: canceller-owners
  call: "0x16388463d60ffe0661cf7f1f31a7d658ac790ff7"
  fn: "getOwners()(address[])"
  is: ["0x5e5d6f849fa86c058f148e9d3f643c8f4c43f20b", "0x5250077c42627cbd112988f32d482acc9ff40bdb", "0xc357ee8a8dde88dd5a3ea54847adef6846a28c51", "0x80a3887ba60f76acab48ee4aead0a71a0774a8b2", "0xb13c8f58a233607569d2f8411b912148aec4aee2", "0x0dca0fdc170baa4ca9c1dcd37ffe01f97bcfd504"]
  says: "the second Safe's owners"
  for: [notes]
- id: canceller-owner-1
  code: "0x5e5d6f849fa86c058f148e9d3f643c8f4c43f20b"
  is: empty
  says: "this owner of the second Safe is a plain key too"
  for: [notes]
- id: canceller-owner-2
  code: "0x5250077c42627cbd112988f32d482acc9ff40bdb"
  is: empty
  says: "this owner of the second Safe is a plain key too"
  for: [notes]
- id: canceller-owner-3
  code: "0xc357ee8a8dde88dd5a3ea54847adef6846a28c51"
  is: empty
  says: "this owner of the second Safe is a plain key too"
  for: [notes]
- id: taken-over
  call: "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"
  data: "0x6a76120200000000000000000000000088ba032be87d5ef1fbe87336b7090767f367bf730000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a0000000000000000000000000000000000000000000000000000000000000012401d5062a000000000000000000000000182863131f9a4630ff9e27830d945b1413e347e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000093a800000000000000000000000000000000000000000000000000000000000000024de7aeb41000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018698e941ac691d3811a5112e36d37edcb4932c0c53c560656d82870ec219a0990a6dc49c4d9c706e669771bf70bc2d3be075944a3fc0d89a8ff4cd158789a21b7d1b2074b6d8d84baccab8a3aad788230a7218b7b7ec1f494c6a82b086c1ab9847ec49b07a325c7947843e81b96509ad91a80adf2314c1a91085a274340fb04dbc7e1c593db4f6061cb53545150f62b5577862ffb2c7ecdd53a2a1152ac5e9d2385e64134ce7a62fff98b341a8684a2d7dd71b9064ac643d399fb568d8100ac1f3fc291ceb5838f38d3eca7704d6d4a1f3d21d2649e7a1d46cfd7b97e2b78cd57f2e3cab4624d0401652f3ffdb729db56d205f9c38c1be17779a99558b7633093e17976f1c4debaf0f227caf82bf5059bd67f178d0fc7f564fb96dc287cfb73e80251978e96f0d41d7bb5e5d3dde7378ae9279e6a7adbb90c098ed46b3b827580bd4a82c1a1bb6f451e70b79ed2e3843ccb40fd83e129d9fd92e1280865db6fdbe57b815ae9a5f879f80f55174cc91f7516960acb9c5e5d2084ead35e40c4f19405fe232d36c1b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa965ead33b6bacab1f70cebe7f17267afe197c23798e76380a8fc0f5537ce6a1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with six test keys as owners, it orders a new strategy for a vault"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"
  data: "0x6a76120200000000000000000000000088ba032be87d5ef1fbe87336b7090767f367bf730000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a0000000000000000000000000000000000000000000000000000000000000012401d5062a000000000000000000000000182863131f9a4630ff9e27830d945b1413e347e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000093a800000000000000000000000000000000000000000000000000000000000000024de7aeb41000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018698e941ac691d3811a5112e36d37edcb4932c0c53c560656d82870ec219a0990a6dc49c4d9c706e669771bf70bc2d3be075944a3fc0d89a8ff4cd158789a21b7d1b2074b6d8d84baccab8a3aad788230a7218b7b7ec1f494c6a82b086c1ab9847ec49b07a325c7947843e81b96509ad91a80adf2314c1a91085a274340fb04dbc7e1c593db4f6061cb53545150f62b5577862ffb2c7ecdd53a2a1152ac5e9d2385e64134ce7a62fff98b341a8684a2d7dd71b9064ac643d399fb568d8100ac1f3fc291ceb5838f38d3eca7704d6d4a1f3d21d2649e7a1d46cfd7b97e2b78cd57f2e3cab4624d0401652f3ffdb729db56d205f9c38c1be17779a99558b7633093e17976f1c4debaf0f227caf82bf5059bd67f178d0fc7f564fb96dc287cfb73e80251978e96f0d41d7bb5e5d3dde7378ae9279e6a7adbb90c098ed46b3b827580bd4a82c1a1bb6f451e70b79ed2e3843ccb40fd83e129d9fd92e1280865db6fdbe57b815ae9a5f879f80f55174cc91f7516960acb9c5e5d2084ead35e40c4f19405fe232d36c1b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"
  data: "0x6a76120200000000000000000000000088ba032be87d5ef1fbe87336b7090767f367bf730000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a0000000000000000000000000000000000000000000000000000000000000012401d5062a000000000000000000000000182863131f9a4630ff9e27830d945b1413e347e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000093a800000000000000000000000000000000000000000000000000000000000000024de7aeb41000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018698e941ac691d3811a5112e36d37edcb4932c0c53c560656d82870ec219a0990a6dc49c4d9c706e669771bf70bc2d3be075944a3fc0d89a8ff4cd158789a21b7d1b2074b6d8d84baccab8a3aad788230a7218b7b7ec1f494c6a82b086c1ab9847ec49b07a325c7947843e81b96509ad91a80adf2314c1a91085a274340fb04dbc7e1c593db4f6061cb53545150f62b5577862ffb2c7ecdd53a2a1152ac5e9d2385e64134ce7a62fff98b341a8684a2d7dd71b9064ac643d399fb568d8100ac1f3fc291ceb5838f38d3eca7704d6d4a1f3d21d2649e7a1d46cfd7b97e2b78cd57f2e3cab4624d0401652f3ffdb729db56d205f9c38c1be17779a99558b7633093e17976f1c4debaf0f227caf82bf5059bd67f178d0fc7f564fb96dc287cfb73e80251978e96f0d41d7bb5e5d3dde7378ae9279e6a7adbb90c098ed46b3b827580bd4a82c1a1bb6f451e70b79ed2e3843ccb40fd83e129d9fd92e1280865db6fdbe57b815ae9a5f879f80f55174cc91f7516960acb9c5e5d2084ead35e40c4f19405fe232d36c1b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dadbb052c327e3fd33870e5dd0a1e9002201675e/vault-owners/run-yearn-governance.txt"
  says: "the run on a fork: six test keys, and what leaves the vaults"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dadbb052c327e3fd33870e5dd0a1e9002201675e/vault-owners/YearnV3.t.sol"
  says: "the test that made it"
  for: [notes]
- id: guard-refuses
  call: "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"
  data: "0x6a761202000000000000000000000000feb4acf3df3cdea7399794d0869ef76a6efaff520000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000064e318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f5d3dbda5f41a0e26d71b948e29522398e71cfae000000000000000000000000ca11bde05977b3631167028862be2a173976ca11000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000ea6c0837fef621e77329f85820f503ca09f2b3a900000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000"
  from: "0xea6c0837fef621e77329f85820f503ca09f2b3a9"
  override:
    "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000004": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0x3baaf0c2"
  says: "the guard refuses an owner swap the owners send themselves (one approval stands in for six)"
  for: [justification, action, notes]
- id: guard-refusal
  source: '0xe1c90a1f8a9553b31110dd6feead76e79a6ed419'
  file: src/borgCore.sol
  line: 213
  has: revert BORG_CORE_MethodNotAuthorized();
  says: "0x3baaf0c2 is this error: the guard blocks the method"
  for: [notes]
- id: guard-owner
  call: "0x558176a9c86e8b35f72c6dde732035887f902e2d"
  fn: "userRoles(address)(uint256)"
  args: ["0xe8bd6ee2a38709e677b02c875ad73d0ae373eb5c"]
  is: 99
  says: "only the executor may change the guard's rules"
  for: [notes]
- id: executor-owner
  call: "0x993ee3e9190ffe7df2ea97f1f927e1678ea3610b"
  fn: "userRoles(address)(uint256)"
  args: ["0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"]
  is: 99
  says: "this Safe runs the executor's proposals"
  for: [action, notes]
- id: modules-owner
  call: "0xe3037c2f645c6ec1cfcd343ce6f93942adad1e3f"
  fn: "userRoles(address)(uint256)"
  args: ["0xe8bd6ee2a38709e677b02c875ad73d0ae373eb5c"]
  is: 99
  says: "the executor may use both MetaLeX modules"
  for: [action, notes]
- id: modules-not-safe
  call: "0xe3037c2f645c6ec1cfcd343ce6f93942adad1e3f"
  fn: "userRoles(address)(uint256)"
  args: ["0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"]
  is: 0
  says: "the Safe itself may not"
  for: [notes]
- id: executor-swaps
  call: "0x991c8581df1bb51672e958a7fdcbe74288a1acac"
  data: "0xf35ba340000000000000000000000000f5d3dbda5f41a0e26d71b948e29522398e71cfae000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe8bd6ee2a38709e677b02c875ad73d0ae373eb5c"
  is: "0x"
  says: "called by the executor, the module puts a contract in an owner's place"
  for: [justification, action, notes]
- id: safe-cannot-swap
  call: "0x991c8581df1bb51672e958a7fdcbe74288a1acac"
  data: "0xf35ba340000000000000000000000000f5d3dbda5f41a0e26d71b948e29522398e71cfae000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"
  reverts: true
  says: "called by the Safe, the same swap is refused"
  for: [notes]
- id: oracle
  call: "0xe8bd6ee2a38709e677b02c875ad73d0ae373eb5c"
  fn: "oracle()(address)"
  is: "0xf00c0de09574805389743391ada2a0259d6b7a00"
  says: "the key that may propose to the executor"
  for: [notes]
- id: oracle-silent
  nonce: "0xf00c0de09574805389743391ada2a0259d6b7a00"
  is: 0
  says: "that key has never sent a transaction"
  for: [action, notes]
- id: oracle-term
  call: "0xe8bd6ee2a38709e677b02c875ad73d0ae373eb5c"
  fn: "oracleTtl()(uint256)"
  is: 1209600
  says: "after 14 days of silence the oracle can be replaced"
  for: [action, notes]
- id: oracle-last
  call: "0xe8bd6ee2a38709e677b02c875ad73d0ae373eb5c"
  fn: "lastOraclePingTimestamp()(uint256)"
  is: 1755557951
  says: "it was last heard on 2025-08-18, when the executor was made"
  for: [action, notes]
- id: new-oracle
  call: "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52"
  data: "0x6a761202000000000000000000000000e8bd6ee2a38709e677b02c875ad73d0ae373eb5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000449bb7be96000000000000000000000000feb4acf3df3cdea7399794d0869ef76a6efaff520000000000000000000000000000000000000000000000000000000000127500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000ea6c0837fef621e77329f85820f503ca09f2b3a900000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000"
  from: "0xea6c0837fef621e77329f85820f503ca09f2b3a9"
  override:
    "0xfeb4acf3df3cdea7399794d0869ef76a6efaff52":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000004": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the owners can name the Safe itself as the new oracle (one approval stands in for six)"
  for: [justification, action, notes]
- id: swap-wait
  call: "0xe8bd6ee2a38709e677b02c875ad73d0ae373eb5c"
  fn: "waitingPeriod()(uint256)"
  is: 259200
  says: "a proposal waits three days"
  for: [justification, action, notes]
- id: swap-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9a2e3e07e1863e407d4da07a02fbd8d12c543518/vault-owners/run-yearn-owner-swap.txt"
  says: "the run on a fork: refused directly, then done through the executor in three days"
  for: [justification, action, notes]
- id: swap-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9a2e3e07e1863e407d4da07a02fbd8d12c543518/vault-owners/YearnOwnerSwap.t.sol"
  says: "the test that made it"
  for: [notes]
- id: users-in
  logs: "0xbe53a109b494e5c9f97b9cd39fe969be68bf6204"
  topic: "0xdcbc1c05240f31ff3ad067ef1ee35ce4997762752e3a095284754544f4c709d7"
  from: 26718501
  to: 26738500
  count: 1
  says: "in the three days before the block there were 1 deposits into the vault USDC-1"
  for: [whose, notes]
- id: users-out
  logs: "0xbe53a109b494e5c9f97b9cd39fe969be68bf6204"
  topic: "0xfbde797d201c681b91056529119e0b02407c7bb96a4a2c75c01fc9667232c8db"
  from: 26718501
  to: 26738500
  count: 21
  says: "in the three days before the block there were 21 withdrawals from the vault USDC-1"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card now says the guard refuses owner swaps and only the executor can lift it; I ran dead-oracle replacement, 3-day proposal and swap through the implant on a fork: owner swapped by the Safe alone."
  claims: "2f5a934244b22558a2795985de8be8f195e92828b5da35f761e32260c412cdf5"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Diff is two logs checks and one Whose-money line; both checks pass. Vault USDC-1's 21 withdrawals went to 19 owners, so the depositors' line is backed; values, rating and whose unchanged."
  claims: "e4b4f99f2e86acdc1abf6165a245f06ed0e598513b23e66d2bdaf4ef637e2629"
related: []
---

## What happens

This Safe runs Yearn's V3 vaults, USDS-1 and Yearn BOLD among them. It obeys six of its nine ECDSA keys. A quantum attacker who derives them orders a strategy of its own for each vault and, unless a second Safe cancels within seven days, lends it the vaults' money.

## Evidence

- [This Safe](https://etherscan.io/address/0xfeb4acf3df3cdea7399794d0869ef76a6efaff52#readProxyContract) needs six of its nine owners, all ECDSA keys.
- New strategies go through [a timelock](https://etherscan.io/address/0x88ba032be87d5ef1fbe87336b7090767f367bf73#readContract) with a seven-day wait; this Safe orders them and runs them.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/dadbb052c327e3fd33870e5dd0a1e9002201675e/vault-owners/run-yearn-governance.txt), six test keys take $44.4 million from six vaults after seven days.

## Reviewer notes

### Mechanism

The forged owners order the timelock to add a strategy they wrote themselves to each vault. When the wait is over they run the order, lift that strategy's limit, call money back from the real strategies and lend it to their own.

Rating: the owners can swap to post-quantum signer contracts, but not directly. The Safe's guard refuses every change of its owners (check guard-refuses). Only the executor 0xe8bd6ee2 can make one, through a module. Its oracle, meant to pass on Yearn's votes, proposes; the Safe runs the proposal three days later. That oracle has been silent for over 14 days, so the Safe may replace it with itself (check new-oracle) and needs nobody else. MEDIUM.

### Checks

- Whose money: the vaults' depositors'. They pay tokens in for shares and hand shares in for tokens.
- eth_getCode at block 26,738,500: 170 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xfeb4acf3df3cdea7399794d0869ef76a6efaff52: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 1.00 ETH + 13 priced tokens = $153,697
- `value.usd` is what the run took, with stablecoins at $1 and ETH at $1,533. Of nine vaults tried, six gave money: USDS-1 $25.1 million, Yearn BOLD $9.8 million, USDT-1 $5.3 million, the rest $4.1 million. The others could not call theirs back at once.
- Who can cancel: this Safe and the Safe 0x16388463, which needs three approvals. Enough of its owners are plain keys that the same attacker can forge it too (checks canceller-keys, canceller-owner).
- Nobody reacts in the run. Depositors who leave during the week take part of the same money first.
- Modules: Safe's own for spending limits, and two by MetaLeX, `sudoImplant` (guard and modules) and `ejectImplant` (owners). Both obey only the executor (checks modules-owner, modules-not-safe). The orders in the run passed the guard: it blocks calls to the Safe itself, not to the timelock.

### History

- 2026-12-30: found by reading who owns the vaults of other systems (#209).
- 2026-12-30: a census reader showed on #6783 that the guard refuses the owner swap this card relied on. The way through the executor was read and run; MEDIUM stays.
