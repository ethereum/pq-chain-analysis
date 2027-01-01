---
id: gnosissafe-88d45cf1-staked-eth-owner-keys
format: 2
title: "Two forged keys can send away the ETH this Safe has staked"
status: confirmed
severity: MEDIUM
justification: "Two forged keys order the stake away over weeks; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x88d45cf1b681425b8eb3837d1003555ae435056f"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x88d45cf1b681425b8eb3837d1003555ae435056f#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 3925681
  whose: operator
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 145
  has: "checkSignatures(txHash, txHashData, signatures);"
  says: "execTransaction checks the owners' signatures before it executes"
  for: [what, justification]
- id: execute
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 176
  has: "success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);"
  says: "then it executes the signed call"
  for: [what, justification]
- id: ecdsa
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 299
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: "an owner is recovered with ecrecover from the transaction hash"
  for: [what, evidence-1, justification]
- id: member
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 301
  has: "require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS, \"GS026\");"
  says: "the recovered address only has to be an owner"
  for: [what, evidence-1, justification]
- id: contract-owner
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 285
  has: "require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE, \"GS024\");"
  says: "an owner that is a contract is asked through isValidSignature(bytes,bytes)"
  for: [action, justification, notes]
- id: swap
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/base/OwnerManager.sol"
  line: 94
  has: "function swapOwner("
  says: "swapOwner replaces an owner"
  for: [action, justification]
- id: selfauth
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/common/SelfAuthorized.sol"
  line: 8
  has: "require(msg.sender == address(this), \"GS031\");"
  says: "only the Safe itself can call it"
  for: [action, justification]
- id: threshold
  call: "0x88d45cf1b681425b8eb3837d1003555ae435056f"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x88d45cf1b681425b8eb3837d1003555ae435056f"
  fn: "getOwners()(address[])"
  is: ["0x03fa6caefb85d992fac83830fcfcd66ee0763eee", "0x2c6b523c4365e5177d53a57d8177af1439130b35", "0x34f07381a65486c5ef03ffeeab05186f85b943f4"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x03fa6caefb85d992fac83830fcfcd66ee0763eee"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x2c6b523c4365e5177d53a57d8177af1439130b35"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x34f07381a65486c5ef03ffeeab05186f85b943f4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x88d45cf1b681425b8eb3837d1003555ae435056f"
  fn: "nonce()(uint256)"
  is: 80
  says: "it has run 80 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x88d45cf1b681425b8eb3837d1003555ae435056f"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x88d45cf1b681425b8eb3837d1003555ae435056f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x88d45cf1b681425b8eb3837d1003555ae435056f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x88d45cf1b681425b8eb3837d1003555ae435056f"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000003fa6caefb85d992fac83830fcfcd66ee0763eee000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x88d45cf1b681425b8eb3837d1003555ae435056f"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x88d45cf1b681425b8eb3837d1003555ae435056f"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000003fa6caefb85d992fac83830fcfcd66ee0763eee000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: signer-form
  bytecode: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  has: "20c13b0b"
  says: "the Safe's code asks a contract owner through isValidSignature(bytes,bytes)"
  for: [action]
- id: stake-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the beacon block root that the validator record names"
  for: [what, evidence-2, notes]
- id: stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/88d45cf1.tsv"
  says: "its 80 validators with 2,561 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000088d45cf1b681425b8eb3837d1003555ae435056f00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b0fec35c08ab80f0f5b00b843d724bebcdb1600999ce58addbd677e6acd868f234a19ab06889a1a2550f38a759ac1fda000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ddfb90ad7379e79322fd0188cbb518d75c7f07bbd3afbc3fe04b38cc009b107f54f28faf8163cd0a55722c171e47850ed7573951a4d5f4dc97a461071284dfaf1c891a2ff8026ab9f4be1a7eace7a57eddc552950de014e888d786fcb44bc7f1f86b9af5de8c29cc6c02d8b469f428c615599d3dd2a75ee8b036a62041b76c0b1a1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x88d45cf1b681425b8eb3837d1003555ae435056f":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x88d45cf1b681425b8eb3837d1003555ae435056fb0fec35c08ab80f0f5b00b843d724bebcdb1600999ce58addbd677e6acd868f234a19ab06889a1a2550f38a759ac1fda0000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000088d45cf1b681425b8eb3837d1003555ae435056f00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b0fec35c08ab80f0f5b00b843d724bebcdb1600999ce58addbd677e6acd868f234a19ab06889a1a2550f38a759ac1fda000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ddfb90ad7379e79322fd0188cbb518d75c7f07bbd3afbc3fe04b38cc009b107f54f28faf8163cd0a55722c171e47850ed7573951a4d5f4dc97a461071284dfaf1c891a2ff8026ab9f4be1a7eace7a57eddc552950de014e888d786fcb44bc7f1f86b9af5de8c29cc6c02d8b469f428c615599d3dd2a75ee8b036a62041b76c0b1a1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000088d45cf1b681425b8eb3837d1003555ae435056f00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b0fec35c08ab80f0f5b00b843d724bebcdb1600999ce58addbd677e6acd868f234a19ab06889a1a2550f38a759ac1fda000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ddfb90ad7379e79322fd0188cbb518d75c7f07bbd3afbc3fe04b38cc009b107f54f28faf8163cd0a55722c171e47850ed7573951a4d5f4dc97a461071284dfaf1c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x88d45cf1b681425b8eb3837d1003555ae435056f":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000088d45cf1b681425b8eb3837d1003555ae435056f0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b0fec35c08ab80f0f5b00b843d724bebcdb1600999ce58addbd677e6acd868f234a19ab06889a1a2550f38a759ac1fda958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12000000000000000000000000000000000000000000000000000000000000008299385927d20d714eb2e94e5d783600762b6049afcf45d88bf867a5fd2bbd7536272de22dc71d180c3e91dd3a115c559e8f9d0a0b2f5ee1600ef843e8ee3fb1141bc13c5a711d68b98c11d259e7e863d767ae52bd4f8387c7b208731ae78d61f6d0386e8f8614cb5e5d993340097dc50b52f6ff30ed5f35c171e0cc50a446d73d2b1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x88d45cf1b681425b8eb3837d1003555ae435056f":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x88d45cf1b681425b8eb3837d1003555ae435056fb0fec35c08ab80f0f5b00b843d724bebcdb1600999ce58addbd677e6acd868f234a19ab06889a1a2550f38a759ac1fda958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x00000000000000000000000088d45cf1b681425b8eb3837d1003555ae435056f0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b0fec35c08ab80f0f5b00b843d724bebcdb1600999ce58addbd677e6acd868f234a19ab06889a1a2550f38a759ac1fda958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12000000000000000000000000000000000000000000000000000000000000004199385927d20d714eb2e94e5d783600762b6049afcf45d88bf867a5fd2bbd7536272de22dc71d180c3e91dd3a115c559e8f9d0a0b2f5ee1600ef843e8ee3fb1141b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x88d45cf1b681425b8eb3837d1003555ae435056f":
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
  call: "0xae78736cd615f374d3085123a210448e74fc6393"
  fn: "balanceOf(address)(uint256)"
  args: ["0x88d45cf1b681425b8eb3837d1003555ae435056f"]
  is: 45496075100409307282
  says: "the Safe holds 45.5 rETH"
  for: [what, notes]
- id: holds-2
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x88d45cf1b681425b8eb3837d1003555ae435056f"]
  is: 10802257127634316353
  says: "the Safe holds 10.8 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 2,560 ETH from one account"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/51e7de06479641c3e01bb51c274eb7be96f8b19a/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
  for: [whose, notes]
- id: owner-then
  call: "0x88d45cf1b681425b8eb3837d1003555ae435056f"
  fn: "isOwner(address)(bool)"
  args: ["0x34f07381a65486c5ef03ffeeab05186f85b943f4"]
  at: 17299309
  is: true
  says: "0x34f07381 was an owner when it paid"
  for: [whose, notes]
- id: paid-7b0eb4fd-34f07381
  tx: "0xc2716f974195b1dbbda86728d24289c486e96c61d7c8e8acd1a5e2669f46a032"
  to: "0x7b0eb4fdc3fb45eee4ea194329eba245e1b3db99"
  ok: true
  says: "one of the owner's payments to the account that staked: 320 ETH, block 17,306,022"
  for: [whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: All 29 checks re-ran ok: owner 0x34f07381 sent the payer the ETH for all 80 deposits; none has exited."
  claims: "e065f56d42bbca32f0cabf3b6cd870c3b6c19379684fbb4ecaea6e58ef30a7f4"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 2,561 ETH staked. It obeys two of its three ECDSA keys. A quantum attacker who derives two has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $99,020 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0x88d45cf1b681425b8eb3837d1003555ae435056f) needs two of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/88d45cf1.tsv) lists its 80 validators with 2,561 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 2,560.59 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $99,020 at the block (45.5 rETH, 10.8 ETH, 1,888 LUSD). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: 0x7b0eb4fd, not an owner, 2,560 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else. Whose money: an owner's. Owner `0x34f07381` sent `0x7b0eb4fd` the ETH for all these deposits, 2,604 ETH in the days before. It had held 3,000 ETH since December 2016. At least 99.2% of the stake is the owner's. Read for the stake, not for what the Safe holds.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them; their total was 4,384 ETH, because the source repeats rows (#7049).
- 2026-12-31: `whose` is operator now, after the helper's trace on #7039 and a second reading of the same transfers.
- 2027-01-01: the shares of the stake added, after the helper's recheck (#6921).
