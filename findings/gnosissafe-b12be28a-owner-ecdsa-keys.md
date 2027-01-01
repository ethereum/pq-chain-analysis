---
id: gnosissafe-b12be28a-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-1 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owner can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xb12be28a24e11700bac8e9ab2117fafe3622eef3"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb12be28a24e11700bac8e9ab2117fafe3622eef3#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable DeFi Saver's module, then swap the owner for a post-quantum signer contract answering isValidSignature(bytes,bytes)."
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
  call: "0xb12be28a24e11700bac8e9ab2117fafe3622eef3"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xb12be28a24e11700bac8e9ab2117fafe3622eef3"
  fn: "getOwners()(address[])"
  is: ["0xe77805e51f8c7dd32fa86a7adc9d3312ac27840f"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xe77805e51f8c7dd32fa86a7adc9d3312ac27840f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xb12be28a24e11700bac8e9ab2117fafe3622eef3"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xb12be28a24e11700bac8e9ab2117fafe3622eef3"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xb12be28a24e11700bac8e9ab2117fafe3622eef3"
  fn: "nonce()(uint256)"
  is: 244
  says: "the Safe has run 244 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xb12be28a24e11700bac8e9ab2117fafe3622eef3"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x7407974ddbf539e552f1d051e44573090912cc3d"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the contract of DeFi Saver's automation"
  for: [what, action, notes]
- id: module-executor
  source: "0x7407974ddbf539e552f1d051e44573090912cc3d"
  file: SafeModuleAuth.sol
  line: 501
  has: "if (msg.sender != executorAddr){"
  says: "the module obeys the executor that DeFi Saver's registry names"
  for: [what, action, notes]
- id: module-runs
  source: "0x7407974ddbf539e552f1d051e44573090912cc3d"
  file: SafeModuleAuth.sol
  line: 519
  has: "ISafe.Operation.DelegateCall"
  says: "the module runs any code that executor names, as this Safe"
  for: [what, action, notes]
- id: registry-owner
  call: "0xccf3d848e08b94478ed8f46ffead3008faf581fd"
  fn: "owner()(address)"
  is: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  says: "DeFi Saver's owner Safe can put another executor in the registry"
  for: [what, action, notes]
- id: registry-need
  call: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that owner Safe acts on three of its owners"
  for: [what, action, notes]
- id: module-wait
  call: "0x287778f121f134c66212fb16c9b53ec991d32f5b"
  fn: "entries(bytes4)(address,uint256,uint256,bool,bool,bool)"
  args: ["0x0c1dc439"]
  is: ["0x3727c31d4d4c5270290ffb20c4c358c84c0792c9", 604800, 0, false, false, true]
  says: "a change of that executor in the registry waits 604,800 seconds, seven days"
  for: [what, notes]
- id: module-off
  call: "0xb12be28a24e11700bac8e9ab2117fafe3622eef3"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007407974ddbf539e552f1d051e44573090912cc3d"
  from: "0xb12be28a24e11700bac8e9ab2117fafe3622eef3"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xb12be28a24e11700bac8e9ab2117fafe3622eef3"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb12be28a24e11700bac8e9ab2117fafe3622eef3"]
  is: 5019966609
  says: "the Safe holds 50.20 aEthWBTC"
  for: [what, evidence-3]
- id: taken
  call: "0xb12be28a24e11700bac8e9ab2117fafe3622eef3"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000001debdc74000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b2de1117d937ceed5b165df2f26598a597b4a6f85d5489fb2f30a3d45e4556ec7bdebe321640f4e39e5ddebe62a69a926a14b3ee397693b0effdd4d09e132dc01b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb12be28a24e11700bac8e9ab2117fafe3622eef3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 5.02 of the aEthWBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb12be28a24e11700bac8e9ab2117fafe3622eef3"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000001debdc74000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b2de1117d937ceed5b165df2f26598a597b4a6f85d5489fb2f30a3d45e4556ec7bdebe321640f4e39e5ddebe62a69a926a14b3ee397693b0effdd4d09e132dc01b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xb12be28a24e11700bac8e9ab2117fafe3622eef3"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e77805e51f8c7dd32fa86a7adc9d3312ac27840f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb12be28a24e11700bac8e9ab2117fafe3622eef3"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xb12be28a24e11700bac8e9ab2117fafe3622eef3"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e77805e51f8c7dd32fa86a7adc9d3312ac27840f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xb12be28a24e11700bac8e9ab2117fafe3622eef3"]
  is: [288604991608827, 213656134445207, 20113908757942, 8483, 8100, 1145910396188309296]
  says: "Aave counts $2.9M of this Safe's deposits and $2.1M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner-1
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e77805e51f8c7dd32fa86a7adc9d3312ac27840f", "0x000000000000000000000000b12be28a24e11700bac8e9ab2117fafe3622eef3"]
  from: 24620585
  to: 24620585
  min: 1
  has: "000000000000000000000000000000000000000000000005b30c0c165811555a"
  says: "owner 0xe77805e5 paid 105 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e77805e51f8c7dd32fa86a7adc9d3312ac27840f", "0x000000000000000000000000b12be28a24e11700bac8e9ab2117fafe3622eef3"]
  from: 25105538
  to: 25105538
  min: 1
  has: "00000000000000000000000000000000000000000000000584e9170f6056f15c"
  says: "owner 0xe77805e5 paid 102 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-3
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e77805e51f8c7dd32fa86a7adc9d3312ac27840f", "0x000000000000000000000000b12be28a24e11700bac8e9ab2117fafe3622eef3"]
  from: 24396857
  to: 24396857
  min: 1
  has: "0000000000000000000000000000000000000000000000000000000011ebd140"
  says: "owner 0xe77805e5 paid 3.01 WBTC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-4
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e77805e51f8c7dd32fa86a7adc9d3312ac27840f", "0x000000000000000000000000b12be28a24e11700bac8e9ab2117fafe3622eef3"]
  from: 24542115
  to: 24542115
  min: 1
  has: "0000000000000000000000000000000000000000000000000000000011e1a300"
  says: "owner 0xe77805e5 paid 3.00 WBTC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-5
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e77805e51f8c7dd32fa86a7adc9d3312ac27840f", "0x000000000000000000000000b12be28a24e11700bac8e9ab2117fafe3622eef3"]
  from: 26419283
  to: 26419283
  min: 1
  has: "0000000000000000000000000000000000000000000000000000000011d1153a"
  says: "owner 0xe77805e5 paid 2.99 WBTC into the Safe"
  for: [whose, notes]
- id: service-1
  nonce: "0xa4b9569bf942c3aad23c0c2d322fe4aff8e1bf30"
  min: 30000
  says: "0xa4b9569b, which paid the owner WBTC, has sent over 30,000 transactions"
  for: [whose, notes]
- id: service-2
  nonce: "0xbed095080910099be5205b3f992434be0ae8610b"
  min: 30000
  says: "0xbed09508, which also paid the owner, has sent over 30,000 too"
  for: [whose, notes]
- id: holds-2
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb12be28a24e11700bac8e9ab2117fafe3622eef3"]
  is: 315219157262800133424
  says: "the Safe holds 315 aEthWETH"
  for: [what, notes]
- id: taken-2
  call: "0xb12be28a24e11700bac8e9ab2117fafe3622eef3"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000000088b45b4b6c3990e98000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f7ad446eae163f33d0cfc44ee80d6358589cffd97ca89ecd333e482fc0a0637e018eb7b5ffaa68ea71122b4c7c791ffb916d51999f4295b7e6c5d733266cd6191c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb12be28a24e11700bac8e9ab2117fafe3622eef3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send 158 aEthWETH to a stranger"
  for: [what, notes]
- id: came-from-outside
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000240cda79512c58f40a8e466186ae39bb5519d2ff", "0x000000000000000000000000e77805e51f8c7dd32fa86a7adc9d3312ac27840f"]
  from: 25852754
  to: 25852754
  min: 1
  has: "000000000000000000000000000000000000000000000000000000174867a624"
  says: "0x240cda79 paid owner 0xe77805e5 99,999 USDT"
  for: [whose, notes]
- id: passed-on
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e77805e51f8c7dd32fa86a7adc9d3312ac27840f", "0x000000000000000000000000b12be28a24e11700bac8e9ab2117fafe3622eef3"]
  from: 25852797
  to: 25852797
  min: 1
  has: "000000000000000000000000000000000000000000000000000000174867ab38"
  says: "43 blocks later the owner paid 99,999 USDT into the Safe"
  for: [whose, notes]
- id: came-from-outside-2
  tx: "0x994f8a4c62e2a0738715477d14357cf257ca75f8a155d9713c53ceb18ed46cdb"
  to: "0xe77805e51f8c7dd32fa86a7adc9d3312ac27840f"
  ok: true
  says: "0x4a0027ee paid owner 0xe77805e5 47.24 ETH"
  for: [whose, notes]
- id: passed-on-2
  tx: "0x34f8241e4e22d8467a535e56eb57e00be6472ae6f3ed31181f5bdc7569b7c361"
  to: "0xb12be28a24e11700bac8e9ab2117fafe3622eef3"
  ok: true
  says: "10 blocks later the owner paid 47.24 ETH into the Safe"
  for: [whose, notes]
- id: held-today
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/7eb5cf99b03a4dc9682d1079cb30e41aa5f970f1/safe-owner-payments/held-today/through-owners-b12be28a/shares.tsv"
  says: "the owner's share of what this Safe holds now: 73.5%, 70.2% and 73.5%"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: its one ECDSA owner, no guard; one test key moves 5.02 aEthWBTC, refused without it; whole life read: only the owner paid in, $0.5M of it from two services"
  claims: "1d3a79a7d4bfd5b8dc235d7c57b3036e9819a9c9ef5a92ef797a8b0d8e620483"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: New holds-2 and taken-2 pass; the run moves 158 of 315 aEthWETH, as stated; debt-aave $2.1M matches; aEthWBTC $2.4M and aEthWETH $0.5M are the largest; operator and MEDIUM unchanged."
  claims: "9399107cf736c51e3b977438c4397873338794e5f80f340e049f1b4cd7351ff6"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Shares match the record (0.7350/0.7019/0.7350 and 0.8688/0.8493/0.8688; passed-through $2,375,109 of $6,743,595); untied 26-30%, so mixed holds; the pass-through, nonce and module-wait checks pass."
  claims: "bc65172257a349e48018d101f6d1bfdd2a5638fb2052324be1aae4517d4c059b"
related: []
---

## What happens

This Safe obeys its one owner, an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 50.20 aEthWBTC and 315 aEthWETH, less the $2.1M it owes Aave. DeFi Saver's automation module is a second way in: three forged keys of its owner Safe, then seven days.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xb12be28a24e11700bac8e9ab2117fafe3622eef3#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 5.02 [aEthWBTC](https://etherscan.io/address/0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8?a=0xb12be28a24e11700bac8e9ab2117fafe3622eef3) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- The module is a separate key set: gnosissafe-bc841b0d-automation-owner-keys is the card of the Safe that controls it, with a run in which three forged keys take what lenders let go from ten such wallets. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 50.20 aEthWBTC ($2.4M), 315 aEthWETH ($0.5M). It owes $2.1M to Aave. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $2.9M of deposits against $2.1M of debt, so $0.7M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. The amount in it is what passed, not the most that can leave.
- Whose money: read over the Safe's whole life, from Etherscan's transfer lists up to block 26,738,500. Only the owner paid in: $6.7M at Aave's prices at the block, of which $4.3M went back out. $2.4M of it had come to the owner within a week before from 0x240cda79 and 0x4a0027ee, neither of which gave it most of its ETH apart from that money, so nothing shows whose that part is (checks came-from-outside, passed-on). $0.5M came from two services, which have sent over 30,000 transactions each (checks service-1, service-2). Of what it holds now, 73.5%, 70.2% and 73.5% is the owner's, by three accountings: in proportion, newest money first, and owners' withdrawals from their own part (held-today). If money the owner had taken out counts as coming back first, it is 85 to 87%. So part is the owner's own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: #6709: confirmed by a second reader (not the finder), who read the Safe's whole life and rewrote the note on whose money it is. `whose` stands.
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2026-12-31: `whose` from operator to mixed: part of what an owner paid in was others' money passing through (#6921).
- 2027-01-01: the owner's share of today's holdings added, and a check for the seven-day wait (#7102).
