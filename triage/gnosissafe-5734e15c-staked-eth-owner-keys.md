---
id: gnosissafe-5734e15c-staked-eth-owner-keys
format: 2
title: "Two forged keys can send away the ETH this Safe has staked"
status: candidate
severity: MEDIUM
justification: "Two forged keys order the stake away over weeks; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x5734e15ca1a06bddba983e4055d39c4c27f6061b"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5734e15ca1a06bddba983e4055d39c4c27f6061b#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1128789
  whose:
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
  call: "0x5734e15ca1a06bddba983e4055d39c4c27f6061b"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x5734e15ca1a06bddba983e4055d39c4c27f6061b"
  fn: "getOwners()(address[])"
  is: ["0xabe062fd881466a90746768cc377a64f2e5da130", "0x06dfb7b6f4601044dea73379677e7de13cf09879", "0x63b1f9abc323e0ecf696143a95ce7febf2288d31"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xabe062fd881466a90746768cc377a64f2e5da130"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x06dfb7b6f4601044dea73379677e7de13cf09879"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x63b1f9abc323e0ecf696143a95ce7febf2288d31"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x5734e15ca1a06bddba983e4055d39c4c27f6061b"
  fn: "nonce()(uint256)"
  is: 192
  says: "it has run 192 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x5734e15ca1a06bddba983e4055d39c4c27f6061b"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x5734e15ca1a06bddba983e4055d39c4c27f6061b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x5734e15ca1a06bddba983e4055d39c4c27f6061b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x5734e15ca1a06bddba983e4055d39c4c27f6061b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000abe062fd881466a90746768cc377a64f2e5da130000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x5734e15ca1a06bddba983e4055d39c4c27f6061b"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x5734e15ca1a06bddba983e4055d39c4c27f6061b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000abe062fd881466a90746768cc377a64f2e5da130000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/5734e15c.tsv"
  says: "its 23 validators with 736 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000005734e15ca1a06bddba983e4055d39c4c27f6061b00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a15134d0cfa0348e51697146f34ec6aaa9f76afa0a712de301316e3a912f323a7a0ea2364cb69a5f1a6554b5878347aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822517c25ca04b448bce936ff17fc3e6b2704a27dc67bfac62988c4547ea338a7b50e008cac6f8f3f3af5b6888dbd31c7babf0ada9ceedcc2c21210d8a941ff6d51c52247ec17eea20f4ec2cde108155ba7b2146233e9add5c009bb9053038d275e523a9acc6d93be6a2c4315c3e7982738412a3778db752ac0d7d303cd83a63dc6a1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x5734e15ca1a06bddba983e4055d39c4c27f6061b":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x5734e15ca1a06bddba983e4055d39c4c27f6061ba15134d0cfa0348e51697146f34ec6aaa9f76afa0a712de301316e3a912f323a7a0ea2364cb69a5f1a6554b5878347aa0000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000005734e15ca1a06bddba983e4055d39c4c27f6061b00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a15134d0cfa0348e51697146f34ec6aaa9f76afa0a712de301316e3a912f323a7a0ea2364cb69a5f1a6554b5878347aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822517c25ca04b448bce936ff17fc3e6b2704a27dc67bfac62988c4547ea338a7b50e008cac6f8f3f3af5b6888dbd31c7babf0ada9ceedcc2c21210d8a941ff6d51c52247ec17eea20f4ec2cde108155ba7b2146233e9add5c009bb9053038d275e523a9acc6d93be6a2c4315c3e7982738412a3778db752ac0d7d303cd83a63dc6a1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000005734e15ca1a06bddba983e4055d39c4c27f6061b00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a15134d0cfa0348e51697146f34ec6aaa9f76afa0a712de301316e3a912f323a7a0ea2364cb69a5f1a6554b5878347aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412517c25ca04b448bce936ff17fc3e6b2704a27dc67bfac62988c4547ea338a7b50e008cac6f8f3f3af5b6888dbd31c7babf0ada9ceedcc2c21210d8a941ff6d51c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x5734e15ca1a06bddba983e4055d39c4c27f6061b":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000005734e15ca1a06bddba983e4055d39c4c27f6061b0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a15134d0cfa0348e51697146f34ec6aaa9f76afa0a712de301316e3a912f323a7a0ea2364cb69a5f1a6554b5878347aa958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082436ca5fa5bbb0cf4d24a6a844171ecf302f127746a1209ad3c34084d7ee990e40b64e4bd3a4c3eac689498a7a792e60a6bb7f3a8f22d246576910ece3b910ca01cbd91d6b5c70a37be2af78e3629a75bbc6f4590c257220f3bf4a9f5afee205b5d425e169445f3fa22d536bfb62b261370dd1cd5548cf4838c45142f7af593b90b1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x5734e15ca1a06bddba983e4055d39c4c27f6061b":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x5734e15ca1a06bddba983e4055d39c4c27f6061ba15134d0cfa0348e51697146f34ec6aaa9f76afa0a712de301316e3a912f323a7a0ea2364cb69a5f1a6554b5878347aa958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000005734e15ca1a06bddba983e4055d39c4c27f6061b0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a15134d0cfa0348e51697146f34ec6aaa9f76afa0a712de301316e3a912f323a7a0ea2364cb69a5f1a6554b5878347aa958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000041436ca5fa5bbb0cf4d24a6a844171ecf302f127746a1209ad3c34084d7ee990e40b64e4bd3a4c3eac689498a7a792e60a6bb7f3a8f22d246576910ece3b910ca01c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x5734e15ca1a06bddba983e4055d39c4c27f6061b":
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
  args: ["0x5734e15ca1a06bddba983e4055d39c4c27f6061b"]
  is: 4879862215980062282
  says: "the Safe holds 4.9 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 320 ETH from one account"
  for: [notes]
- id: stakers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b231195c2cbec0d1d86050b26e2885fd98c913b4/validator-withdrawals/stakers.md"
  says: "who paid for the validators staked today, matched by public key"
  for: [notes]
- id: owners-deposits
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/afd6a6fec430a47058f5a976d07ae0adeb62c8f2/whose-7049/owners.txt"
  says: "a reader's list of where the owners' deposits came from"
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

This Safe is the withdrawal address of validators with 736 ETH staked. It obeys two of its three ECDSA keys. A quantum attacker who derives two has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $7,600 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0x5734e15ca1a06bddba983e4055d39c4c27f6061b) needs two of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/5734e15c.tsv) lists its 23 validators with 736 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 736.27 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $7,600 at the block (4.9 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for the validators staked today, matched by public key (stakers): 0xea92aafb, never an owner, 320 ETH; 0xe0ad1aba, never an owner, 320 ETH; 0x63b1f9ab, an owner later, 96 ETH, which 0xe8b94b75 had sent it 18 blocks before (owners-deposits).
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### Questions

- Whose money is it: the owners' own, or that of whoever paid the stake in? The rating doesn't depend on it.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them; their total was 640 ETH, because the source repeats rows (#7049).
- 2027-01-01: who paid is read for the validators staked today, and by who owned the wallet then (#7054).
- 2027-01-01: where the owner's 96 ETH came from (#7049).
