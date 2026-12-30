---
id: safe-b83a7767-morpho-vault-owner-keys
format: 2
title: "Four forged keys can lend away the deposits of five Morpho vaults"
status: confirmed
severity: MEDIUM
justification: "Four forged keys take over the vaults and, days later, the cash in them; the owners can swap to post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb83a77677c51aaf6c45b0b64199eae6938559e5e#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 30532369
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  fn: "getOwners()(address[])"
  is: ["0x0b26b90592171a3a77fa058b9802b47cbe683201", "0xfdc7917dce08a4a0a169c1ea60ac19fc569bd42c", "0x910c2847ee5e636e7592128bc87df8df1ec8a751", "0x0f6351a7bcd1881e2cff382de2e3473ea819a7d9", "0x88f7a5761882da521a7ad761c4f62d8ca41f052f", "0x51464d67ead940040023e28b5afdaa1764de329d", "0xd512cf03acf13125ed49cb90e30cc9beaa9af2ea"]
  says: "the seven owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x0b26b90592171a3a77fa058b9802b47cbe683201"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xfdc7917dce08a4a0a169c1ea60ac19fc569bd42c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x910c2847ee5e636e7592128bc87df8df1ec8a751"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x0f6351a7bcd1881e2cff382de2e3473ea819a7d9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x88f7a5761882da521a7ad761c4f62d8ca41f052f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x51464d67ead940040023e28b5afdaa1764de329d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0xd512cf03acf13125ed49cb90e30cc9beaa9af2ea"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-1-live
  nonce: "0x0b26b90592171a3a77fa058b9802b47cbe683201"
  min: 3
  says: "this key has sent 3 transactions, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0x910c2847ee5e636e7592128bc87df8df1ec8a751"
  min: 50
  says: "this key has sent 50 transactions, so it is live"
  for: [action, notes]
- id: owner-4-live
  nonce: "0x0f6351a7bcd1881e2cff382de2e3473ea819a7d9"
  min: 1
  says: "this key has sent 1 transaction, so it is live"
  for: [action, notes]
- id: nonce
  call: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  fn: "nonce()(uint256)"
  is: 9
  says: "the Safe has run 9 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: vault-1
  call: "0xa2eaad0d586cf9fd73bb2c09cf6a7e3e187d68cd"
  fn: "owner()(address)"
  is: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  says: "this Safe owns the vault 'Wintermute USDC Select'"
  for: [what, evidence-2, justification]
- id: vault-1-holds
  call: "0xa2eaad0d586cf9fd73bb2c09cf6a7e3e187d68cd"
  fn: "totalAssets()(uint256)"
  is: 30960566636881
  says: "0xa2eaad0d counts deposits of 30,960,566 USDC"
  for: [what, notes]
- id: vault-1-wait
  call: "0xa2eaad0d586cf9fd73bb2c09cf6a7e3e187d68cd"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-2
  call: "0x500ae64100d7dbdb640531085c2f5d40cdc8930d"
  fn: "owner()(address)"
  is: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  says: "this Safe owns the vault 'Wintermute USDT Select'"
  for: [what, evidence-2, justification]
- id: vault-2-holds
  call: "0x500ae64100d7dbdb640531085c2f5d40cdc8930d"
  fn: "totalAssets()(uint256)"
  is: 9436701468465
  says: "0x500ae641 counts deposits of 9,436,701 USDT"
  for: [what, notes]
- id: vault-2-wait
  call: "0x500ae64100d7dbdb640531085c2f5d40cdc8930d"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-3
  call: "0x55c1b6e461a6334b567baf0feb5d728715446f05"
  fn: "owner()(address)"
  is: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  says: "this Safe owns the vault 'Pendle Ecosystem USDC'"
  for: [what, evidence-2, justification]
- id: vault-3-holds
  call: "0x55c1b6e461a6334b567baf0feb5d728715446f05"
  fn: "totalAssets()(uint256)"
  is: 9314379705641
  says: "0x55c1b6e4 counts deposits of 9,314,379 USDC"
  for: [what, notes]
- id: vault-3-wait
  call: "0x55c1b6e461a6334b567baf0feb5d728715446f05"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-4
  call: "0xcf609f8327e68b42af54f9d529b9f65d68038435"
  fn: "owner()(address)"
  is: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  says: "this Safe owns the vault 'Pendle Ecosystem High Yield USDC'"
  for: [what, evidence-2, justification]
- id: vault-4-holds
  call: "0xcf609f8327e68b42af54f9d529b9f65d68038435"
  fn: "totalAssets()(uint256)"
  is: 5218008302082
  says: "0xcf609f83 counts deposits of 5,218,008 USDC"
  for: [what, notes]
- id: vault-4-wait
  call: "0xcf609f8327e68b42af54f9d529b9f65d68038435"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-5
  call: "0x5dc53a23adc9f2bed98de6f59f7f309a7c71ff2b"
  fn: "owner()(address)"
  is: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  says: "this Safe owns the vault 'Wintermute USDC Prime'"
  for: [what, evidence-2, justification]
- id: vault-5-holds
  call: "0x5dc53a23adc9f2bed98de6f59f7f309a7c71ff2b"
  fn: "totalAssets()(uint256)"
  is: 2713540685492
  says: "0x5dc53a23 counts deposits of 2,713,540 USDC"
  for: [what, notes]
- id: vault-5-wait
  call: "0x5dc53a23adc9f2bed98de6f59f7f309a7c71ff2b"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 604800
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: set-owner
  source: "0xa2eaad0d586cf9fd73bb2c09cf6a7e3e187d68cd"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [314, 315]
  has: "require(msg.sender == owner, ErrorsLib.Unauthorized());"
  says: "the owner alone changes the vault's owner, at once"
  for: [what, evidence-2, notes]
- id: set-curator
  source: "0xa2eaad0d586cf9fd73bb2c09cf6a7e3e187d68cd"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [320, 322]
  has: "curator = newCurator;"
  says: "the owner names the curator, at once"
  for: [what, evidence-2, notes]
- id: sentinel-rule
  source: "0xa2eaad0d586cf9fd73bb2c09cf6a7e3e187d68cd"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [370, 371]
  has: "require(msg.sender == curator || isSentinel[msg.sender], ErrorsLib.Unauthorized());"
  says: "the curator and the sentinels alone can cancel an ordered change"
  for: [notes]
- id: sentinel-1
  call: "0xa2eaad0d586cf9fd73bb2c09cf6a7e3e187d68cd"
  fn: "isSentinel(address)(bool)"
  args: ["0x77fcf2c8bb9c6a0da2d21f331e15fd83a63e9fbe"]
  is: true
  says: "0x77fcf2c8 is a sentinel of 0xa2eaad0d"
  for: [notes]
- id: sentinel-1-off
  call: "0xa2eaad0d586cf9fd73bb2c09cf6a7e3e187d68cd"
  data: "0x920ed70600000000000000000000000077fcf2c8bb9c6a0da2d21f331e15fd83a63e9fbe0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-2
  call: "0x500ae64100d7dbdb640531085c2f5d40cdc8930d"
  fn: "isSentinel(address)(bool)"
  args: ["0x77fcf2c8bb9c6a0da2d21f331e15fd83a63e9fbe"]
  is: true
  says: "0x77fcf2c8 is a sentinel of 0x500ae641"
  for: [notes]
- id: sentinel-2-off
  call: "0x500ae64100d7dbdb640531085c2f5d40cdc8930d"
  data: "0x920ed70600000000000000000000000077fcf2c8bb9c6a0da2d21f331e15fd83a63e9fbe0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-3
  call: "0x55c1b6e461a6334b567baf0feb5d728715446f05"
  fn: "isSentinel(address)(bool)"
  args: ["0x77fcf2c8bb9c6a0da2d21f331e15fd83a63e9fbe"]
  is: true
  says: "0x77fcf2c8 is a sentinel of 0x55c1b6e4"
  for: [notes]
- id: sentinel-3-off
  call: "0x55c1b6e461a6334b567baf0feb5d728715446f05"
  data: "0x920ed70600000000000000000000000077fcf2c8bb9c6a0da2d21f331e15fd83a63e9fbe0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-4
  call: "0xcf609f8327e68b42af54f9d529b9f65d68038435"
  fn: "isSentinel(address)(bool)"
  args: ["0x77fcf2c8bb9c6a0da2d21f331e15fd83a63e9fbe"]
  is: true
  says: "0x77fcf2c8 is a sentinel of 0xcf609f83"
  for: [notes]
- id: sentinel-4-off
  call: "0xcf609f8327e68b42af54f9d529b9f65d68038435"
  data: "0x920ed70600000000000000000000000077fcf2c8bb9c6a0da2d21f331e15fd83a63e9fbe0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-5
  call: "0x5dc53a23adc9f2bed98de6f59f7f309a7c71ff2b"
  fn: "isSentinel(address)(bool)"
  args: ["0x77fcf2c8bb9c6a0da2d21f331e15fd83a63e9fbe"]
  is: true
  says: "0x77fcf2c8 is a sentinel of 0x5dc53a23"
  for: [notes]
- id: sentinel-5-off
  call: "0x5dc53a23adc9f2bed98de6f59f7f309a7c71ff2b"
  data: "0x920ed70600000000000000000000000077fcf2c8bb9c6a0da2d21f331e15fd83a63e9fbe0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: deposits
  source: "0xa2eaad0d586cf9fd73bb2c09cf6a7e3e187d68cd"
  file: ../lib/vault-v2/src/VaultV2.sol
  line: 760
  has: "function deposit(uint256 assets, address onBehalf) external returns (uint256) {"
  says: "anyone may deposit and gets shares for it, so the money is the depositors'"
  for: [whose, what]
- id: submit
  source: "0xa2eaad0d586cf9fd73bb2c09cf6a7e3e187d68cd"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [348, 357]
  has: "executableAt[data] = block.timestamp + _timelock;"
  says: "the curator orders changes, which run after the vault's wait"
  for: [what, notes]
- id: caps
  source: "0xa2eaad0d586cf9fd73bb2c09cf6a7e3e187d68cd"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [526, 531]
  has: "caps[id].absoluteCap = newAbsoluteCap.toUint128();"
  says: "after the wait the curator raises how much a market may get"
  for: [what, notes]
- id: taken-over
  call: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  data: "0x6a761202000000000000000000000000a2eaad0d586cf9fd73bb2c09cf6a7e3e187d68cd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104d70b71ad559a52795c9852e89c53a76a9cc30f11fc7990d00f06df3c0ec1ea0d284328e7b943f0a518697a4f010ba2e0f227c5dc6e357538e0b82c35e4a4f5871cb86b2a12d7f43b7732ee1a0409cbcea11f372cd94cf629e47ad0be5f6471cfa94eeac00e3622f6fba336bdb30baabad720fbd722c25a6238877c0c5e65c646ca1c38f1889e9fa1f55822654d7319c7e91d5b04efad16bc7f728b25b45e3054a6b66008374dc2f3b02ff09c1beb5c360fc63526d03f11db1e795c6e0710f2607f491bd56ef091de8c0b05c738b1b3017929b7f56934ed2331795b41d307dee395069009c846fdd3e52de1bd9e735abd9e3958c90ec77efd2bbba3b89bda7a8fde10d01b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb83a77677c51aaf6c45b0b64199eae6938559e5e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys as owners, their signatures hand the vault 0xa2eaad0d to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  data: "0x6a761202000000000000000000000000a2eaad0d586cf9fd73bb2c09cf6a7e3e187d68cd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104d70b71ad559a52795c9852e89c53a76a9cc30f11fc7990d00f06df3c0ec1ea0d284328e7b943f0a518697a4f010ba2e0f227c5dc6e357538e0b82c35e4a4f5871cb86b2a12d7f43b7732ee1a0409cbcea11f372cd94cf629e47ad0be5f6471cfa94eeac00e3622f6fba336bdb30baabad720fbd722c25a6238877c0c5e65c646ca1c38f1889e9fa1f55822654d7319c7e91d5b04efad16bc7f728b25b45e3054a6b66008374dc2f3b02ff09c1beb5c360fc63526d03f11db1e795c6e0710f2607f491bd56ef091de8c0b05c738b1b3017929b7f56934ed2331795b41d307dee395069009c846fdd3e52de1bd9e735abd9e3958c90ec77efd2bbba3b89bda7a8fde10d01b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  data: "0x6a761202000000000000000000000000a2eaad0d586cf9fd73bb2c09cf6a7e3e187d68cd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104d70b71ad559a52795c9852e89c53a76a9cc30f11fc7990d00f06df3c0ec1ea0d284328e7b943f0a518697a4f010ba2e0f227c5dc6e357538e0b82c35e4a4f5871cb86b2a12d7f43b7732ee1a0409cbcea11f372cd94cf629e47ad0be5f6471cfa94eeac00e3622f6fba336bdb30baabad720fbd722c25a6238877c0c5e65c646ca1c38f1889e9fa1f55822654d7319c7e91d5b04efad16bc7f728b25b45e3054a6b66008374dc2f3b02ff09c1beb5c360fc63526d03f11db1e795c6e0710f2607f491bd56ef091de8c0b05c738b1b3017929b7f56934ed2331795b41d307dee395069009c846fdd3e52de1bd9e735abd9e3958c90ec77efd2bbba3b89bda7a8fde10d01b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb83a77677c51aaf6c45b0b64199eae6938559e5e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f757b5a31b374d3cc5ed3574936f82860b8c449b/morpho-vault-owners/run-b83a7767.txt"
  says: "the run on a fork: four test keys, the wait, and what the fake market lends out"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f757b5a31b374d3cc5ed3574936f82860b8c449b/morpho-vault-owners/Owners.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000b26b90592171a3a77fa058b9802b47cbe683201000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xb83a77677c51aaf6c45b0b64199eae6938559e5e"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000b26b90592171a3a77fa058b9802b47cbe683201000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  note: "tools/verify_card.py, another model, from --prepare: 4-of-7 Safe, plain ECDSA owners; four test keys hand a vault to a stranger, refused with real owners; five vaults, waits and sentinels read; run totals $30.5M; users/escrow fit."
  claims: "5cc6f5f4da8852fa41492076874043908f3e3956c64e53bae31afc1843a42cd3"
related: []
---

## What happens

This Safe owns five Morpho vaults such as 'Wintermute USDC Select', with $57.6 million of deposits. It obeys four of its seven ECDSA keys. A quantum attacker who derives them takes over the vaults, waits seven days and lends their money to a market of its own.

## Evidence

- [This Safe](https://etherscan.io/address/0xb83a77677c51aaf6c45b0b64199eae6938559e5e#readProxyContract) needs four of its seven owners, all ECDSA keys.
- [The vault's code](https://etherscan.io/address/0xa2eaad0d586cf9fd73bb2c09cf6a7e3e187d68cd#code) lets the owner change the owner and the curator at once.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/f757b5a31b374d3cc5ed3574936f82860b8c449b/morpho-vault-owners/run-b83a7767.txt), four test keys take $30.5 million from the five vaults after seven days.

## Reviewer notes

### Mechanism

The new owner names itself curator and allocator. It opens a Morpho market with a worthless token as collateral and its own price, and orders higher caps for it. After the wait it lends the vault's cash there, with what the real markets can pay back, and borrows it all. Morpho's registry of adapters doesn't stop this: the vault's own adapter does the lending.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xb83a77677c51aaf6c45b0b64199eae6938559e5e: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the run took, with stablecoins at $1. The vaults' deposits were $57.6 million.
- Two amounts: $57.6 million is deposited, $30.5 million is what the run took. The difference is out on loan in real markets; only the vaults' idle cash and what those markets hold unborrowed can move at once.
- Nobody reacts in the run. Depositors can withdraw during the wait, which takes the same cash first. A forger who keeps the vaults could take the rest as loans are paid back, which was not run.
- Who could stop a change during the wait: each vault has one sentinel, 0x77fcf2c8, who can cancel an ordered change. The new owner removes it in its first step. In the run its attempts to cancel then fail, and so do the old curator's. So only depositors can still react, by leaving.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. Three of the owners' keys have sent transactions of their own; the others are presumed live.
- Today's curators were not read; they are a separate way in.

### History

- 2026-12-30: found by reading who owns the largest Morpho vaults (#209).
