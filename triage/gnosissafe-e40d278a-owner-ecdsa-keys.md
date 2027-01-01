---
id: gnosissafe-e40d278a-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xe40d278afd00e6187db21ff8c96d572359ef03bf"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe40d278afd00e6187db21ff8c96d572359ef03bf#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1606578
  whose:
  basis: held
activity:
  txs_90d: 88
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
  call: "0xe40d278afd00e6187db21ff8c96d572359ef03bf"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xe40d278afd00e6187db21ff8c96d572359ef03bf"
  fn: "getOwners()(address[])"
  is: ["0x93a53ff6f963cd2bf69ac57ed7bdabb897668d6f", "0x2fce55e9f3d2bc1daffc2cddab4cf7593e9a3424", "0x0fc4b69958cb2fa320a96d54168b89953a953fbf", "0x69e8372ed157e9b93145ae6ad189debb1689b6b1", "0x200768d3f9c819f3430827c291c399ab9509f061"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x93a53ff6f963cd2bf69ac57ed7bdabb897668d6f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x2fce55e9f3d2bc1daffc2cddab4cf7593e9a3424"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x0fc4b69958cb2fa320a96d54168b89953a953fbf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x69e8372ed157e9b93145ae6ad189debb1689b6b1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x200768d3f9c819f3430827c291c399ab9509f061"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xe40d278afd00e6187db21ff8c96d572359ef03bf"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xe40d278afd00e6187db21ff8c96d572359ef03bf"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xe40d278afd00e6187db21ff8c96d572359ef03bf"
  fn: "nonce()(uint256)"
  is: 633
  says: "the Safe has run 633 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xe40d278afd00e6187db21ff8c96d572359ef03bf"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xe40d278afd00e6187db21ff8c96d572359ef03bf"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe40d278afd00e6187db21ff8c96d572359ef03bf"]
  is: 39428839504599204301857
  says: "the Safe holds 39,429 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0xe40d278afd00e6187db21ff8c96d572359ef03bf"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000002165c445c9f3d1c4308000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ecf7453b0d05aa7df6559492cfcaa6f0b0f29598b6f4b9dd21db0f00e9baa50d1ff258166bf8a924d1aae2d42bc0ba87d8f42689250a4b285b54d6073b64481e1ca698f7409e7dd7a349a22fe65e9fe8b509ca5775e0a7841634f3c3713a742a6b1b8ebf3987e33f03f6f5d1033b784acb0a4320798aa4326d2173fe5634c04c0e1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe40d278afd00e6187db21ff8c96d572359ef03bf":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 9,857 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xe40d278afd00e6187db21ff8c96d572359ef03bf"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000002165c445c9f3d1c4308000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ecf7453b0d05aa7df6559492cfcaa6f0b0f29598b6f4b9dd21db0f00e9baa50d1ff258166bf8a924d1aae2d42bc0ba87d8f42689250a4b285b54d6073b64481e1ca698f7409e7dd7a349a22fe65e9fe8b509ca5775e0a7841634f3c3713a742a6b1b8ebf3987e33f03f6f5d1033b784acb0a4320798aa4326d2173fe5634c04c0e1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xe40d278afd00e6187db21ff8c96d572359ef03bf"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000002165c445c9f3d1c4308000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ecf7453b0d05aa7df6559492cfcaa6f0b0f29598b6f4b9dd21db0f00e9baa50d1ff258166bf8a924d1aae2d42bc0ba87d8f42689250a4b285b54d6073b64481e1ca698f7409e7dd7a349a22fe65e9fe8b509ca5775e0a7841634f3c3713a742a6b1b8ebf3987e33f03f6f5d1033b784acb0a4320798aa4326d2173fe5634c04c0e1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe40d278afd00e6187db21ff8c96d572359ef03bf":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xe40d278afd00e6187db21ff8c96d572359ef03bf"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000093a53ff6f963cd2bf69ac57ed7bdabb897668d6f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe40d278afd00e6187db21ff8c96d572359ef03bf"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xe40d278afd00e6187db21ff8c96d572359ef03bf"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000093a53ff6f963cd2bf69ac57ed7bdabb897668d6f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe40d278afd00e6187db21ff8c96d572359ef03bf"]
  is: 93100017686
  says: "the Safe holds 931 aEthcbBTC"
  for: [what, notes]
- id: taken-2
  call: "0xe40d278afd00e6187db21ff8c96d572359ef03bf"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000000000000056b4c6205000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082d4e50ad6e02f8b456b054c67951556ff98d8835fef521d023f54547256af48d137b9cfb77c94e0f805cecadeae43e4b8c8a9d9c90e07fe3e68fe8bc7d882958d1b5059f3163ed402ce900ef5180d5c5b517b0ad1a0ff4f7086d81a6016366749d01565cc607ca2829e9a8c1de19b7f1592d7e27c93aa46f41f24bf773018c0f39b1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe40d278afd00e6187db21ff8c96d572359ef03bf":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send 233 aEthcbBTC to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0xb3973d459df38ae57797811f2a1fd061da1bc123"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe40d278afd00e6187db21ff8c96d572359ef03bf"]
  is: 39001364972
  says: "the Safe holds 390 spcbBTC"
  for: [what, notes]
- id: debt-aave3
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xe40d278afd00e6187db21ff8c96d572359ef03bf"]
  is: [11164911525894513, 7565570151358739, 1464610290784743, 8428, 8088, 1243767723851244284]
  says: "Aave counts $111.6M of this Safe's deposits and $75.7M of its debt"
  for: [what, justification, notes]
- id: debt-spark
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xe40d278afd00e6187db21ff8c96d572359ef03bf"]
  is: [2954921952510427, 1879017196828018, 557906937407331, 8347, 8247, 1312640117357160874]
  says: "Spark counts $29.5M of this Safe's deposits and $18.8M of its debt"
  for: [what, justification, notes]
- id: paid-by-1
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000007f67f6a09bcb2159b094b64b4acc53d5193aea2e", "0x000000000000000000000000e40d278afd00e6187db21ff8c96d572359ef03bf"]
  from: 19328442
  to: 19328442
  min: 1
  has: "0000000000000000000000000000000000000000000000000000000ba43b7400"
  says: "0x7f67f6a0 paid 500 WBTC into the Safe"
  for: [whose, notes]
- id: paid-by-2
  tx: "0xd852049b50db42e81df52d16935cc985700f798cd183f5758dc18cf0dea3117d"
  to: "0xe40d278afd00e6187db21ff8c96d572359ef03bf"
  ok: true
  says: "0x7f67f6a0 sent 10,000 ETH into the Safe with this transaction"
  for: [whose, notes]
- id: funded-owner
  tx: "0xbd81fcf978a6a8b15a565d55224461d3700caa63d80545bf43878ded94cb594b"
  to: "0x0fc4b69958cb2fa320a96d54168b89953a953fbf"
  ok: true
  says: "0x7f67f6a0 had sent ETH to the owner 0x0fc4b699 with this transaction"
  for: [whose, notes]
- id: busy-payer
  nonce: "0xc9f5296eb3ac266c94568d790b6e91eba7d76a11"
  min: 500000
  says: "0xc9f5296e, the largest payer, has sent over 500,000 transactions"
  for: [notes]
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
- who: r-e40d278a, the row's refuter
  date: 2026-11-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-22
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: A Safe 1.3.0 proxy, 2 of 5 owners, all five code-less keys that have sent transactions; no module,
    no guard; about 218,294 LINK at the block (the old row''s 65.3M USD was stale, the card states the tool''s read).
    MEDIUM, PQ-12: two forged owner keys move everything; the owners can replace each key with swapOwner by a signer
    contract answering the legacy isValidSignature(bytes,bytes). Author A-e40d278a, refuter R-e40d278a agreed with
    no objection; the reader checked the 29 checks and changed nothing.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: two owner approvals are required, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "1570b3e3437b1c94b4c81be76b6706107abc2ce6c99012d0a325e64b8a822d81"
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-5 Safe, five plain ECDSA owners; two test keys send aEthWETH and aEthcbBTC; no modules or guard; swapOwner is a self-call; Aave ($75.7M) and Spark ($18.8M) debts match the front; mixed whose reading in Checks ($5.0M owners plus $20.7M owner's funder against $441.4M others), funder check holds."
  claims: "141f9e4765ca54e12afb41c564742945f36e004052ee701a0eb1012336894e98"
related: []
---

## What happens

This Safe runs any transaction that two of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 39,429 aEthWETH, 931 aEthcbBTC and 390 spcbBTC, less the $75.7M it owes Aave and $18.8M it owes Spark.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xe40d278afd00e6187db21ff8c96d572359ef03bf#readProxyContract) needs two of its five owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 9,857 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0xe40d278afd00e6187db21ff8c96d572359ef03bf) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- value at block 26,738,500: 0.00 ETH + 4 priced tokens = $1,606,578
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 39,429 aEthWETH ($60.5M), 931 aEthcbBTC ($44.5M), 390 spcbBTC ($18.7M), 7,087 spWETH ($10.9M), 3,449 aEthwstETH ($6.6M), 218,294 LINK ($1.6M). It owes $75.7M to Aave and $18.8M to Spark. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: Etherscan's full lists up to block 26,738,500, replayed in order at that block's prices, not re-run here. The owners paid in $5.0M and took out nothing. 0x7f67f6a0 left $20.7M, and it had sent ETH to an owner who then ran the Safe. 0xc9f5296e left $313.7M and 0x82e1762b $65.3M. 0xc9f5296e has sent 509,452 transactions (check busy-payer) and deals with hundreds of accounts: from block 18,000,115 to 18,095,506 it sent 595 token payments to 304 of them. It gave owners ETH too, but it sends ETH to whoever withdraws, so that ties it to nobody. Of what the Safe holds now, at most 0.1% is the owners', by three accountings: in proportion, newest money first, and owners' withdrawals from their own part. Under 1% shows no owners' share.

### Questions

- Whose money is it: the owners' own, or held for others? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: written again at block 26,738,500, with a check for each owner and a run with test keys (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2026-12-31: `whose` changed from users to mixed, now with a reading of who paid in (#6921).
- 2027-01-01: `whose` left open and the card back to a candidate: the owners' share of what it holds now is under 1% (#6921).
