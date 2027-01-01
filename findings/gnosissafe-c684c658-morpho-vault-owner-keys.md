---
id: gnosissafe-c684c658-morpho-vault-owner-keys
format: 2
title: "Four forged keys can lend away the deposits of nine Morpho vaults"
status: confirmed
severity: MEDIUM
justification: "Four forged keys take over the vaults and, days later, the cash in them; the owners can swap to post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc684c6587712e5e7bdf9fd64415f23bd2b05faec#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 36501255
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  fn: "getOwners()(address[])"
  is: ["0x61e532dd50eea5cd3f7148753a399df71e70cd0a", "0x6c8038257c618fd7d25269fc97c04de8a5b2b843", "0x59520256bfd073d131da8c8f58c4eef979bc64c7", "0xa3a845fcde05ea884ea033b150300f0f8bdfa01d", "0x1f6da8198fe51236e279009b325f107ddce4d2b6", "0x1d8e0b8f4ced9262c9ac0c0870bf8b45d74ad9d9", "0xd0644e17c6ad2b34932cb6d8dc6026000da5ff2e"]
  says: "the seven owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x61e532dd50eea5cd3f7148753a399df71e70cd0a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x6c8038257c618fd7d25269fc97c04de8a5b2b843"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x59520256bfd073d131da8c8f58c4eef979bc64c7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xa3a845fcde05ea884ea033b150300f0f8bdfa01d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x1f6da8198fe51236e279009b325f107ddce4d2b6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x1d8e0b8f4ced9262c9ac0c0870bf8b45d74ad9d9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0xd0644e17c6ad2b34932cb6d8dc6026000da5ff2e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-1-live
  nonce: "0x61e532dd50eea5cd3f7148753a399df71e70cd0a"
  min: 36
  says: "this key has sent 36 transactions, so it is live"
  for: [action, notes]
- id: owner-2-live
  nonce: "0x6c8038257c618fd7d25269fc97c04de8a5b2b843"
  min: 91
  says: "this key has sent 91 transactions, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0x59520256bfd073d131da8c8f58c4eef979bc64c7"
  min: 151
  says: "this key has sent 151 transactions, so it is live"
  for: [action, notes]
- id: owner-4-live
  nonce: "0xa3a845fcde05ea884ea033b150300f0f8bdfa01d"
  min: 40
  says: "this key has sent 40 transactions, so it is live"
  for: [action, notes]
- id: owner-5-live
  nonce: "0x1f6da8198fe51236e279009b325f107ddce4d2b6"
  min: 180
  says: "this key has sent 180 transactions, so it is live"
  for: [action, notes]
- id: owner-6-live
  nonce: "0x1d8e0b8f4ced9262c9ac0c0870bf8b45d74ad9d9"
  min: 246
  says: "this key has sent 246 transactions, so it is live"
  for: [action, notes]
- id: owner-7-live
  nonce: "0xd0644e17c6ad2b34932cb6d8dc6026000da5ff2e"
  min: 347
  says: "this key has sent 347 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  fn: "nonce()(uint256)"
  is: 518
  says: "the Safe has run 518 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: vault-1
  call: "0x31a5684983eee865d943a696aac155363ba024f9"
  fn: "owner()(address)"
  is: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  says: "this Safe owns the vault 'Vault Bridge WETH'"
  for: [what, evidence-2, justification]
- id: vault-1-holds
  call: "0x31a5684983eee865d943a696aac155363ba024f9"
  fn: "totalAssets()(uint256)"
  is: 5753335927315166137351
  says: "0x31a56849 counts deposits of 5,753 WETH"
  for: [what, notes]
- id: vault-1-wait
  call: "0x31a5684983eee865d943a696aac155363ba024f9"
  fn: "timelock()(uint256)"
  is: 259200
  says: "the seconds a new cap for a market waits there"
  for: [what, notes]
- id: vault-1-guardian
  call: "0x31a5684983eee865d943a696aac155363ba024f9"
  fn: "guardian()(address)"
  is: "0x7084bf4db6c21e1834dd6482f6056a39a33584cd"
  says: "the guardian, who can cancel a new cap while it waits"
  for: [notes]
- id: vault-2
  call: "0x2371e134e3455e0593363cbf89d3b6cf53740618"
  fn: "owner()(address)"
  is: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  says: "this Safe owns the vault 'Gauntlet WETH Prime'"
  for: [what, evidence-2, justification]
- id: vault-2-holds
  call: "0x2371e134e3455e0593363cbf89d3b6cf53740618"
  fn: "totalAssets()(uint256)"
  is: 2997735175303346166253
  says: "0x2371e134 counts deposits of 2,997 WETH"
  for: [what, notes]
- id: vault-2-wait
  call: "0x2371e134e3455e0593363cbf89d3b6cf53740618"
  fn: "timelock()(uint256)"
  is: 604800
  says: "the seconds a new cap for a market waits there"
  for: [what, notes]
- id: vault-2-guardian
  call: "0x2371e134e3455e0593363cbf89d3b6cf53740618"
  fn: "guardian()(address)"
  is: "0x7084bf4db6c21e1834dd6482f6056a39a33584cd"
  says: "the guardian, who can cancel a new cap while it waits"
  for: [notes]
- id: vault-3
  call: "0xdd0f28e19c1780eb6396170735d45153d261490d"
  fn: "owner()(address)"
  is: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  says: "this Safe owns the vault 'Gauntlet USDC Prime'"
  for: [what, evidence-2, justification]
- id: vault-3-holds
  call: "0xdd0f28e19c1780eb6396170735d45153d261490d"
  fn: "totalAssets()(uint256)"
  is: 14975642762237
  says: "0xdd0f28e1 counts deposits of 14,975,642 USDC"
  for: [what, notes]
- id: vault-3-wait
  call: "0xdd0f28e19c1780eb6396170735d45153d261490d"
  fn: "timelock()(uint256)"
  is: 604800
  says: "the seconds a new cap for a market waits there"
  for: [what, notes]
- id: vault-3-guardian
  call: "0xdd0f28e19c1780eb6396170735d45153d261490d"
  fn: "guardian()(address)"
  is: "0x7084bf4db6c21e1834dd6482f6056a39a33584cd"
  says: "the guardian, who can cancel a new cap while it waits"
  for: [notes]
- id: vault-4
  call: "0x79fd640000f8563a866322483524a4b48f1ed702"
  fn: "owner()(address)"
  is: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  says: "this Safe owns the vault 'Gauntlet USDT Frontier'"
  for: [what, evidence-2, justification]
- id: vault-4-holds
  call: "0x79fd640000f8563a866322483524a4b48f1ed702"
  fn: "totalAssets()(uint256)"
  is: 6662601917101
  says: "0x79fd6400 counts deposits of 6,662,601 USDT"
  for: [what, notes]
- id: vault-4-wait
  call: "0x79fd640000f8563a866322483524a4b48f1ed702"
  fn: "timelock()(uint256)"
  is: 259200
  says: "the seconds a new cap for a market waits there"
  for: [what, notes]
- id: vault-4-guardian
  call: "0x79fd640000f8563a866322483524a4b48f1ed702"
  fn: "guardian()(address)"
  is: "0x7084bf4db6c21e1834dd6482f6056a39a33584cd"
  says: "the guardian, who can cancel a new cap while it waits"
  for: [notes]
- id: vault-5
  call: "0xa8875aaebc4f830524e35d57f9772ffacbdd6c45"
  fn: "owner()(address)"
  is: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  says: "this Safe owns the vault 'Gauntlet USDC RWA'"
  for: [what, evidence-2, justification]
- id: vault-5-holds
  call: "0xa8875aaebc4f830524e35d57f9772ffacbdd6c45"
  fn: "totalAssets()(uint256)"
  is: 6286223153360
  says: "0xa8875aae counts deposits of 6,286,223 USDC"
  for: [what, notes]
- id: vault-5-wait
  call: "0xa8875aaebc4f830524e35d57f9772ffacbdd6c45"
  fn: "timelock()(uint256)"
  is: 259200
  says: "the seconds a new cap for a market waits there"
  for: [what, notes]
- id: vault-5-guardian
  call: "0xa8875aaebc4f830524e35d57f9772ffacbdd6c45"
  fn: "guardian()(address)"
  is: "0x7084bf4db6c21e1834dd6482f6056a39a33584cd"
  says: "the guardian, who can cancel a new cap while it waits"
  for: [notes]
- id: vault-6
  call: "0x8eb67a509616cd6a7c1b3c8c21d48ff57df3d458"
  fn: "owner()(address)"
  is: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  says: "this Safe owns the vault 'Gauntlet USDC Core'"
  for: [what, evidence-2, justification]
- id: vault-6-holds
  call: "0x8eb67a509616cd6a7c1b3c8c21d48ff57df3d458"
  fn: "totalAssets()(uint256)"
  is: 3520805133441
  says: "0x8eb67a50 counts deposits of 3,520,805 USDC"
  for: [what, notes]
- id: vault-6-wait
  call: "0x8eb67a509616cd6a7c1b3c8c21d48ff57df3d458"
  fn: "timelock()(uint256)"
  is: 259200
  says: "the seconds a new cap for a market waits there"
  for: [what, notes]
- id: vault-6-guardian
  call: "0x8eb67a509616cd6a7c1b3c8c21d48ff57df3d458"
  fn: "guardian()(address)"
  is: "0x7084bf4db6c21e1834dd6482f6056a39a33584cd"
  says: "the guardian, who can cancel a new cap while it waits"
  for: [notes]
- id: vault-7
  call: "0xc54b4e08c1dcc199fdd35c6b5ab589ffd3428a8d"
  fn: "owner()(address)"
  is: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  says: "this Safe owns the vault 'Vault Bridge USDT'"
  for: [what, evidence-2, justification]
- id: vault-7-holds
  call: "0xc54b4e08c1dcc199fdd35c6b5ab589ffd3428a8d"
  fn: "totalAssets()(uint256)"
  is: 2644974829241
  says: "0xc54b4e08 counts deposits of 2,644,974 USDT"
  for: [what, notes]
- id: vault-7-wait
  call: "0xc54b4e08c1dcc199fdd35c6b5ab589ffd3428a8d"
  fn: "timelock()(uint256)"
  is: 259200
  says: "the seconds a new cap for a market waits there"
  for: [what, notes]
- id: vault-7-guardian
  call: "0xc54b4e08c1dcc199fdd35c6b5ab589ffd3428a8d"
  fn: "guardian()(address)"
  is: "0x7084bf4db6c21e1834dd6482f6056a39a33584cd"
  says: "the guardian, who can cancel a new cap while it waits"
  for: [notes]
- id: vault-8
  call: "0x500331c9ff24d9d11aee6b07734aa72343ea74a5"
  fn: "owner()(address)"
  is: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  says: "this Safe owns the vault 'Gauntlet DAI Core'"
  for: [what, evidence-2, justification]
- id: vault-8-holds
  call: "0x500331c9ff24d9d11aee6b07734aa72343ea74a5"
  fn: "totalAssets()(uint256)"
  is: 1820515120430785312378584
  says: "0x500331c9 counts deposits of 1,820,515 DAI"
  for: [what, notes]
- id: vault-8-wait
  call: "0x500331c9ff24d9d11aee6b07734aa72343ea74a5"
  fn: "timelock()(uint256)"
  is: 259200
  says: "the seconds a new cap for a market waits there"
  for: [what, notes]
- id: vault-8-guardian
  call: "0x500331c9ff24d9d11aee6b07734aa72343ea74a5"
  fn: "guardian()(address)"
  is: "0x7084bf4db6c21e1834dd6482f6056a39a33584cd"
  says: "the guardian, who can cancel a new cap while it waits"
  for: [notes]
- id: vault-9
  call: "0x8cb3649114051ca5119141a34c200d65dc0faa73"
  fn: "owner()(address)"
  is: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  says: "this Safe owns the vault 'Gauntlet USDT Prime'"
  for: [what, evidence-2, justification]
- id: vault-9-holds
  call: "0x8cb3649114051ca5119141a34c200d65dc0faa73"
  fn: "totalAssets()(uint256)"
  is: 2276669776786
  says: "0x8cb36491 counts deposits of 2,276,669 USDT"
  for: [what, notes]
- id: vault-9-wait
  call: "0x8cb3649114051ca5119141a34c200d65dc0faa73"
  fn: "timelock()(uint256)"
  is: 604800
  says: "the seconds a new cap for a market waits there"
  for: [what, notes]
- id: vault-9-guardian
  call: "0x8cb3649114051ca5119141a34c200d65dc0faa73"
  fn: "guardian()(address)"
  is: "0x7084bf4db6c21e1834dd6482f6056a39a33584cd"
  says: "the guardian, who can cancel a new cap while it waits"
  for: [notes]
- id: guardian-keys
  call: "0x7084bf4db6c21e1834dd6482f6056a39a33584cd"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the guardian is a Safe that needs three approvals"
  for: [notes]
- id: guardian-owners
  call: "0x7084bf4db6c21e1834dd6482f6056a39a33584cd"
  fn: "getOwners()(address[])"
  is: ["0x61e532dd50eea5cd3f7148753a399df71e70cd0a", "0x59520256bfd073d131da8c8f58c4eef979bc64c7", "0xd0644e17c6ad2b34932cb6d8dc6026000da5ff2e", "0x1f6da8198fe51236e279009b325f107ddce4d2b6", "0x1d8e0b8f4ced9262c9ac0c0870bf8b45d74ad9d9", "0x6c8038257c618fd7d25269fc97c04de8a5b2b843", "0xa3a845fcde05ea884ea033b150300f0f8bdfa01d"]
  says: "the guardian Safe's seven owners"
  for: [notes]
- id: guardian-owner-1
  code: "0x61e532dd50eea5cd3f7148753a399df71e70cd0a"
  is: empty
  says: "this owner of the guardian Safe is a plain key too"
  for: [notes]
- id: guardian-owner-2
  code: "0x59520256bfd073d131da8c8f58c4eef979bc64c7"
  is: empty
  says: "this owner of the guardian Safe is a plain key too"
  for: [notes]
- id: guardian-owner-3
  code: "0xd0644e17c6ad2b34932cb6d8dc6026000da5ff2e"
  is: empty
  says: "this owner of the guardian Safe is a plain key too"
  for: [notes]
- id: guardian-owner-4
  code: "0x1f6da8198fe51236e279009b325f107ddce4d2b6"
  is: empty
  says: "this owner of the guardian Safe is a plain key too"
  for: [notes]
- id: guardian-owner-5
  code: "0x1d8e0b8f4ced9262c9ac0c0870bf8b45d74ad9d9"
  is: empty
  says: "this owner of the guardian Safe is a plain key too"
  for: [notes]
- id: guardian-owner-6
  code: "0x6c8038257c618fd7d25269fc97c04de8a5b2b843"
  is: empty
  says: "this owner of the guardian Safe is a plain key too"
  for: [notes]
- id: guardian-owner-7
  code: "0xa3a845fcde05ea884ea033b150300f0f8bdfa01d"
  is: empty
  says: "this owner of the guardian Safe is a plain key too"
  for: [notes]
- id: set-curator
  source: "0xdd0f28e19c1780eb6396170735d45153d261490d"
  file: src/MetaMorpho.sol
  lines: [188, 188]
  has: "function setCurator(address newCurator) external onlyOwner {"
  says: "the owner alone names the curator, at once"
  for: [what, evidence-2, notes]
- id: set-allocator
  source: "0xdd0f28e19c1780eb6396170735d45153d261490d"
  file: src/MetaMorpho.sol
  lines: [197, 197]
  has: "function setIsAllocator(address newAllocator, bool newIsAllocator) external onlyOwner {"
  says: "the owner alone names who moves the money between markets, at once"
  for: [what, evidence-2, notes]
- id: submit-cap
  source: "0xdd0f28e19c1780eb6396170735d45153d261490d"
  file: src/MetaMorpho.sol
  lines: [275, 275]
  has: "uint256 newSupplyCap) external onlyCuratorRole {"
  says: "the curator orders a cap for any market of the same token"
  for: [what, notes]
- id: accept-cap
  source: "0xdd0f28e19c1780eb6396170735d45153d261490d"
  file: src/MetaMorpho.sol
  lines: [472, 474]
  has: "afterTimelock("
  says: "the cap counts once the wait is over"
  for: [what, notes]
- id: cancel-rule
  source: "0xdd0f28e19c1780eb6396170735d45153d261490d"
  file: src/MetaMorpho.sol
  lines: [436, 436]
  has: "external onlyCuratorOrGuardianRole {"
  says: "the guardian, the curator and the owner can cancel a waiting cap"
  for: [notes]
- id: fee-now
  source: "0xdd0f28e19c1780eb6396170735d45153d261490d"
  file: src/MetaMorpho.sol
  line: 231
  has: "function setFee(uint256 newFee) external onlyOwner {"
  says: "the owner alone sets the vault's fee, at once"
  for: [what, notes]
- id: fee-half
  source: "0xdd0f28e19c1780eb6396170735d45153d261490d"
  file: src/libraries/ConstantsLib.sol
  line: 19
  has: "uint256 internal constant MAX_FEE = 0.5e18;"
  says: "the fee may be half of the interest"
  for: [what, notes]
- id: fee-to
  source: "0xdd0f28e19c1780eb6396170735d45153d261490d"
  file: src/MetaMorpho.sol
  line: 246
  has: "function setFeeRecipient(address newFeeRecipient) external onlyOwner {"
  says: "the owner alone names who gets the fee, at once"
  for: [what, notes]
- id: guardian-waits
  source: "0xdd0f28e19c1780eb6396170735d45153d261490d"
  file: src/MetaMorpho.sol
  line: 266
  has: "pendingGuardian.update(newGuardian, timelock);"
  says: "an order to replace the guardian waits as long as a new cap"
  for: [notes]
- id: guardian-keeps
  source: "0xdd0f28e19c1780eb6396170735d45153d261490d"
  file: src/MetaMorpho.sol
  line: 429
  has: "function revokePendingGuardian() external onlyGuardianRole {"
  says: "the guardian can cancel its own replacement"
  for: [notes]
- id: stop-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/40f1338ba7b3d074386b234b3a4054647adc4e75/morpho-vault-owners/stop-c684c658.txt"
  says: "a run on a fork: what passes at once, what waits, and four of five new markets pass after one cancel"
  for: [what, notes]
- id: move
  source: "0xdd0f28e19c1780eb6396170735d45153d261490d"
  file: src/MetaMorpho.sol
  lines: [368, 368]
  has: "external onlyAllocatorRole {"
  says: "who the owner named allocator moves the deposits between markets"
  for: [what, notes]
- id: deposits
  source: "0xdd0f28e19c1780eb6396170735d45153d261490d"
  file: src/MetaMorpho.sol
  lines: [531, 531]
  has: "function deposit(uint256 assets, address receiver) public override returns (uint256 shares) {"
  says: "anyone may deposit and gets shares for it, so the money is the depositors'"
  for: [whose, what]
- id: taken-over
  call: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  data: "0x6a76120200000000000000000000000031a5684983eee865d943a696aac155363ba024f90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000024e90956cf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010415268ff8cac917a503385949b35a5c4d36f50515b5e1893d12b68a1788c2387c49b9d508339367a3c82a39d9e1fb24b541e156641e638464f162b4d4733730c11c68b00759f5f932b3050baec9b432bfc2b5c1e516c8146b3a35db8094c4caf78f780bdcc2180a79c5fc52cd2ecbb03e54c0babeeb002fcd7134b6a69b154f49ee1b1400c38f178cb31882dffa903a8c0a2072ee79f401cc580fac9ed94b46ad9da616b7bac471c2f5379b6ca707dbf33b78d37c8c43c09a00bd6dbc557e2554dfa41beac3cc1a74be7304ac42da031ca2453c447dff89a0e0f1a45f3fcafcb0bc6ea1067f39cd14de23c1be46eef72256e540b40a8a569158325a8a7077957600f07f1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys as owners, their signatures make a stranger the curator of 0x31a56849"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  data: "0x6a76120200000000000000000000000031a5684983eee865d943a696aac155363ba024f90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000024e90956cf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010415268ff8cac917a503385949b35a5c4d36f50515b5e1893d12b68a1788c2387c49b9d508339367a3c82a39d9e1fb24b541e156641e638464f162b4d4733730c11c68b00759f5f932b3050baec9b432bfc2b5c1e516c8146b3a35db8094c4caf78f780bdcc2180a79c5fc52cd2ecbb03e54c0babeeb002fcd7134b6a69b154f49ee1b1400c38f178cb31882dffa903a8c0a2072ee79f401cc580fac9ed94b46ad9da616b7bac471c2f5379b6ca707dbf33b78d37c8c43c09a00bd6dbc557e2554dfa41beac3cc1a74be7304ac42da031ca2453c447dff89a0e0f1a45f3fcafcb0bc6ea1067f39cd14de23c1be46eef72256e540b40a8a569158325a8a7077957600f07f1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  data: "0x6a76120200000000000000000000000031a5684983eee865d943a696aac155363ba024f90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000024e90956cf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010415268ff8cac917a503385949b35a5c4d36f50515b5e1893d12b68a1788c2387c49b9d508339367a3c82a39d9e1fb24b541e156641e638464f162b4d4733730c11c68b00759f5f932b3050baec9b432bfc2b5c1e516c8146b3a35db8094c4caf78f780bdcc2180a79c5fc52cd2ecbb03e54c0babeeb002fcd7134b6a69b154f49ee1b1400c38f178cb31882dffa903a8c0a2072ee79f401cc580fac9ed94b46ad9da616b7bac471c2f5379b6ca707dbf33b78d37c8c43c09a00bd6dbc557e2554dfa41beac3cc1a74be7304ac42da031ca2453c447dff89a0e0f1a45f3fcafcb0bc6ea1067f39cd14de23c1be46eef72256e540b40a8a569158325a8a7077957600f07f1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/883faad4f915c08b971582ab29ea7be8fd615b24/morpho-vault-owners/run-v1-c684c658.txt"
  says: "the run on a fork: four test keys, the wait, and what the fake market lends out"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/883faad4f915c08b971582ab29ea7be8fd615b24/morpho-vault-owners/OwnersV1.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000061e532dd50eea5cd3f7148753a399df71e70cd0a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xc684c6587712e5e7bdf9fd64415f23bd2b05faec"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000061e532dd50eea5cd3f7148753a399df71e70cd0a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c8e7-1289-74e3-bb66-55157c0c84dd, DeepSeek"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 4-of-7 Safe, plain ECDSA owners; four test keys make a stranger curator, refused with real owners; nine vaults, waits and guardian Safe read; run totals $36.5M; users/escrow fit."
  claims: "77a2077a41f7379f5a634819924358bb67843aa5c059a0d3f3acfc0c099f7bcd"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Run record matches MetaMorpho: guardian cancels caps, replacement, shorter wait; a cancelled cap is re-ordered at once; setFee, setFeeRecipient onlyOwner, max 50%. Four owners, amounts, MEDIUM kept."
  claims: "cd94896dea4a2fdcfcf28cd375b0735069d89cfebfc136dfc1369ae6a2cd3f03"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the two gaps changed: fee-half (MAX_FEE = 0.5e18, line 19) and fee-to (setFeeRecipient onlyOwner, line 246) read right on the vault 0xdd0f28e1 source, plus one History line. Rest unchanged."
  claims: "82d6f925a7d1ba37ad3a581f3e63b8c94e33676ab2f25e8fc6eb7cd3f4a74764"
related: []
---

## What happens

This Safe owns nine Morpho vaults such as 'Gauntlet USDC Prime', with $51.6 million of deposits. It obeys four of seven ECDSA keys. A quantum attacker with them gets half of later interest at once and, after 3 to 7 days, lends their money to his own market, unless a guardian cancels each such order.

## Evidence

- [This Safe](https://etherscan.io/address/0xc684c6587712e5e7bdf9fd64415f23bd2b05faec#readProxyContract) needs four of its seven owners, all ECDSA keys.
- [The vault's code](https://etherscan.io/address/0xdd0f28e19c1780eb6396170735d45153d261490d#code) lets the owner alone name its curator and who moves the money, at once.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/883faad4f915c08b971582ab29ea7be8fd615b24/morpho-vault-owners/run-v1-c684c658.txt), four test keys take $36.5 million from the nine vaults after seven days.

## Reviewer notes

### Mechanism

The forged owners name their own account curator and allocator. It opens a Morpho market with a worthless token as collateral and its own price, and orders a cap for it. After the wait it moves there what the vault's real markets can pay back, and borrows it all.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xc684c6587712e5e7bdf9fd64415f23bd2b05faec: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the run took, with stablecoins at $1 and ETH at the feed's price. The vaults' deposits were $51.6 million.
- Two amounts: $51.6 million is deposited, $36.5 million is what the run took. The difference is out on loan in real markets; only what those markets hold unborrowed can move at once.
- What a guardian can do, tried on every vault (stop-run): it can cancel each new market, and an order to replace it or to shorten the wait. But the attacker orders many markets at once and orders a cancelled one again at once. Of five, four passed after one cancel. The guardian can't remove the owner.
- With no wait: the owners raise the vault's fee to half of the interest and name who gets it. Interest from before isn't touched.
- Nobody reacts in the run. Depositors can withdraw during the wait, which takes the same cash first. A forger who keeps the vaults could take the rest as loans are paid back, which was not run.
- Who could stop a change during the wait: one guardian for all nine, the Safe 0x7084bf4d, can cancel the cap; it was silent in the run. Its owners are plain keys too (checks guardian-keys, guardian-owners), so the same attacker can forge them and put its own keys in their place.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. The owners' keys have sent transactions of their own.
- Today's curators were not read; they are a separate way in.

### History

- 2026-12-30: found by reading who owns the largest Morpho vaults (#209).
- 2027-01-01: what a guardian can and can't stop, and the fee that needs no wait, from a run of the orders the owners can give (#209).
- 2027-01-01: checks for the fee's limit and who gets it (#7171).
