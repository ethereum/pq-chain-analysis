---
id: gnosissafe-18d336d3-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x18d336d33a5be54cc62c9034e3a66e3220aa268a"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x18d336d33a5be54cc62c9034e3a66e3220aa268a#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1513526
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
  call: "0x18d336d33a5be54cc62c9034e3a66e3220aa268a"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x18d336d33a5be54cc62c9034e3a66e3220aa268a"
  fn: "getOwners()(address[])"
  is: ["0xb7e13876e18ea164f0cb3bcc25741d1ae18d1ef4", "0xcc401649651a98ad9aede0146b89fa567c98bbb3", "0x3dc5fcb0ad5835c6059112e51a75b57dba668eb8", "0x721ab4894c6c869b35276c2be101e660d052c1f4", "0x849738999ba1f3d995d28bdb35efa2e47b4c8203", "0x915dc866e2e5e64f912a5ac1d40e3be4597f172a", "0x3000be80ad204d327990eb403654acd1eaa8eceb"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xb7e13876e18ea164f0cb3bcc25741d1ae18d1ef4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xcc401649651a98ad9aede0146b89fa567c98bbb3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x3dc5fcb0ad5835c6059112e51a75b57dba668eb8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x721ab4894c6c869b35276c2be101e660d052c1f4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x849738999ba1f3d995d28bdb35efa2e47b4c8203"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x915dc866e2e5e64f912a5ac1d40e3be4597f172a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x3000be80ad204d327990eb403654acd1eaa8eceb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5-need
  call: "0x849738999ba1f3d995d28bdb35efa2e47b4c8203"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0x18d336d33a5be54cc62c9034e3a66e3220aa268a"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x18d336d33a5be54cc62c9034e3a66e3220aa268a"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x18d336d33a5be54cc62c9034e3a66e3220aa268a"
  fn: "nonce()(uint256)"
  is: 55
  says: "the Safe has run 55 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x18d336d33a5be54cc62c9034e3a66e3220aa268a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x18d336d33a5be54cc62c9034e3a66e3220aa268a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x18d336d33a5be54cc62c9034e3a66e3220aa268a"]
  is: 1515026014531
  says: "the Safe holds 1,515,026 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x18d336d33a5be54cc62c9034e3a66e3220aa268a"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000160be966143000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f8f5e5352726b9c1e3f9d589f5210ecbf1f1c9e883df1c85e5b8b240f72487c30b0dc17770164dfb06ebbc6302094af53857677331b74de98b0f25242de201391bc39f859d0fc7533a03285c38bd209446e241d0811fb5c23f1db25c8458262bac0571ce2cf3e88509d5404da8c4e415bc3512a34ece53a47bd31451d10a8a5c781c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x18d336d33a5be54cc62c9034e3a66e3220aa268a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x18d336d33a5be54cc62c9034e3a66e3220aa268a"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000160be966143000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f8f5e5352726b9c1e3f9d589f5210ecbf1f1c9e883df1c85e5b8b240f72487c30b0dc17770164dfb06ebbc6302094af53857677331b74de98b0f25242de201391bc39f859d0fc7533a03285c38bd209446e241d0811fb5c23f1db25c8458262bac0571ce2cf3e88509d5404da8c4e415bc3512a34ece53a47bd31451d10a8a5c781c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x18d336d33a5be54cc62c9034e3a66e3220aa268a"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000160be966143000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f8f5e5352726b9c1e3f9d589f5210ecbf1f1c9e883df1c85e5b8b240f72487c30b0dc17770164dfb06ebbc6302094af53857677331b74de98b0f25242de201391bc39f859d0fc7533a03285c38bd209446e241d0811fb5c23f1db25c8458262bac0571ce2cf3e88509d5404da8c4e415bc3512a34ece53a47bd31451d10a8a5c781c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x18d336d33a5be54cc62c9034e3a66e3220aa268a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x18d336d33a5be54cc62c9034e3a66e3220aa268a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b7e13876e18ea164f0cb3bcc25741d1ae18d1ef4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x18d336d33a5be54cc62c9034e3a66e3220aa268a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x18d336d33a5be54cc62c9034e3a66e3220aa268a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b7e13876e18ea164f0cb3bcc25741d1ae18d1ef4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x1b9cef6bdd029f378c511e5e6c20ee556b6781b9"
  fn: "getOwners()(address[])"
  is: ["0xb7e13876e18ea164f0cb3bcc25741d1ae18d1ef4", "0x721ab4894c6c869b35276c2be101e660d052c1f4", "0x3dc5fcb0ad5835c6059112e51a75b57dba668eb8", "0xf5b16239f88b54894e03e0293d3d7fddeb9f9070", "0xe75d7324d6bc4e70a200c5e268160332f43b2d2b", "0x3000be80ad204d327990eb403654acd1eaa8eceb", "0xc4143711aa5bd6d37f1b0a690120aa5859e32a93", "0x915dc866e2e5e64f912a5ac1d40e3be4597f172a", "0x61af7a48b0eea8481e5a055a35f829d0e8505fe3"]
  says: "Safe 0x1b9cef6b has 5 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x1b9cef6bdd029f378c511e5e6c20ee556b6781b9"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs 3 of them"
  for: [what, notes]
- id: shared-2
  call: "0x38ad13d4878c1a38136fa66c884dddf67280d136"
  fn: "getOwners()(address[])"
  is: ["0xb7e13876e18ea164f0cb3bcc25741d1ae18d1ef4", "0x7d201ab766ddb05b8219f9ed91dfb76ee6ceed35", "0xbe73dea9c8dcddb6b03f7e5797b85982065fe34e", "0x721ab4894c6c869b35276c2be101e660d052c1f4", "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"]
  says: "Safe 0x38ad13d4 has 2 of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0x38ad13d4878c1a38136fa66c884dddf67280d136"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-3
  call: "0x00354d59e829fb79e2ff7d8a022553728520cb6a"
  fn: "getOwners()(address[])"
  is: ["0xb7e13876e18ea164f0cb3bcc25741d1ae18d1ef4", "0x849738999ba1f3d995d28bdb35efa2e47b4c8203", "0xcc401649651a98ad9aede0146b89fa567c98bbb3", "0x3dc5fcb0ad5835c6059112e51a75b57dba668eb8", "0x721ab4894c6c869b35276c2be101e660d052c1f4", "0x915dc866e2e5e64f912a5ac1d40e3be4597f172a", "0x3000be80ad204d327990eb403654acd1eaa8eceb"]
  says: "Safe 0x00354d59 has 7 of the same owners"
  for: [what, notes]
- id: shared-3-need
  call: "0x00354d59e829fb79e2ff7d8a022553728520cb6a"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs 3 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1b9cef6bdd029f378c511e5e6c20ee556b6781b9"]
  is: 9291829271750
  says: "what 0x1b9cef6b holds in USDC, the group's largest holding"
  for: [what, notes]
- id: shared-2-holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x38ad13d4878c1a38136fa66c884dddf67280d136"]
  is: 6936090
  says: "what 0x38ad13d4 holds in USDC, the group's largest holding"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-1b9cef6b-owner-ecdsa-keys, safe-38ad13d4-owner-ecdsa-keys, gnosissafe-00354d59-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that two of its seven owners sign. Six owners are ECDSA keys, and one is itself a Safe. A quantum attacker who derives two of them can take all it holds, above all 1,515,026 USDT. Three of the same keys also open three more Safes; the four hold about $16 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x18d336d33a5be54cc62c9034e3a66e3220aa268a#readProxyContract) needs two of its seven owners; six are keys and one is itself a Safe.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x18d336d33a5be54cc62c9034e3a66e3220aa268a) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x18d336d33a5be54cc62c9034e3a66e3220aa268a: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $1,513,526
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDT $1.5M; $1.5M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x1b9cef6b $12.0M, 0x38ad13d4 nothing, 0x00354d59 $2.9M. With this one's $1.5M, $16.4M in all.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
