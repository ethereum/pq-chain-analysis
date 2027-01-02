---
id: gnosissafe-616de58c-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can disable the modules and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x616de58c011f8736fa20c7ae5352f7f6fb9f0669#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 13723369
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable both modules, or give the module Safe post-quantum owners; then swap each owner for a post-quantum signer contract."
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
  call: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  fn: "getOwners()(address[])"
  is: ["0x9990a21cf9af6b77b0df3ef479be3c307df8df44", "0xa3b5efa6b7004cae689ed1019e106a84df9e5060", "0xc8f7bd71bb1eff9a71d48690ca9289e3bbf5f4fa", "0x927cbc6a90080068cf839d27000e13355870c825", "0xf10fe968d1856131fc6835ed7d7126eaf8b5a6b6", "0x04ce1ccf81ae660e23ca0c0823911df709b0e7fc"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x9990a21cf9af6b77b0df3ef479be3c307df8df44"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa3b5efa6b7004cae689ed1019e106a84df9e5060"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xc8f7bd71bb1eff9a71d48690ca9289e3bbf5f4fa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x927cbc6a90080068cf839d27000e13355870c825"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xf10fe968d1856131fc6835ed7d7126eaf8b5a6b6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x04ce1ccf81ae660e23ca0c0823911df709b0e7fc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2-need
  call: "0xa3b5efa6b7004cae689ed1019e106a84df9e5060"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  fn: "nonce()(uint256)"
  is: 922
  says: "the Safe has run 922 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xaf65eec285e2999e8f7bfec57e83e88a9525f1e6", "0xca771eda0c70aa7d053ab1b25004559b918fe662"], "0x0000000000000000000000000000000000000001"]
  says: "two modules are enabled: a Zodiac Roles module and another Safe"
  for: [what, action, notes]
- id: safe-module-need
  call: "0xca771eda0c70aa7d053ab1b25004559b918fe662"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that Safe acts on three owner approvals"
  for: [what, action, notes]
- id: safe-module-owners
  call: "0xca771eda0c70aa7d053ab1b25004559b918fe662"
  fn: "getOwners()(address[])"
  is: ["0x04ce1ccf81ae660e23ca0c0823911df709b0e7fc", "0x001dd59bac0bb79db82d22902e05cd3ccfd8ce95", "0x54b8b7ddf8453de6d53a59e91877a5ad1a01b5b8", "0x5efd3e2e18696a44a4cb3f3ea5f637c3f3cccf0f", "0xf10fe968d1856131fc6835ed7d7126eaf8b5a6b6"]
  says: "its five owners"
  for: [what, action, notes]
- id: safe-module-owner-1
  code: "0x04ce1ccf81ae660e23ca0c0823911df709b0e7fc"
  is: empty
  says: "an owner of that Safe, without code: a plain key"
  for: [what, action, notes]
- id: safe-module-owner-2
  code: "0x001dd59bac0bb79db82d22902e05cd3ccfd8ce95"
  is: empty
  says: "an owner of that Safe, without code: a plain key"
  for: [what, action, notes]
- id: safe-module-owner-3
  code: "0x54b8b7ddf8453de6d53a59e91877a5ad1a01b5b8"
  is: empty
  says: "an owner of that Safe, without code: a plain key"
  for: [what, action, notes]
- id: safe-module-owner-4
  code: "0x5efd3e2e18696a44a4cb3f3ea5f637c3f3cccf0f"
  is: empty
  says: "an owner of that Safe, without code: a plain key"
  for: [what, action, notes]
- id: safe-module-owner-5
  code: "0xf10fe968d1856131fc6835ed7d7126eaf8b5a6b6"
  is: empty
  says: "an owner of that Safe, without code: a plain key"
  for: [what, action, notes]
- id: safe-module-moves
  call: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  data: "0x468721a70000000000000000000000004ef53d2caa51c447fdfeeedee8f07fd1962c9ee60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0xca771eda0c70aa7d053ab1b25004559b918fe662"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "that Safe moves this one's tokens without its owners"
  for: [what, action, notes]
- id: safe-module-other
  call: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  data: "0x468721a70000000000000000000000004ef53d2caa51c447fdfeeedee8f07fd1962c9ee60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: role-members
  call: "0xaf65eec285e2999e8f7bfec57e83e88a9525f1e6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xf373b5b9f067e46197d4c35ecbfc593c7b4d6265", "0xfabca7957d67c680d3ab2c28b8dc003a5852123a"], "0x0000000000000000000000000000000000000001"]
  says: "two contracts may act through the roles module, one of them a Safe"
  for: [action, notes]
- id: module-off
  call: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000af65eec285e2999e8f7bfec57e83e88a9525f1e6"
  from: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: module-off-2
  call: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  data: "0xe009cfde000000000000000000000000af65eec285e2999e8f7bfec57e83e88a9525f1e6000000000000000000000000ca771eda0c70aa7d053ab1b25004559b918fe662"
  from: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4ef53d2caa51c447fdfeeedee8f07fd1962c9ee6"
  fn: "balanceOf(address)(uint256)"
  args: ["0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"]
  is: 4994449787374827887862888
  says: "the Safe holds 4,994,450 KPK_USDC_Prime"
  for: [what, evidence-3]
- id: taken
  call: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  data: "0x6a7612020000000000000000000000004ef53d2caa51c447fdfeeedee8f07fd1962c9ee60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000004219daa5db0557cfb24680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38310572e580455bbbd287d67a559e47ff1ca1df36fb89da6979e84eec7166ce37ebe60081818108d9a6c0ba9b7f49b52f1621ae720d26fd884359e58bdd3ef841ceda2e09378d597da8b72f0e18bb9852f5a4c4a668d4649c773cd06f791ea0dff7a1435c73f14afae04c4bfe5adb8d7530fa9519e77e12b5cfb115d2ac08fc3e81cbbaa7b9e98dfec570bd0a82b554f045ca161ab2f686c1be3a43aac07a1cb60c300c7765b3201c2f4079fa525652bfd300dda07173607d09a3346899e213b36ef1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the KPK_USDC_Prime to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  data: "0x6a7612020000000000000000000000004ef53d2caa51c447fdfeeedee8f07fd1962c9ee60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000004219daa5db0557cfb24680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38310572e580455bbbd287d67a559e47ff1ca1df36fb89da6979e84eec7166ce37ebe60081818108d9a6c0ba9b7f49b52f1621ae720d26fd884359e58bdd3ef841ceda2e09378d597da8b72f0e18bb9852f5a4c4a668d4649c773cd06f791ea0dff7a1435c73f14afae04c4bfe5adb8d7530fa9519e77e12b5cfb115d2ac08fc3e81cbbaa7b9e98dfec570bd0a82b554f045ca161ab2f686c1be3a43aac07a1cb60c300c7765b3201c2f4079fa525652bfd300dda07173607d09a3346899e213b36ef1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  data: "0x6a7612020000000000000000000000004ef53d2caa51c447fdfeeedee8f07fd1962c9ee60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000004219daa5db0557cfb24680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38310572e580455bbbd287d67a559e47ff1ca1df36fb89da6979e84eec7166ce37ebe60081818108d9a6c0ba9b7f49b52f1621ae720d26fd884359e58bdd3ef841ceda2e09378d597da8b72f0e18bb9852f5a4c4a668d4649c773cd06f791ea0dff7a1435c73f14afae04c4bfe5adb8d7530fa9519e77e12b5cfb115d2ac08fc3e81cbbaa7b9e98dfec570bd0a82b554f045ca161ab2f686c1be3a43aac07a1cb60c300c7765b3201c2f4079fa525652bfd300dda07173607d09a3346899e213b36ef1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009990a21cf9af6b77b0df3ef479be3c307df8df44000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009990a21cf9af6b77b0df3ef479be3c307df8df44000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xe1753f2e00940cc31213dd92013cf019dfe4ca1d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"]
  is: 4090633951402858920898293
  says: "the Safe holds 4,090,634 sGho"
  for: [what, notes]
- id: taken-2
  call: "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"
  data: "0x6a761202000000000000000000000000e1753f2e00940cc31213dd92013cf019dfe4ca1d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000036239b5fa1d5bb2c96ef50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3f2f851b929549d853f68143fc7ed885e1e2d60dc256f2e8212b9b6bed530dcf34ed347f6d9a193503f622c49af47514767ed7cd2432f0d2144f77f7ea53b4dd31baab054234a4857e8d7524162409dc10c261e409e0ce08374b82c5ee4926679161d494528350d9650981a7bec8cf25bc9248e787fe94fe3243ec38d73417bcadd1c3ce54ff88dd3dd06c9c2a8ba32bb2791b3b3dfbb04aa0b4ef5dd8761d1e6087848fd1da56394bc68157ee88c53df0e20d62c70e4af1a579d537268cc35a93f661c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x616de58c011f8736fa20c7ae5352f7f6fb9f0669":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 4,090,634 sGho to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0xaa6e91c82942aeae040303bf96c15a6dbcb82ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x616de58c011f8736fa20c7ae5352f7f6fb9f0669"]
  is: 2230555324156
  says: "the Safe holds 2,230,555 aEthEURC"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe obeys three of its six owners; five are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 4,994,450 KPK_USDC_Prime and 4,090,634 sGho. Another Safe, enabled as a module, is a second way in: three keys of its own five move the money too.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x616de58c011f8736fa20c7ae5352f7f6fb9f0669#readProxyContract) needs three of its six owners; five are keys and one is itself a Safe.
- In a simulation, three test keys in the owners' places make the Safe send all its [KPK_USDC_Prime](https://etherscan.io/address/0x4ef53d2caa51c447fdfeeedee8f07fd1962c9ee6?a=0x616de58c011f8736fa20c7ae5352f7f6fb9f0669) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x616de58c011f8736fa20c7ae5352f7f6fb9f0669: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 4 priced tokens = $13,723,369, of it $11,798,507 on deposit, net of debt
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- Two separate key sets. The Safe 0xca771eda, a module, needs three of five plain keys and has no limit here. The Roles module lets 0xf373b5b9 and the Safe 0xfabca795 (two of nine) act within limits that were not read. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 4,994,450 KPK_USDC_Prime ($5.2M), 4,090,634 sGho ($4.2M), 2,230,555 aEthEURC ($2.4M), 1,086 weETH ($1.8M), 1,112,394 ciUSDCv3 ($1.1M), Uniswap positions worth $0.3M ($0.3M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
