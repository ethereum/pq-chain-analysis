---
id: gnosissafe-8180d59b-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8180d59b7175d4064bdfa8138a58e9babffda44a#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3401022
  whose: mixed
  basis: held
activity:
  txs_90d: 29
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
  call: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  fn: "getOwners()(address[])"
  is: ["0x363605c0bde9f1f5053ada30618d95dbfc109bf5", "0xcc400c09ecbac3e0033e4587bdfaabb26223e37d", "0x72b32c1a6a75cbafae36c0ca8e763946d370e766", "0x837219d7a9c666f5542c4559bf17d7b804e5c5fe"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x363605c0bde9f1f5053ada30618d95dbfc109bf5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xcc400c09ecbac3e0033e4587bdfaabb26223e37d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x72b32c1a6a75cbafae36c0ca8e763946d370e766"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x837219d7a9c666f5542c4559bf17d7b804e5c5fe"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  fn: "nonce()(uint256)"
  is: 1067
  says: "the Safe has run 1,067 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x44108f0223a3c3028f5fe7aec7f9bb2e66bef82f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8180d59b7175d4064bdfa8138a58e9babffda44a"]
  is: 563204495603748597518562862
  says: "the Safe holds 563,204,496 ACX"
  for: [what, evidence-3]
- id: taken
  call: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  data: "0x6a76120200000000000000000000000044108f0223a3c3028f5fe7aec7f9bb2e66bef82f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000001d1df30e2655fcdb597f62e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082206347b362072b7ba900bfccae2d8fc0cc52b383768276a965a3a955293553b146b0cab86023a105c158c79909b1b9799fbb14908470c2b2816033343ecd97681c4f0e7f848b523f417793db0067396f34b8f428b7335829d6fc819d4bd23dde92790068d4e0b7eb8cadc170eb766346e6cdf58de17bb250a2079e365007f213ef1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8180d59b7175d4064bdfa8138a58e9babffda44a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the ACX to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  data: "0x6a76120200000000000000000000000044108f0223a3c3028f5fe7aec7f9bb2e66bef82f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000001d1df30e2655fcdb597f62e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082206347b362072b7ba900bfccae2d8fc0cc52b383768276a965a3a955293553b146b0cab86023a105c158c79909b1b9799fbb14908470c2b2816033343ecd97681c4f0e7f848b523f417793db0067396f34b8f428b7335829d6fc819d4bd23dde92790068d4e0b7eb8cadc170eb766346e6cdf58de17bb250a2079e365007f213ef1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  data: "0x6a76120200000000000000000000000044108f0223a3c3028f5fe7aec7f9bb2e66bef82f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000001d1df30e2655fcdb597f62e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082206347b362072b7ba900bfccae2d8fc0cc52b383768276a965a3a955293553b146b0cab86023a105c158c79909b1b9799fbb14908470c2b2816033343ecd97681c4f0e7f848b523f417793db0067396f34b8f428b7335829d6fc819d4bd23dde92790068d4e0b7eb8cadc170eb766346e6cdf58de17bb250a2079e365007f213ef1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8180d59b7175d4064bdfa8138a58e9babffda44a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000363605c0bde9f1f5053ada30618d95dbfc109bf5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000363605c0bde9f1f5053ada30618d95dbfc109bf5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8180d59b7175d4064bdfa8138a58e9babffda44a"]
  is: 1367003857725
  says: "the Safe holds 1,367,004 USDC"
  for: [what, notes]
- id: taken-2
  call: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000000000000013e47c7833d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082d702ce4998faaabd9553fde63bfabfcec423b55fb43f38572b8b9c9d3c15af52337d872a09f3421b0e1349175fce7e2b62a63efe7583708e72e497eac9e0a54a1cca759f16efa6d485f121a45548df95b6c146744bfcf5d37d8c338f07f39bdb0b705c0275783ec0f0b6df62f4b0ee995fe238e195e3912df92adb0854ee2dbdde1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8180d59b7175d4064bdfa8138a58e9babffda44a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 1,367,004 USDC to a stranger"
  for: [what, notes]
- id: payer-paid
  logs: "0x44108f0223a3c3028f5fe7aec7f9bb2e66bef82f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000b524735356985d2f267fa010d681f061dff03715", "0x0000000000000000000000008180d59b7175d4064bdfa8138a58e9babffda44a"]
  from: 16064816
  to: 16064816
  count: 2
  says: "Safe 0xb5247353 paid ACX into this Safe twice in block 16,064,816"
  for: [whose, notes]
- id: own-then
  call: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  at: 16064816
  fn: "getOwners()(address[])"
  is:
    - "0x9c0ba8af79a072930cc41b0f9902ecfade8a340d"
    - "0xcc400c09ecbac3e0033e4587bdfaabb26223e37d"
    - "0x1d933fd71ff07e69f066d50b39a7c34eb3b69f05"
    - "0x837219d7a9c666f5542c4559bf17d7b804e5c5fe"
  says: "this Safe's owners at that block"
  for: [whose, notes]
- id: own-then-need
  call: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  at: 16064816
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it needed two of them"
  for: [whose, notes]
- id: payer-owners
  call: "0xb524735356985d2f267fa010d681f061dff03715"
  at: 16064816
  fn: "getOwners()(address[])"
  is:
    - "0x1d933fd71ff07e69f066d50b39a7c34eb3b69f05"
    - "0x837219d7a9c666f5542c4559bf17d7b804e5c5fe"
    - "0x996267d7d1b7f5046543fede2c2db473ed4f65e9"
    - "0xcc400c09ecbac3e0033e4587bdfaabb26223e37d"
    - "0x1f11d8b72fc1b534448436ba60b4b371276dab33"
  says: "the paying Safe's owners at that block: three are this Safe's too"
  for: [whose, notes]
- id: payer-need
  call: "0xb524735356985d2f267fa010d681f061dff03715"
  at: 16064816
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it needed three, so the shared owners controlled both"
  for: [whose, notes]
- id: payer-source
  tx: "0xacc739fd27b64428b38f2dd4e01762678d39a6d75cdf0f2d4d8cc7be053a17de"
  to: "0x44108f0223a3c3028f5fe7aec7f9bb2e66bef82f"
  ok: true
  says: "0x9a8f92a8 gave the paying Safe 1,000,000,000 ACX in block 15,796,635"
  for: [whose, notes]
- id: gas-before
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  at: 17247117
  fn: "getEthBalance(address)(uint256)"
  args: ["0x837219d7a9c666f5542c4559bf17d7b804e5c5fe"]
  is: 705697635845265
  says: "owner 0x837219d7 had 0.0007 ETH before the next payment"
  for: [whose, notes]
- id: gas-after
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  at: 17247118
  fn: "getEthBalance(address)(uint256)"
  args: ["0x837219d7a9c666f5542c4559bf17d7b804e5c5fe"]
  is: 500705697635845265
  says: "and 0.5007 ETH after it"
  for: [whose, notes]
- id: gas-gift
  tx: "0xf4a5a7f88a9fdee9ea88474dec36b5feb8d7c3db1bdaf71ace2424934f198567"
  to: "0x837219d7a9c666f5542c4559bf17d7b804e5c5fe"
  ok: true
  says: "0x9a8f92a8 sent owner 0x837219d7 0.5 ETH in block 17,247,118"
  for: [whose, notes]
- id: ran-payer
  tx: "0xdf7d69839bd7091af270889abbe00682b695ea51b49acaf5a9fa8b6a22c820b9"
  to: "0xb524735356985d2f267fa010d681f061dff03715"
  ok: true
  says: "that owner then ran the paying Safe, in block 17,494,074"
  for: [whose, notes]
- id: ran-this
  tx: "0xa24bea424879f428811eb962a19f2ecb9e9526cb15ab19599d71aad2f5e8260b"
  to: "0x8180d59b7175d4064bdfa8138a58e9babffda44a"
  ok: true
  says: "and this Safe, in block 17,338,237"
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
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the Safe moves what it holds only with its owners' threshold of approvals, so its funds are the owners', and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "64d7ea1860835de9269abda07a8405872562be2e6dbb4e51af9d00cbd67417e7"
related: []
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 563,204,496 ACX and 1,367,004 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x8180d59b7175d4064bdfa8138a58e9babffda44a#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [ACX](https://etherscan.io/address/0x44108f0223a3c3028f5fe7aec7f9bb2e66bef82f?a=0x8180d59b7175d4064bdfa8138a58e9babffda44a) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x8180d59b7175d4064bdfa8138a58e9babffda44a: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 341.73 ETH + 10 priced tokens = $3,401,022
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 563,204,496 ACX ($22.5M), 1,367,004 USDC ($1.4M), 5,434,520 UMA ($1.1M), 618 WETH ($0.9M), 342 ETH ($0.5M), 5.00 WBTC ($0.2M). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. The owners paid in $8.0M and took out $10.3M. Safe 0xb5247353 left $17.4M. The owners it shares with this Safe control both, and its money came from 0x9a8f92a8, on whose ETH one of them ran both Safes (checks payer-paid to ran-this). So that money counts with the owners'. Others left $98.3M, 0xdf53d436 the most with $28.0M, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: written again at block 26,738,500, with a check for each owner and a run with test keys (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` left open and the card back to a candidate: the old value rested on a count of signatures, not on who paid in (#6921).
- 2026-12-31: `project` emptied: Safe wrote the code and doesn't hold these keys (#6921).
- 2026-12-31: `whose` from open to mixed: a paying Safe with the same controlling owners (#6677).
