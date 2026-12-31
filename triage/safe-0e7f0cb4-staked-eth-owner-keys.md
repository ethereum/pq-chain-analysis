---
id: safe-0e7f0cb4-staked-eth-owner-keys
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
  address: "0x0e7f0cb4be971af7433616ec5773ff8e52cacbea"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0e7f0cb4be971af7433616ec5773ff8e52cacbea#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 23414473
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
  call: "0x0e7f0cb4be971af7433616ec5773ff8e52cacbea"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x0e7f0cb4be971af7433616ec5773ff8e52cacbea"
  fn: "getOwners()(address[])"
  is: ["0x66b6c81c57845cf98ced4013d86020e544ff82af", "0x4dc67b59bfac6ed60a46633a526a1f8139bd4733", "0xb42f565440306ec875969c9977276bd1c9091fb5"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x66b6c81c57845cf98ced4013d86020e544ff82af"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x4dc67b59bfac6ed60a46633a526a1f8139bd4733"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xb42f565440306ec875969c9977276bd1c9091fb5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x0e7f0cb4be971af7433616ec5773ff8e52cacbea"
  fn: "nonce()(uint256)"
  is: 5
  says: "it has run 5 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x0e7f0cb4be971af7433616ec5773ff8e52cacbea"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x0e7f0cb4be971af7433616ec5773ff8e52cacbea"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x0e7f0cb4be971af7433616ec5773ff8e52cacbea"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x0e7f0cb4be971af7433616ec5773ff8e52cacbea"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000066b6c81c57845cf98ced4013d86020e544ff82af000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x0e7f0cb4be971af7433616ec5773ff8e52cacbea"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x0e7f0cb4be971af7433616ec5773ff8e52cacbea"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000066b6c81c57845cf98ced4013d86020e544ff82af000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/0e7f0cb4.tsv"
  says: "its 8 validators with 15,272 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000000e7f0cb4be971af7433616ec5773ff8e52cacbea00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388fc5a57b7a7be969163e597e2826c8ab9a286acd4c713dba8c4dba5f01b075f10e450f4232a9e6c0d57f35ccab30d5c8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082d4d03747ebb327198abd043f95a4eaf0fcc9ddf665a5e26dfff06b9391c41d7000736d7c10445e7ac3ae0c57dabf265c12024b00652afb7d56532d9f36ef80ee1b81b567eb91eb741bf5953aa763e1bb28687b2033f7f7d2eb1d11805c888eb2ae4c102d3aec0963ed5deb6324baa0c0b6e15f4341e44a5d12082a965a201768181c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x0e7f0cb4be971af7433616ec5773ff8e52cacbea":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0e7f0cb4be971af7433616ec5773ff8e52cacbea8fc5a57b7a7be969163e597e2826c8ab9a286acd4c713dba8c4dba5f01b075f10e450f4232a9e6c0d57f35ccab30d5c80000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000000e7f0cb4be971af7433616ec5773ff8e52cacbea00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388fc5a57b7a7be969163e597e2826c8ab9a286acd4c713dba8c4dba5f01b075f10e450f4232a9e6c0d57f35ccab30d5c8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082d4d03747ebb327198abd043f95a4eaf0fcc9ddf665a5e26dfff06b9391c41d7000736d7c10445e7ac3ae0c57dabf265c12024b00652afb7d56532d9f36ef80ee1b81b567eb91eb741bf5953aa763e1bb28687b2033f7f7d2eb1d11805c888eb2ae4c102d3aec0963ed5deb6324baa0c0b6e15f4341e44a5d12082a965a201768181c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000000e7f0cb4be971af7433616ec5773ff8e52cacbea00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388fc5a57b7a7be969163e597e2826c8ab9a286acd4c713dba8c4dba5f01b075f10e450f4232a9e6c0d57f35ccab30d5c8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d4d03747ebb327198abd043f95a4eaf0fcc9ddf665a5e26dfff06b9391c41d7000736d7c10445e7ac3ae0c57dabf265c12024b00652afb7d56532d9f36ef80ee1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x0e7f0cb4be971af7433616ec5773ff8e52cacbea":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000000e7f0cb4be971af7433616ec5773ff8e52cacbea0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000608fc5a57b7a7be969163e597e2826c8ab9a286acd4c713dba8c4dba5f01b075f10e450f4232a9e6c0d57f35ccab30d5c8958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082edaae04ab91f56b441a6cd69f2f4e494fde3edb52a66c00f89f7cfebef0f50b10cb294ce716151502a854bd2715de4134c27a05a39e27950fb9ed35da12f93a01bc9d22af6c36ad8d78ac00616c9fa34010318d33753422295172de30264578eea27367240ec1794c15fe857dc443eedfae3730ea415c5eeb887d2be02c923c8451c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x0e7f0cb4be971af7433616ec5773ff8e52cacbea":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0e7f0cb4be971af7433616ec5773ff8e52cacbea8fc5a57b7a7be969163e597e2826c8ab9a286acd4c713dba8c4dba5f01b075f10e450f4232a9e6c0d57f35ccab30d5c8958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000000e7f0cb4be971af7433616ec5773ff8e52cacbea0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000608fc5a57b7a7be969163e597e2826c8ab9a286acd4c713dba8c4dba5f01b075f10e450f4232a9e6c0d57f35ccab30d5c8958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000041edaae04ab91f56b441a6cd69f2f4e494fde3edb52a66c00f89f7cfebef0f50b10cb294ce716151502a854bd2715de4134c27a05a39e27950fb9ed35da12f93a01b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x0e7f0cb4be971af7433616ec5773ff8e52cacbea":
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
  args: ["0x0e7f0cb4be971af7433616ec5773ff8e52cacbea"]
  is: 1166020000001000000000
  says: "the Safe holds 1,166 ETH"
  for: [what, notes]
- id: holds-2
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0e7f0cb4be971af7433616ec5773ff8e52cacbea"]
  is: 16069940000
  says: "the Safe holds 16,070 USDC"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 15,200 ETH from one account"
  for: [notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e7ec9d4799848a3c5b81e45ad4dd51841beccffd/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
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

This Safe is the withdrawal address of validators with 15,272 ETH staked. It obeys two of its three ECDSA keys. A quantum attacker who derives two has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $1.8 million itself.

## Evidence

- [This Safe](https://etherscan.io/address/0x0e7f0cb4be971af7433616ec5773ff8e52cacbea) needs two of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/0e7f0cb4.tsv) lists its 8 validators with 15,272 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 15,272.49 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $1,803,708 at the block (1,166 ETH, 16,070 USDC). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: the Safe itself 15,200 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else. Where it came from: 18,963 ETH came into the Safe from `0x6b0fff62` and 2,917 ETH from `0xd99c4a5f`, neither of them an owner.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### Questions

- Whose money is it: the owners' own, or that of the accounts the ETH came from? The rating doesn't depend on it.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: `whose` was operator, because an owner sent the deposits. The ETH came from elsewhere, so it is open (#7049).
