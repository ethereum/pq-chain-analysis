---
id: gnosissafel2-79710df1-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x79710df1525dc71a8fb83959c230250da5979ac7"
  name: "GnosisSafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x79710df1525dc71a8fb83959c230250da5979ac7#code
  proxy_of: "0x3e5c63644e683549055b9be8653de26e0b4cd36e"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 11882607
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
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0x79710df1525dc71a8fb83959c230250da5979ac7"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x79710df1525dc71a8fb83959c230250da5979ac7"
  fn: "getOwners()(address[])"
  is: ["0xba3698e85aa8b607defd82f15721352591fff559", "0x5e76bf6bc737456f1270e507bd59247ab652726c", "0x9786fb602bffe86864ae5f8c1aa918c6659f1449"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xba3698e85aa8b607defd82f15721352591fff559"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x5e76bf6bc737456f1270e507bd59247ab652726c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x9786fb602bffe86864ae5f8c1aa918c6659f1449"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x79710df1525dc71a8fb83959c230250da5979ac7"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x79710df1525dc71a8fb83959c230250da5979ac7"
  slot: "0x0"
  is: "0x0000000000000000000000003e5c63644e683549055b9be8653de26e0b4cd36e"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x79710df1525dc71a8fb83959c230250da5979ac7"
  fn: "nonce()(uint256)"
  is: 6
  says: "the Safe has run 6 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x79710df1525dc71a8fb83959c230250da5979ac7"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x79710df1525dc71a8fb83959c230250da5979ac7"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x79710df1525dc71a8fb83959c230250da5979ac7"]
  is: 11884148586367249599922173
  says: "the Safe holds 11,884,149 DAI"
  for: [what, evidence-3]
- id: taken
  call: "0x79710df1525dc71a8fb83959c230250da5979ac7"
  data: "0x6a7612020000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000009d490fc5baf3f95a37ffd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f8285dbc19ce3241d21a3e3c85048ddcb27e127a1a6a2bf3c84e6dc564de73f65240bb94cc065c3c6a38b6c268c7b3a2583b3600887881c80f98930b54587c0b1bae882f7e2c5ea6ed01b835826f014c2e550178be5577668b6cf666d1fd2011232e17858bd18e22f7a4de8c251aba56457168de3ed78975a06e3d88bd6849e5831c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x79710df1525dc71a8fb83959c230250da5979ac7":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the DAI to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x79710df1525dc71a8fb83959c230250da5979ac7"
  data: "0x6a7612020000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000009d490fc5baf3f95a37ffd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f8285dbc19ce3241d21a3e3c85048ddcb27e127a1a6a2bf3c84e6dc564de73f65240bb94cc065c3c6a38b6c268c7b3a2583b3600887881c80f98930b54587c0b1bae882f7e2c5ea6ed01b835826f014c2e550178be5577668b6cf666d1fd2011232e17858bd18e22f7a4de8c251aba56457168de3ed78975a06e3d88bd6849e5831c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x79710df1525dc71a8fb83959c230250da5979ac7"
  data: "0x6a7612020000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000009d490fc5baf3f95a37ffd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f8285dbc19ce3241d21a3e3c85048ddcb27e127a1a6a2bf3c84e6dc564de73f65240bb94cc065c3c6a38b6c268c7b3a2583b3600887881c80f98930b54587c0b1bae882f7e2c5ea6ed01b835826f014c2e550178be5577668b6cf666d1fd2011232e17858bd18e22f7a4de8c251aba56457168de3ed78975a06e3d88bd6849e5831c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x79710df1525dc71a8fb83959c230250da5979ac7":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x79710df1525dc71a8fb83959c230250da5979ac7"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ba3698e85aa8b607defd82f15721352591fff559000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x79710df1525dc71a8fb83959c230250da5979ac7"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x79710df1525dc71a8fb83959c230250da5979ac7"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ba3698e85aa8b607defd82f15721352591fff559000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: funds-owner
  tx: "0x811d2d4585634da914c8bd3bf2c3620e2583352f125696d9d4275d4e8e5c3517"
  to: "0x5e76bf6bc737456f1270e507bd59247ab652726c"
  ok: true
  says: "0x700479d9 sent owner 0x5e76bf6b 0.01 ETH"
  for: [whose, notes]
- id: owner-had-none
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x5e76bf6bc737456f1270e507bd59247ab652726c"]
  is: 0
  at: 26046832
  says: "the block before, that owner held no ETH"
  for: [whose, notes]
- id: owner-had
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x5e76bf6bc737456f1270e507bd59247ab652726c"]
  is: 6417722775986834
  at: 26102542
  says: "the block before its only run of this Safe, it held 0.0064 ETH"
  for: [whose, notes]
- id: owner-runs
  tx: "0x89bf127279ea81c3987d6216d4f15ef834b2ae8f1fe3c40bb7116b2eafd710a8"
  to: "0x79710df1525dc71a8fb83959c230250da5979ac7"
  ok: true
  says: "owner 0x5e76bf6b then ran this Safe, its only run"
  for: [whose, notes]
- id: a-1
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000700479d9abe9ac4bf13b7682a32f87f65836648b", "0x00000000000000000000000073a3a3e88ad35632cfae2d7ae8f0b9b1a3264452"]
  from: 25988460
  to: 25988460
  min: 1
  has: "00000000000000000000000000000000000000000000000000000482cc8c35e9"
  says: "route A: 0x700479d9 sent 0x73a3a3e8 4,959,824 USDT"
  for: [whose, notes]
- id: a-2
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000073a3a3e88ad35632cfae2d7ae8f0b9b1a3264452", "0x0000000000000000000000004911fd008a5c5788c72d84a71d3d602117c1e17d"]
  from: 26102443
  to: 26102443
  min: 1
  has: "00000000000000000000000000000000000000000000000000000482d28216e9"
  says: "route A: it passed 4,959,924 USDT to 0x4911fd00"
  for: [whose, notes]
- id: a-3
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004911fd008a5c5788c72d84a71d3d602117c1e17d", "0x00000000000000000000000079710df1525dc71a8fb83959c230250da5979ac7"]
  from: 26102457
  to: 26102457
  min: 1
  has: "0000000000000000000000000000000000000000000419d7a667ffaec22e82e7"
  says: "route A: swapped, 4,957,740 DAI reached the Safe"
  for: [whose, notes]
- id: b-1
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000700479d9abe9ac4bf13b7682a32f87f65836648b", "0x000000000000000000000000410656c2bdbaa99086c16e938fdbae89677d7f42"]
  from: 25786642
  to: 25787044
  count: 4
  says: "route B: 0x700479d9 sent 0x410656c2 3,985,349 USDT in four payments"
  for: [whose, notes]
- id: b-2
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000410656c2bdbaa99086c16e938fdbae89677d7f42", "0x0000000000000000000000004911fd008a5c5788c72d84a71d3d602117c1e17d"]
  from: 26102494
  to: 26102494
  min: 1
  has: "0000000000000000000000000000000000000000000000000000039fef45722f"
  says: "route B: it passed 3,985,449 USDT to 0x4911fd00"
  for: [whose, notes]
- id: b-3
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004911fd008a5c5788c72d84a71d3d602117c1e17d", "0x00000000000000000000000079710df1525dc71a8fb83959c230250da5979ac7"]
  from: 26102506
  to: 26102506
  min: 1
  has: "000000000000000000000000000000000000000000034b945d9bd2e581027400"
  says: "route B: swapped, 3,983,692 DAI reached the Safe"
  for: [whose, notes]
- id: c-1
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000700479d9abe9ac4bf13b7682a32f87f65836648b", "0x0000000000000000000000000d51cc64a6a076519cfa9afadd250e9273812a03"]
  from: 26044448
  to: 26044448
  min: 1
  has: "000000000000000000000000000000000000000000000000000004830515b0a5"
  says: "route C: 0x700479d9 sent 0x0d51cc64 4,960,773 USDT"
  for: [whose, notes]
- id: c-2
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000d51cc64a6a076519cfa9afadd250e9273812a03", "0x0000000000000000000000005e76bf6bc737456f1270e507bd59247ab652726c"]
  from: 26046790
  to: 26046976
  count: 2
  says: "route C: it passed 4,960,773 USDT to owner 0x5e76bf6b"
  for: [whose, notes]
- id: c-3
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000005e76bf6bc737456f1270e507bd59247ab652726c", "0x0000000000000000000000004911fd008a5c5788c72d84a71d3d602117c1e17d"]
  from: 26046904
  to: 26047012
  count: 3
  says: "route C: swapped, 59 WBTC went to 0x4911fd00"
  for: [whose, notes]
- id: c-4
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004911fd008a5c5788c72d84a71d3d602117c1e17d", "0x00000000000000000000000079710df1525dc71a8fb83959c230250da5979ac7"]
  from: 26047621
  to: 26047621
  min: 1
  has: "00000000000000000000000000000000000000000000d39eb30ed25d85908a87"
  says: "route C: 11.97 of those WBTC, swapped, reached the Safe as 999,347 DAI"
  for: [whose, notes]
- id: c-5
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004911fd008a5c5788c72d84a71d3d602117c1e17d", "0x0000000000000000000000009786fb602bffe86864ae5f8c1aa918c6659f1449"]
  from: 26047674
  to: 26047674
  min: 1
  has: "000000000000000000000000000000000000000000000000000000011a25b44a"
  says: "route C: 47.34 WBTC went to owner 0x9786fb60"
  for: [whose, notes]
- id: c-6
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000009786fb602bffe86864ae5f8c1aa918c6659f1449", "0x0000000000000000000000004911fd008a5c5788c72d84a71d3d602117c1e17d"]
  from: 26102371
  to: 26102371
  min: 1
  has: "000000000000000000000000000000000000000000000000000003af7c374497"
  says: "route C: swapped, that owner sent back 4,052,238 USDT"
  for: [whose, notes]
- id: c-7
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004911fd008a5c5788c72d84a71d3d602117c1e17d", "0x00000000000000000000000079710df1525dc71a8fb83959c230250da5979ac7"]
  from: 26102421
  to: 26102421
  min: 1
  has: "0000000000000000000000000000000000000000000359c9668b65d66c6cf836"
  says: "route C: swapped, 4,050,783 DAI reached the Safe"
  for: [whose, notes]
- id: pays-direct
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000700479d9abe9ac4bf13b7682a32f87f65836648b", "0x00000000000000000000000079710df1525dc71a8fb83959c230250da5979ac7"]
  from: 26196079
  to: 26196079
  min: 1
  has: "00000000000000000000000000000000000000000001a3b5337c4cbbfc03b12e"
  says: "0x700479d9 also paid 1,982,014 DAI straight into the Safe"
  for: [whose, notes]
- id: owner-pays
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000009786fb602bffe86864ae5f8c1aa918c6659f1449", "0x00000000000000000000000079710df1525dc71a8fb83959c230250da5979ac7"]
  from: 26235091
  to: 26235091
  min: 1
  has: "000000000000000000000000000000000000000000019499bdd8fcb1020b552b"
  says: "owner 0x9786fb60 paid 1,910,672 DAI into the Safe"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 GnosisSafeL2, three plain ECDSA owners; two test keys send all 11,884,149 DAI, refused with real owners or one key short; no modules or guard; swapOwner is a self-call; mixed whose reading in Checks."
  claims: "e75e244518749320ab0753138cfeb0a25e7265a577536c2691d61f3a9afbb316"
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Safe slot 0 names GnosisSafeL2 0x3e5c...; its GnosisSafe.sol lines 145-301 match the cited code; 2-of-3 ECDSA owners, two test keys move all 11,884,149 DAI, refused with real owners; no modules or guard"
  claims: "3b1f39a30de3c2a7948c62730e7e1df0f9ec2db3616b20c0dd37f06a09b482f2"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The false 'all the ETH it had' is gone. owner-had-none (0 ETH at 26,046,832) and owner-had (0.0064 ETH at 26,102,542) match my reads; it is all 0x700479d9's plus 1e-10 dust. Nothing else changed."
  claims: "f6197b62a66a2eee12cc15c5ac4e02b12f1963cec9dc3a30e4200b78454ab076"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 11,884,149 DAI.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x3e5c63644e683549055b9be8653de26e0b4cd36e#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x79710df1525dc71a8fb83959c230250da5979ac7#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [DAI](https://etherscan.io/address/0x6b175474e89094c44da98b954eedeac495271d0f?a=0x79710df1525dc71a8fb83959c230250da5979ac7) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x3e5c63644e683549055b9be8653de26e0b4cd36e
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x79710df1525dc71a8fb83959c230250da5979ac7: verified, name GnosisSafeProxy
- Sourcify for 0x3e5c63644e683549055b9be8653de26e0b4cd36e: verified, name GnosisSafeL2
- value at block 26,738,500: 0.00 ETH + 1 priced token = $11,882,607
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: DAI worth $11,882,604, ETH worth $3.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: Etherscan's full lists up to block 26,738,500, replayed in order, not re-run here beyond the checks. All $17.9M came from owners, or from 0x700479d9. Owner 0x5e76bf6b had no ETH before 0x700479d9 sent it some, and all it held at its only run here, dust aside, came from there (funds-owner to owner-runs). $14.0M of it reached the Safe through 0x4911fd00 by three routes (a-1 to c-7). At every account on the way, all that moved on was 0x700479d9's, in proportion and with the newest first. $3.9M came straight from it and an owner (pays-direct, owner-pays). None had just come from another plain account: it came out of contracts or from an account with 1.5 million transactions, which serves many. So the money is read as the owners' own.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-01: `whose` from mixed to operator: the payments through 0x4911fd00 traced to 0x700479d9, with a check for each step (#6921).
