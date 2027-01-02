---
id: gnosissafe-2b5ab591-owner-ecdsa-keys
format: 2
title: "Five forged owner keys can empty this 5-of-10 Safe"
status: confirmed
severity: MEDIUM
justification: "Five forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"
  name: "GnosisSafe"
  project: ethena
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 42006903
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
- id: sel-swap
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: swapOwner(address,address,address)
  says: the singleton's code holds swapOwner's selector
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
  call: "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"
  fn: "getOwners()(address[])"
  is: ["0x66096e581863ec2682e4e317da41b80510a274f6", "0x980742edea6b0df3566c19ff4945c57e95449a13", "0x66892c66711b2640360c3123e6c23c0cfa50550f", "0xe3f95f2e1adec092337fb5d93c1fe87558658b11", "0x18d32b1ab042b5e9a3430e77fde8b4783a019234", "0xb93c042c688f1cf038bab03c4f832f2630bb7d8f", "0x99682f56f4cccf61bd7e449924f2f62d395e1e45", "0x54d0d64f7326b128959bf37ed7b5f2510656a471", "0xe987e14b2e204fdf5827a3cfca7d476e8df6a99e", "0xe5ca87da3a209ad85fdcbb515e1bd92644e9e1a6"]
  says: "the ten owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x66096e581863ec2682e4e317da41b80510a274f6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x980742edea6b0df3566c19ff4945c57e95449a13"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x66892c66711b2640360c3123e6c23c0cfa50550f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xe3f95f2e1adec092337fb5d93c1fe87558658b11"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x18d32b1ab042b5e9a3430e77fde8b4783a019234"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xb93c042c688f1cf038bab03c4f832f2630bb7d8f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x99682f56f4cccf61bd7e449924f2f62d395e1e45"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x54d0d64f7326b128959bf37ed7b5f2510656a471"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0xe987e14b2e204fdf5827a3cfca7d476e8df6a99e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0xe5ca87da3a209ad85fdcbb515e1bd92644e9e1a6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"
  fn: "nonce()(uint256)"
  is: 83
  says: "the Safe has run 83 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xc139190f447e929f090edeb554d95abb8b18ac1c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"]
  is: 42019153458430000000000000
  says: "the Safe holds 42,019,153 USDtb"
  for: [what, evidence-3]
- id: taken
  call: "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"
  data: "0x6a761202000000000000000000000000c139190f447e929f090edeb554d95abb8b18ac1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000022c1e6df8f61b2f305e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145290a13305449b52253de9b8ee8828142476b4aaa27c256fd4f2d643d16810a9e227b828f14dd991dcf7d70f456b6cc41dbfff765e9439deedf95b94eedacce801c197eeb13f06859dbb5d8d70248c6540a2552ca3552f240a5fdb6954fbd5b06d373782560257f7c9aed189bd5f736df89c9c0a10b23ba1040f81ab4ce0aadfc931be570b30c42324ac1d5ba835a30025fc73500abd6b734c65c8eb3816a26cad05e51b3477ff4edff3b0424a2d25a3862c4193dd2c8e8d3cff51a8efb7aa99b84541cdf8249f539ab976ffef67d7f743c58b641903ba5245c970cfb9ba2b6fcfbe9520a8bd70b38fa804c75eb9e31f64d11c92ca15c73776f444a77c3ef3c298670531bdfddd2881a8098756b26b9751eddff86aadd775935691be1b0e8d68868b170e65269597066a35b85fdf54133e5c9098c4f15c3315a9a10a3d94b5ea2312fc4a11c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with five test keys set as owners, their signatures send all of the USDtb to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"
  data: "0x6a761202000000000000000000000000c139190f447e929f090edeb554d95abb8b18ac1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000022c1e6df8f61b2f305e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145290a13305449b52253de9b8ee8828142476b4aaa27c256fd4f2d643d16810a9e227b828f14dd991dcf7d70f456b6cc41dbfff765e9439deedf95b94eedacce801c197eeb13f06859dbb5d8d70248c6540a2552ca3552f240a5fdb6954fbd5b06d373782560257f7c9aed189bd5f736df89c9c0a10b23ba1040f81ab4ce0aadfc931be570b30c42324ac1d5ba835a30025fc73500abd6b734c65c8eb3816a26cad05e51b3477ff4edff3b0424a2d25a3862c4193dd2c8e8d3cff51a8efb7aa99b84541cdf8249f539ab976ffef67d7f743c58b641903ba5245c970cfb9ba2b6fcfbe9520a8bd70b38fa804c75eb9e31f64d11c92ca15c73776f444a77c3ef3c298670531bdfddd2881a8098756b26b9751eddff86aadd775935691be1b0e8d68868b170e65269597066a35b85fdf54133e5c9098c4f15c3315a9a10a3d94b5ea2312fc4a11c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"
  data: "0x6a761202000000000000000000000000c139190f447e929f090edeb554d95abb8b18ac1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000022c1e6df8f61b2f305e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145290a13305449b52253de9b8ee8828142476b4aaa27c256fd4f2d643d16810a9e227b828f14dd991dcf7d70f456b6cc41dbfff765e9439deedf95b94eedacce801c197eeb13f06859dbb5d8d70248c6540a2552ca3552f240a5fdb6954fbd5b06d373782560257f7c9aed189bd5f736df89c9c0a10b23ba1040f81ab4ce0aadfc931be570b30c42324ac1d5ba835a30025fc73500abd6b734c65c8eb3816a26cad05e51b3477ff4edff3b0424a2d25a3862c4193dd2c8e8d3cff51a8efb7aa99b84541cdf8249f539ab976ffef67d7f743c58b641903ba5245c970cfb9ba2b6fcfbe9520a8bd70b38fa804c75eb9e31f64d11c92ca15c73776f444a77c3ef3c298670531bdfddd2881a8098756b26b9751eddff86aadd775935691be1b0e8d68868b170e65269597066a35b85fdf54133e5c9098c4f15c3315a9a10a3d94b5ea2312fc4a11c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000066096e581863ec2682e4e317da41b80510a274f6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000066096e581863ec2682e4e317da41b80510a274f6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/940c54087690da44de9ee0ed70a9f2d45b879faf/safe-cards/whose/group-n1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: tied-wallet
  call: "0x71e4f98e8f20c88112489de3dded4489802a3a87"
  fn: "getOwners()(address[])"
  is: ["0x66096e581863ec2682e4e317da41b80510a274f6", "0x18d32b1ab042b5e9a3430e77fde8b4783a019234", "0xb93c042c688f1cf038bab03c4f832f2630bb7d8f", "0x66892c66711b2640360c3123e6c23c0cfa50550f", "0xe3f95f2e1adec092337fb5d93c1fe87558658b11", "0x99682f56f4cccf61bd7e449924f2f62d395e1e45", "0x980742edea6b0df3566c19ff4945c57e95449a13", "0x54d0d64f7326b128959bf37ed7b5f2510656a471", "0xe987e14b2e204fdf5827a3cfca7d476e8df6a99e", "0xe5ca87da3a209ad85fdcbb515e1bd92644e9e1a6"]
  says: "the wallet contract that paid in $35.6M has the same ten owners as this Safe"
  for: [whose, notes]
- id: shared-1
  call: "0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862"
  fn: "getOwners()(address[])"
  is: ["0x66096e581863ec2682e4e317da41b80510a274f6", "0x18d32b1ab042b5e9a3430e77fde8b4783a019234", "0xb93c042c688f1cf038bab03c4f832f2630bb7d8f", "0x66892c66711b2640360c3123e6c23c0cfa50550f", "0xe3f95f2e1adec092337fb5d93c1fe87558658b11", "0x99682f56f4cccf61bd7e449924f2f62d395e1e45", "0x980742edea6b0df3566c19ff4945c57e95449a13", "0x54d0d64f7326b128959bf37ed7b5f2510656a471", "0xe987e14b2e204fdf5827a3cfca7d476e8df6a99e", "0xe5ca87da3a209ad85fdcbb515e1bd92644e9e1a6"]
  says: "Safe 0x3b0aaf6e has ten of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "and needs five signatures"
  for: [what, notes]
- id: named-by
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/940c54087690da44de9ee0ed70a9f2d45b879faf/money-owners/named-safes.md"
  says: "Ethena's documentation lists this address as its Reserve Fund, and says what the fund is"
  for: [project, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d3ae-27f5-75fa-bc09-a8f36c8324d3, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran at block 26,740,000: five of ten ECDSA owners sign execTransaction, five test keys send all 42,019,153 USDtb while the real owners are refused, and swapOwner runs only through the Safe."
  claims: "2601333fd7c2710885a7c5d1ccb6ebf31f0918c09d6523fcc115f86bfa581854"
related: [gnosissafe-3b0aaf6e-admin-owner-keys]
---

## What happens

This Safe runs any transaction that five of its ten owners sign. All ten owners are ECDSA keys. A quantum attacker who derives five of them can take all it holds, above all 42,019,153 USDtb. Five of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5#readProxyContract) needs five of its ten owners, none with code.
- In a simulation, five test keys in the owners' places make the Safe send all its [USDtb](https://etherscan.io/address/0xc139190f447e929f090edeb554d95abb8b18ac1c?a=0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 5 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x2b5ab59163a6e93b4486f6055d33ca4a115dd4d5: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.30 ETH + 3 priced tokens = $42,006,903
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDtb $42.01M. `value.usd` doesn't count USDtb-USDC $20.07M.
- Shared keys: one forgery of five keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x3b0aaf6e (gnosissafe-3b0aaf6e-admin-owner-keys).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0x71e4f98e, a wallet contract tied to the owners, paid in $35.6M; where that came from isn't read, so it doesn't count as theirs. Six former owners count as owners. Ethena's own documentation lists this address as its Reserve Fund: assets "held by the protocol as an additional margin of safety for USDe", funded with part of the protocol's revenue (check named-by). The money is therefore read as Ethena's own, set aside to cover losses.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
