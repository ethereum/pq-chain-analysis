---
id: multisigwalletwithdailylimit-3262f13a-staked-eth-owner-keys
format: 2
title: "Five forged keys can send away the ETH this wallet has staked"
status: candidate
severity: MEDIUM
justification: "Five forged keys order the stake away over weeks; the owners can hand their places to post-quantum accounts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x3262f13a39efaca789ae58390441c9ed76bc658a"
  name: "MultiSigWalletWithDailyLimit"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3262f13a39efaca789ae58390441c9ed76bc658a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 290048977
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use replaceOwner to put a smart account that checks a post-quantum signature in place of each owner."
evidence_level: executed
checks:
- id: exists
  source: "0x3262f13a39efaca789ae58390441c9ed76bc658a"
  file: "MultiSigWalletWithDailyLimit.sol"
  line: 95
  has: "require(isOwner[owner]);"
  says: "only an owner's own account may confirm"
  for: [what, evidence-1, justification]
- id: confirm
  source: "0x3262f13a39efaca789ae58390441c9ed76bc658a"
  file: "MultiSigWalletWithDailyLimit.sol"
  line: 243
  has: "confirmations[transactionId][msg.sender] = true;"
  says: "a confirmation counts for the account that sent it"
  for: [what, evidence-1, justification]
- id: enough
  source: "0x3262f13a39efaca789ae58390441c9ed76bc658a"
  file: "MultiSigWalletWithDailyLimit.sol"
  line: 459
  has: "bool _confirmed = isConfirmed(transactionId);"
  says: "the wallet acts once enough owners confirmed"
  for: [what, justification]
- id: call
  source: "0x3262f13a39efaca789ae58390441c9ed76bc658a"
  file: "MultiSigWalletWithDailyLimit.sol"
  line: 464
  has: "if (txn.destination.call.value(txn.value)(txn.data))"
  says: "then it makes the call they confirmed"
  for: [what, justification]
- id: swap
  source: "0x3262f13a39efaca789ae58390441c9ed76bc658a"
  file: "MultiSigWalletWithDailyLimit.sol"
  line: 194
  has: "function replaceOwner(address owner, address newOwner)"
  says: "replaceOwner puts another account in an owner's place"
  for: [action, justification]
- id: only-wallet
  source: "0x3262f13a39efaca789ae58390441c9ed76bc658a"
  file: "MultiSigWalletWithDailyLimit.sol"
  line: 85
  has: "require(msg.sender == address(this));"
  says: "only the wallet itself can call it"
  for: [action, justification]
- id: required
  call: "0x3262f13a39efaca789ae58390441c9ed76bc658a"
  fn: "required()(uint256)"
  is: 5
  says: "how many owners have to confirm"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x3262f13a39efaca789ae58390441c9ed76bc658a"
  fn: "getOwners()(address[])"
  is: ["0x8912265748412fc897076bd8a94f461c8cb854c8", "0xc1962d09e8246c152205a6361b84fee0e919cb20", "0xc9034929f1c5a4a9d52b24490a1a2a8493ef67b1", "0x1560961aa573cd7184ebfee8a4b3cf4deb6f048f", "0x600f224e2b5f690d04fe255b00dbdc2c78878ab9", "0x41782859070becb5d42a4312b977bd7b51cbe855", "0xe46c22e89b5ff9aabb8fdb26d34631dac89fc914", "0x04f7dbdd64cf207bf0f77b9d701cba75fb61dd55", "0x00e7cffb188b9d0a21edf1ad346f05eec1ad7fde"]
  says: "its owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x8912265748412fc897076bd8a94f461c8cb854c8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xc1962d09e8246c152205a6361b84fee0e919cb20"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xc9034929f1c5a4a9d52b24490a1a2a8493ef67b1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x1560961aa573cd7184ebfee8a4b3cf4deb6f048f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x600f224e2b5f690d04fe255b00dbdc2c78878ab9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x41782859070becb5d42a4312b977bd7b51cbe855"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0xe46c22e89b5ff9aabb8fdb26d34631dac89fc914"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-8
  code: "0x04f7dbdd64cf207bf0f77b9d701cba75fb61dd55"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-9
  code: "0x00e7cffb188b9d0a21edf1ad346f05eec1ad7fde"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: count
  call: "0x3262f13a39efaca789ae58390441c9ed76bc658a"
  fn: "transactionCount()(uint256)"
  is: 28
  says: "orders it has taken so far, so its owners act"
  for: [action, notes]
- id: swap-run
  call: "0x3262f13a39efaca789ae58390441c9ed76bc658a"
  data: "0xe20056e60000000000000000000000008912265748412fc897076bd8a94f461c8cb854c8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3262f13a39efaca789ae58390441c9ed76bc658a"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x3262f13a39efaca789ae58390441c9ed76bc658a"
  data: "0xe20056e60000000000000000000000008912265748412fc897076bd8a94f461c8cb854c8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: stake-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the beacon block root that the validator record names"
  for: [what, evidence-2, notes]
- id: stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/3262f13a.tsv"
  says: "its 5,911 validators with 189,189 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/README.md"
  says: "how long the queues for exits and merges were at the block, and how that was read"
  for: [what, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000003262f13a39efaca789ae58390441c9ed76bc658a00000000000000000000000000000961ef480eb55e80d19ad83579a64c007002c642747400000000000000000000000000000961ef480eb55e80d19ad83579a64c00700200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000003899ef8d6e881531297f9e7daec2a360e22225291d4543eca931b9dbe27601124bc17e2e2e14101ef45774ad2e0f410cfc00000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x3262f13a39efaca789ae58390441c9ed76bc658a":
      stateDiff:
        "0x9d3761e7067e841cbce0bf7fefae4a72c8856216ac0ddb1ccd6c39e3c167e92c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x8e013c52a6629cab717fa3117e4cadcccf533b37d0865600a1fb8ea2bc3bfe9e": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3af70a712523fff14e07c3c774e9de0e8309d5a29c9e96a20a6da0b964c2be0f": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x340be08ae75fb60e30ab42361ef05334045970beed898f2e0e5334b7884c712f": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x066971ee175a83127fe92cea6a82dd8fc650d80d1744bca25ec89d6934a60eff": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb248f6720e133624db91fcff3c34e8aec94db90ff550a41f54bcbf16265a027d": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "the same order for an exit runs, but the exit contract takes no request from it"
  for: [what, evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000003262f13a39efaca789ae58390441c9ed76bc658a0000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251c64274740000000000000000000000000000bbddc7ce488642fb579f8b00f3a59000725100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000006099ef8d6e881531297f9e7daec2a360e22225291d4543eca931b9dbe27601124bc17e2e2e14101ef45774ad2e0f410cfc958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x3262f13a39efaca789ae58390441c9ed76bc658a":
      stateDiff:
        "0x9d3761e7067e841cbce0bf7fefae4a72c8856216ac0ddb1ccd6c39e3c167e92c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x8e013c52a6629cab717fa3117e4cadcccf533b37d0865600a1fb8ea2bc3bfe9e": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3af70a712523fff14e07c3c774e9de0e8309d5a29c9e96a20a6da0b964c2be0f": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x340be08ae75fb60e30ab42361ef05334045970beed898f2e0e5334b7884c712f": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x066971ee175a83127fe92cea6a82dd8fc650d80d1744bca25ec89d6934a60eff": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb248f6720e133624db91fcff3c34e8aec94db90ff550a41f54bcbf16265a027d": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x3262f13a39efaca789ae58390441c9ed76bc658a99ef8d6e881531297f9e7daec2a360e22225291d4543eca931b9dbe27601124bc17e2e2e14101ef45774ad2e0f410cfc958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with five approvals, the wallet orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000003262f13a39efaca789ae58390441c9ed76bc658a0000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251c64274740000000000000000000000000000bbddc7ce488642fb579f8b00f3a59000725100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000006099ef8d6e881531297f9e7daec2a360e22225291d4543eca931b9dbe27601124bc17e2e2e14101ef45774ad2e0f410cfc958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x3262f13a39efaca789ae58390441c9ed76bc658a":
      stateDiff:
        "0x9d3761e7067e841cbce0bf7fefae4a72c8856216ac0ddb1ccd6c39e3c167e92c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x8e013c52a6629cab717fa3117e4cadcccf533b37d0865600a1fb8ea2bc3bfe9e": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3af70a712523fff14e07c3c774e9de0e8309d5a29c9e96a20a6da0b964c2be0f": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x340be08ae75fb60e30ab42361ef05334045970beed898f2e0e5334b7884c712f": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x066971ee175a83127fe92cea6a82dd8fc650d80d1744bca25ec89d6934a60eff": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "with one approval fewer nothing is passed on"
  for: [evidence-3, notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/wallets.tsv"
  says: "the list of these wallets with how each was tested"
  for: [evidence-3, notes]
- id: daily
  call: "0x3262f13a39efaca789ae58390441c9ed76bc658a"
  fn: "dailyLimit()(uint256)"
  is: 0
  says: "what one owner may send alone in a day"
  for: [notes]
- id: run-fork
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/wallets_fork-output.txt"
  says: "the run on a fork: five owners order the merge, and the exit fails"
  for: [what, evidence-3, notes]
- id: holds-1
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x3262f13a39efaca789ae58390441c9ed76bc658a"]
  is: 795169549665000000000
  says: "the wallet holds 795 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 246,912 ETH from two accounts"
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

This old multisig wallet is the withdrawal address of validators with 189,189 ETH staked. It obeys five of its nine ECDSA keys. A quantum attacker who derives five has the stake merged into his own validators over weeks. Its code can't order an exit. It also holds $1.2 million itself.

## Evidence

- [This wallet](https://etherscan.io/address/0x3262f13a39efaca789ae58390441c9ed76bc658a) needs five of its nine owners, all ECDSA keys. Each confirms by a transaction from its own account.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/3262f13a.tsv) lists its 5,911 validators with 189,189 ETH; all are active and can be ordered to merge.
- In a simulated call, five approvals make the real [merge contract](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) take the order for one validator; four don't. The real [exit contract](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) takes none from this wallet.

## Reviewer notes

### Mechanism

An owner confirms an order by a transaction from its own account, so whoever derives the key confirms for him. With enough confirmations the wallet makes the call.

The wallet is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the wallet, or merge into another validator (EIP-7251), which may be a stranger's. This wallet's old code pads the message to a multiple of 32 bytes. The exit contract wants exactly 56 bytes and refuses it; the merge message has 96 and passes. So the stake can't come back through the wallet's own order either: an exit needs the validators' keys.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 189,189.40 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the wallet holds itself isn't in `value.usd`: $1,219,086 at the block (795 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block merges had a queue of about 17 days. This stake needs about two days more at the merge rate of that block. An accepted request can't be taken back.
- The wallet's daily limit, which one owner may spend alone, is 0 at the block.
- Who paid the stake's deposits: 0x3d9256ad, not an owner, 236,128 ETH; 0x0b0f7ebf, not an owner, 10,784 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else.
- The simulation writes the owners' confirmations into the wallet's storage and pays 1 wei with each order. A test account that takes an owner's place sends the order; its own approval doesn't count.

### Questions

- Whose money is it: the owners' own, or that of whoever paid the stake in? The rating doesn't depend on it.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them (#7049).
