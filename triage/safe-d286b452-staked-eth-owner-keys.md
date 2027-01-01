---
id: safe-d286b452-staked-eth-owner-keys
format: 2
title: "One forged key can send away the ETH this Safe has staked"
status: candidate
severity: MEDIUM
justification: "One forged key orders the stake away over weeks; the owner can swap to a post-quantum signer in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xd286b4528cc5475febc962ea8e1392f166a97cdd"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd286b4528cc5475febc962ea8e1392f166a97cdd#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1914316
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap the owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 172
  has: "checkSignatures(txHash, txHashData, signatures);"
  says: "execTransaction checks the owners' signatures before it executes"
  for: [what, justification]
- id: execute
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 203
  has: "success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);"
  says: "then it executes the signed call"
  for: [what, justification]
- id: ecdsa
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 329
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: "an owner is recovered with ecrecover from the transaction hash"
  for: [what, evidence-1, justification]
- id: member
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 331
  has: "require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS, \"GS026\");"
  says: "the recovered address only has to be an owner"
  for: [what, evidence-1, justification]
- id: contract-owner
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 315
  has: "require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE, \"GS024\");"
  says: "an owner that is a contract is asked through isValidSignature(bytes,bytes)"
  for: [action, justification, notes]
- id: swap
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/base/OwnerManager.sol"
  line: 99
  has: "function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {"
  says: "swapOwner replaces an owner"
  for: [action, justification]
- id: selfauth
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/common/SelfAuthorized.sol"
  line: 10
  has: "require(msg.sender == address(this), \"GS031\");"
  says: "only the Safe itself can call it"
  for: [action, justification]
- id: threshold
  call: "0xd286b4528cc5475febc962ea8e1392f166a97cdd"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xd286b4528cc5475febc962ea8e1392f166a97cdd"
  fn: "getOwners()(address[])"
  is: ["0xe866cd699a231d93d2cf6fc53df675f0eacad502"]
  says: "its one owner"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xe866cd699a231d93d2cf6fc53df675f0eacad502"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xd286b4528cc5475febc962ea8e1392f166a97cdd"
  fn: "nonce()(uint256)"
  is: 12
  says: "it has run 12 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xd286b4528cc5475febc962ea8e1392f166a97cdd"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xd286b4528cc5475febc962ea8e1392f166a97cdd"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xd286b4528cc5475febc962ea8e1392f166a97cdd"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xd286b4528cc5475febc962ea8e1392f166a97cdd"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e866cd699a231d93d2cf6fc53df675f0eacad502000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xd286b4528cc5475febc962ea8e1392f166a97cdd"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xd286b4528cc5475febc962ea8e1392f166a97cdd"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e866cd699a231d93d2cf6fc53df675f0eacad502000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: signer-form
  bytecode: "0x41675c099f32341bf84bfc5382af534df5c7461a"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/d286b452.tsv"
  says: "its 1 validator with 1,249 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000d286b4528cc5475febc962ea8e1392f166a97cdd00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388bbd5088b5eafa5c158b8ac288b183af5c0dd5960862266b45e851d423748babbee251618c0496f2d9b21cf421dae8c40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410d265c614ff5a3c71d326031f541f370657d280bd789ad0f1eccd5f1c665b8a31bb22ab1db49bf1e7f2e1c04e6cc491d6087e322509707d2e7f1d15869e0d19b1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xd286b4528cc5475febc962ea8e1392f166a97cdd":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xd286b4528cc5475febc962ea8e1392f166a97cdd8bbd5088b5eafa5c158b8ac288b183af5c0dd5960862266b45e851d423748babbee251618c0496f2d9b21cf421dae8c40000000000000000"
  says: "with one test key as owner, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000d286b4528cc5475febc962ea8e1392f166a97cdd00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388bbd5088b5eafa5c158b8ac288b183af5c0dd5960862266b45e851d423748babbee251618c0496f2d9b21cf421dae8c40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410d265c614ff5a3c71d326031f541f370657d280bd789ad0f1eccd5f1c665b8a31bb22ab1db49bf1e7f2e1c04e6cc491d6087e322509707d2e7f1d15869e0d19b1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000d286b4528cc5475febc962ea8e1392f166a97cdd0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000608bbd5088b5eafa5c158b8ac288b183af5c0dd5960862266b45e851d423748babbee251618c0496f2d9b21cf421dae8c4958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000041793ad10435b6d3331973b51477eda481687ed91fad4031a1e217dcbc839572d63da1a7b61794e34fae73b196b19d55ad539731eff44bc25a41270713ceddb3961c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xd286b4528cc5475febc962ea8e1392f166a97cdd":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xd286b4528cc5475febc962ea8e1392f166a97cdd8bbd5088b5eafa5c158b8ac288b183af5c0dd5960862266b45e851d423748babbee251618c0496f2d9b21cf421dae8c4958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with one test key as owner, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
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
  args: ["0xd286b4528cc5475febc962ea8e1392f166a97cdd"]
  is: 3071440520983228094
  says: "the Safe holds 3.1 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 2,387 ETH from four accounts"
  for: [notes]
- id: stakers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b231195c2cbec0d1d86050b26e2885fd98c913b4/validator-withdrawals/stakers.md"
  says: "who paid for the validators staked today, matched by public key"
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

This Safe is the withdrawal address of validators with 1,249 ETH staked. It obeys one ECDSA key. A quantum attacker who derives it has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $4,709 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0xd286b4528cc5475febc962ea8e1392f166a97cdd) has one owner, an ECDSA key. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/d286b452.tsv) lists its 1 validator with 1,249 ETH; it is active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, one test key in the owners' place order both for one validator.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 1,248.65 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $4,709 at the block (3.1 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for the validators staked today, matched by public key (stakers): 0x3bbb9362, an owner then, not today, 1,203 ETH. The Safe had just sent it that ETH.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### Questions

- Whose money is it: the owners' own, or that of whoever paid the stake in? The rating doesn't depend on it.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them (#7049).
- 2027-01-01: who paid is read for the validators staked today, and by who owned the wallet then (#7054).
