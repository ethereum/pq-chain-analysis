---
id: multisigwallet-4297cc86-staked-eth-owner-keys
format: 2
title: "Three forged keys can send away the ETH this wallet has staked"
status: candidate
severity: MEDIUM
justification: "Three forged keys order the stake away over weeks; the owners can hand their places to post-quantum accounts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x4297cc867b85b63297c34af4268ced9cafc66f5a"
  name: "MultiSigWallet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4297cc867b85b63297c34af4268ced9cafc66f5a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 98136317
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
  source: "0x4297cc867b85b63297c34af4268ced9cafc66f5a"
  file: "src/MultiSigWallet.sol"
  line: 57
  has: "require(isOwner[owner]);"
  says: "only an owner's own account may confirm"
  for: [what, evidence-1, justification]
- id: confirm
  source: "0x4297cc867b85b63297c34af4268ced9cafc66f5a"
  file: "src/MultiSigWallet.sol"
  line: 205
  has: "confirmations[transactionId][msg.sender] = true;"
  says: "a confirmation counts for the account that sent it"
  for: [what, evidence-1, justification]
- id: enough
  source: "0x4297cc867b85b63297c34af4268ced9cafc66f5a"
  file: "src/MultiSigWallet.sol"
  line: 230
  has: "if (isConfirmed(transactionId)) {"
  says: "the wallet acts once enough owners confirmed"
  for: [what, justification]
- id: call
  source: "0x4297cc867b85b63297c34af4268ced9cafc66f5a"
  file: "src/MultiSigWallet.sol"
  line: 233
  has: "if (external_call(txn.destination, txn.value, txn.data.length, txn.data))"
  says: "then it makes the call they confirmed"
  for: [what, justification]
- id: swap
  source: "0x4297cc867b85b63297c34af4268ced9cafc66f5a"
  file: "src/MultiSigWallet.sol"
  line: 156
  has: "function replaceOwner(address owner, address newOwner)"
  says: "replaceOwner puts another account in an owner's place"
  for: [action, justification]
- id: only-wallet
  source: "0x4297cc867b85b63297c34af4268ced9cafc66f5a"
  file: "src/MultiSigWallet.sol"
  line: 47
  has: "require(msg.sender == address(this));"
  says: "only the wallet itself can call it"
  for: [action, justification]
- id: required
  call: "0x4297cc867b85b63297c34af4268ced9cafc66f5a"
  fn: "required()(uint256)"
  is: 3
  says: "how many owners have to confirm"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x4297cc867b85b63297c34af4268ced9cafc66f5a"
  fn: "getOwners()(address[])"
  is: ["0xbcc4cc2caaf0587d31b9d54ea5a6dec44ea14dc2", "0x3c3691b6d5b08a8a1f3a38d3a8533ae92346a453", "0x81809a538cd4addd57ede6b54c00b43fa807fad7", "0xfb4b30e6b0944a1865952fdaac6509de5d39ca72", "0x65f4c69874fc477b166c962a858f5378d706b4f1"]
  says: "its owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xbcc4cc2caaf0587d31b9d54ea5a6dec44ea14dc2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x3c3691b6d5b08a8a1f3a38d3a8533ae92346a453"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x81809a538cd4addd57ede6b54c00b43fa807fad7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xfb4b30e6b0944a1865952fdaac6509de5d39ca72"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x65f4c69874fc477b166c962a858f5378d706b4f1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: count
  call: "0x4297cc867b85b63297c34af4268ced9cafc66f5a"
  fn: "transactionCount()(uint256)"
  is: 107
  says: "orders it has taken so far, so its owners act"
  for: [action, notes]
- id: swap-run
  call: "0x4297cc867b85b63297c34af4268ced9cafc66f5a"
  data: "0xe20056e6000000000000000000000000bcc4cc2caaf0587d31b9d54ea5a6dec44ea14dc2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x4297cc867b85b63297c34af4268ced9cafc66f5a"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x4297cc867b85b63297c34af4268ced9cafc66f5a"
  data: "0xe20056e6000000000000000000000000bcc4cc2caaf0587d31b9d54ea5a6dec44ea14dc2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/4297cc86.tsv"
  says: "its 2,000 validators with 64,011 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/README.md"
  says: "how long the queues for exits and merges were at the block, and how that was read"
  for: [what, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000004297cc867b85b63297c34af4268ced9cafc66f5a00000000000000000000000000000961ef480eb55e80d19ad83579a64c007002c642747400000000000000000000000000000961ef480eb55e80d19ad83579a64c007002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000038b174edfd7e8c1f9613bda913a7c16d73b2ca7df3aaf9411ec8820a744a79930b4411813f08e23a8956ee782b8e5f902c00000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x4297cc867b85b63297c34af4268ced9cafc66f5a":
      stateDiff:
        "0x9d3761e7067e841cbce0bf7fefae4a72c8856216ac0ddb1ccd6c39e3c167e92c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x305c7c01e98b4c0f8afca5a66c63e5e42a0d7078626dc848337690ec255ff395": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6a61e7d033d0edc543b94a377aa27b00196b43736206b9e588a21667e6d4826d": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xcb1168b42ea5508b9e4cf0b575295b36fd87e518c1992bca8eed8a8b536c8e6b": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x4297cc867b85b63297c34af4268ced9cafc66f5ab174edfd7e8c1f9613bda913a7c16d73b2ca7df3aaf9411ec8820a744a79930b4411813f08e23a8956ee782b8e5f902c0000000000000000"
  says: "with three approvals, the wallet orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000004297cc867b85b63297c34af4268ced9cafc66f5a00000000000000000000000000000961ef480eb55e80d19ad83579a64c007002c642747400000000000000000000000000000961ef480eb55e80d19ad83579a64c007002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000038b174edfd7e8c1f9613bda913a7c16d73b2ca7df3aaf9411ec8820a744a79930b4411813f08e23a8956ee782b8e5f902c00000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x4297cc867b85b63297c34af4268ced9cafc66f5a":
      stateDiff:
        "0x9d3761e7067e841cbce0bf7fefae4a72c8856216ac0ddb1ccd6c39e3c167e92c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x305c7c01e98b4c0f8afca5a66c63e5e42a0d7078626dc848337690ec255ff395": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6a61e7d033d0edc543b94a377aa27b00196b43736206b9e588a21667e6d4826d": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "with one approval fewer nothing is passed on"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000004297cc867b85b63297c34af4268ced9cafc66f5a0000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251c64274740000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000060b174edfd7e8c1f9613bda913a7c16d73b2ca7df3aaf9411ec8820a744a79930b4411813f08e23a8956ee782b8e5f902c958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x4297cc867b85b63297c34af4268ced9cafc66f5a":
      stateDiff:
        "0x9d3761e7067e841cbce0bf7fefae4a72c8856216ac0ddb1ccd6c39e3c167e92c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x305c7c01e98b4c0f8afca5a66c63e5e42a0d7078626dc848337690ec255ff395": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6a61e7d033d0edc543b94a377aa27b00196b43736206b9e588a21667e6d4826d": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xcb1168b42ea5508b9e4cf0b575295b36fd87e518c1992bca8eed8a8b536c8e6b": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x4297cc867b85b63297c34af4268ced9cafc66f5ab174edfd7e8c1f9613bda913a7c16d73b2ca7df3aaf9411ec8820a744a79930b4411813f08e23a8956ee782b8e5f902c958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three approvals, the wallet orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000004297cc867b85b63297c34af4268ced9cafc66f5a0000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251c64274740000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000060b174edfd7e8c1f9613bda913a7c16d73b2ca7df3aaf9411ec8820a744a79930b4411813f08e23a8956ee782b8e5f902c958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x4297cc867b85b63297c34af4268ced9cafc66f5a":
      stateDiff:
        "0x9d3761e7067e841cbce0bf7fefae4a72c8856216ac0ddb1ccd6c39e3c167e92c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x305c7c01e98b4c0f8afca5a66c63e5e42a0d7078626dc848337690ec255ff395": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6a61e7d033d0edc543b94a377aa27b00196b43736206b9e588a21667e6d4826d": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "with one approval fewer nothing is passed on"
  for: [evidence-3, notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/wallets.tsv"
  says: "the list of these wallets with how each was tested"
  for: [evidence-3, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 64,064 ETH from two accounts"
  for: [notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f99fd94fc43c3b96f7ece48513d7844dbbae118/validator-withdrawals/who-paid.md"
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

This old multisig wallet is the withdrawal address of validators with 64,011 ETH staked. It obeys three of its five ECDSA keys. A quantum attacker who derives three has the stake merged into his own validators, or exits it to the wallet and takes it, over weeks.

## Evidence

- [This wallet](https://etherscan.io/address/0x4297cc867b85b63297c34af4268ced9cafc66f5a) needs three of its five owners, all ECDSA keys. Each confirms by a transaction from its own account.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/4297cc86.tsv) lists its 2,000 validators with 64,011 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three approvals order both for one validator. With one fewer, neither contract gets a request.

## Reviewer notes

### Mechanism

An owner confirms an order by a transaction from its own account, so whoever derives the key confirms for him. With enough confirmations the wallet makes the call.

The wallet is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the wallet, or merge into another validator (EIP-7251), which may be a stranger's.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 64,011.09 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the wallet holds itself isn't in `value.usd`: $177 at the block. The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs one day more. An accepted request can't be taken back.
- Who paid the stake's deposits: 0x9b900ed2, not an owner, 64,000 ETH; 0xd7a51ef6, not an owner, 64 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else. Where it came from: `0xd7a51ef6` paid `0x9b900ed2` all of its ETH, and got its own from exchanges' accounts in the same weeks.
- The simulation writes the owners' confirmations into the wallet's storage and pays 1 wei with each order. A test account that takes an owner's place sends the order; its own approval doesn't count.

### Questions

- Whose money is it: the owners' own, or that of the accounts the ETH came from? The rating doesn't depend on it.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: `whose` was operator, because an owner sent the deposits. The ETH came from elsewhere, so it is open (#7049).
