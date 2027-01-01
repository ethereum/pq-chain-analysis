---
id: gnosissafe-908b224c-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 6345874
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
  call: "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b"
  fn: "getOwners()(address[])"
  is: ["0xeef500e9e11138912134f8359a5698a10295b0f5", "0x66af970b3f11cb11f2a7ba3ad0f5f11c580a07f4", "0xd4a1f3d8dabc25b4c58f6f31da49e2ea33cdc09e", "0x18b9b5be9c999e6a7321f6da6fb5f37474ea00b3"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xeef500e9e11138912134f8359a5698a10295b0f5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x66af970b3f11cb11f2a7ba3ad0f5f11c580a07f4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xd4a1f3d8dabc25b4c58f6f31da49e2ea33cdc09e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x18b9b5be9c999e6a7321f6da6fb5f37474ea00b3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b"
  fn: "nonce()(uint256)"
  is: 24
  says: "the Safe has run 24 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the Allowance Module"
  for: [what, action, notes]
- id: delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0xeb37abe0000000000000000000000000908b224c7ba17de1af57b6e4deb50b5b35e60e7b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000032"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000066af970b3f11cb11f2a7ba3ad0f5f11c580a07f4000000000000000000000000eef500e9e11138912134f8359a5698a10295b0f500000000000000000000000018b9b5be9c999e6a7321f6da6fb5f37474ea00b3000000000000000000000000d4a1f3d8dabc25b4c58f6f31da49e2ea33cdc09e"
  says: "every delegate the Allowance Module lists for this Safe"
  for: [what, notes]
- id: delegate-1
  code: "0x66af970b3f11cb11f2a7ba3ad0f5f11c580a07f4"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b", "0x66af970b3f11cb11f2a7ba3ad0f5f11c580a07f4", "0x0000000000000000000000000000000000000000"]
  is: [50000000000000000000, 0, 10080, 29974405, 1]
  says: "0x66af970b may send 50 ETH a week"
  for: [what, action, notes]
- id: allowance-1-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b", "0x66af970b3f11cb11f2a7ba3ad0f5f11c580a07f4", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [100000000000, 0, 10080, 29974433, 1]
  says: "0x66af970b may send 100,000 USDC a week"
  for: [what, action, notes]
- id: allowance-1-reth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b", "0x66af970b3f11cb11f2a7ba3ad0f5f11c580a07f4", "0xae78736cd615f374d3085123a210448e74fc6393"]
  is: [50000000000000000000, 0, 10080, 29974442, 1]
  says: "0x66af970b may send 50 rETH a week"
  for: [what, action, notes]
- id: allowance-1-dai
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b", "0x66af970b3f11cb11f2a7ba3ad0f5f11c580a07f4", "0x6b175474e89094c44da98b954eedeac495271d0f"]
  is: [100000000000000000000000, 0, 10080, 29974607, 1]
  says: "0x66af970b may send 100,000 DAI a week"
  for: [what, action, notes]
- id: allowance-1-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000908b224c7ba17de1af57b6e4deb50b5b35e60e7b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000002b5e3af16b18800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000066af970b3f11cb11f2a7ba3ad0f5f11c580a07f400000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x66af970b3f11cb11f2a7ba3ad0f5f11c580a07f4"
  is: "0x"
  says: "that key alone sends 50 ETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-other
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000908b224c7ba17de1af57b6e4deb50b5b35e60e7b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000002b5e3af16b18800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000066af970b3f11cb11f2a7ba3ad0f5f11c580a07f400000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [what, notes]
- id: delegate-2
  code: "0xeef500e9e11138912134f8359a5698a10295b0f5"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-2-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b", "0xeef500e9e11138912134f8359a5698a10295b0f5", "0x0000000000000000000000000000000000000000"]
  is: [50000000000000000000, 0, 10080, 29974403, 2]
  says: "0xeef500e9 may send 50 ETH a week"
  for: [what, action, notes]
- id: allowance-2-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b", "0xeef500e9e11138912134f8359a5698a10295b0f5", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [100000000000, 0, 10080, 29974434, 2]
  says: "0xeef500e9 may send 100,000 USDC a week"
  for: [what, action, notes]
- id: allowance-2-reth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b", "0xeef500e9e11138912134f8359a5698a10295b0f5", "0xae78736cd615f374d3085123a210448e74fc6393"]
  is: [50000000000000000000, 0, 10080, 29974441, 2]
  says: "0xeef500e9 may send 50 rETH a week"
  for: [what, action, notes]
- id: allowance-2-dai
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b", "0xeef500e9e11138912134f8359a5698a10295b0f5", "0x6b175474e89094c44da98b954eedeac495271d0f"]
  is: [100000000000000000000000, 0, 10080, 29974606, 1]
  says: "0xeef500e9 may send 100,000 DAI a week"
  for: [what, action, notes]
- id: allowance-2-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000908b224c7ba17de1af57b6e4deb50b5b35e60e7b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000002b5e3af16b188000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000eef500e9e11138912134f8359a5698a10295b0f500000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xeef500e9e11138912134f8359a5698a10295b0f5"
  is: "0x"
  says: "that key alone sends 50 ETH of the Safe to a stranger"
  for: [what, notes]
- id: delegate-3
  code: "0x18b9b5be9c999e6a7321f6da6fb5f37474ea00b3"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-3-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b", "0x18b9b5be9c999e6a7321f6da6fb5f37474ea00b3", "0x0000000000000000000000000000000000000000"]
  is: [50000000000000000000, 0, 10080, 29974402, 1]
  says: "0x18b9b5be may send 50 ETH a week"
  for: [what, action, notes]
- id: allowance-3-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b", "0x18b9b5be9c999e6a7321f6da6fb5f37474ea00b3", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [100000000000, 0, 10080, 29974421, 1]
  says: "0x18b9b5be may send 100,000 USDC a week"
  for: [what, action, notes]
- id: allowance-3-reth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b", "0x18b9b5be9c999e6a7321f6da6fb5f37474ea00b3", "0xae78736cd615f374d3085123a210448e74fc6393"]
  is: [50000000000000000000, 0, 10080, 29974439, 1]
  says: "0x18b9b5be may send 50 rETH a week"
  for: [what, action, notes]
- id: allowance-3-dai
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b", "0x18b9b5be9c999e6a7321f6da6fb5f37474ea00b3", "0x6b175474e89094c44da98b954eedeac495271d0f"]
  is: [100000000000000000000000, 0, 10080, 29974610, 2]
  says: "0x18b9b5be may send 100,000 DAI a week"
  for: [what, action, notes]
- id: allowance-3-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000908b224c7ba17de1af57b6e4deb50b5b35e60e7b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000002b5e3af16b18800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018b9b5be9c999e6a7321f6da6fb5f37474ea00b300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x18b9b5be9c999e6a7321f6da6fb5f37474ea00b3"
  is: "0x"
  says: "that key alone sends 50 ETH of the Safe to a stranger"
  for: [what, notes]
- id: delegate-4
  code: "0xd4a1f3d8dabc25b4c58f6f31da49e2ea33cdc09e"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-4-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b", "0xd4a1f3d8dabc25b4c58f6f31da49e2ea33cdc09e", "0x0000000000000000000000000000000000000000"]
  is: [50000000000000000000, 0, 10080, 29974400, 2]
  says: "0xd4a1f3d8 may send 50 ETH a week"
  for: [what, action, notes]
- id: allowance-4-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b", "0xd4a1f3d8dabc25b4c58f6f31da49e2ea33cdc09e", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [100000000000, 0, 10080, 29974419, 1]
  says: "0xd4a1f3d8 may send 100,000 USDC a week"
  for: [what, action, notes]
- id: allowance-4-reth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b", "0xd4a1f3d8dabc25b4c58f6f31da49e2ea33cdc09e", "0xae78736cd615f374d3085123a210448e74fc6393"]
  is: [50000000000000000000, 0, 10080, 29974437, 1]
  says: "0xd4a1f3d8 may send 50 rETH a week"
  for: [what, action, notes]
- id: allowance-4-dai
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b", "0xd4a1f3d8dabc25b4c58f6f31da49e2ea33cdc09e", "0x6b175474e89094c44da98b954eedeac495271d0f"]
  is: [100000000000000000000000, 0, 10080, 29974611, 1]
  says: "0xd4a1f3d8 may send 100,000 DAI a week"
  for: [what, action, notes]
- id: allowance-4-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000908b224c7ba17de1af57b6e4deb50b5b35e60e7b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000002b5e3af16b188000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d4a1f3d8dabc25b4c58f6f31da49e2ea33cdc09e00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd4a1f3d8dabc25b4c58f6f31da49e2ea33cdc09e"
  is: "0x"
  says: "that key alone sends 50 ETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b"]
  is: 1809760143269317837669
  says: "the Safe holds 1,810 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000621b779dc883bc036500000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c368096cf1a27216a0b6a42a87aae9273242e7e1c7723ac140c3155c44dbff56e834bf1bb103e6e378ce6c45c18207c8ce8889ee546f9b2644c08ce3b28c011a031bb3566ea99d4b166b3f3b3ec838c91c0cb113d93ea600c1812f7c23778a5aad025f2cab442dbb54e9d42f54cc309fe8f6455cd3701d17a6e15c38cdc582b5d7e11ba7e325947e930d9fb4e8a973f39688b24484744da2ca466b125696de9d9d92495d8f114fb6df1b88ed968deee746b1388519135c5ec564e527a8f59effdd7c481b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000621b779dc883bc036500000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c368096cf1a27216a0b6a42a87aae9273242e7e1c7723ac140c3155c44dbff56e834bf1bb103e6e378ce6c45c18207c8ce8889ee546f9b2644c08ce3b28c011a031bb3566ea99d4b166b3f3b3ec838c91c0cb113d93ea600c1812f7c23778a5aad025f2cab442dbb54e9d42f54cc309fe8f6455cd3701d17a6e15c38cdc582b5d7e11ba7e325947e930d9fb4e8a973f39688b24484744da2ca466b125696de9d9d92495d8f114fb6df1b88ed968deee746b1388519135c5ec564e527a8f59effdd7c481b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000621b779dc883bc036500000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c368096cf1a27216a0b6a42a87aae9273242e7e1c7723ac140c3155c44dbff56e834bf1bb103e6e378ce6c45c18207c8ce8889ee546f9b2644c08ce3b28c011a031bb3566ea99d4b166b3f3b3ec838c91c0cb113d93ea600c1812f7c23778a5aad025f2cab442dbb54e9d42f54cc309fe8f6455cd3701d17a6e15c38cdc582b5d7e11ba7e325947e930d9fb4e8a973f39688b24484744da2ca466b125696de9d9d92495d8f114fb6df1b88ed968deee746b1388519135c5ec564e527a8f59effdd7c481b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000eef500e9e11138912134f8359a5698a10295b0f5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000eef500e9e11138912134f8359a5698a10295b0f5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/6dcdf95fa37584c5c9f15bb88b3db258e4c12fb9/safe-cards/whose/group-4.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d1cd-aac0-7078-b6f7-45cf135c1cca, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-4 Safe 1.3.0, four plain ECDSA owners, Allowance Module with four owner delegates; three test keys move all 1,810 ETH; module can be disabled and swapOwner and legacy 1271 selector hold; whose mixed backed by who-paid (58-71%)."
  claims: "4e17fcd9a9cd9d2d3280906e94eb05c6f782685b9e96afcd75c9b992efbc1c1a"
related: []
---

## What happens

This Safe obeys three of its four owners, all ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,810 ETH. Each of its four owner keys can also send 50 ETH, 100,000 USDC, 50 rETH and 100,000 DAI a week alone, through the Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b#readProxyContract) needs three of its four owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x908b224c7ba17de1af57b6e4deb50b5b35e60e7b: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 1,809.76 ETH + 4 priced tokens = $6,345,874
- The Allowance Module is a second way in, with four delegates (checks allowance-…). Swapping the owners leaves the delegates their limits. No guard is set.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: ETH $2.79M, USDC $1.64M, rETH $1.62M, DAI $307k.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0xeef500e9 paid in $2.0M; the owners took out $770k. 0xcdbc8c54 paid in $3.0M, and gave an owner most of its ETH before that owner ran the Safe. No owner was ever removed. Of what it holds today, 58 to 71% is the owners' by three ways of counting. The rest came from other accounts, the most from 0xbe96d41c ($1.8M), 0x7315a532 ($812k), 0x267be1c1 ($139k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
