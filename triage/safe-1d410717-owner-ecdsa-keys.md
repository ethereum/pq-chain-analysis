---
id: safe-1d410717-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-8 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x1d41071761c941e854838583d1be87a2449dd036"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1d41071761c941e854838583d1be87a2449dd036#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1441576
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the Allowance Module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0x1d41071761c941e854838583d1be87a2449dd036"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x1d41071761c941e854838583d1be87a2449dd036"
  fn: "getOwners()(address[])"
  is: ["0x11c99ab197dd704cd835a048dda9b56c372fe0ef", "0xc9ac2cefc4c977b05c61dfd4ed26af469ddaa143", "0x8d1919f9f69911b0c6630703f1ab5da3d3faf1ca", "0x047064a07eae3511751eaa688c7bda6ec494c99e", "0xd9ac3a9f3ab447c0ddf7acb08767b5d30fc8c895", "0x9fe021606b3a50f39e5636d2bc660a6cdb6cc22b", "0x41294d8df4c12480e53d056f2982b275afefe210", "0x9fe9ff41d3efd3a7a37a88d7c693b1abff662824"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x11c99ab197dd704cd835a048dda9b56c372fe0ef"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xc9ac2cefc4c977b05c61dfd4ed26af469ddaa143"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x8d1919f9f69911b0c6630703f1ab5da3d3faf1ca"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x047064a07eae3511751eaa688c7bda6ec494c99e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xd9ac3a9f3ab447c0ddf7acb08767b5d30fc8c895"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x9fe021606b3a50f39e5636d2bc660a6cdb6cc22b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x41294d8df4c12480e53d056f2982b275afefe210"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x9fe9ff41d3efd3a7a37a88d7c693b1abff662824"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x1d41071761c941e854838583d1be87a2449dd036"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x1d41071761c941e854838583d1be87a2449dd036"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x1d41071761c941e854838583d1be87a2449dd036"
  fn: "nonce()(uint256)"
  is: 169
  says: "the Safe has run 169 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x1d41071761c941e854838583d1be87a2449dd036"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the Allowance Module"
  for: [what, action, notes]
- id: delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0xeb37abe00000000000000000000000001d41071761c941e854838583d1be87a2449dd03600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000032"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000009d63194ded5ec49ad0d738cd24ae6e4ee0af40fb0000000000000000000000006e82f07571c741a5b6ae7540769159d6dd861d31"
  says: "every delegate the Allowance Module lists for this Safe"
  for: [what, notes]
- id: delegate-1
  code: "0x9d63194ded5ec49ad0d738cd24ae6e4ee0af40fb"
  is: empty
  says: "this delegate has no code: a plain key"
  for: [what, action, notes]
- id: allowance-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x1d41071761c941e854838583d1be87a2449dd036", "0x9d63194ded5ec49ad0d738cd24ae6e4ee0af40fb", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 10080, 29976518, 2]
  says: "0x9d63194d may send 10 ETH a week"
  for: [what, action, notes]
- id: allowance-1-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000001d41071761c941e854838583d1be87a2449dd0360000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009d63194ded5ec49ad0d738cd24ae6e4ee0af40fb00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9d63194ded5ec49ad0d738cd24ae6e4ee0af40fb"
  is: "0x"
  says: "that key alone sends 10 ETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-other
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000001d41071761c941e854838583d1be87a2449dd0360000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009d63194ded5ec49ad0d738cd24ae6e4ee0af40fb00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [what, notes]
- id: delegate-2
  code: "0x6e82f07571c741a5b6ae7540769159d6dd861d31"
  is: empty
  says: "this delegate has no code: a plain key"
  for: [what, action, notes]
- id: allowance-2-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x1d41071761c941e854838583d1be87a2449dd036", "0x6e82f07571c741a5b6ae7540769159d6dd861d31", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 10080, 29976530, 7]
  says: "0x6e82f075 may send 10 ETH a week"
  for: [what, action, notes]
- id: allowance-2-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000001d41071761c941e854838583d1be87a2449dd0360000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006e82f07571c741a5b6ae7540769159d6dd861d3100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6e82f07571c741a5b6ae7540769159d6dd861d31"
  is: "0x"
  says: "that key alone sends 10 ETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0x1d41071761c941e854838583d1be87a2449dd036"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x1d41071761c941e854838583d1be87a2449dd036"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x1d41071761c941e854838583d1be87a2449dd036"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1d41071761c941e854838583d1be87a2449dd036"]
  is: 927699667683773947502
  says: "the Safe holds 928 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0x1d41071761c941e854838583d1be87a2449dd036"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000324a6b4c984b469e6e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c396ecb0dad7bdbcf17c2d65a5e5f521fac3e42e8d7cf73f5842250a96d58dbd006f35fabcf5ca31044b5060181d91f32e1a5a6c0a9e4a312d314a2a23799d53451c08b763f4aaa6359fa4d2db7374c8506ff0edb72a531569f5618886e3d7ae7ff5777b0ae7445046214996ea494ad7656fe0b705fc28772adf78f0a93d319e5d5d1cacddb9f0b7748d35ff6c313926b38c63f5643a1c48c73f904c550508fb0c22865a447f9967b12752b296b0d68f3ce8801962e6907b32960eaa5637e81980bb2e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1d41071761c941e854838583d1be87a2449dd036":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x1d41071761c941e854838583d1be87a2449dd036"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000324a6b4c984b469e6e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c396ecb0dad7bdbcf17c2d65a5e5f521fac3e42e8d7cf73f5842250a96d58dbd006f35fabcf5ca31044b5060181d91f32e1a5a6c0a9e4a312d314a2a23799d53451c08b763f4aaa6359fa4d2db7374c8506ff0edb72a531569f5618886e3d7ae7ff5777b0ae7445046214996ea494ad7656fe0b705fc28772adf78f0a93d319e5d5d1cacddb9f0b7748d35ff6c313926b38c63f5643a1c48c73f904c550508fb0c22865a447f9967b12752b296b0d68f3ce8801962e6907b32960eaa5637e81980bb2e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x1d41071761c941e854838583d1be87a2449dd036"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000324a6b4c984b469e6e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c396ecb0dad7bdbcf17c2d65a5e5f521fac3e42e8d7cf73f5842250a96d58dbd006f35fabcf5ca31044b5060181d91f32e1a5a6c0a9e4a312d314a2a23799d53451c08b763f4aaa6359fa4d2db7374c8506ff0edb72a531569f5618886e3d7ae7ff5777b0ae7445046214996ea494ad7656fe0b705fc28772adf78f0a93d319e5d5d1cacddb9f0b7748d35ff6c313926b38c63f5643a1c48c73f904c550508fb0c22865a447f9967b12752b296b0d68f3ce8801962e6907b32960eaa5637e81980bb2e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1d41071761c941e854838583d1be87a2449dd036":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x1d41071761c941e854838583d1be87a2449dd036"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011c99ab197dd704cd835a048dda9b56c372fe0ef000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1d41071761c941e854838583d1be87a2449dd036"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x1d41071761c941e854838583d1be87a2449dd036"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011c99ab197dd704cd835a048dda9b56c372fe0ef000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/368c9a00388d6734fc673bd23859b54980a4a1e4/safe-cards/whose/group-b2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  fn: "getOwners()(address[])"
  is: ["0xc9ac2cefc4c977b05c61dfd4ed26af469ddaa143", "0x11c99ab197dd704cd835a048dda9b56c372fe0ef", "0x9fe021606b3a50f39e5636d2bc660a6cdb6cc22b", "0x41294d8df4c12480e53d056f2982b275afefe210", "0x9fe9ff41d3efd3a7a37a88d7c693b1abff662824", "0xd9ac3a9f3ab447c0ddf7acb08767b5d30fc8c895"]
  says: "Safe 0x2d81713c has six of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x2d81713c58452c92c19b2917e1c770eecf53fe41"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-2d81713c-owner-ecdsa-keys]
---

## What happens

This Safe obeys three of its eight owners, all ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 928 stETH. Two more keys can each also send 10 ETH a week alone, through the Allowance Module. Three of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x1d41071761c941e854838583d1be87a2449dd036#readProxyContract) needs three of its eight owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0x1d41071761c941e854838583d1be87a2449dd036) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x1d41071761c941e854838583d1be87a2449dd036: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 11.24 ETH + 3 priced tokens = $1,441,576
- The Allowance Module is a second way in, with two delegates (checks allowance-…). Swapping the owners leaves the delegates their limits. No guard is set.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: stETH $1.42M, ETH $17k, WETH $2k.
- Shared keys: one forgery of three keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x2d81713c (gnosissafe-2d81713c-owner-ecdsa-keys), $1.0M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0x2d81713c, a wallet contract tied to the owners, paid in $277k; where that came from isn't read, so it doesn't count as theirs. Five former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x2d81713c ($277k), 0x9d63194d ($87k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
