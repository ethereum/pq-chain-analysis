---
id: gnosissafe-ac665a44-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xac665a44d46194eb9826d6f93fb5cc93bc2654b4#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 84923776
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the Allowance Module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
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
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  fn: "getOwners()(address[])"
  is: ["0xc2cf00088aa914946773ebeff77153c15dea5b95", "0x18f349e3cb0aacef5f5c4250d747f3f214c31943", "0xb0abc650700b85d4b04758cd931dbe72efda0584", "0xcc2307ec48d1449560fe4a6f18d1059f5282c1c3", "0x791e76a2c5b5ced4f124253809f28548f0382cba"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc2cf00088aa914946773ebeff77153c15dea5b95"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x18f349e3cb0aacef5f5c4250d747f3f214c31943"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb0abc650700b85d4b04758cd931dbe72efda0584"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xcc2307ec48d1449560fe4a6f18d1059f5282c1c3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x791e76a2c5b5ced4f124253809f28548f0382cba"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  fn: "nonce()(uint256)"
  is: 47
  says: "the Safe has run 47 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the Allowance Module"
  for: [what, action, notes]
- id: delegate-1
  code: "0x791e76a2c5b5ced4f124253809f28548f0382cba"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xac665a44d46194eb9826d6f93fb5cc93bc2654b4", "0x791e76a2c5b5ced4f124253809f28548f0382cba", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29975037, 1]
  says: "0x791e76a2 may send 10 ETH each day (1,440 minutes)"
  for: [what, action, notes]
- id: allowance-1-eth-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000ac665a44d46194eb9826d6f93fb5cc93bc2654b40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000791e76a2c5b5ced4f124253809f28548f0382cba00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x791e76a2c5b5ced4f124253809f28548f0382cba"
  is: "0x"
  says: "that key alone sends 10.00 ETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-other
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000ac665a44d46194eb9826d6f93fb5cc93bc2654b40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000791e76a2c5b5ced4f124253809f28548f0382cba00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [what, notes]
- id: delegate-2
  code: "0xcc2307ec48d1449560fe4a6f18d1059f5282c1c3"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-2-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xac665a44d46194eb9826d6f93fb5cc93bc2654b4", "0xcc2307ec48d1449560fe4a6f18d1059f5282c1c3", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29975039, 3]
  says: "0xcc2307ec may send 10 ETH each day (1,440 minutes)"
  for: [what, action, notes]
- id: allowance-2-eth-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000ac665a44d46194eb9826d6f93fb5cc93bc2654b40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000cc2307ec48d1449560fe4a6f18d1059f5282c1c300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xcc2307ec48d1449560fe4a6f18d1059f5282c1c3"
  is: "0x"
  says: "that key alone sends 10.00 ETH of the Safe to a stranger"
  for: [what, notes]
- id: delegate-3
  code: "0x4710aefbc2a61b507b512d5e9feed840104a5fd8"
  is: empty
  says: "this delegate has no code: a plain key"
  for: [what, action, notes]
- id: allowance-3-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xac665a44d46194eb9826d6f93fb5cc93bc2654b4", "0x4710aefbc2a61b507b512d5e9feed840104a5fd8", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29975030, 1]
  says: "0x4710aefb may send 10 ETH each day (1,440 minutes)"
  for: [what, action, notes]
- id: allowance-3-eth-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000ac665a44d46194eb9826d6f93fb5cc93bc2654b40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004710aefbc2a61b507b512d5e9feed840104a5fd800000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4710aefbc2a61b507b512d5e9feed840104a5fd8"
  is: "0x"
  says: "that key alone sends 10.00 ETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"]
  is: 45787489980346984475238
  says: "the Safe holds 45,787 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000009b22511f89b4b7aaa6600000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3bc7f5cff762c4dcafeabb14b04949770016078cdefbba0d3d5afff7752c15c9d73f551dbf799e382b04184a8f0c685ba8d25eeec13752ba59a1dceaea8b033221cc3053156c70a02fba3bfe5bc100ad82f080219d970f3738f59d47e10e4e6bc127d480a00f38c9f0af78576b58c397ec9537525b1dd564a4857cd2fa56b6b36441c96634ade96f5a0c19aa1344868a7295b87540dfba54f4e0880ce85abe0ac786833a30c6715e97e5bf6def8bc0c8b67dc6cb7caba08c5708071377b12acdd117e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000009b22511f89b4b7aaa6600000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3bc7f5cff762c4dcafeabb14b04949770016078cdefbba0d3d5afff7752c15c9d73f551dbf799e382b04184a8f0c685ba8d25eeec13752ba59a1dceaea8b033221cc3053156c70a02fba3bfe5bc100ad82f080219d970f3738f59d47e10e4e6bc127d480a00f38c9f0af78576b58c397ec9537525b1dd564a4857cd2fa56b6b36441c96634ade96f5a0c19aa1344868a7295b87540dfba54f4e0880ce85abe0ac786833a30c6715e97e5bf6def8bc0c8b67dc6cb7caba08c5708071377b12acdd117e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000009b22511f89b4b7aaa6600000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3bc7f5cff762c4dcafeabb14b04949770016078cdefbba0d3d5afff7752c15c9d73f551dbf799e382b04184a8f0c685ba8d25eeec13752ba59a1dceaea8b033221cc3053156c70a02fba3bfe5bc100ad82f080219d970f3738f59d47e10e4e6bc127d480a00f38c9f0af78576b58c397ec9537525b1dd564a4857cd2fa56b6b36441c96634ade96f5a0c19aa1344868a7295b87540dfba54f4e0880ce85abe0ac786833a30c6715e97e5bf6def8bc0c8b67dc6cb7caba08c5708071377b12acdd117e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c2cf00088aa914946773ebeff77153c15dea5b95000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c2cf00088aa914946773ebeff77153c15dea5b95000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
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
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  fn: "getOwners()(address[])"
  is: ["0xc2cf00088aa914946773ebeff77153c15dea5b95", "0x18f349e3cb0aacef5f5c4250d747f3f214c31943", "0xb0abc650700b85d4b04758cd931dbe72efda0584", "0xcc2307ec48d1449560fe4a6f18d1059f5282c1c3", "0x791e76a2c5b5ced4f124253809f28548f0382cba"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc2cf00088aa914946773ebeff77153c15dea5b95"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x18f349e3cb0aacef5f5c4250d747f3f214c31943"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb0abc650700b85d4b04758cd931dbe72efda0584"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xcc2307ec48d1449560fe4a6f18d1059f5282c1c3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x791e76a2c5b5ced4f124253809f28548f0382cba"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  fn: "nonce()(uint256)"
  is: 47
  says: "the Safe has run 47 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the Allowance Module"
  for: [what, action, notes]
- id: delegate-1
  code: "0x791e76a2c5b5ced4f124253809f28548f0382cba"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xac665a44d46194eb9826d6f93fb5cc93bc2654b4", "0x791e76a2c5b5ced4f124253809f28548f0382cba", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29975037, 1]
  says: "0x791e76a2 may send 10 ETH each day (1,440 minutes)"
  for: [what, action, notes]
- id: allowance-1-eth-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000ac665a44d46194eb9826d6f93fb5cc93bc2654b40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000791e76a2c5b5ced4f124253809f28548f0382cba00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x791e76a2c5b5ced4f124253809f28548f0382cba"
  is: "0x"
  says: "that key alone sends 10.00 ETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-other
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000ac665a44d46194eb9826d6f93fb5cc93bc2654b40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000791e76a2c5b5ced4f124253809f28548f0382cba00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [what, notes]
- id: delegate-2
  code: "0xcc2307ec48d1449560fe4a6f18d1059f5282c1c3"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-2-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xac665a44d46194eb9826d6f93fb5cc93bc2654b4", "0xcc2307ec48d1449560fe4a6f18d1059f5282c1c3", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29975039, 3]
  says: "0xcc2307ec may send 10 ETH each day (1,440 minutes)"
  for: [what, action, notes]
- id: allowance-2-eth-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000ac665a44d46194eb9826d6f93fb5cc93bc2654b40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000cc2307ec48d1449560fe4a6f18d1059f5282c1c300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xcc2307ec48d1449560fe4a6f18d1059f5282c1c3"
  is: "0x"
  says: "that key alone sends 10.00 ETH of the Safe to a stranger"
  for: [what, notes]
- id: delegate-3
  code: "0x4710aefbc2a61b507b512d5e9feed840104a5fd8"
  is: empty
  says: "this delegate has no code: a plain key"
  for: [what, action, notes]
- id: allowance-3-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xac665a44d46194eb9826d6f93fb5cc93bc2654b4", "0x4710aefbc2a61b507b512d5e9feed840104a5fd8", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29975030, 1]
  says: "0x4710aefb may send 10 ETH each day (1,440 minutes)"
  for: [what, action, notes]
- id: allowance-3-eth-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000ac665a44d46194eb9826d6f93fb5cc93bc2654b40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004710aefbc2a61b507b512d5e9feed840104a5fd800000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4710aefbc2a61b507b512d5e9feed840104a5fd8"
  is: "0x"
  says: "that key alone sends 10.00 ETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"]
  is: 45787489980346984475238
  says: "the Safe holds 45,787 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000009b22511f89b4b7aaa6600000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3bc7f5cff762c4dcafeabb14b04949770016078cdefbba0d3d5afff7752c15c9d73f551dbf799e382b04184a8f0c685ba8d25eeec13752ba59a1dceaea8b033221cc3053156c70a02fba3bfe5bc100ad82f080219d970f3738f59d47e10e4e6bc127d480a00f38c9f0af78576b58c397ec9537525b1dd564a4857cd2fa56b6b36441c96634ade96f5a0c19aa1344868a7295b87540dfba54f4e0880ce85abe0ac786833a30c6715e97e5bf6def8bc0c8b67dc6cb7caba08c5708071377b12acdd117e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000009b22511f89b4b7aaa6600000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3bc7f5cff762c4dcafeabb14b04949770016078cdefbba0d3d5afff7752c15c9d73f551dbf799e382b04184a8f0c685ba8d25eeec13752ba59a1dceaea8b033221cc3053156c70a02fba3bfe5bc100ad82f080219d970f3738f59d47e10e4e6bc127d480a00f38c9f0af78576b58c397ec9537525b1dd564a4857cd2fa56b6b36441c96634ade96f5a0c19aa1344868a7295b87540dfba54f4e0880ce85abe0ac786833a30c6715e97e5bf6def8bc0c8b67dc6cb7caba08c5708071377b12acdd117e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000009b22511f89b4b7aaa6600000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3bc7f5cff762c4dcafeabb14b04949770016078cdefbba0d3d5afff7752c15c9d73f551dbf799e382b04184a8f0c685ba8d25eeec13752ba59a1dceaea8b033221cc3053156c70a02fba3bfe5bc100ad82f080219d970f3738f59d47e10e4e6bc127d480a00f38c9f0af78576b58c397ec9537525b1dd564a4857cd2fa56b6b36441c96634ade96f5a0c19aa1344868a7295b87540dfba54f4e0880ce85abe0ac786833a30c6715e97e5bf6def8bc0c8b67dc6cb7caba08c5708071377b12acdd117e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c2cf00088aa914946773ebeff77153c15dea5b95000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xac665a44d46194eb9826d6f93fb5cc93bc2654b4"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c2cf00088aa914946773ebeff77153c15dea5b95000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe obeys three of its five owners, all ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 45,787 ETH. Three keys, two of them owners, can also each send 10 ETH a day alone, through its Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xac665a44d46194eb9826d6f93fb5cc93bc2654b4#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0xac665a44d46194eb9826d6f93fb5cc93bc2654b4) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 170 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xac665a44d46194eb9826d6f93fb5cc93bc2654b4: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 45,787.49 ETH + 7 priced tokens = $84,923,776
- The Allowance Module is a separate key set of three delegates. Each may also send 10 stETH a day, of which the Safe holds almost none. No guard is set.
- What it holds, by our price list: ETH worth $70,197,457, USDC worth $14,043,254, LDO worth $477,030, 1INCH worth $183,638, wstETH worth $22,387.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. The owners' accounts paid in nothing and took out $10.4M. 0x06920c9f left $73.1M, and it had sent ETH to an owner who then ran the Safe. Other accounts left $177.1M, the largest 0xd2930c5e with $104.3M. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
