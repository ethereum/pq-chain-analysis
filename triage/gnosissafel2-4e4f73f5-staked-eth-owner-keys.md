---
id: gnosissafel2-4e4f73f5-staked-eth-owner-keys
format: 2
title: "One forged key can send away this 2-of-2 Safe's staked ETH after 28 days"
status: candidate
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
action: "Swap the key for a post-quantum signer that answers isValidSignature(bytes,bytes), here and in the timelock's roles."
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e7ec9d4799848a3c5b81e45ad4dd51841beccffd/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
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
- What the Safe holds itself isn't in `value.usd`: $124,959 at the block (111,443 sUSDS). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who can stop it: 0xdec56de6 and 0x00f21b43 may cancel an order in the timelock in the 28 days. The attacker can order again.
- The Safe holds no ETH; the simulation gives it the 1 wei that an order costs.
- Who paid the stake's deposits: owner 0x5f48f5a1 416 ETH; the Safe itself 43.2 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else. Whose money: the owners' own. No outside account sent the owner that paid more than half of its ETH. It came from its own trades on exchange contracts and NFT markets from June 2022 on, and 131 ETH in the Safe came from it. Read for the stake, not for what the Safe holds.
- The module is Safe's AllowanceModule, through which named accounts spend limits that the owners set. It sends ETH without data or a token transfer, and an exit or a merge needs data, so it can't order one.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid read from the ETH itself, not from who sent the deposits; `whose` stands; their total was 651 ETH, because the source repeats rows (#7049).
