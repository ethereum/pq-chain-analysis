---
id: safe-3f32bc09-morpho-vault-owner-keys
format: 2
title: "Two forged keys can lend away the deposits of four Morpho vaults"
status: confirmed
severity: MEDIUM
justification: "Two forged keys take over the vaults and, days later, the cash in them; the owners can swap to post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3f32bc09d41ee699844f8296e806417d6bf61bba#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 27025795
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
  call: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  fn: "getOwners()(address[])"
  is: ["0x477fba4f877feb7b21467a5a1e6e5290ba7cb742", "0x4503d863ee8c57689e564904520c161986d1ab1a", "0x2f737f1fc57aa31626761c5cce54639b3b1fb8a1"]
  says: "the three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x477fba4f877feb7b21467a5a1e6e5290ba7cb742"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x4503d863ee8c57689e564904520c161986d1ab1a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x2f737f1fc57aa31626761c5cce54639b3b1fb8a1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-1-live
  nonce: "0x477fba4f877feb7b21467a5a1e6e5290ba7cb742"
  min: 120
  says: "this key has sent 120 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  fn: "nonce()(uint256)"
  is: 206
  says: "the Safe has run 206 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: vault-1
  call: "0xe15fcc81118895b67b6647bbd393182df44e11e0"
  fn: "owner()(address)"
  is: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  says: "this Safe owns the vault 'sky.money USDS Flagship'"
  for: [what, evidence-2, justification]
- id: vault-1-holds
  call: "0xe15fcc81118895b67b6647bbd393182df44e11e0"
  fn: "totalAssets()(uint256)"
  is: 25167013937954310175487589
  says: "0xe15fcc81 counts deposits of 25,167,013 USDS"
  for: [what, notes]
- id: vault-1-wait
  call: "0xe15fcc81118895b67b6647bbd393182df44e11e0"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-2
  call: "0x23f5e9c35820f4bab695ac1f19c203cc3f8e1e11"
  fn: "owner()(address)"
  is: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  says: "this Safe owns the vault 'sky.money USDT Savings'"
  for: [what, evidence-2, justification]
- id: vault-2-holds
  call: "0x23f5e9c35820f4bab695ac1f19c203cc3f8e1e11"
  fn: "totalAssets()(uint256)"
  is: 21992727294310
  says: "0x23f5e9c3 counts deposits of 21,992,727 USDT"
  for: [what, notes]
- id: vault-2-wait
  call: "0x23f5e9c35820f4bab695ac1f19c203cc3f8e1e11"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-3
  call: "0x56bfa6f53669b836d1e0dfa5e99706b12c373ecf"
  fn: "owner()(address)"
  is: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  says: "this Safe owns the vault 'sky.money USDC Risk Capital'"
  for: [what, evidence-2, justification]
- id: vault-3-holds
  call: "0x56bfa6f53669b836d1e0dfa5e99706b12c373ecf"
  fn: "totalAssets()(uint256)"
  is: 10433111308006
  says: "0x56bfa6f5 counts deposits of 10,433,111 USDC"
  for: [what, notes]
- id: vault-3-wait
  call: "0x56bfa6f53669b836d1e0dfa5e99706b12c373ecf"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-4
  call: "0xf42bca228d9bd3e2f8ee65fec3d21de1063882d4"
  fn: "owner()(address)"
  is: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  says: "this Safe owns the vault 'sky.money USDS Risk Capital'"
  for: [what, evidence-2, justification]
- id: vault-4-holds
  call: "0xf42bca228d9bd3e2f8ee65fec3d21de1063882d4"
  fn: "totalAssets()(uint256)"
  is: 1414556819425443707945564
  says: "0xf42bca22 counts deposits of 1,414,556 USDS"
  for: [what, notes]
- id: vault-4-wait
  call: "0xf42bca228d9bd3e2f8ee65fec3d21de1063882d4"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: set-owner
  source: "0xe15fcc81118895b67b6647bbd393182df44e11e0"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [314, 315]
  has: "require(msg.sender == owner, ErrorsLib.Unauthorized());"
  says: "the owner alone changes the vault's owner, at once"
  for: [what, evidence-2, notes]
- id: set-curator
  source: "0xe15fcc81118895b67b6647bbd393182df44e11e0"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [320, 322]
  has: "curator = newCurator;"
  says: "the owner names the curator, at once"
  for: [what, evidence-2, notes]
- id: sentinel-rule
  source: "0xe15fcc81118895b67b6647bbd393182df44e11e0"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [370, 371]
  has: "require(msg.sender == curator || isSentinel[msg.sender], ErrorsLib.Unauthorized());"
  says: "the curator and the sentinels alone can cancel an ordered change"
  for: [notes]
- id: sentinel-1
  call: "0xe15fcc81118895b67b6647bbd393182df44e11e0"
  fn: "isSentinel(address)(bool)"
  args: ["0x3f32bc09d41ee699844f8296e806417d6bf61bba"]
  is: true
  says: "0x3f32bc09 is a sentinel of 0xe15fcc81, and it is this same Safe"
  for: [notes]
- id: sentinel-1-off
  call: "0xe15fcc81118895b67b6647bbd393182df44e11e0"
  data: "0x920ed7060000000000000000000000003f32bc09d41ee699844f8296e806417d6bf61bba0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-2
  call: "0x23f5e9c35820f4bab695ac1f19c203cc3f8e1e11"
  fn: "isSentinel(address)(bool)"
  args: ["0x3f32bc09d41ee699844f8296e806417d6bf61bba"]
  is: true
  says: "0x3f32bc09 is a sentinel of 0x23f5e9c3, and it is this same Safe"
  for: [notes]
- id: sentinel-2-off
  call: "0x23f5e9c35820f4bab695ac1f19c203cc3f8e1e11"
  data: "0x920ed7060000000000000000000000003f32bc09d41ee699844f8296e806417d6bf61bba0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-3
  call: "0x56bfa6f53669b836d1e0dfa5e99706b12c373ecf"
  fn: "isSentinel(address)(bool)"
  args: ["0x3f32bc09d41ee699844f8296e806417d6bf61bba"]
  is: true
  says: "0x3f32bc09 is a sentinel of 0x56bfa6f5, and it is this same Safe"
  for: [notes]
- id: sentinel-3-off
  call: "0x56bfa6f53669b836d1e0dfa5e99706b12c373ecf"
  data: "0x920ed7060000000000000000000000003f32bc09d41ee699844f8296e806417d6bf61bba0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-4
  call: "0xf42bca228d9bd3e2f8ee65fec3d21de1063882d4"
  fn: "isSentinel(address)(bool)"
  args: ["0x3f32bc09d41ee699844f8296e806417d6bf61bba"]
  is: true
  says: "0x3f32bc09 is a sentinel of 0xf42bca22, and it is this same Safe"
  for: [notes]
- id: sentinel-4-off
  call: "0xf42bca228d9bd3e2f8ee65fec3d21de1063882d4"
  data: "0x920ed7060000000000000000000000003f32bc09d41ee699844f8296e806417d6bf61bba0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: deposits
  source: "0xe15fcc81118895b67b6647bbd393182df44e11e0"
  file: ../lib/vault-v2/src/VaultV2.sol
  line: 760
  has: "function deposit(uint256 assets, address onBehalf) external returns (uint256) {"
  says: "anyone may deposit and gets shares for it, so the money is the depositors'"
  for: [whose, what]
- id: submit
  source: "0xe15fcc81118895b67b6647bbd393182df44e11e0"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [348, 357]
  has: "executableAt[data] = block.timestamp + _timelock;"
  says: "the curator orders changes, which run after the vault's wait"
  for: [what, notes]
- id: caps
  source: "0xe15fcc81118895b67b6647bbd393182df44e11e0"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [526, 531]
  has: "caps[id].absoluteCap = newAbsoluteCap.toUint128();"
  says: "after the wait the curator raises how much a market may get"
  for: [what, notes]
- id: taken-over
  call: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  data: "0x6a761202000000000000000000000000e15fcc81118895b67b6647bbd393182df44e11e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008276c16e889fda8e78d2c43458782478d065162df46e79e16e9bfe15b7411c45a904147f1d1fd37990f942656b5a2fcbfff0c3a5757089383884a03bcaca18f2491c75d8c75cced3aa3a853d0e7ed9d0c7da10b72d63e13327fa4a4ba5d31544579e195d119cfc44b5e075dce843c2228651de40e0cd9f5b8fe248dc7935f4c42fdb1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3f32bc09d41ee699844f8296e806417d6bf61bba":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys as owners, their signatures hand the vault 0xe15fcc81 to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  data: "0x6a761202000000000000000000000000e15fcc81118895b67b6647bbd393182df44e11e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008276c16e889fda8e78d2c43458782478d065162df46e79e16e9bfe15b7411c45a904147f1d1fd37990f942656b5a2fcbfff0c3a5757089383884a03bcaca18f2491c75d8c75cced3aa3a853d0e7ed9d0c7da10b72d63e13327fa4a4ba5d31544579e195d119cfc44b5e075dce843c2228651de40e0cd9f5b8fe248dc7935f4c42fdb1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  data: "0x6a761202000000000000000000000000e15fcc81118895b67b6647bbd393182df44e11e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008276c16e889fda8e78d2c43458782478d065162df46e79e16e9bfe15b7411c45a904147f1d1fd37990f942656b5a2fcbfff0c3a5757089383884a03bcaca18f2491c75d8c75cced3aa3a853d0e7ed9d0c7da10b72d63e13327fa4a4ba5d31544579e195d119cfc44b5e075dce843c2228651de40e0cd9f5b8fe248dc7935f4c42fdb1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3f32bc09d41ee699844f8296e806417d6bf61bba":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f757b5a31b374d3cc5ed3574936f82860b8c449b/morpho-vault-owners/run-3f32bc09.txt"
  says: "the run on a fork: two test keys, the wait, and what the fake market lends out"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f757b5a31b374d3cc5ed3574936f82860b8c449b/morpho-vault-owners/Owners.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000477fba4f877feb7b21467a5a1e6e5290ba7cb742000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x3f32bc09d41ee699844f8296e806417d6bf61bba"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000477fba4f877feb7b21467a5a1e6e5290ba7cb742000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: 2-of-3 plain-key owners, no module/guard; four Morpho V2 vaults owned ($59.0M), 3-day cap wait, the sentinel is this Safe and removable at once; refused, one short, swap-run work."
  claims: "8828482087920c972f1daf5a9575aaf08f7e301325af4ffdbf8422e011eecd3e"
related: []
---

## What happens

This Safe owns four Morpho vaults such as 'sky.money USDS Flagship', with $59.0 million of deposits. It obeys two of its three ECDSA keys. A quantum attacker who derives them takes over the vaults, waits three days and lends their money to a market of its own.

## Evidence

- [This Safe](https://etherscan.io/address/0x3f32bc09d41ee699844f8296e806417d6bf61bba#readProxyContract) needs two of its three owners, all ECDSA keys.
- [The vault's code](https://etherscan.io/address/0xe15fcc81118895b67b6647bbd393182df44e11e0#code) lets the owner change the owner and the curator at once.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/f757b5a31b374d3cc5ed3574936f82860b8c449b/morpho-vault-owners/run-3f32bc09.txt), two test keys take $27.0 million from the four vaults after three days.

## Reviewer notes

### Mechanism

The new owner names itself curator and allocator. It opens a Morpho market with a worthless token as collateral and its own price, and orders higher caps for it. After the wait it lends the vault's cash there, with what the real markets can pay back, and borrows it all. Morpho's registry of adapters doesn't stop this: the vault's own adapter does the lending.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x3f32bc09d41ee699844f8296e806417d6bf61bba: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 3 priced tokens = $2,415,791
- `value.usd` is what the run took, with stablecoins at $1. The vaults' deposits were $59.0 million.
- Two amounts: $59.0 million is deposited, $27.0 million is what the run took. The difference is out on loan in real markets; only the vaults' idle cash and what those markets hold unborrowed can move at once.
- Nobody reacts in the run. Depositors can withdraw during the wait, which takes the same cash first. A forger who keeps the vaults could take the rest as loans are paid back, which was not run.
- Who could stop a change during the wait: the only sentinel of each vault is this same Safe, which the forged keys control. So only depositors can still react, by leaving.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. The owners' keys have sent transactions of their own.
- Today's curators were not read; they are a separate way in.

### History

- 2026-12-30: found by reading who owns the largest Morpho vaults (#209).
