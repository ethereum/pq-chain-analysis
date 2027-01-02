---
id: gnosissafe-a8970a66-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-10 Safe"
status: confirmed
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xa8970a661c177d40163bac9d9828ddd5f99c4f14"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa8970a661c177d40163bac9d9828ddd5f99c4f14#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5528531
  whose: operator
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
  call: "0xa8970a661c177d40163bac9d9828ddd5f99c4f14"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xa8970a661c177d40163bac9d9828ddd5f99c4f14"
  fn: "getOwners()(address[])"
  is: ["0x2cb4257fc1908c68f1e80c9c9c8e8423db4a9ea3", "0xafcbdb8288c0d6be6797e925a7a0ca085ea0b258", "0xbbdbfbf3628a218b827bdcd5bb6c69fc75df0704", "0xd042ef792c8590072bfac3923e0d64f527492538", "0xe629e424278a4883fd14ca1d898ed451c898664f", "0xacfc1b16a2515e00d2d22422d807b3bae0fcc041", "0x77ad8f850b2c920dcaadf72e988b1ac69e0ab094", "0x554300cd0d8dfae8736b2124edc4e0b2eb5ff942", "0xc751b73400b12038805dd9ac7c522110f99fdce9", "0x90b03a7faff148da859e16e11b891ce71086d7af"]
  says: "the ten owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x2cb4257fc1908c68f1e80c9c9c8e8423db4a9ea3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xafcbdb8288c0d6be6797e925a7a0ca085ea0b258"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xbbdbfbf3628a218b827bdcd5bb6c69fc75df0704"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xd042ef792c8590072bfac3923e0d64f527492538"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xe629e424278a4883fd14ca1d898ed451c898664f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xacfc1b16a2515e00d2d22422d807b3bae0fcc041"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x77ad8f850b2c920dcaadf72e988b1ac69e0ab094"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x554300cd0d8dfae8736b2124edc4e0b2eb5ff942"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0xc751b73400b12038805dd9ac7c522110f99fdce9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0x90b03a7faff148da859e16e11b891ce71086d7af"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xa8970a661c177d40163bac9d9828ddd5f99c4f14"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xa8970a661c177d40163bac9d9828ddd5f99c4f14"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xa8970a661c177d40163bac9d9828ddd5f99c4f14"
  fn: "nonce()(uint256)"
  is: 135
  says: "the Safe has run 135 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xa8970a661c177d40163bac9d9828ddd5f99c4f14"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xa8970a661c177d40163bac9d9828ddd5f99c4f14"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xb576765fb15505433af24fee2c0325895c559fb2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa8970a661c177d40163bac9d9828ddd5f99c4f14"]
  is: 760294755983201382966019
  says: "the Safe holds 760,295 senPYUSDmain"
  for: [what, evidence-3]
- id: taken
  call: "0xa8970a661c177d40163bac9d9828ddd5f99c4f14"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000a0ffa94b807686702303000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104b689bcfe95a8efba6b339b40aa0d2be81f7eac167def3b35836ad3b0e8863e705d8f16b010ad85a5657831e4fec081fc9f0cd60acde35eec0c964c74eb1820fb1b17786901d50a802a5ce04c9ee3d7f9cf1ee5267433e501212688bc4a5c819b242d6d2d4aad183bb7bb7a1a99b3e247740edacb8aa5c671c27cd9b7486bcfa3161b9f3703723c4f1f3fb1a490c2bbf74c0cd97f414e0a54cadd0752393b521fb58479b9ba6e449db37170267def167a01b3480edba261508ce391b28bb179bcf3c91bd20a7e3cf2382b109e72fd4ca71277e3e031ffea993eb5e6a90f81e7c4c0c2d075e4241aa01d8cf9508140fb582504351d53f76f710c37d37e600698ac80f8311b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa8970a661c177d40163bac9d9828ddd5f99c4f14":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the senPYUSDmain to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa8970a661c177d40163bac9d9828ddd5f99c4f14"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000a0ffa94b807686702303000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104b689bcfe95a8efba6b339b40aa0d2be81f7eac167def3b35836ad3b0e8863e705d8f16b010ad85a5657831e4fec081fc9f0cd60acde35eec0c964c74eb1820fb1b17786901d50a802a5ce04c9ee3d7f9cf1ee5267433e501212688bc4a5c819b242d6d2d4aad183bb7bb7a1a99b3e247740edacb8aa5c671c27cd9b7486bcfa3161b9f3703723c4f1f3fb1a490c2bbf74c0cd97f414e0a54cadd0752393b521fb58479b9ba6e449db37170267def167a01b3480edba261508ce391b28bb179bcf3c91bd20a7e3cf2382b109e72fd4ca71277e3e031ffea993eb5e6a90f81e7c4c0c2d075e4241aa01d8cf9508140fb582504351d53f76f710c37d37e600698ac80f8311b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xa8970a661c177d40163bac9d9828ddd5f99c4f14"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000a0ffa94b807686702303000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104b689bcfe95a8efba6b339b40aa0d2be81f7eac167def3b35836ad3b0e8863e705d8f16b010ad85a5657831e4fec081fc9f0cd60acde35eec0c964c74eb1820fb1b17786901d50a802a5ce04c9ee3d7f9cf1ee5267433e501212688bc4a5c819b242d6d2d4aad183bb7bb7a1a99b3e247740edacb8aa5c671c27cd9b7486bcfa3161b9f3703723c4f1f3fb1a490c2bbf74c0cd97f414e0a54cadd0752393b521fb58479b9ba6e449db37170267def167a01b3480edba261508ce391b28bb179bcf3c91bd20a7e3cf2382b109e72fd4ca71277e3e031ffea993eb5e6a90f81e7c4c0c2d075e4241aa01d8cf9508140fb582504351d53f76f710c37d37e600698ac80f8311b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa8970a661c177d40163bac9d9828ddd5f99c4f14":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xa8970a661c177d40163bac9d9828ddd5f99c4f14"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002cb4257fc1908c68f1e80c9c9c8e8423db4a9ea3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa8970a661c177d40163bac9d9828ddd5f99c4f14"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa8970a661c177d40163bac9d9828ddd5f99c4f14"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002cb4257fc1908c68f1e80c9c9c8e8423db4a9ea3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: paid-by-owner-1
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e629e424278a4883fd14ca1d898ed451c898664f", "0x000000000000000000000000a8970a661c177d40163bac9d9828ddd5f99c4f14"]
  from: 19505148
  to: 19505148
  min: 1
  has: "000000000000000000000000000000000000000000000000000001d1a94a2000"
  says: "owner 0xe629e424 paid 2,000,000 USDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e629e424278a4883fd14ca1d898ed451c898664f", "0x000000000000000000000000a8970a661c177d40163bac9d9828ddd5f99c4f14"]
  from: 19505160
  to: 19505160
  min: 1
  has: "000000000000000000000000000000000000000000000000000001ba60d33800"
  says: "owner 0xe629e424 paid 1,900,000 USDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-3
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e629e424278a4883fd14ca1d898ed451c898664f", "0x000000000000000000000000a8970a661c177d40163bac9d9828ddd5f99c4f14"]
  from: 19505131
  to: 19505131
  min: 1
  has: "000000000000000000000000000000000000000000000000000000e8d4a51000"
  says: "owner 0xe629e424 paid 1,000,000 USDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-4
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e629e424278a4883fd14ca1d898ed451c898664f", "0x000000000000000000000000a8970a661c177d40163bac9d9828ddd5f99c4f14"]
  from: 21538375
  to: 21538375
  min: 1
  has: "000000000000000000000000000000000000000000000000000000e8b6d7ab00"
  says: "owner 0xe629e424 paid 999,500 USDT into the Safe"
  for: [whose, notes]
- id: paid-by-owner-5
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000e629e424278a4883fd14ca1d898ed451c898664f", "0x000000000000000000000000a8970a661c177d40163bac9d9828ddd5f99c4f14"]
  from: 21538375
  to: 21538375
  min: 1
  has: "000000000000000000000000000000000000000000000000000000e8b6d7ab00"
  says: "owner 0xe629e424 paid 999,500 USDC into the Safe"
  for: [whose, notes]
- id: holds-2
  call: "0xfc3212bd9ad9a28da6b2bd50a2918969c126894f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa8970a661c177d40163bac9d9828ddd5f99c4f14"]
  is: 1489650243911316439891938
  says: "the Safe holds 1,489,650 RLUSD/USDC-gauge"
  for: [what, notes]
- id: taken-2
  call: "0xa8970a661c177d40163bac9d9828ddd5f99c4f14"
  data: "0x6a761202000000000000000000000000fc3212bd9ad9a28da6b2bd50a2918969c126894f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000013b7219fe2c17b1a0ffe2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104271637dbc70743774640483501fea12854032c93ddb020c92ea1dccf6cb44fff3748274dd39d84f1e1814ed87686acc57eb45cfc2df6d475a63b3ea7e1bfd90c1b848187909181027fe0536c2ab396cd40bb7d3d2035c065c292a4411c5c679b3406d12cf282aafb0fb9555acd5eff2640af36d954de13b4cf0771b0b20210eb331b4b587fd4ba2fbb2ad5566df03ad379f4939aa0d9f41f95d7ec9f365743a372b86e09e832d37e0f7087fb867a1447612ff94ccc2ddc9c4ef13ebf2f57a272ca121cde190744b554a2cc11dd08eaa85826bab28eadf6f546d733ca5fb06de2d134182521509b90ef6e3fd423b9831fdac830f10ca1866e69bb867c8275b8ae01fb441c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa8970a661c177d40163bac9d9828ddd5f99c4f14":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 1,489,650 RLUSD/USDC-gauge to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x28b3a8fb53b741a8fd78c0fb9a6b2393d896a43d"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa8970a661c177d40163bac9d9828ddd5f99c4f14"]
  is: 1403704969499
  says: "the Safe holds 1,403,705 spUSDC"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c8e7-026d-729e-9161-e7b375f65507, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at block 26,738,500: four forged owner keys meet the 4-of-10 threshold, the owners can swap in signer contracts, and whose is operator from the corrected whole-life reading."
  claims: "41df64a54cea65367064ad7bc8bbfd63e29ac456c11a66357581fd11d63d2adb"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at block 26,738,500: 4-of-10 plain ECDSA owners, no modules or guard, 760,295 senPYUSDmain, 1,489,650 RLUSD/USDC-gauge and 1,403,705 spUSDC held; test keys move them."
  claims: "5d580896c7bc03a726973ea038163449d8161ad8feb9e7853c2d1a32fc3623e3"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $5,528,531 equals the tool's figure (verify --value, deposits net of debt); the named vault and lender positions sum to $4.2M on deposit; changed sentences match; nothing else changed."
  claims: "bcae00f1ee15771fedd1ce710df6ddaac4b0521ec3f4092a785b12668304e7f8"
related: []
---

## What happens

This Safe runs any transaction that four of its ten owners sign. All ten owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 760,295 senPYUSDmain, 1,489,650 RLUSD/USDC-gauge and 1,403,705 spUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xa8970a661c177d40163bac9d9828ddd5f99c4f14#readProxyContract) needs four of its ten owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [senPYUSDmain](https://etherscan.io/address/0xb576765fb15505433af24fee2c0325895c559fb2?a=0xa8970a661c177d40163bac9d9828ddd5f99c4f14) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xa8970a661c177d40163bac9d9828ddd5f99c4f14: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 4 priced tokens = $5,528,531, of it $4,197,851 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 760,295 senPYUSDmain ($1.5M), 1,489,650 RLUSD/USDC-gauge ($1.5M), 1,403,705 spUSDC ($1.5M), 1,252,567 DAI ($1.3M), 1,026,989 steakUSDC ($1.2M), 74,148 RLUSD ($74k). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: owner 0xe629e424 paid in 5,899,500 USDC and 999,500 USDT (checks paid-by-owner). At the block's prices that is worth about $6.9M, more than the $5.5M the Safe holds. About $810k left again after the first of these payments, by a count of all its transfers; the rest covers 90% of the balance or more. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: `whose` counted again: money that left later is taken off, and where the owner's payment came from is checked (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
