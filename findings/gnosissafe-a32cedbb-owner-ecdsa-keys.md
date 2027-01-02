---
id: gnosissafe-a32cedbb-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-1 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owner can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xa32cedbb23255321497c543471121068327dc1cb"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa32cedbb23255321497c543471121068327dc1cb#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2186589
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace the ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0xa32cedbb23255321497c543471121068327dc1cb"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xa32cedbb23255321497c543471121068327dc1cb"
  fn: "getOwners()(address[])"
  is: ["0x8bd1dccb2d1991090e8b5eec9471c828d94f37e4"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x8bd1dccb2d1991090e8b5eec9471c828d94f37e4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xa32cedbb23255321497c543471121068327dc1cb"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xa32cedbb23255321497c543471121068327dc1cb"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xa32cedbb23255321497c543471121068327dc1cb"
  fn: "nonce()(uint256)"
  is: 27
  says: "the Safe has run 27 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xa32cedbb23255321497c543471121068327dc1cb"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xa32cedbb23255321497c543471121068327dc1cb"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa32cedbb23255321497c543471121068327dc1cb"]
  is: 1865410049737563099737
  says: "the Safe holds 1,865 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0xa32cedbb23255321497c543471121068327dc1cb"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001947f0f337b2cd3496000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f483e1144a362fcc895a33265c041d91617eb4c458f57d9fe87e45e644bbaef73a74801b98714acde447ef7fd42c0917e1224fb4944e6a67561c1178e4bf2f051c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa32cedbb23255321497c543471121068327dc1cb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 466 of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa32cedbb23255321497c543471121068327dc1cb"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001947f0f337b2cd3496000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f483e1144a362fcc895a33265c041d91617eb4c458f57d9fe87e45e644bbaef73a74801b98714acde447ef7fd42c0917e1224fb4944e6a67561c1178e4bf2f051c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xa32cedbb23255321497c543471121068327dc1cb"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008bd1dccb2d1991090e8b5eec9471c828d94f37e4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa32cedbb23255321497c543471121068327dc1cb"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa32cedbb23255321497c543471121068327dc1cb"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008bd1dccb2d1991090e8b5eec9471c828d94f37e4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xa32cedbb23255321497c543471121068327dc1cb"]
  is: [413591232294611, 193960499543181, 133851911173527, 8239, 7926, 1757035442661780176]
  says: "Aave counts $4.1M of this Safe's deposits and $1.9M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa32cedbb23255321497c543471121068327dc1cb"]
  is: 1149628415
  says: "the Safe holds 11.50 aEthWBTC"
  for: [what, notes]
- id: taken-2
  call: "0xa32cedbb23255321497c543471121068327dc1cb"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000000000000004485efff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414a52121571a30e9f4aa0bb9a00c477ddb4d28b4ba4b1e67f46a5a923cdcc57931878f9314632db8310d9c34867ee72ba2a4a324a960d7348072525c4985614491b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa32cedbb23255321497c543471121068327dc1cb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 11.50 aEthWBTC to a stranger"
  for: [what, notes]
- id: funds-signer
  tx: "0x890a358898157239d03b7c8dca258fa33f603193bdde49b60979d6de69327f69"
  to: "0x8bd1dccb2d1991090e8b5eec9471c828d94f37e4"
  ok: true
  says: "0x1b4f74d3 gave owner 0x8bd1dccb 245.68 ETH"
  for: [whose, notes]
- id: paid-by-owner
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008bd1dccb2d1991090e8b5eec9471c828d94f37e4", "0x000000000000000000000000a32cedbb23255321497c543471121068327dc1cb"]
  from: 20464632
  to: 20464632
  min: 1
  has: "00000000000000000000000000000000000000000000000b630cbc3608d9b20f"
  says: "52 blocks later the owner paid 210.05 wstETH into the Safe"
  for: [whose, notes]
- id: outside-1
  tx: "0x6e5f0dbdbf982174231d2964ac1f4b30d2313117c72b9f79995aba344a25ebf5"
  to: "0x8bd1dccb2d1991090e8b5eec9471c828d94f37e4"
  ok: true
  says: "0xf85c64ef paid the owner 227 ETH"
  for: [whose, notes]
- id: passed-1
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008bd1dccb2d1991090e8b5eec9471c828d94f37e4", "0x000000000000000000000000a32cedbb23255321497c543471121068327dc1cb"]
  from: 20178829
  to: 20178829
  min: 1
  has: "00000000000000000000000000000000000000000000000cdeff6587e30a1d39"
  says: "of 278 ETH the owner then made 237.43 wstETH and paid it into the Safe"
  for: [whose, notes]
- id: outside-2
  tx: "0x11cfea533350d01bb95f0f57f4c0255abe418bbc042d1f3e1dc21c1eebfa5bcf"
  to: "0x8bd1dccb2d1991090e8b5eec9471c828d94f37e4"
  ok: true
  says: "0x28c6c062 paid the owner 166 ETH"
  for: [whose, notes]
- id: passed-2
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008bd1dccb2d1991090e8b5eec9471c828d94f37e4", "0x000000000000000000000000a32cedbb23255321497c543471121068327dc1cb"]
  from: 23896353
  to: 23896353
  min: 1
  has: "00000000000000000000000000000000000000000000000760c961c957505557"
  says: "30 blocks later the owner paid 136.10 wstETH into the Safe"
  for: [whose, notes]
- id: outside-3
  tx: "0x1709613d33977608095a7433f4b87d9aafe0206c7e9650ef4728cf3ee2ebfc55"
  to: "0x8bd1dccb2d1991090e8b5eec9471c828d94f37e4"
  ok: true
  says: "0x4976a4a0 paid the owner 246 ETH"
  for: [whose, notes]
- id: passed-3
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008bd1dccb2d1991090e8b5eec9471c828d94f37e4", "0x000000000000000000000000a32cedbb23255321497c543471121068327dc1cb"]
  from: 24377494
  to: 24377494
  min: 1
  has: "0000000000000000000000000000000000000000000000098c6a4ba13909c5f0"
  says: "67 blocks later the owner paid 176.14 wstETH into the Safe"
  for: [whose, notes]
- id: outside-4
  tx: "0xf61c269f1085fbf74c8fcb0500bad78384c40dc4f16c67496b05e53c6f316942"
  to: "0x8bd1dccb2d1991090e8b5eec9471c828d94f37e4"
  ok: true
  says: "0x21a31ee1 paid the owner 430 ETH"
  for: [whose, notes]
- id: passed-4
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008bd1dccb2d1991090e8b5eec9471c828d94f37e4", "0x000000000000000000000000a32cedbb23255321497c543471121068327dc1cb"]
  from: 25254344
  to: 25254344
  min: 1
  has: "000000000000000000000000000000000000000000000012db0837748acf7b70"
  says: "97 blocks later the owner paid 347.82 wstETH into the Safe"
  for: [whose, notes]
- id: outside-5
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000690c3eebf6ee237f00fc96f9766282f096c191cc", "0x0000000000000000000000008bd1dccb2d1991090e8b5eec9471c828d94f37e4"]
  from: 26560567
  to: 26560567
  min: 1
  has: "000000000000000000000000000000000000000000000000000000004485e92e"
  says: "0x690c3eeb paid the owner 11.50 WBTC"
  for: [whose, notes]
- id: passed-5
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008bd1dccb2d1991090e8b5eec9471c828d94f37e4", "0x000000000000000000000000a32cedbb23255321497c543471121068327dc1cb"]
  from: 26560610
  to: 26560610
  min: 1
  has: "000000000000000000000000000000000000000000000000000000004485e92e"
  says: "43 blocks later the owner paid it into the Safe"
  for: [whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at block 26,738,500: one forged owner key meets the 1-of-1 threshold, the owners can swap in signer contracts, and whose is operator from the corrected whole-life reading."
  claims: "b27df8441328df784d4960f355e31cb498b84ed767ef73fa77fa840d558d7fe3"
- who: "skylenet:T-01a2cae1-61fd-7188-b1af-3e74b5fad06c, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the new 11.50 aEthWBTC holding and $1.9M Aave debt match the balance, debt and test-run checks; whose operator follows from the owners' payments."
  claims: "1d0c9f193dbc6abd76ffc23219c3da090458c742cd4e079f8b4577a8f3f66742"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fix holds: 0x1b4f74d3 ties to the owner (over half its ETH at 20 of 27 runs, all 27 newest-first); the 5 untied payers and their payments-in check out: 854 wstETH and 11.50 WBTC, still held."
  claims: "5f3f5656a86b333e33c858ba130e95ff1aae516368a4d3aa4aab189754f706fc"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $2,186,589 equals the value tool's figure at the block (was $0 without deposits); the on-deposit part matches; only value text and History changed."
  claims: "7646c6cb766607e67237ca7e4e38674fc84bf50579984c5e34b3c6ccb795dc95"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 1,865 aEthwstETH and 11.50 aEthWBTC, less the $1.9M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xa32cedbb23255321497c543471121068327dc1cb#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 466 [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0xa32cedbb23255321497c543471121068327dc1cb) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xa32cedbb23255321497c543471121068327dc1cb: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $2,186,589, of it $2,186,589 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 1,865 aEthwstETH ($3.6M), 11.50 aEthWBTC ($0.6M). It owes $1.9M to Aave. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $4.1M of deposits against $1.9M of debt, so $2.2M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. Only the owner paid in: $4.5M, and took out $2.1M. 0x1b4f74d3 counts as the owner's side: it gave the owner most of the ETH it ran the Safe with (funds-signer). Part had come to the owner just before from five other accounts, and nothing shows whose that is: about 854 of the 1,865 wstETH, and all 11.50 WBTC (outside-1 to passed-5). None of it has left. So part is the owner's own (paid-by-owner) and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2026-12-31: `whose` from operator to mixed: part of what an owner paid in was others' money passing through (#6921).
- 2027-01-01: the sentence on who gave the owner its ETH was wrong: 0x1b4f74d3 gave most of it. The payers that don't count are named instead, each with checks (the census, #7102). `mixed` stands.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
