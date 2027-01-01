---
id: gnosissafel2-4e4f73f5-staked-eth-owner-keys
format: 2
title: "One forged key can send away this 2-of-2 Safe's staked ETH after 28 days"
status: confirmed
severity: MEDIUM
justification: "One forged key gives both approvals after 28 days; the owners can be swapped for post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8"
  name: "GnosisSafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8#code
  proxy_of: "0x3e5c63644e683549055b9be8653de26e0b4cd36e"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 723871
  whose: operator
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap the key for a post-quantum signer that answers isValidSignature(bytes,bytes), here and in the timelock; remove the module's delegates."
evidence_level: executed
checks:
- id: exec
  source: "0x3e5c63644e683549055b9be8653de26e0b4cd36e"
  file: "contracts/GnosisSafe.sol"
  line: 145
  has: "checkSignatures(txHash, txHashData, signatures);"
  says: "execTransaction checks the owners' signatures before it executes"
  for: [what, justification]
- id: execute
  source: "0x3e5c63644e683549055b9be8653de26e0b4cd36e"
  file: "contracts/GnosisSafe.sol"
  line: 176
  has: "success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);"
  says: "then it executes the signed call"
  for: [what, justification]
- id: ecdsa
  source: "0x3e5c63644e683549055b9be8653de26e0b4cd36e"
  file: "contracts/GnosisSafe.sol"
  line: 299
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: "an owner is recovered with ecrecover from the transaction hash"
  for: [what, evidence-1, justification]
- id: member
  source: "0x3e5c63644e683549055b9be8653de26e0b4cd36e"
  file: "contracts/GnosisSafe.sol"
  line: 301
  has: "require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS, \"GS026\");"
  says: "the recovered address only has to be an owner"
  for: [what, evidence-1, justification]
- id: contract-owner
  source: "0x3e5c63644e683549055b9be8653de26e0b4cd36e"
  file: "contracts/GnosisSafe.sol"
  line: 285
  has: "require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE, \"GS024\");"
  says: "an owner that is a contract is asked through isValidSignature(bytes,bytes)"
  for: [action, justification, notes]
- id: swap
  source: "0x3e5c63644e683549055b9be8653de26e0b4cd36e"
  file: "contracts/base/OwnerManager.sol"
  line: 94
  has: "function swapOwner("
  says: "swapOwner replaces an owner"
  for: [action, justification]
- id: selfauth
  source: "0x3e5c63644e683549055b9be8653de26e0b4cd36e"
  file: "contracts/common/SelfAuthorized.sol"
  line: 8
  has: "require(msg.sender == address(this), \"GS031\");"
  says: "only the Safe itself can call it"
  for: [action, justification]
- id: threshold
  call: "0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8"
  fn: "getOwners()(address[])"
  is: ["0xca08c76c3fbaf687c1f59f2618dedc045ba40a40", "0x5f48f5a16769bba479e162f0b27257c1bfaf0cdc"]
  says: "its two owners"
  for: [what, evidence-1, justification, action]
- id: nonce
  call: "0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8"
  fn: "nonce()(uint256)"
  is: 43
  says: "it has run 43 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8"
  slot: "0x0"
  is: "0x0000000000000000000000003e5c63644e683549055b9be8653de26e0b4cd36e"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled"
  for: [notes]
- id: guard
  storage: "0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ca08c76c3fbaf687c1f59f2618dedc045ba40a40000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ca08c76c3fbaf687c1f59f2618dedc045ba40a40000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: owner-1
  code: "0xca08c76c3fbaf687c1f59f2618dedc045ba40a40"
  is: contract
  says: "this owner is a timelock"
  for: [what, evidence-1, justification]
- id: owner-2
  code: "0x5f48f5a16769bba479e162f0b27257c1bfaf0cdc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1, justification]
- id: tl-wait
  call: "0xca08c76c3fbaf687c1f59f2618dedc045ba40a40"
  fn: "getMinDelay()(uint256)"
  is: 2419200
  says: "the timelock waits 28 days, in seconds"
  for: [what, evidence-2, justification]
- id: tl-proposers
  call: "0xca08c76c3fbaf687c1f59f2618dedc045ba40a40"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1"]
  is: 1
  says: "one account may order in the timelock"
  for: [what, evidence-2, justification]
- id: tl-executors
  call: "0xca08c76c3fbaf687c1f59f2618dedc045ba40a40"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63"]
  is: 1
  says: "one account may run its orders"
  for: [what, evidence-2, notes]
- id: tl-cancellers
  call: "0xca08c76c3fbaf687c1f59f2618dedc045ba40a40"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783"]
  is: 2
  says: "two accounts may cancel an order"
  for: [what, notes]
- id: tl-proposer
  call: "0xca08c76c3fbaf687c1f59f2618dedc045ba40a40"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", 0]
  is: "0x5f48f5a16769bba479e162f0b27257c1bfaf0cdc"
  says: "it is the other owner of the Safe"
  for: [what, evidence-2, justification]
- id: tl-executor
  call: "0xca08c76c3fbaf687c1f59f2618dedc045ba40a40"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", 0]
  is: "0x5f48f5a16769bba479e162f0b27257c1bfaf0cdc"
  says: "and that one runs them too"
  for: [what, evidence-2]
- id: tl-canceller-1
  call: "0xca08c76c3fbaf687c1f59f2618dedc045ba40a40"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783", 0]
  is: "0x00f21b4306140a3f3d0030dd270ad519f661f5d6"
  says: "this account may cancel"
  for: [notes]
- id: tl-canceller-2
  call: "0xca08c76c3fbaf687c1f59f2618dedc045ba40a40"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783", 1]
  is: "0xdec56de693b655c6f83d744831cb9ced7c709409"
  says: "this account may cancel"
  for: [notes]
- id: stake-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the beacon block root that the validator record names"
  for: [what, evidence-2, notes]
- id: stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/4e4f73f5.tsv"
  says: "its 1 validators with 472 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/README.md"
  says: "how long the queues for exits and merges were at the block, and how that was read"
  for: [what, notes]
- id: tl-order
  call: "0xca08c76c3fbaf687c1f59f2618dedc045ba40a40"
  data: "0x01d5062a0000000000000000000000004e4f73f550c8632b1a0199ee0108beb7818c5fb8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024ea000000000000000000000000000000000000000000000000000000000000000024d4d9bdcd3610d340ea4f0a66cc56052395278a84329fe8de9dab6ad774e548e0673f24c900000000000000000000000000000000000000000000000000000000"
  from: "0x5f48f5a16769bba479e162f0b27257c1bfaf0cdc"
  is: "0x"
  says: "that one key orders the timelock's approval of an exit"
  for: [what, evidence-3, justification]
- id: tl-order-stranger
  call: "0xca08c76c3fbaf687c1f59f2618dedc045ba40a40"
  data: "0x01d5062a0000000000000000000000004e4f73f550c8632b1a0199ee0108beb7818c5fb8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024ea000000000000000000000000000000000000000000000000000000000000000024d4d9bdcd3610d340ea4f0a66cc56052395278a84329fe8de9dab6ad774e548e0673f24c900000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: tl-approves
  call: "0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8"
  data: "0xd4d9bdcd3610d340ea4f0a66cc56052395278a84329fe8de9dab6ad774e548e0673f24c9"
  from: "0xca08c76c3fbaf687c1f59f2618dedc045ba40a40"
  is: "0x"
  says: "the Safe takes the timelock's approval"
  for: [what, evidence-3]
- id: order-exit
  call: "0x3333333333333333333333333333333333333302"
  data: "0x0000000000000000000000004e4f73f550c8632b1a0199ee0108beb7818c5fb800000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b5eca0d3fc56edf35e5af3f12f3a74ec557e13515880fa02288892c1c6d306c49f5ac6b2bab00f83d7e5034396b2d3ad0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820000000000000000000000005f48f5a16769bba479e162f0b27257c1bfaf0cdc000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ca08c76c3fbaf687c1f59f2618dedc045ba40a40000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000"
  override:
    "0x3333333333333333333333333333333333333302":
      code: "0x6000600060006000346000355af15036600060003760006000366000600073fffffffffffffffffffffffffffffffffffffffe5af13d600060003e6042573d6000fd5b3d6000f3"
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8":
      stateDiff:
        "0xcfe82af43f6ca546c2d2b790d6fcb952d525dd59961b878dbb4ade395a203fcd": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x98ae9d1ba6ac6c614bb21b938a3e3efd9407d30e3d9cd02733bc683961fbbc51": "0x0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000000000"
  value: 1
  is: "0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8b5eca0d3fc56edf35e5af3f12f3a74ec557e13515880fa02288892c1c6d306c49f5ac6b2bab00f83d7e5034396b2d3ad0000000000000000"
  says: "with both approvals, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-exit-short
  call: "0x3333333333333333333333333333333333333302"
  data: "0x0000000000000000000000004e4f73f550c8632b1a0199ee0108beb7818c5fb800000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b5eca0d3fc56edf35e5af3f12f3a74ec557e13515880fa02288892c1c6d306c49f5ac6b2bab00f83d7e5034396b2d3ad0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820000000000000000000000005f48f5a16769bba479e162f0b27257c1bfaf0cdc000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ca08c76c3fbaf687c1f59f2618dedc045ba40a40000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000"
  override:
    "0x3333333333333333333333333333333333333302":
      code: "0x6000600060006000346000355af15036600060003760006000366000600073fffffffffffffffffffffffffffffffffffffffe5af13d600060003e6042573d6000fd5b3d6000f3"
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8":
      stateDiff:
        "0xcfe82af43f6ca546c2d2b790d6fcb952d525dd59961b878dbb4ade395a203fcd": "0x0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000000000"
  value: 1
  reverts: true
  says: "with one approval fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0x3333333333333333333333333333333333333302"
  data: "0x0000000000000000000000004e4f73f550c8632b1a0199ee0108beb7818c5fb80000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b5eca0d3fc56edf35e5af3f12f3a74ec557e13515880fa02288892c1c6d306c49f5ac6b2bab00f83d7e5034396b2d3ad958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000820000000000000000000000005f48f5a16769bba479e162f0b27257c1bfaf0cdc000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ca08c76c3fbaf687c1f59f2618dedc045ba40a40000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000"
  override:
    "0x3333333333333333333333333333333333333302":
      code: "0x6000600060006000346000355af15036600060003760006000366000600073fffffffffffffffffffffffffffffffffffffffe5af13d600060003e6042573d6000fd5b3d6000f3"
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8":
      stateDiff:
        "0x8776d3a9d294d4fbc123fdbe900361511d23cc223fcb8e0a42b901250c41e103": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xc048e9cdb05d9f9f93396237ece3e0dd7223ff3f3ec34d39bcdb76b938888ac7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000000000"
  value: 1
  is: "0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8b5eca0d3fc56edf35e5af3f12f3a74ec557e13515880fa02288892c1c6d306c49f5ac6b2bab00f83d7e5034396b2d3ad958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with both approvals, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0x3333333333333333333333333333333333333302"
  data: "0x0000000000000000000000004e4f73f550c8632b1a0199ee0108beb7818c5fb80000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b5eca0d3fc56edf35e5af3f12f3a74ec557e13515880fa02288892c1c6d306c49f5ac6b2bab00f83d7e5034396b2d3ad958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000820000000000000000000000005f48f5a16769bba479e162f0b27257c1bfaf0cdc000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ca08c76c3fbaf687c1f59f2618dedc045ba40a40000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000"
  override:
    "0x3333333333333333333333333333333333333302":
      code: "0x6000600060006000346000355af15036600060003760006000366000600073fffffffffffffffffffffffffffffffffffffffe5af13d600060003e6042573d6000fd5b3d6000f3"
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8":
      stateDiff:
        "0x8776d3a9d294d4fbc123fdbe900361511d23cc223fcb8e0a42b901250c41e103": "0x0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000000000"
  value: 1
  reverts: true
  says: "with one approval fewer it is refused"
  for: [evidence-3, notes]
- id: run-one
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/one_key-output.txt"
  says: "the run on a fork: one key and 28 days, then the Safe orders an exit and a merge"
  for: [what, evidence-3, justification, notes]
- id: holds-1
  call: "0xa3931d71877c0e7a3148cb7eb4463524fec27fbd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8"]
  is: 111443147503343488754253
  says: "the Safe holds 111,443 sUSDS"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 459 ETH from two accounts"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f99fd94fc43c3b96f7ece48513d7844dbbae118/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
  for: [whose, notes]
- id: src-1inch-v5
  source: "0x1111111254eeb25477b68fb85ed929f73a960582"
  file: "AggregationRouterV5.sol"
  line: 4768
  has: "contract AggregationRouterV5 is EIP712(\"1inch Aggregation Router\", \"5\"), Ownable,"
  says: "1inch's AggregationRouterV5 is a verified router"
  for: [whose, notes]
- id: pay-1inch-v5
  tx: "0x1ba27854c688ecab9dd1a93eba85b2a341fbe5b32183d86f7d267780c1199e29"
  to: "0x1111111254eeb25477b68fb85ed929f73a960582"
  ok: true
  says: "AggregationRouterV5 paid the owner 114.56 ETH"
  for: [whose, notes]
- id: src-1inch-v4
  source: "0x1111111254fb6c44bac0bed2854e76f90643097d"
  file: "AggregationRouterV4.sol"
  line: 2276
  has: "contract AggregationRouterV4 is Ownable, EthReceiver, Permitable, UnoswapRouter, UnoswapV3Router, LimitOrderProtocolRFQ, ClipperRouter {"
  says: "1inch's AggregationRouterV4 is a verified router"
  for: [whose, notes]
- id: pay-1inch-v4
  tx: "0x00274f93b9a4c8ac5d041b949be95328fd1191005dce1c40451667f530c81412"
  to: "0x1111111254fb6c44bac0bed2854e76f90643097d"
  ok: true
  says: "AggregationRouterV4 paid the owner 26.05 ETH"
  for: [whose, notes]
- id: src-1inch-v6
  source: "0x111111125421ca6dc452d289314280a0f8842a65"
  file: "contracts/networks/AggregationRouterV6.mainnet.sol"
  line: 5740
  has: "contract AggregationRouterV6 is EIP712(\"1inch Aggregation Router\", \"6\"), Ownable, Pausable,"
  says: "1inch's AggregationRouterV6 is a verified router"
  for: [whose, notes]
- id: pay-1inch-v6
  tx: "0xd5ebac7bbe28a875079164e32d77a3ed41784ffaf436e60748adafde4e386a0c"
  to: "0x00000688768803bbd44095770895ad27ad6b0d95"
  ok: true
  says: "AggregationRouterV6 paid the owner 0.46 ETH"
  for: [whose, notes]
- id: src-punks
  source: "0xb47e3cd837ddf8e4c57f05d70ab865de6e193bbb"
  file: "CryptoPunksMarket.sol"
  line: 2
  has: "contract CryptoPunksMarket {"
  says: "CryptoPunksMarket is the verified NFT market"
  for: [whose, notes]
- id: pay-punks
  tx: "0x5b73f296c381301cc43ab29d0fb46b10c4fa15a83a8bf64510547196938d0424"
  to: "0xb47e3cd837ddf8e4c57f05d70ab865de6e193bbb"
  ok: true
  says: "CryptoPunksMarket paid the owner 80 ETH"
  for: [whose, notes]
- id: src-cow
  source: "0x9008d19f58aabd9ed0d60971565aa8510560ab41"
  file: "src/contracts/GPv2Settlement.sol"
  line: 21
  has: "contract GPv2Settlement is GPv2Signing, ReentrancyGuard, StorageAccessible {"
  says: "CoW Protocol's GPv2Settlement is a verified settlement contract"
  for: [whose, notes]
- id: pay-cow
  tx: "0x1150ff40a1d3a65c4680e612f3abfab41ba9777d94722a126861f3c5114d7373"
  to: "0x9008d19f58aabd9ed0d60971565aa8510560ab41"
  ok: true
  says: "GPv2Settlement paid the owner 29.21 ETH"
  for: [whose, notes]
- id: src-cbridge
  source: "0x5427fefa711eff984124bfbb1ab6fbf5e3da1820"
  file: "contracts/Bridge.sol"
  line: 10
  has: "contract Bridge is Pool {"
  says: "Celer's Bridge is a verified bridge contract"
  for: [whose, notes]
- id: pay-cbridge
  tx: "0xb3485f7d0d62cb92ee5aa6dfee7506d5fec7a0551f85a8e9e7e1232d05f97fa4"
  to: "0x5427fefa711eff984124bfbb1ab6fbf5e3da1820"
  ok: true
  says: "Celer's Bridge paid the owner 24.30 ETH"
  for: [whose, notes]
- id: src-spoke
  source: "0x4d9079bb4165aeb4084c526a32695dcfd2f77381"
  file: "contracts/Ethereum_SpokePool.sol"
  line: 10
  has: "contract Ethereum_SpokePool is SpokePool, Ownable {"
  says: "Across's Ethereum_SpokePool is a verified bridge contract"
  for: [whose, notes]
- id: pay-spoke
  tx: "0x027f2dd59489ba5f4416095ed5b788a46d8f637f79c9e906fdc31a33b542f555"
  to: "0x4d9079bb4165aeb4084c526a32695dcfd2f77381"
  ok: true
  says: "Ethereum_SpokePool paid the owner 7.43 ETH"
  for: [whose, notes]
- id: src-wethunwrap
  source: "0x8290dbccb15b5a516deee2805c58e56075d6605e"
  file: "contracts/helpers/WethUnwrapper.sol"
  line: 12
  has: "contract WethUnwrapper is OnlyWethReceiver, IPostInteractionNotificationReceiver {"
  says: "WethUnwrapper is a verified unwrapping helper"
  for: [whose, notes]
- id: pay-wethunwrap
  tx: "0x001b3dbdd2e4aa445a2d7ea1fb4d91885a4d87810e8e787bc1a0b31956c6af27"
  to: "0x1111111254eeb25477b68fb85ed929f73a960582"
  ok: true
  says: "WethUnwrapper paid the owner 22 ETH"
  for: [whose, notes]
- id: src-etherpred
  source: "0x8484ef722627bf18ca5ae6bcf031c23e6e922b30"
  file: "EtherPredicateProxy.sol"
  line: 163
  has: "contract EtherPredicateProxy is UpgradableProxy {"
  says: "EtherPredicateProxy is a verified bridge predicate contract"
  for: [whose, notes]
- id: pay-etherpred
  tx: "0x8e650aa8ebf5be694d6e00a3e9c8c2af89d109b847632f695ea2cbae9cc1802c"
  to: "0xa0c68c638235ee32657e8f720a23cec1bfc77c77"
  ok: true
  says: "EtherPredicateProxy paid the owner 10.53 ETH"
  for: [whose, notes]
- id: src-opyn
  source: "0x9b8f14554f40705de7908879e2228d2ac94fde1a"
  file: "contracts/core/OpynPerpVault.sol"
  line: 49
  has: "contract OpynPerpVault is ERC20, ReentrancyGuard, Ownable {"
  says: "OpynPerpVault is a verified vault"
  for: [whose, notes]
- id: pay-opyn
  tx: "0x1c9bf704b71c71791085095e9f6edddba540b019c5c0b60fc4bb75ee40708483"
  to: "0x9b8f14554f40705de7908879e2228d2ac94fde1a"
  ok: true
  says: "OpynPerpVault paid the owner 17.96 ETH"
  for: [whose, notes]
- id: src-augustus
  source: "0x6a000f20005980200259b80c5102003040001068"
  file: "src/AugustusV6.sol"
  line: 22
  has: "contract AugustusV6 is Diamond, Routers {"
  says: "Paraswap's AugustusV6 is a verified router"
  for: [whose, notes]
- id: pay-augustus
  tx: "0x522d7de207f57bfba676305d70c56682dd2875194cac513d3704dbe4303ae4e9"
  to: "0x6a000f20005980200259b80c5102003040001068"
  ok: true
  says: "AugustusV6 paid the owner 14.49 ETH"
  for: [whose, notes]
- id: src-swft
  source: "0x92e929d8b2c8430bcaf4cd87654789578bb2b786"
  file: "SwftSwap.sol"
  line: 11
  has: "contract SwftSwap is ReentrancyGuard, Ownable {"
  says: "SwftSwap is a verified swap contract"
  for: [whose, notes]
- id: pay-swft
  tx: "0x160f0b3375834f02eea2873609ec058eacab2cd18c6a441fbca884265055d125"
  to: "0x92e929d8b2c8430bcaf4cd87654789578bb2b786"
  ok: true
  says: "SwftSwap paid the owner 3.88 ETH"
  for: [whose, notes]
- id: nonce-cad
  nonce: "0xcad621da75a66c7a8f4ff86d30a2bf981bfc8fdd"
  min: 1000000
  says: "0xcad621da has sent over a million transactions, as an account that pays very many accounts"
  for: [whose, notes]
- id: pay-cad
  tx: "0xc6e78139a6dc8e83c08040353b5caa0e5502440268d129db3bce1b71590f6a72"
  to: "0x5f48f5a16769bba479e162f0b27257c1bfaf0cdc"
  ok: true
  says: "0xcad621da paid the owner 8 ETH"
  for: [whose, notes]
- id: deposit-1
  tx: "0xabfe89cc6f084028d112e2fb2254f725fdb252e9aefad80a4ca54a0273c219ca"
  to: "0xfa5f9eaa65ffb2a75de092eb7f3fc84fc86b5b18"
  ok: true
  says: "the owner sent 192 ETH to the AbyssEth2Depositor for this Safe's validators, one of six deposits"
  for: [whose, notes]
- id: deposit-2
  tx: "0x9670b4f57e51fb24b29bd15e6667d9b26af948bba5d2028c681f6dd604c44f04"
  to: "0xfa5f9eaa65ffb2a75de092eb7f3fc84fc86b5b18"
  ok: true
  says: "the owner sent 32 ETH to the AbyssEth2Depositor for this Safe's validators, one of six deposits"
  for: [whose, notes]
- id: swap-180
  tx: "0x151c12ef6f8c28537fca368bc37841863efebd03e28b5cff18228ec8968758e0"
  to: "0x2e1440fa4fa0bfd01a56bca0f5b50913d762a572"
  ok: true
  says: "the owner swapped 180.23 stETH for 180 WETH through 0x7122db0e in this transaction"
  for: [whose, notes]
- id: steth-out-180
  logs: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000005f48f5a16769bba479e162f0b27257c1bfaf0cdc", "0x0000000000000000000000007122db0ebe4eb9b434a9f2ffe6760bc03bfbd0e0"]
  from: 16621600
  to: 16621600
  min: 1
  says: "the owner sent 180.23 stETH to 0x7122db0e in that transaction"
  for: [whose, notes]
- id: weth-in-180
  logs: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000007122db0ebe4eb9b434a9f2ffe6760bc03bfbd0e0", "0x0000000000000000000000005f48f5a16769bba479e162f0b27257c1bfaf0cdc"]
  from: 16621600
  to: 16621600
  min: 1
  says: "0x7122db0e paid the owner 180 WETH in that transaction"
  for: [whose, notes]
- id: steth-to-safe
  logs: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000005f48f5a16769bba479e162f0b27257c1bfaf0cdc", "0x0000000000000000000000004e4f73f550c8632b1a0199ee0108beb7818c5fb8"]
  from: 16113407
  to: 16113407
  min: 1
  says: "the owner sent the Safe 60.66 stETH in one of five transfers before the swap"
  for: [whose, notes]
- id: steth-from-safe
  logs: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004e4f73f550c8632b1a0199ee0108beb7818c5fb8", "0x0000000000000000000000005f48f5a16769bba479e162f0b27257c1bfaf0cdc"]
  from: 16621497
  to: 16621600
  min: 1
  says: "the Safe sent the owner 185.27 stETH just before the swap"
  for: [whose, notes]
- id: swap-26
  tx: "0x8b89fb4342b1f45b9cf75f67eba6263accd19a2d1a3ee935e68f40557494bf71"
  to: "0x6131b5fae19ea4f9d964eac0408e4408b66337b5"
  ok: true
  says: "the owner swapped 25.98 stETH for 25.96 ETH in 2025, after its last stake deposit"
  for: [whose, notes]
- id: steth-out-26
  logs: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000005f48f5a16769bba479e162f0b27257c1bfaf0cdc", "0x00000000000000000000000063242a4ea82847b20e506b63b0e2e2eff0cc6cb0"]
  from: 23906268
  to: 23906268
  min: 1
  says: "the owner sent 25.98 stETH to 0x63242a4e in that transaction"
  for: [whose, notes]
- id: wsteth-from-safe
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004e4f73f550c8632b1a0199ee0108beb7818c5fb8", "0x0000000000000000000000005f48f5a16769bba479e162f0b27257c1bfaf0cdc"]
  from: 23906223
  to: 23906223
  min: 1
  says: "the Safe sent the owner 21.28 wstETH just before the 2025 sale"
  for: [whose, notes]
- id: allowance-eth
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: "/contracts/AlowanceModule.sol"
  line: 279
  has: "require(safe.execTransactionFromModule(to, amount, \"\", Enum.Operation.Call)"
  says: "the AllowanceModule sends ETH with no data"
  for: [notes]
- id: allowance-token
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: "/contracts/AlowanceModule.sol"
  line: 282
  has: "require(safe.execTransactionFromModule(token, 0, data, Enum.Operation.Call)"
  says: "or it calls a token to transfer"
  for: [notes]
- id: delegate-1
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8", "0x99272130c53eee98af207efac77fab977c9de6ff", "0x0000000000000000000000000000000000000000"]
  is: ["500000000000000000", "0", "10080", "29972095", "12"]
  says: "delegate 0x99272130 may take 0.5 ETH every 7 days"
  for: [action, notes]
- id: delegate-2
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8", "0x99272130c53eee98af207efac77fab977c9de6ff", "0xa3931d71877c0e7a3148cb7eb4463524fec27fbd"]
  is: ["2000000000000000000000", "0", "10080", "29974396", "33"]
  says: "delegate 0x99272130 may take 2,000 sUSDS every 7 days"
  for: [action, notes]
- id: delegate-3
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8", "0x5f48f5a16769bba479e162f0b27257c1bfaf0cdc", "0x0000000000000000000000000000000000000000"]
  is: ["2000000000000000000", "0", "43200", "29961384", "15"]
  says: "delegate 0x5f48f5a1 may take 2 ETH every 30 days"
  for: [action, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; one forged key gives both approvals after 28 days, and whose is operator: no outside account gave the owner over half; its ETH came from its own trades."
  claims: "fba48ef5920a76198a44e9253d937e389922708c1382007d46049209d453872b"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; one plain key and the timelock owner can order the Safe's validator to exit or merge after 28 days, and whose is operator: verified service payouts to the owner exceed the 416 ETH it paid in."
  claims: "a90e98776a382774a5906c9dd8201792e0f7bc8964a8d2324b29f4bbff836e82"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; one plain key and the timelock owner can order the Safe's validator to exit or merge after 28 days, and whose is operator: verified service payouts plus the owner's own stETH sales cover the stake, so the owners' own money is over 99%."
  claims: "ddf8e50aa692eb117920b3b193831be836c6249b6ad79fa3b850d9c88457c740"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; one plain key and the timelock owner can order the Safe's validator to exit or merge after 28 days, and whose is operator: verified service payouts plus the owner's own stETH sales cover the stake, so the owners' own money is over 99%."
  claims: "a1ec8c144f47b87f232974a669433bad4bf0a7bf8e49611ce9c28a0dedc62cdd"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The module lists two delegates: 0x99272130 (0.5 ETH and 2,000 sUSDS a week) and 0x5f48f5a1 (2 ETH a month), as on the node; removing both is right; whose stays operator. Only text changed."
  claims: "6f75d8dfdf116049621643f9336562efbafd85101fb9a6bc6ff731949923858f"
related: []
---

## What happens

This Safe is the withdrawal address of a validator with 472 ETH. It needs both its owners: one ECDSA key, and a timelock that the same key orders and runs alone. Whoever derives that key gives both approvals after 28 days, unless one of two other accounts cancels. It also holds $124,959.

## Evidence

- [This Safe](https://etherscan.io/address/0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8) needs both its owners: [a plain ECDSA key](https://etherscan.io/address/0x5f48f5a16769bba479e162f0b27257c1bfaf0cdc) and [a timelock](https://etherscan.io/address/0xca08c76c3fbaf687c1f59f2618dedc045ba40a40). It has no guard.
- In [the timelock](https://etherscan.io/address/0xca08c76c3fbaf687c1f59f2618dedc045ba40a40), that same key is the only account that may order and the only one that may run. An order waits 28 days.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/one_key-output.txt), the one key has the timelock approve, waits 28 days, and makes the Safe order the validator's exit and a merge into a stranger's.

## Reviewer notes

### Mechanism

The key orders the timelock to call approveHash on the Safe. After 28 days it runs that order, adds its own approval, and the Safe makes the call.

The Safe is the withdrawal address of its validator. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 472.16 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $124,959 at the block (111,443 sUSDS).
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who can stop it: 0xdec56de6 and 0x00f21b43 may cancel an order in the timelock in the 28 days. The attacker can order again.
- The Safe holds no ETH; the simulation gives it the 1 wei that an order costs.
- Who paid the stake's deposits: owner 0x5f48f5a1 416 ETH; the Safe itself 43.2 ETH. Whose money: the owners' own. No outside account sent the owner that paid more than half of its ETH. It came from its own trades on exchange contracts and NFT markets from June 2022 on, and 131 ETH in the Safe came from it. Checks: `src-*` and `pay-*` show 12 verified services paid 577.1 ETH; `nonce-cad` and `pay-cad` show 0xcad621da paid 19.5 ETH; together 596.6 ETH, more than the 416 ETH the owner paid in six deposits (`deposit-1`, `deposit-2`, `paid-in`). The other large inflows are the owner's own stETH sales: 0x7122db0e paid 180 WETH for 180.23 stETH in the same transaction (`swap-180`, `steth-out-180`, `weth-in-180`, `steth-to-safe`, `steth-from-safe`), and 0x63242a4e paid 25.96 ETH for 25.98 stETH in 2025 (`swap-26`, `steth-out-26`, `wsteth-from-safe`), after the last stake deposit, so it did not fund the stake. With those, the owners' own money is over 99% of the stake.
- The module is Safe's AllowanceModule, through which named accounts spend limits that the owners set. On its own signature 0x99272130 may send 0.5 ETH and 2,000 sUSDS a week, and 0x5f48f5a1, the key itself, 2 ETH a month. It can't order an exit or a merge, which need data.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid read from the ETH itself, not from who sent the deposits; `whose` stands; their total was 651 ETH, because the source repeats rows (#7049).
- 2027-01-01: the action names the AllowanceModule's delegates, who keep their limits when the owners are replaced (#209).
