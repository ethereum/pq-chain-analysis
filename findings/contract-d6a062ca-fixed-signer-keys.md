---
id: contract-d6a062ca-fixed-signer-keys
format: 2
title: "Two forged keys take this wallet's stake, and its three signers can never change"
status: confirmed
severity: CRITICAL
justification: "Two forged keys take the stake over weeks and the rest at once; the signers were fixed at the start."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: '0xd6a062cae6123c158768a5c444ca0896cc60d6b1'
  name: 
  project:
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x5b9e8728e316bbeb692d22daaab74f6cbf2c4691#code
  proxy_of: '0x5b9e8728e316bbeb692d22daaab74f6cbf2c4691'
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 16583471
  whose: users
  basis: escrow
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: "Merge the stake into validators that pay out to a post-quantum wallet, and move the rest there, before keys can be recovered."
evidence_level: executed
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Accepted as a candidate: every check re-ran ok at block 26,740,000, the 51-byte proxy names 0x5b9e8728 fixed in code, and whose: users fits its deposit-address fan-out."
  claims: "f01f2073328c4f9d3bb06ab6ab52a38e0bafd0fa2adf4e0b5004329d3ffcfb42"
- who: "siriusthemaster:reader, Grok"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed: every check re-ran ok at block 26,740,000, whose: users fits its deposit-address fan-out, no question is open, and the signers are fixed in the 0x5b9e8728 implementation."
  claims: "0427e4c94aa35cfbbcf71bba4f392af3873a24f4be01b6649fd021ccd3986f91"
related: []
checks:
- id: implementation
  bytecode: '0xd6a062cae6123c158768a5c444ca0896cc60d6b1'
  has: 735b9e8728e316bbeb692d22daaab74f6cbf2c46916102c65a03f4
  says: the wallet's 51 bytes hand every call to the code at 0x5b9e8728, whose address is written into them
  for: [proxy_of, upgradeable, what, notes]
- id: whole-code
  code: '0xd6a062cae6123c158768a5c444ca0896cc60d6b1'
  is: contract
  bytes: 51
  says: the wallet has no other code, so nothing can point it elsewhere
  for: [upgradeable, notes]
- id: recover
  source: '0x5b9e8728e316bbeb692d22daaab74f6cbf2c4691'
  file: WalletSimple.sol
  line: 305
  has: return ecrecover(operationHash, v, r, s);
  says: the second signer's approval is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: two
  source: '0x5b9e8728e316bbeb692d22daaab74f6cbf2c4691'
  file: WalletSimple.sol
  line: 252
  has: if (otherSigner == msg.sender) {
  says: it must come from another signer than the sender
  for:
  - what
  - evidence-1
  - notes
- id: fixed
  source: '0x5b9e8728e316bbeb692d22daaab74f6cbf2c4691'
  file: WalletSimple.sol
  line: 137
  has: signers = allowedSigners;
  says: the three signers are set once, when the wallet is created, and no function changes them
  for:
  - what
  - justification
  - action
  - evidence-1
  - notes
- id: signer-1
  call: '0xd6a062cae6123c158768a5c444ca0896cc60d6b1'
  fn: isSigner(address)(bool)
  args:
  - '0x775316197a887b9664b4b8cd78878790ae9cde75'
  is: true
  says: one of the three signers
  for:
  - what
  - notes
- id: signer-1-plain
  code: '0x775316197a887b9664b4b8cd78878790ae9cde75'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: signer-2
  call: '0xd6a062cae6123c158768a5c444ca0896cc60d6b1'
  fn: isSigner(address)(bool)
  args:
  - '0x47044f4aae8031dfe194d172e3d7476835a5f0c4'
  is: true
  says: one of the three signers
  for:
  - what
  - notes
- id: signer-2-plain
  code: '0x47044f4aae8031dfe194d172e3d7476835a5f0c4'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: signer-3
  call: '0xd6a062cae6123c158768a5c444ca0896cc60d6b1'
  fn: isSigner(address)(bool)
  args:
  - '0xddc50252a3080d5028d1c25261f78f023e9117d5'
  is: true
  says: one of the three signers
  for:
  - what
  - notes
- id: signer-3-plain
  code: '0xddc50252a3080d5028d1c25261f78f023e9117d5'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: two-keys
  call: '0xd6a062cae6123c158768a5c444ca0896cc60d6b1'
  data: '0x39125215000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000bebebebebebebebebebebebebebebebebebebebeffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410af3fb1537e5c8424bbb0bbab0a9ccd3058f1f2bb28a04904c9edc2c6840a749038f72f470c168780359691c6fbbb5202b5688015cd0a1c1c91a41291e2973991c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2853dc9ca40d012969e25360cce0d9d326b24a86'
  override:
    '0xd6a062cae6123c158768a5c444ca0896cc60d6b1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563': '0x0000000000000000000000002853dc9ca40d012969e25360cce0d9d326b24a86'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564': '0x0000000000000000000000005cb6f3e6499d1f068b33351d0cae4b68cdf501bf'
  is: '0x39125215000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead908'
  says: 'one test signer key sends and another signs: the wallet runs the call, here one that lets an attacker spend all its WETH'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: one-key
  call: '0xd6a062cae6123c158768a5c444ca0896cc60d6b1'
  data: '0x39125215000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000bebebebebebebebebebebebebebebebebebebebeffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410af3fb1537e5c8424bbb0bbab0a9ccd3058f1f2bb28a04904c9edc2c6840a749038f72f470c168780359691c6fbbb5202b5688015cd0a1c1c91a41291e2973991c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2853dc9ca40d012969e25360cce0d9d326b24a86'
  override:
    '0xd6a062cae6123c158768a5c444ca0896cc60d6b1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563': '0x0000000000000000000000002853dc9ca40d012969e25360cce0d9d326b24a86'
  reverts: true
  says: with one test signer key the same call is refused
  for:
  - evidence-2
  - notes
- id: stake-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  at: 26738500
  says: "the beacon block root that the validator record names"
  for: [what, evidence-3, notes]
- id: stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/cfd76297fe383baaff87c66dc504f8d8e804e668/validator-withdrawals/validators/d6a062ca.tsv"
  says: "its 281 validators with 10,772 ETH, all of which can be ordered out"
  for: [what, evidence-3, justification, notes]
- id: queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/cfd76297fe383baaff87c66dc504f8d8e804e668/validator-withdrawals/README.md"
  says: "how long the queues for exits and merges were at the block, and how that was read"
  for: [what, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000d6a062cae6123c158768a5c444ca0896cc60d6b100000000000000000000000000000961ef480eb55e80d19ad83579a64c0070023912521500000000000000000000000000000961ef480eb55e80d19ad83579a64c007002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000011df800000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000038aca31c6442956053199d823b1726077e51c328f7a4f3b10fbd41d050f4c3d569e8ff220ae48808e2d8411f9eb6a8ebeb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411f7841e818a85dec5e7ded50aea58230e465f641d80c407e7eb09f4fb6f7f5ce22355ad3d722fa119523578f12600bfccc02e0544041e5a7c9a732263d15e7ca1c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xd6a062cae6123c158768a5c444ca0896cc60d6b1":
      stateDiff:
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563": "0x000000000000000000000000fffffffffffffffffffffffffffffffffffffffe"
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564": "0x000000000000000000000000d6384566db99770650a29af546fc883699aecc97"
  reverts: true
  says: "the same order for an exit fails: the exit contract refuses the message this wallet sends"
  for: [what, evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000d6a062cae6123c158768a5c444ca0896cc60d6b10000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251391252150000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000011df800000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000060aca31c6442956053199d823b1726077e51c328f7a4f3b10fbd41d050f4c3d569e8ff220ae48808e2d8411f9eb6a8ebeb958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12000000000000000000000000000000000000000000000000000000000000004116ac62f0be41180c6b2cf5e7e0a8ab33d839e1bdbddba4c18f4fd678f6283ba2009eeec6fe19d5deab2cf396a513cf43c4563a631da414bf7aef5d2e11719cbb1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xd6a062cae6123c158768a5c444ca0896cc60d6b1":
      stateDiff:
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563": "0x000000000000000000000000fffffffffffffffffffffffffffffffffffffffe"
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564": "0x000000000000000000000000d6384566db99770650a29af546fc883699aecc97"
  is: "0xd6a062cae6123c158768a5c444ca0896cc60d6b1aca31c6442956053199d823b1726077e51c328f7a4f3b10fbd41d050f4c3d569e8ff220ae48808e2d8411f9eb6a8ebeb958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "two test keys in signers' places have the wallet order a validator to merge into a stranger's; the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000d6a062cae6123c158768a5c444ca0896cc60d6b10000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251391252150000000000000000000000000000bbddc7ce488642fb579f8b00f3a590007251000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000011df800000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000060aca31c6442956053199d823b1726077e51c328f7a4f3b10fbd41d050f4c3d569e8ff220ae48808e2d8411f9eb6a8ebeb958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12000000000000000000000000000000000000000000000000000000000000004116ac62f0be41180c6b2cf5e7e0a8ab33d839e1bdbddba4c18f4fd678f6283ba2009eeec6fe19d5deab2cf396a513cf43c4563a631da414bf7aef5d2e11719cbb1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xd6a062cae6123c158768a5c444ca0896cc60d6b1":
      stateDiff:
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563": "0x000000000000000000000000fffffffffffffffffffffffffffffffffffffffe"
  reverts: true
  says: "with one key it is refused"
  for: [evidence-3, notes]
- id: payers
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/45cfc89a654c98c78e89f69ee1cedbdf4166f091/money-owners/deposit-addresses.md'
  says: "the wallet made 69,346 deposit addresses; at least 14,465 accounts paid in, at least 1,765 of them were paid too"
  for: [whose, notes]
---

## What happens

This wallet is the withdrawal address of validators with 10,772 ETH staked, and holds $1.4 million. Two of its three ECDSA keys are enough: whoever recovers two takes what it holds at once and merges the stake into his own validators in weeks. Its code can't order an exit, and no key is replaceable.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0x5b9e8728e316bbeb692d22daaab74f6cbf2c4691#code) takes the sender as one signer and recovers the other from an ECDSA signature. Its three signers are set once.
- In a simulation, two test signer keys make [the wallet](https://etherscan.io/address/0xd6a062cae6123c158768a5c444ca0896cc60d6b1) let an attacker spend all its WETH; with one key the call is refused.
- In a simulated call, two test keys have [the wallet](https://etherscan.io/address/0xd6a062cae6123c158768a5c444ca0896cc60d6b1) order the real [merge contract](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) for one of its [281 validators](https://github.com/ethereum/pq-chain-analysis/blob/cfd76297fe383baaff87c66dc504f8d8e804e668/validator-withdrawals/validators/d6a062ca.tsv); one key is refused. The [exit contract](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) takes no order from it.

## Reviewer notes

### Mechanism

sendMultiSig is open to a signer (onlySigner). It hashes the destination, value, data, expiry and sequence number, recovers the second signer from the 65-byte signature, refuses the sender's own, and runs the call. sendMultiSigToken pays tokens the same way.

A signer's account that moves to a post-quantum key inside a smart account can still send, but its approval stays an ECDSA recovery. So the old keys keep working here until the money has left.

The wallet is also the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the wallet, or merge into another validator (EIP-7251), which may be a stranger's. A validator's withdrawal address never changes, so the merge is the only order with which the team can bring the stake to safety from here. This wallet's old code pads the message to a multiple of 32 bytes. The exit contract wants exactly 56 bytes and refuses it; the merge message has 96 and passes. An exit needs the validators' own keys.

### Checks

- `value.usd` is the stake that can be ordered out, 10,772.08 ETH at $1,539.49. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the wallet holds itself isn't in `value.usd`: $1,408,954, in ETH and tokens the tool prices. The same keys take it at once.
- How fast it goes, by the consensus spec: at block 26,738,500 merges had a queue of about 17 days. This stake needs less than a day more. An accepted request can't be taken back.
- eth_getCode at block 26,740,000: 51 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- a small proxy of an older kind (not EIP-1167): it hands each call to 0x5b9e8728e316bbeb692d22daaab74f6cbf2c4691, fixed in its 51 bytes, and can't be upgraded.
- Sourcify for 0x5b9e8728: verified, WalletSimple
- value at block 26,740,000: 95.03 ETH + 14 priced tokens = $1,408,954
- The simulations add two test keys to the signers and clear the wallet's list of used sequence numbers with an override; the wallet runs its real code.
- Whose money: users'. The wallet made 69,346 deposit addresses, at least 14,465 accounts paid into them, and it paid 18,005 accounts, at least 1,765 of them payers. It sent 10,752 ETH of it to staking. How much is the service's own isn't shown.
- Rated CRITICAL by the owner's ruling of 2026-12-29 (#6482): nobody can change the check or the signers, and the signers paying the money out is no fix.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: the validators' stake added, which two keys can order away; the rating stays (#209).
- 2026-12-31: the implementation named, and that it can't be changed (#7037).
- 2026-12-31: whose money it is read from who paid in and was paid, over its whole life (#7037).
