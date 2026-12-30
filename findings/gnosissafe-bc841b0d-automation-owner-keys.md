---
id: gnosissafe-bc841b0d-automation-owner-keys
format: 2
title: "Three forged keys reach every wallet that uses DeFi Saver's automation"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys run code in every user's wallet; the owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  name: "GnosisSafe"
  project: defisaver
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 87711884
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe and of its admin Safe for a post-quantum signer answering isValidSignature(bytes,bytes)."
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
  call: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-1, justification, action, notes]
- id: owners
  call: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  fn: "getOwners()(address[])"
  is: ["0x09b5195b7fc47ed425f2c04cb51bbc7d8128829f", "0xfcb1819f86ee2ed134f488231a0760da9c64ffcf", "0x35ef91ebf8fc3ac514a4401fec10b54aa01c6952", "0xd6c989fe352eb5489c72377588f7e165a06ab383", "0x6f6c0194a67c2727c61370e76042b3d92f3ac35e", "0x575f0f46c427ee49dc1fe04874e661db161ac54e"]
  says: "the six owners"
  for: [what, evidence-1, justification, action, notes]
- id: owner-1
  code: "0x09b5195b7fc47ed425f2c04cb51bbc7d8128829f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1, justification, notes]
- id: owner-2
  code: "0xfcb1819f86ee2ed134f488231a0760da9c64ffcf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1, justification, notes]
- id: owner-3
  code: "0x35ef91ebf8fc3ac514a4401fec10b54aa01c6952"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1, justification, notes]
- id: owner-4
  code: "0xd6c989fe352eb5489c72377588f7e165a06ab383"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-1, justification, notes]
- id: owner-5
  code: "0x6f6c0194a67c2727c61370e76042b3d92f3ac35e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1, justification, notes]
- id: owner-6
  code: "0x575f0f46c427ee49dc1fe04874e661db161ac54e"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-1, justification, notes]
- id: singleton
  storage: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  fn: "nonce()(uint256)"
  is: 794
  says: "the Safe has run 794 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on this Safe"
  for: [action, notes]
- id: registry-owner
  call: "0xccf3d848e08b94478ed8f46ffead3008faf581fd"
  fn: "owner()(address)"
  is: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  says: "this Safe is the owner that the registry asks for"
  for: [what, evidence-2, notes]
- id: registry-admin
  call: "0xccf3d848e08b94478ed8f46ffead3008faf581fd"
  fn: "admin()(address)"
  is: "0x25efa336886c74ea8e282ac466bdcd0199f85bb9"
  says: "another Safe is the admin, which can name a new owner"
  for: [action, notes]
- id: admin-need
  call: "0x25efa336886c74ea8e282ac466bdcd0199f85bb9"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that admin Safe needs three owners"
  for: [action, notes]
- id: admin-owners
  call: "0x25efa336886c74ea8e282ac466bdcd0199f85bb9"
  fn: "getOwners()(address[])"
  is: ["0x8a3d66a2bd7f3e2d09c9608fbd16ce3ff99388a8", "0xd5dea6048465d4d4786d149eae1967273783c163", "0x9fb32a80045d58d6bbe66c03c79650c21b72af48", "0xda5ae43e179987a66b9831f92223567e1f38be7d", "0x6ab2b49670d00b2d13b40b42da74dee3d8e6b396", "0x2f5591019ffd0e86b61104d34335a03c2db31eaf"]
  says: "the six owners of the admin Safe"
  for: [action, notes]
- id: admin-owner-1
  code: "0x8a3d66a2bd7f3e2d09c9608fbd16ce3ff99388a8"
  is: empty
  says: "this owner of the admin Safe is a plain key"
  for: [action, notes]
- id: admin-owner-2
  code: "0xd5dea6048465d4d4786d149eae1967273783c163"
  is: empty
  says: "this owner of the admin Safe is a plain key"
  for: [action, notes]
- id: admin-owner-3
  code: "0x9fb32a80045d58d6bbe66c03c79650c21b72af48"
  is: empty
  says: "this owner of the admin Safe is a plain key"
  for: [action, notes]
- id: admin-owner-4
  code: "0xda5ae43e179987a66b9831f92223567e1f38be7d"
  is: empty
  says: "this owner of the admin Safe is a plain key"
  for: [action, notes]
- id: admin-owner-5
  code: "0x6ab2b49670d00b2d13b40b42da74dee3d8e6b396"
  is: empty
  says: "this owner of the admin Safe is a plain key"
  for: [action, notes]
- id: admin-owner-6
  code: "0x2f5591019ffd0e86b61104d34335a03c2db31eaf"
  is: empty
  says: "this owner of the admin Safe is a plain key"
  for: [action, notes]
- id: executor-now
  call: "0x287778f121f134c66212fb16c9b53ec991d32f5b"
  fn: "getAddr(bytes4)(address)"
  args: ["0x0c1dc439"]
  is: "0x3727c31d4d4c5270290ffb20c4c358c84c0792c9"
  says: "the registry names the executor of the automation"
  for: [evidence-2, notes]
- id: executor-only
  source: "0x7407974ddbf539e552f1d051e44573090912cc3d"
  file: SafeModuleAuth.sol
  line: 501
  has: "if (msg.sender != executorAddr){"
  says: "the module obeys only the executor that the registry names"
  for: [what, evidence-2]
- id: runs-any
  source: "0x7407974ddbf539e552f1d051e44573090912cc3d"
  file: SafeModuleAuth.sol
  line: 519
  has: "ISafe(_safeAddr).execTransactionFromModule(_recipeExecutorAddr, msg.value, _callData, ISafe.Operation.DelegateCall)"
  says: "the module runs the code the executor names inside the user's wallet"
  for: [what, evidence-2, justification]
- id: project-name
  source: "0x7407974ddbf539e552f1d051e44573090912cc3d"
  file: SafeModuleAuth.sol
  line: 333
  has: "DEFISAVER_LOGGER"
  says: "the module's source names DeFi Saver"
  for: [project, notes]
- id: wait
  source: "0x287778f121f134c66212fb16c9b53ec991d32f5b"
  file: DFSRegistry.sol
  line: 529
  has: "if (block.timestamp < (entries[_id].changeStartTime + entries[_id].waitPeriod)){"
  says: "a change takes effect only after the wait of that entry"
  for: [what, evidence-2]
- id: wait-days
  call: "0x287778f121f134c66212fb16c9b53ec991d32f5b"
  fn: "entries(bytes4)(address,uint256,uint256,bool,bool,bool)"
  args: ["0x0c1dc439"]
  is: ["0x3727c31d4d4c5270290ffb20c4c358c84c0792c9", 604800, 0, false, false, true]
  says: "the executor's entry waits 604,800 seconds, seven days"
  for: [what, evidence-2]
- id: start
  call: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  data: "0x6a761202000000000000000000000000287778f121f134c66212fb16c9b53ec991d32f5b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000445ec9144a0c1dc4390000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077ac0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d9e2166766d7b381afdb42e13e9622eef512dfbdd3ce920b2227141d3eb0681e26504609e5f1af1e695a59603827bb478fbf8661abb89a5f86272af4713572261cf2baa81d60462aca839f0a748da45b325f4ec43cd605795441bd94daebc67dae65cb15629528900cd7359d69cec15884626da1d95cf1a635bf968d57eb749c441c6c6f45bff7a13bf6d97dccdced652b088624cb9761247d97b32fe2ea33b4f86f233d4886e89233310a8367e4c25267c5a19c5a73a128dbe4c40cb78400d04bbb1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures start the change to another executor"
  for: [what, evidence-3, justification]
- id: start-real
  call: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  data: "0x6a761202000000000000000000000000287778f121f134c66212fb16c9b53ec991d32f5b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000445ec9144a0c1dc4390000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077ac0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d9e2166766d7b381afdb42e13e9622eef512dfbdd3ce920b2227141d3eb0681e26504609e5f1af1e695a59603827bb478fbf8661abb89a5f86272af4713572261cf2baa81d60462aca839f0a748da45b325f4ec43cd605795441bd94daebc67dae65cb15629528900cd7359d69cec15884626da1d95cf1a635bf968d57eb749c441c6c6f45bff7a13bf6d97dccdced652b088624cb9761247d97b32fe2ea33b4f86f233d4886e89233310a8367e4c25267c5a19c5a73a128dbe4c40cb78400d04bbb1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: approve
  call: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  data: "0x6a761202000000000000000000000000287778f121f134c66212fb16c9b53ec991d32f5b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000244e60b0930c1dc439000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c33fe4f7dfbb0862875cb00baf41e3053e28b490b800b4a451dfdca16713d35bf81c01c6557a2701007181d697a73cc1fafca61c77aa3f055416d81388c21bd5b81c6ae0443e77b18394bda17e6ed9435d9e637533cc8db7f97740b5ac8f015bfc842b17cf38ce462035849b5702f4fe3fb510870271fac2ca3257bfdcb544a7732a1b2f1c1e4d97fa0c1b7a37f4cbd04ff8a771d57671f70b11b370c5afffd77afc244135f41342fe6f085233f5890a826217e5df9c0a9759fbe935f7a15699671c2e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0x287778f121f134c66212fb16c9b53ec991d32f5b":
      stateDiff:
        "0xf76be1694b57f2fc073f8bb31f68907626f54a40782287adda73ea9035b999e2": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xf76be1694b57f2fc073f8bb31f68907626f54a40782287adda73ea9035b999e3": "0x0000000000000000000000000000000000000000000000000000000000010001"
        "0x42523af4d0b259a11a2025c172486bde617f02da35b6c9c282360bb4564e3371": "0x00000000000000000000000000000000000000000000000000000000000077ac"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with that change waiting longer than seven days, the same keys make it take effect"
  for: [what, evidence-3, justification]
- id: approve-early
  call: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  data: "0x6a761202000000000000000000000000287778f121f134c66212fb16c9b53ec991d32f5b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000244e60b0930c1dc439000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c33fe4f7dfbb0862875cb00baf41e3053e28b490b800b4a451dfdca16713d35bf81c01c6557a2701007181d697a73cc1fafca61c77aa3f055416d81388c21bd5b81c6ae0443e77b18394bda17e6ed9435d9e637533cc8db7f97740b5ac8f015bfc842b17cf38ce462035849b5702f4fe3fb510870271fac2ca3257bfdcb544a7732a1b2f1c1e4d97fa0c1b7a37f4cbd04ff8a771d57671f70b11b370c5afffd77afc244135f41342fe6f085233f5890a826217e5df9c0a9759fbe935f7a15699671c2e1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0x287778f121f134c66212fb16c9b53ec991d32f5b":
      stateDiff:
        "0xf76be1694b57f2fc073f8bb31f68907626f54a40782287adda73ea9035b999e2": "0x000000000000000000000000000000000000000000000000000000006b2ae458"
        "0xf76be1694b57f2fc073f8bb31f68907626f54a40782287adda73ea9035b999e3": "0x0000000000000000000000000000000000000000000000000000000000010001"
        "0x42523af4d0b259a11a2025c172486bde617f02da35b6c9c282360bb4564e3371": "0x00000000000000000000000000000000000000000000000000000000000077ac"
  reverts: true
  says: "one second before the seven days are over it is refused"
  for: [evidence-3, notes]
- id: take
  call: "0x00000000000000000000000000000000000077ac"
  data: "0x00000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x287778f121f134c66212fb16c9b53ec991d32f5b":
      stateDiff:
        "0xf76be1694b57f2fc073f8bb31f68907626f54a40782287adda73ea9035b999e0": "0x00000000000000000000000000000000000000000000000000000000000077ac"
    "0x00000000000000000000000000000000000077ac":
      code: "0x6100e46100575f395f5f6100e45f5f737407974ddbf539e552f1d051e44573090912cc3d5af161002d575f5ffd5b602461013b5f3960205f60245f7323878914efe38d27c4d67ab83ed1b93a74d4086a5afa5060205ff38a0e833f00000000000000000000000027b06e8d52d6ed7ba65b43ad30af71bbe607f68700000000000000000000000000000000000000000000000000000000000077ad00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000003a3529440000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x00000000000000000000000000000000000077ad":
      code: "0x365f5f375f5f365f5f7323878914efe38d27c4d67ab83ed1b93a74d4086a5af16026575f5ffd5b00"
  is: "0x000000000000000000000000000000000000000000000000000003a352944000"
  says: "a contract in the executor's place takes 4,000,000 aEthUSDT from one user's wallet"
  for: [what, evidence-3, justification]
- id: take-other
  call: "0x00000000000000000000000000000000000077ac"
  data: "0x00000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x00000000000000000000000000000000000077ac":
      code: "0x6100e46100575f395f5f6100e45f5f737407974ddbf539e552f1d051e44573090912cc3d5af161002d575f5ffd5b602461013b5f3960205f60245f7323878914efe38d27c4d67ab83ed1b93a74d4086a5afa5060205ff38a0e833f00000000000000000000000027b06e8d52d6ed7ba65b43ad30af71bbe607f68700000000000000000000000000000000000000000000000000000000000077ad00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000003a3529440000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x00000000000000000000000000000000000077ad":
      code: "0x365f5f375f5f365f5f7323878914efe38d27c4d67ab83ed1b93a74d4086a5af16026575f5ffd5b00"
  reverts: true
  says: "the same contract, not named by the registry, takes nothing"
  for: [evidence-3, notes]
- id: user-module
  call: "0x27b06e8d52d6ed7ba65b43ad30af71bbe607f687"
  fn: "isModuleEnabled(address)(bool)"
  args: ["0x7407974ddbf539e552f1d051e44573090912cc3d"]
  is: true
  says: "that wallet has the module enabled"
  for: [what, evidence-3]
- id: user-owner
  call: "0x27b06e8d52d6ed7ba65b43ad30af71bbe607f687"
  fn: "getOwners()(address[])"
  is: ["0x98948d87362b4baee7c0431a3ebaf53b1955b05e"]
  says: "its owner is the user's account, not one of DeFi Saver's owners"
  for: [whose, notes]
- id: wallets
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ea848fdd491dfc48ad350f655fb165fbd4961d13/defisaver-automation/README.md"
  says: "all 1,088 wallets with what each has deposited and owes, and a fork run that takes $48.2M from ten of them"
  for: [what, justification, whose, notes]
- id: swap-run
  call: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000009b5195b7fc47ed425f2c04cb51bbc7d8128829f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-run-admin
  call: "0x25efa336886c74ea8e282ac466bdcd0199f85bb9"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008a3d66a2bd7f3e2d09c9608fbd16ce3ff99388a8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x25efa336886c74ea8e282ac466bdcd0199f85bb9"
  is: "0x"
  says: "the admin Safe can do the same"
  for: [action, notes]
- id: swap-stranger
  call: "0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000009b5195b7fc47ed425f2c04cb51bbc7d8128829f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the Safe's six owners (four plain keys, two EIP-7702 delegated) and 3-of-6 threshold, no module, the registry it owns with a seven-day wait on the executor, the module that runs whatever the executor names in a user's wallet, the runs that start and approve a forged change and take 4,000,000 aEthUSDT (refused with the real owners, early, or from another contract), whose: users from the wallet's own owner and the published record, and the owners' swap runs on both Safes, all re-read; MEDIUM by the row 'owners migrating their accounts'"
  claims: "25e17add56524a43033bce7ce1e0cdac5ee765dcb95d32b3838df84f19e1323e"
related: []
---

## What happens

This Safe names the contract that DeFi Saver's automation obeys. Three of its six ECDSA owners decide. A quantum attacker who derives three keys names a contract of its own; after seven days that contract runs any code in the 1,088 wallets using the automation.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA; [this Safe](https://etherscan.io/address/0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00#readProxyContract) needs three of its six owners, all ECDSA keys.
- [The registry](https://etherscan.io/address/0x287778f121f134c66212fb16c9b53ec991d32f5b#code) changes the executor after seven days on this Safe's order, and [the module](https://etherscan.io/address/0x7407974ddbf539e552f1d051e44573090912cc3d#code) in each wallet runs any code that executor names.
- In a simulation, three test keys in the owners' places order the change, and the new contract then takes 4,000,000 aEthUSDT from [one user's wallet](https://etherscan.io/address/0x27b06e8d52d6ed7ba65b43ad30af71bbe607f687).

## Reviewer notes

### Mechanism

A user who turns on DeFi Saver's automation enables SafeModuleAuth on their Safe. The module takes calls only from the address the registry gives for StrategyExecutorID, and runs what that address names by delegatecall. The registry's owner is this Safe. startContractChange names a new address, approveContractChange puts it in place after the entry's wait of 604,800 seconds. The owners' signatures are recovered with ecrecover.

The seven days are visible: a user who disables the module in that time is out of reach. Nobody can stop the change but the Safe itself (cancelContractChange), whose keys the attacker holds too.

The admin Safe, three of six plain keys, can name a new owner of the registry at once. So its owners have to change as well.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 170 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 2.60 ETH + 2 priced tokens = $4,059
- `value.usd` is what the 1,088 wallets had in Aave and Spark at the block ($195.0M) less what they owed there ($107.3M). Tokens held outside those lenders are not counted.
- The simulations change storage as the earlier step would have left it: the second starts from a change that has waited, the third from a changed entry.
- A fork run of the whole path, with no money of the attacker's own, takes $48.2M from the ten wallets with the most (check `wallets`).
- Not measured: older wallets (DSProxy) that gave DeFi Saver the same power through another contract.

### History

- 2026-12-30: filed for #6610: found while reading the modules of the Safes with large deposits.
- 2026-12-30: #6668: confirmed by a second reader (not the finder): every fact and check re-read at the block. MEDIUM stands by the row "Fixable without a protocol change, but the fix is ... owners migrating their accounts": DeFi Saver's owners of this Safe and of its admin Safe can swap each key for a contract owner (checks swap-run, swap-run-admin), which is a fix in their own hands; the users' funds stay theirs (whose: users), and a user who disables the module in the seven days is out of reach.
