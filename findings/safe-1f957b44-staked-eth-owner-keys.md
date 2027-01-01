---
id: safe-1f957b44-staked-eth-owner-keys
format: 2
title: "One forged recovery key can send away this Safe's staked ETH in 56 days"
status: confirmed
severity: MEDIUM
justification: "One forged recovery key takes the stake after 56 days, two owner keys sooner; the owners can replace them all."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 4905973
  whose: mixed
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner and the recovery key for post-quantum signers (isValidSignature(bytes32,bytes)); removeDelegate in the AllowanceModule."
evidence_level: executed
checks:
- id: name
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 37
  has: "contract Safe is"
  says: "the code behind the proxy is named Safe"
  for: [name]
- id: exec
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 147
  has: "checkSignatures(msg.sender, txHash, signatures);"
  says: "execTransaction checks the owners' signatures before it executes"
  for: [what, justification]
- id: execute
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 180
  has: "success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);"
  says: "then it executes the signed call"
  for: [what, justification]
- id: ecdsa
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 336
  has: "currentOwner = ecrecover(dataHash, uint8(v), r, s);"
  says: "an owner is recovered with ecrecover from the transaction hash"
  for: [what, evidence-1, justification]
- id: member
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 338
  has: "if (currentOwner <= lastOwner || owners[currentOwner] == address(0) || currentOwner == SENTINEL_OWNERS)"
  says: "the recovered address only has to be an owner"
  for: [what, evidence-1, justification]
- id: contract-owner
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 270
  has: "if (ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE) revertWithError(\"GS024\");"
  says: "an owner that is a contract is asked through isValidSignature(bytes32,bytes)"
  for: [action, justification, notes]
- id: swap
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/base/OwnerManager.sol"
  line: 90
  has: "function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized {"
  says: "swapOwner replaces an owner"
  for: [action, justification]
- id: selfauth
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/common/SelfAuthorized.sol"
  line: 12
  has: "if (msg.sender != address(this)) revertWithError(\"GS031\");"
  says: "only the Safe itself can call it"
  for: [action, justification]
- id: threshold
  call: "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5"
  fn: "getOwners()(address[])"
  is: ["0x4384f44b07557afab591d5606e4e618514dd21ce", "0x49d623a2822e1de14d72192ae3d3597df9af3cf1", "0x726135882d10c6f93c032060b14a9d490f69a5b4"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x4384f44b07557afab591d5606e4e618514dd21ce"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x49d623a2822e1de14d72192ae3d3597df9af3cf1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x726135882d10c6f93c032060b14a9d490f69a5b4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5"
  fn: "nonce()(uint256)"
  is: 5
  says: "it has run 5 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134", "0xcc74e0f6379bc7c745476eea77cecb96f139fd89"], "0x0000000000000000000000000000000000000001"]
  says: "two modules are enabled"
  for: [notes]
- id: guard
  storage: "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004384f44b07557afab591d5606e4e618514dd21ce000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004384f44b07557afab591d5606e4e618514dd21ce000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: signer-form
  bytecode: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  has: "1626ba7e"
  says: "the Safe's code asks a contract owner through isValidSignature(bytes32,bytes)"
  for: [action]
- id: stake-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the beacon block root that the validator record names"
  for: [what, evidence-2, notes]
- id: stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/1f957b44.tsv"
  says: "its 100 validators with 3,200 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000001f957b448f6606a5efbb686d6e96a27e7bcd25d500000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003889512f21f321eac628e3845912a412610a7307c6e1d7964e324c21f9697302548700dc67ed436b529b5c6724fe871c79000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e895d2df2444188eae3c0d394ff8dde457aab8675ce6a8bfa14f3706a0cf1bf874b705bfdef77c8cdf7ff484a472d1c71ea8278fafd503b6a413be60d04e661c1c0576762e2186958a5cef5ef6c203a3078da6696f47280cbaf5cf41674b5f9e2d4d52e6ea773f18f611876f25e792c5fef7039a2b6372ed907d3d439d14c2533a1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d589512f21f321eac628e3845912a412610a7307c6e1d7964e324c21f9697302548700dc67ed436b529b5c6724fe871c790000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000001f957b448f6606a5efbb686d6e96a27e7bcd25d500000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003889512f21f321eac628e3845912a412610a7307c6e1d7964e324c21f9697302548700dc67ed436b529b5c6724fe871c79000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e895d2df2444188eae3c0d394ff8dde457aab8675ce6a8bfa14f3706a0cf1bf874b705bfdef77c8cdf7ff484a472d1c71ea8278fafd503b6a413be60d04e661c1c0576762e2186958a5cef5ef6c203a3078da6696f47280cbaf5cf41674b5f9e2d4d52e6ea773f18f611876f25e792c5fef7039a2b6372ed907d3d439d14c2533a1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000001f957b448f6606a5efbb686d6e96a27e7bcd25d500000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000003889512f21f321eac628e3845912a412610a7307c6e1d7964e324c21f9697302548700dc67ed436b529b5c6724fe871c79000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e895d2df2444188eae3c0d394ff8dde457aab8675ce6a8bfa14f3706a0cf1bf874b705bfdef77c8cdf7ff484a472d1c71ea8278fafd503b6a413be60d04e661c1c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000001f957b448f6606a5efbb686d6e96a27e7bcd25d50000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000006089512f21f321eac628e3845912a412610a7307c6e1d7964e324c21f9697302548700dc67ed436b529b5c6724fe871c79958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000821ddd0bf487e0c2fc7b7e528d8c648a7e732c62188217b6486991447f6b19e8a37f9a558885af676b8d22ecb7b07a67e0646766de9272222b621e882b35c139aa1b93b6f9deb9c22fdc50484f67b9df126f3406a836f258314676d158097d9de91273b7e0c36c3399d1174ef9e74fd51973cd20ada6b8ddba92c7428afd138ee3401c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d589512f21f321eac628e3845912a412610a7307c6e1d7964e324c21f9697302548700dc67ed436b529b5c6724fe871c79958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000001f957b448f6606a5efbb686d6e96a27e7bcd25d50000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000006089512f21f321eac628e3845912a412610a7307c6e1d7964e324c21f9697302548700dc67ed436b529b5c6724fe871c79958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000411ddd0bf487e0c2fc7b7e528d8c648a7e732c62188217b6486991447f6b19e8a37f9a558885af676b8d22ecb7b07a67e0646766de9272222b621e882b35c139aa1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/README.md"
  says: "how long the queues for exits and merges were at the block, and how that was read"
  for: [what, notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/wallets.tsv"
  says: "the list of these wallets with how each was tested"
  for: [evidence-3, notes]
- id: holds-1
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5"]
  is: 1083226474000000000
  says: "the Safe holds 1.1 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 3,200 ETH from two accounts"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/51e7de06479641c3e01bb51c274eb7be96f8b19a/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
  for: [whose, notes]
- id: paid-cd60766e-72613588
  tx: "0x6d3f85cc68a1d5271f5c029b6414f46e8d99c92a9a96f5c9381d595371c5e622"
  to: "0xcd60766ee351a639a4ba768d245adda80bf50785"
  ok: true
  says: "the owner's payment to the account that staked: 2,204 ETH, block 24,169,358"
  for: [whose, notes]
- id: owner-then
  call: "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5"
  fn: "isOwner(address)(bool)"
  args: ["0x726135882d10c6f93c032060b14a9d490f69a5b4"]
  at: 24169364
  is: true
  says: "0x72613588 was an owner when it paid"
  for: [whose, notes]
- id: recovery-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/recovery_key-output.txt"
  says: "on a fork, the recovery key alone orders the exit and the merge after the wait"
  for: [what, justification, notes]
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
- id: recovery-key
  call: "0xcc74e0f6379bc7c745476eea77cecb96f139fd89"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 20]
  is: [["0x291489ab6aa5022bacf946a9655f1e8b7c5940c4"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue orders in the Delay module"
  for: [what, notes]
- id: recovery-wait
  call: "0xcc74e0f6379bc7c745476eea77cecb96f139fd89"
  fn: "txCooldown()(uint256)"
  is: 4838400
  says: "they run after 56 days"
  for: [what, notes]
- id: recovery-code
  bytecode: "0xcc74e0f6379bc7c745476eea77cecb96f139fd89"
  has: "d54895b1121a2ee3f37b502f507631fa1331bed6"
  says: "the module is a clone of Zodiac's Delay code"
  for: [notes]
- id: recovery-skip
  source: "0xd54895b1121a2ee3f37b502f507631fa1331bed6"
  file: "contracts/Delay.sol"
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the owner of the Delay module can skip a queued order"
  for: [what, notes]
- id: recovery-owner
  call: "0xcc74e0f6379bc7c745476eea77cecb96f139fd89"
  fn: "owner()(address)"
  is: "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5"
  says: "the Delay module obeys this Safe"
  for: [what, notes]
- id: recovery-off
  call: "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5"
  data: "0xe009cfde000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134000000000000000000000000cc74e0f6379bc7c745476eea77cecb96f139fd89"
  from: "0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5"
  is: "0x"
  says: "the Safe can take the recovery module off"
  for: [action, justification]
- id: recovery-nonce
  nonce: "0x291489ab6aa5022bacf946a9655f1e8b7c5940c4"
  is: 92
  says: "the recovery key has sent 92 transactions"
  for: [what, notes]
- id: delegate-1
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5", "0x726135882d10c6f93c032060b14a9d490f69a5b4", "0x0000000000000000000000000000000000000000"]
  is: ["40000000000000000000", "2637972553682007307", "43200", "29974475", "23"]
  says: "delegate 0x72613588 may take 40 ETH every 30 days"
  for: [what, action, notes]
- id: delegate-run
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000260000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e431340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001844515641a0000000000000000000000001f957b448f6606a5efbb686d6e96a27e7bcd25d50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000000f0864bd2a11a400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008c00f9f87910b5309bfa9456ea62ea4718e1679c000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000418d39b53cb77dc9b8c6ea689ab1d4e8f7bfa8350c5b7a801bc5831292c3a30d9c3b8b946d69a7911581885b89f77abad20bff72c9fc6fdefdbb767e2883dc626c1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000244d2301cc000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000"
  from: "0xbebebebebebebebebebebebebebebebebebebebe"
  override:
    "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134":
      stateDiff:
        "0xb44d5f5ae9f65260377087218db79fb252211a1cc3cbab9a2072f637de6d94cf": "0x0000000000000000000000008c00f9f87910b5309bfa9456ea62ea4718e1679c"
        "0xd2ec164146ad1dd4a356b27c56c701e4eda4cd0aea586ad5700352de909b368f": "0x001701c95fcba8c000000000249bf60f9d72350b000000022b1c8c1227a00000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000f0864bd2a11a400"
  says: "with a test key in the delegate's place, its signature alone moves 1.08 ETH from the Safe to an attacker"
  for: [what, notes]
- id: delegate-refused
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000001f957b448f6606a5efbb686d6e96a27e7bcd25d50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000000f0864bd2a11a40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000726135882d10c6f93c032060b14a9d490f69a5b4000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000418d39b53cb77dc9b8c6ea689ab1d4e8f7bfa8350c5b7a801bc5831292c3a30d9c3b8b946d69a7911581885b89f77abad20bff72c9fc6fdefdbb767e2883dc626c1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xbebebebebebebebebebebebebebebebebebebebe"
  reverts: true
  says: "with the real delegate the test key's signature is refused"
  for: [notes]
- id: whose-bykey
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e0c40e76da09198f16dd7d23e3fa14c859352452/whose-7039/bykey.txt"
  says: "the 100 validators staked today matched by public key to the deposits of 0xcd60766e and 0x7bff2ffd"
  for: [whose]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose mixed: the 100 validators match 0xcd60766e's and 0x7bff2ffd's deposits (whose-bykey); the delegate's 40 ETH a month, the 56-day recovery and the action naming removeDelegate are checked."
  claims: "215c7e79adc04c40789c733dce30673f8d278db3b6890404f32226b7b9d71fdd"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 3,200 ETH staked. Whoever derives two of its three ECDSA keys merges it away over weeks; the recovery key alone does so after 56 days unless the owners skip it. One owner's key alone takes up to 40 ETH a month from the Safe: 1.08 ETH now.

## Evidence

- [This Safe](https://etherscan.io/address/0x1f957b448f6606a5efbb686d6e96a27e7bcd25d5) needs two of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/1f957b44.tsv) lists its 100 validators with 3,200 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 3,200.00 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $1,661 at the block (1.1 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: 0xcd60766e, not an owner, 2,400 ETH; 0x7bff2ffd, not an owner, 800 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else. Whose money: partly an owner's. Owner `0x72613588` sent `0xcd60766e` 2,205 ETH just before it staked, out of its own stake that had come back. The other 995 ETH came out of a privacy pool to accounts that aren't owners. The owner's part is 69% of the stake. Read for the stake, not for what the Safe holds.
- The module 0xcfbfac74 is Safe's AllowanceModule, through which named accounts spend limits that the owners set. Owner `0x72613588` is its one delegate and may take 40 ETH every 30 days on his own signature; replacing him as an owner doesn't end that, `removeDelegate` does. It sends ETH without data or a token transfer, and an exit or a merge needs data, so it can't order one.
- The module 0xcc74e0f6 is a Zodiac Delay: a recovery key, 0x291489ab, may queue any order, which runs after 56 days. The owners can stop it by skipping the order, if they notice in time. Its public key is known from its transactions.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them (#7049).
- 2026-12-31: `whose` is mixed now, after the helper's trace on #7039 and a second reading of the same transfers.
- 2027-01-01: the shares of the stake added, after the helper's recheck (#6921).
- 2027-01-01: one owner's key takes what the Safe holds through the AllowanceModule, with a run; the action names it (#7039).
