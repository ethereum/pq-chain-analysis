---
id: safe-e4e3eca6-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe4e3eca65460c14a5245b09fee15a92ba09458b6#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 103046311
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  says: owner changes need a Safe transaction, so four owners approve them
  for: [action, justification]
- id: threshold
  call: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  fn: "getOwners()(address[])"
  is: ["0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xc9180ff81675b86a73a02e61233e6145658f4488"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x84fd60540cab330011812cb5e342a6db45095fa1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x859003b39a165bb775b04657826c397ad84fe208"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xec224d0dc9d80c1f6d5a486efe2667f040834130"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x27619cacedcd18a08a1cdcb206a6f14196210fce"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  fn: "nonce()(uint256)"
  is: 98
  says: "the Safe has run 98 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe4e3eca65460c14a5245b09fee15a92ba09458b6"]
  is: 103147613989479
  says: "the Safe holds 103,147,614 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000005dcfece42a67000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104214d1eccc92dcb606ed8f3d6a9ddca5981d9bbb2b8f900f7402d69f33ae39fb91c5967e29c10587fb5de5bd10871ea53b331167fc795414c26cf9f52b48131f21ce7c83380312f00c94d102d1c27cf7a611e831695f185b19c25294c0796dee49f0115cbd34fcc37d277bb06e870ec5c0b7f5043efc2f11d263859a1c1667d90221c591937320ebe06039340313dce1054f49e130097bdddd25b1812b9be119ddb36101a289a51c2e201fdcc9a732ab358a2d14c22c8038b0e8d061412139d6cb05f1bed9542cef98eea1effebcd1706a4608c38688333ccf1306a9555a3ed110913942c40af0780fb29cb0efa486630e027cd90de7e39fe322e5df45d24ccb9da73af1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe4e3eca65460c14a5245b09fee15a92ba09458b6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000005dcfece42a67000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104214d1eccc92dcb606ed8f3d6a9ddca5981d9bbb2b8f900f7402d69f33ae39fb91c5967e29c10587fb5de5bd10871ea53b331167fc795414c26cf9f52b48131f21ce7c83380312f00c94d102d1c27cf7a611e831695f185b19c25294c0796dee49f0115cbd34fcc37d277bb06e870ec5c0b7f5043efc2f11d263859a1c1667d90221c591937320ebe06039340313dce1054f49e130097bdddd25b1812b9be119ddb36101a289a51c2e201fdcc9a732ab358a2d14c22c8038b0e8d061412139d6cb05f1bed9542cef98eea1effebcd1706a4608c38688333ccf1306a9555a3ed110913942c40af0780fb29cb0efa486630e027cd90de7e39fe322e5df45d24ccb9da73af1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000005dcfece42a67000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104214d1eccc92dcb606ed8f3d6a9ddca5981d9bbb2b8f900f7402d69f33ae39fb91c5967e29c10587fb5de5bd10871ea53b331167fc795414c26cf9f52b48131f21ce7c83380312f00c94d102d1c27cf7a611e831695f185b19c25294c0796dee49f0115cbd34fcc37d277bb06e870ec5c0b7f5043efc2f11d263859a1c1667d90221c591937320ebe06039340313dce1054f49e130097bdddd25b1812b9be119ddb36101a289a51c2e201fdcc9a732ab358a2d14c22c8038b0e8d061412139d6cb05f1bed9542cef98eea1effebcd1706a4608c38688333ccf1306a9555a3ed110913942c40af0780fb29cb0efa486630e027cd90de7e39fe322e5df45d24ccb9da73af1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe4e3eca65460c14a5245b09fee15a92ba09458b6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000042c979dbbd691fda334807fd4c3ffe67ea3df9aa000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xe4e3eca65460c14a5245b09fee15a92ba09458b6"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000042c979dbbd691fda334807fd4c3ffe67ea3df9aa000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0xee136c0389733849dd710ac7104e92c6bf497574"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  says: "Safe 0xee136c03 has 7 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xee136c0389733849dd710ac7104e92c6bf497574"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs 4 of them"
  for: [what, notes]
- id: shared-2
  call: "0xd67f25ef2399a0c769b1a35634c5ce77166714db"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  says: "Safe 0xd67f25ef has 7 of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0xd67f25ef2399a0c769b1a35634c5ce77166714db"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs 4 of them"
  for: [what, notes]
- id: shared-3
  call: "0xf95334a86d09a6eec74d69da344efaca424b13a9"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  says: "Safe 0xf95334a8 has 7 of the same owners"
  for: [what, notes]
- id: shared-3-need
  call: "0xf95334a86d09a6eec74d69da344efaca424b13a9"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs 4 of them"
  for: [what, notes]
- id: shared-4
  call: "0x1f7370792a057227024e7a8cc15b40e3ed171ffc"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  says: "Safe 0x1f737079 has 7 of the same owners"
  for: [what, notes]
- id: shared-4-need
  call: "0x1f7370792a057227024e7a8cc15b40e3ed171ffc"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs 4 of them"
  for: [what, notes]
- id: shared-5
  call: "0x76bf215ade956642b056b9043e014988941bbddd"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  says: "Safe 0x76bf215a has 7 of the same owners"
  for: [what, notes]
- id: shared-5-need
  call: "0x76bf215ade956642b056b9043e014988941bbddd"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs 4 of them"
  for: [what, notes]
- id: shared-6
  call: "0xc411ab12837f63935b71b6c6643d0f7000e55e4b"
  fn: "getOwners()(address[])"
  is: ["0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  says: "Safe 0xc411ab12 has 7 of the same owners"
  for: [what, notes]
- id: shared-6-need
  call: "0xc411ab12837f63935b71b6c6643d0f7000e55e4b"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs 4 of them"
  for: [what, notes]
- id: shared-7
  call: "0xf016e1d45ef23bdd414e7a2e4d46e1b34577b508"
  fn: "getOwners()(address[])"
  is: ["0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  says: "Safe 0xf016e1d4 has 7 of the same owners"
  for: [what, notes]
- id: shared-7-need
  call: "0xf016e1d45ef23bdd414e7a2e4d46e1b34577b508"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs 4 of them"
  for: [what, notes]
- id: shared-8
  call: "0x469afe803c54a36674c55231489cf4b61da8c1bc"
  fn: "getOwners()(address[])"
  is: ["0x42c979dbbd691fda334807fd4c3ffe67ea3df9aa", "0xc9180ff81675b86a73a02e61233e6145658f4488", "0x7fd82ad94cf5d9d947beb7ce3328300aa34acb3c", "0x84fd60540cab330011812cb5e342a6db45095fa1", "0x859003b39a165bb775b04657826c397ad84fe208", "0xec224d0dc9d80c1f6d5a486efe2667f040834130", "0x27619cacedcd18a08a1cdcb206a6f14196210fce"]
  says: "Safe 0x469afe80 has 7 of the same owners"
  for: [what, notes]
- id: shared-8-need
  call: "0x469afe803c54a36674c55231489cf4b61da8c1bc"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs 4 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xee136c0389733849dd710ac7104e92c6bf497574"]
  is: 85000420000000
  says: "what 0xee136c03 holds in USDT, the group's largest holding"
  for: [what, notes]
- id: shared-2-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd67f25ef2399a0c769b1a35634c5ce77166714db"]
  is: 70000009020800
  says: "what 0xd67f25ef holds in USDT, the group's largest holding"
  for: [what, notes]
- id: shared-3-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf95334a86d09a6eec74d69da344efaca424b13a9"]
  is: 50000004010000
  says: "what 0xf95334a8 holds in USDT, the group's largest holding"
  for: [what, notes]
- id: shared-4-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1f7370792a057227024e7a8cc15b40e3ed171ffc"]
  is: 250000020020000
  says: "what 0x1f737079 holds in USDT, the group's largest holding"
  for: [what, notes]
- id: shared-5-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x76bf215ade956642b056b9043e014988941bbddd"]
  is: 250000003020000
  says: "what 0x76bf215a holds in USDT, the group's largest holding"
  for: [what, notes]
- id: shared-6-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc411ab12837f63935b71b6c6643d0f7000e55e4b"]
  is: 200000017599980
  says: "what 0xc411ab12 holds in USDT, the group's largest holding"
  for: [what, notes]
- id: shared-7-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf016e1d45ef23bdd414e7a2e4d46e1b34577b508"]
  is: 153099600514039
  says: "what 0xf016e1d4 holds in USDT, the group's largest holding"
  for: [what, notes]
- id: shared-8-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x469afe803c54a36674c55231489cf4b61da8c1bc"]
  is: 101589302085471
  says: "what 0x469afe80 holds in USDT, the group's largest holding"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-ee136c03-owner-ecdsa-keys, safe-d67f25ef-safe-owner-keys, safe-f95334a8-owner-ecdsa-keys, safe-1f737079-owner-ecdsa-keys, safe-76bf215a-owner-ecdsa-keys, safe-c411ab12-owner-ecdsa-keys, safe-f016e1d4-owner-ecdsa-keys, safe-469afe80-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that four of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 103,147,614 USDT. Four of the same keys also open eight more Safes; the nine hold about $1.36 billion.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xe4e3eca65460c14a5245b09fee15a92ba09458b6#readProxyContract) needs four of its seven owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0xe4e3eca65460c14a5245b09fee15a92ba09458b6) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xe4e3eca65460c14a5245b09fee15a92ba09458b6: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 3 priced tokens = $103,046,311
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: USDT worth $103,045,498.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0xee136c03 $104.8M, 0xd67f25ef $85.3M, 0xf95334a8 $65.3M, 0x1f737079 $249.8M, 0x76bf215a $249.8M, 0xc411ab12 $199.8M, 0xf016e1d4 $204.5M, 0x469afe80 $101.5M. With this one's $103.0M, $1.36B in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. No owner paid in. Other accounts left $115.2M, the largest 0x3cc936b7 with $115.2M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
