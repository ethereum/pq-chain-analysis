---
id: gnosissafe-69881012-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x69881012ed610df5be5711edd70b50eb1ed2b8f2"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x69881012ed610df5be5711edd70b50eb1ed2b8f2#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1476113
  whose: operator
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
  call: "0x69881012ed610df5be5711edd70b50eb1ed2b8f2"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x69881012ed610df5be5711edd70b50eb1ed2b8f2"
  fn: "getOwners()(address[])"
  is: ["0x91e87f67f5422c591e1555832dc1c56261a94459", "0x954ae2edb56d70f2a79eb57b2d9bbb18e8a21ed2", "0x300e704d3b8eebd3ef7f66f1cc2172fda7533a73"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x91e87f67f5422c591e1555832dc1c56261a94459"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x954ae2edb56d70f2a79eb57b2d9bbb18e8a21ed2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x300e704d3b8eebd3ef7f66f1cc2172fda7533a73"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x69881012ed610df5be5711edd70b50eb1ed2b8f2"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x69881012ed610df5be5711edd70b50eb1ed2b8f2"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x69881012ed610df5be5711edd70b50eb1ed2b8f2"
  fn: "nonce()(uint256)"
  is: 11
  says: "the Safe has run 11 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x69881012ed610df5be5711edd70b50eb1ed2b8f2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the Allowance Module"
  for: [what, action, notes]
- id: delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0xeb37abe000000000000000000000000069881012ed610df5be5711edd70b50eb1ed2b8f200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000032"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000954ae2edb56d70f2a79eb57b2d9bbb18e8a21ed200000000000000000000000091e87f67f5422c591e1555832dc1c56261a94459000000000000000000000000300e704d3b8eebd3ef7f66f1cc2172fda7533a73"
  says: "every delegate the Allowance Module lists for this Safe"
  for: [what, notes]
- id: delegate-1
  code: "0x954ae2edb56d70f2a79eb57b2d9bbb18e8a21ed2"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x69881012ed610df5be5711edd70b50eb1ed2b8f2", "0x954ae2edb56d70f2a79eb57b2d9bbb18e8a21ed2", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29976350, 1]
  says: "0x954ae2ed may send 10 ETH a day"
  for: [what, action, notes]
- id: allowance-1-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a00000000000000000000000069881012ed610df5be5711edd70b50eb1ed2b8f20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000954ae2edb56d70f2a79eb57b2d9bbb18e8a21ed200000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x954ae2edb56d70f2a79eb57b2d9bbb18e8a21ed2"
  is: "0x"
  says: "that key alone sends 10 ETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-other
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a00000000000000000000000069881012ed610df5be5711edd70b50eb1ed2b8f20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000954ae2edb56d70f2a79eb57b2d9bbb18e8a21ed200000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [what, notes]
- id: delegate-2
  code: "0x91e87f67f5422c591e1555832dc1c56261a94459"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-2-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x69881012ed610df5be5711edd70b50eb1ed2b8f2", "0x91e87f67f5422c591e1555832dc1c56261a94459", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29976321, 1]
  says: "0x91e87f67 may send 10 ETH a day"
  for: [what, action, notes]
- id: allowance-2-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a00000000000000000000000069881012ed610df5be5711edd70b50eb1ed2b8f20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000091e87f67f5422c591e1555832dc1c56261a9445900000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x91e87f67f5422c591e1555832dc1c56261a94459"
  is: "0x"
  says: "that key alone sends 10 ETH of the Safe to a stranger"
  for: [what, notes]
- id: delegate-3
  code: "0x300e704d3b8eebd3ef7f66f1cc2172fda7533a73"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-3-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x69881012ed610df5be5711edd70b50eb1ed2b8f2", "0x300e704d3b8eebd3ef7f66f1cc2172fda7533a73", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29976411, 1]
  says: "0x300e704d may send 10 ETH a day"
  for: [what, action, notes]
- id: allowance-3-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a00000000000000000000000069881012ed610df5be5711edd70b50eb1ed2b8f20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000008ac7230489e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300e704d3b8eebd3ef7f66f1cc2172fda7533a7300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x300e704d3b8eebd3ef7f66f1cc2172fda7533a73"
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
  call: "0x69881012ed610df5be5711edd70b50eb1ed2b8f2"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x69881012ed610df5be5711edd70b50eb1ed2b8f2"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x69881012ed610df5be5711edd70b50eb1ed2b8f2"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x69881012ed610df5be5711edd70b50eb1ed2b8f2"]
  is: 1396091817040
  says: "the Safe holds 1,396,092 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x69881012ed610df5be5711edd70b50eb1ed2b8f2"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001450d8e8c50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b39467c0931561d138cd9f8bebbb0c0e6ece779005e1935c7d3b3eac85a2b67a0e1a76265a4206d2de47df90d4b8a59cace45a67ff4e35f4d38c898bebad1f2c1cf6a5a32455867e1a2f3061d3d32d805f17558c67ad8df128fa1d3a7f3704da70627d397e999923ad7afca0439beec4acdccfc76f95c7bceee6029d715b2504cc1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x69881012ed610df5be5711edd70b50eb1ed2b8f2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x69881012ed610df5be5711edd70b50eb1ed2b8f2"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001450d8e8c50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b39467c0931561d138cd9f8bebbb0c0e6ece779005e1935c7d3b3eac85a2b67a0e1a76265a4206d2de47df90d4b8a59cace45a67ff4e35f4d38c898bebad1f2c1cf6a5a32455867e1a2f3061d3d32d805f17558c67ad8df128fa1d3a7f3704da70627d397e999923ad7afca0439beec4acdccfc76f95c7bceee6029d715b2504cc1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x69881012ed610df5be5711edd70b50eb1ed2b8f2"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001450d8e8c50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b39467c0931561d138cd9f8bebbb0c0e6ece779005e1935c7d3b3eac85a2b67a0e1a76265a4206d2de47df90d4b8a59cace45a67ff4e35f4d38c898bebad1f2c1cf6a5a32455867e1a2f3061d3d32d805f17558c67ad8df128fa1d3a7f3704da70627d397e999923ad7afca0439beec4acdccfc76f95c7bceee6029d715b2504cc1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x69881012ed610df5be5711edd70b50eb1ed2b8f2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x69881012ed610df5be5711edd70b50eb1ed2b8f2"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000091e87f67f5422c591e1555832dc1c56261a94459000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x69881012ed610df5be5711edd70b50eb1ed2b8f2"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x69881012ed610df5be5711edd70b50eb1ed2b8f2"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000091e87f67f5422c591e1555832dc1c56261a94459000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/368c9a00388d6734fc673bd23859b54980a4a1e4/safe-cards/whose/group-b2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d5ac-5df6-745c-addc-55cae3f229e9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getThreshold 2, three code-less owners, three Allowance Module delegates at 10 ETH a day, ecrecover in checkNSignatures and the USDC run settle it; reading gives owners 100%"
  claims: "52c008a04cad9d4149dccbf26d09075970b41e957bf2b848808b5c3293f0726e"
related: []
---

## What happens

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,396,092 USDC. Each of its three owner keys can also send 10 ETH a day alone, through the Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x69881012ed610df5be5711edd70b50eb1ed2b8f2#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x69881012ed610df5be5711edd70b50eb1ed2b8f2) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x69881012ed610df5be5711edd70b50eb1ed2b8f2: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 52.21 ETH + 4 priced tokens = $1,476,113
- The Allowance Module is a second way in, with three delegates (checks allowance-…). Swapping the owners leaves the delegates their limits. No guard is set.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: USDC $1.40M, ETH $80k.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x954ae2ed paid in $1.4M; the owners took out $1.5M. 0x457c49c7 paid in $1.4M, and gave an owner most of its ETH before that owner ran the Safe. No owner was ever removed. Other accounts paid in $73k; of what it holds today, under 1% is theirs by all three ways of counting. So the money is read as the owners' own.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
