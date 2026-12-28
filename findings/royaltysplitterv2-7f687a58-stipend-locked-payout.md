---
id: royaltysplitterv2-7f687a58-stipend-locked-payout
format: 2
title: "One payee's code locks both payees' royalties in a splitter"
status: confirmed
severity: INFORMATIONAL
justification: "Both payees are paid in one call by transfer; if one's code refuses it, neither is paid, and nothing changes that."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-25
block: 26709000
contract:
  address: "0x7f687a5892bbdfa941b9f3631ebaed11691e0763"
  name: "RoyaltySplitterV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7f687a5892bbdfa941b9f3631ebaed11691e0763#code
  proxy_of: "0x56f0b458d3d524f9ae792463cb0c1349d15db297"
  copies: 39
  family: '0x28f677481b07c38fa00be13cdf717266e94940ff1ce58e4f1fbeeb615da0d17d'
  upgradeable: "no"
  admin:
value:
  usd: 27
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Withdraw before either payee's account takes code that refuses 2,300 gas, then point the royalties at a new splitter."
evidence_level: source
checks:
- id: withdraw
  source: "0x56f0b458d3d524f9ae792463cb0c1349d15db297"
  file: RoyaltySplitter.sol
  line: 49
  has: "function withdraw() public {"
  says: "the one function that pays the ETH out"
  for: [what, evidence-1]
- id: payees
  source: "0x56f0b458d3d524f9ae792463cb0c1349d15db297"
  file: RoyaltySplitter.sol
  line: 51
  has: "(msg.sender == receivers[0] || msg.sender == receivers[1]),"
  says: "only the payees can call it"
  for: [what, evidence-1, notes]
- id: pay
  source: "0x56f0b458d3d524f9ae792463cb0c1349d15db297"
  file: RoyaltySplitter.sol
  line: 60
  has: "receivers[i].transfer(payment);"
  says: "the shares go out by transfer in the same call"
  for: [what, evidence-1, justification, action]
- id: pay-rest
  source: "0x56f0b458d3d524f9ae792463cb0c1349d15db297"
  file: RoyaltySplitter.sol
  line: 67
  has: "receivers[0].transfer(remainingBalance);"
  says: "the rest goes out by transfer in the same call"
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: "0x7f687a5892bbdfa941b9f3631ebaed11691e0763"
  data: "0x3ccfd60b"
  from: "0xbd58f63fddf98e19be4656b027639bcb4b80978e"
  is: "0x"
  says: "withdraw, sent by the first payee, pays every payee today"
  for: [what, evidence-1, justification, action]
- id: push-coded-1
  call: "0x7f687a5892bbdfa941b9f3631ebaed11691e0763"
  data: "0x3ccfd60b"
  from: "0x4c1eafcbb3394044009012736293e00cec6e67e2"
  override:
    "0xbd58f63fddf98e19be4656b027639bcb4b80978e":
      code: "0x5f545f555f5ff3"
  reverts: true
  says: "the same call, sent by another payee, reverts once the first payee has code that needs more than 2,300 gas"
  for: [what, evidence-1, justification, action]
- id: push-coded-2
  call: "0x7f687a5892bbdfa941b9f3631ebaed11691e0763"
  data: "0x3ccfd60b"
  from: "0xbd58f63fddf98e19be4656b027639bcb4b80978e"
  override:
    "0x4c1eafcbb3394044009012736293e00cec6e67e2":
      code: "0x5f545f555f5ff3"
  reverts: true
  says: "the same call, sent by another payee, reverts once 256ART has code that needs more than 2,300 gas"
  for: [what, evidence-1, justification, action]
- id: code-1
  code: "0xbd58f63fddf98e19be4656b027639bcb4b80978e"
  is: empty
  says: "the first payee has no code at the block"
  for: [notes]
- id: code-2
  code: "0x4c1eafcbb3394044009012736293e00cec6e67e2"
  is: empty
  says: "256ART has no code at the block"
  for: [notes]
- id: slot-1
  storage: "0x7f687a5892bbdfa941b9f3631ebaed11691e0763"
  slot: "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563"
  is: "0x000000000000000000000000bd58f63fddf98e19be4656b027639bcb4b80978e"
  says: "the first payee"
  for: [notes, whose]
- id: slot-2
  storage: "0x7f687a5892bbdfa941b9f3631ebaed11691e0763"
  slot: "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564"
  is: "0x0000000000000000000000004c1eafcbb3394044009012736293e00cec6e67e2"
  says: "the second payee, 256ART's account"
  for: [notes, whose]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x7f687a5892bbdfa941b9f3631ebaed11691e0763"]
  is: 16739900000000000
  says: "the contract holds 0.01674 ETH"
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aefd-24bb-742e-b229-c0e28fca3e4d, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (49-67) pays receivers by transfer in one call; push-coded-1/2 revert with code at either receiver; no owner, withdrawToken moves only ERC-20s"
  claims: "79ea305d961596743044965be5b397b4dc43ecb3ae17dc1e2e8c94d624696f6b"
related: []
---

## What happens

This splitter collects an NFT project's royalties and pays its two payees in one call, each with transfer. If either payee's account takes code that needs more than 2,300 gas to receive ETH, the call reverts for both, and the royalties stay in the contract.

## Evidence

- [withdraw](https://etherscan.io/address/0x56f0b458d3d524f9ae792463cb0c1349d15db297#code) pays every payee with transfer in one call; with such code at one payee, the whole call reverts.
- [The contract](https://etherscan.io/address/0x7f687a5892bbdfa941b9f3631ebaed11691e0763#code) holds 0.0167 ETH; it has no owner, no function changes a payee, and no other function sends ETH.

## Reviewer notes

### Mechanism

withdraw() (line 49) takes the first two payees as senders (51). It pays every payee after the first its share (60) and the rest to the first (67), each with transfer, so one failure reverts all of it. The payees are fixed when the contract is set up and have no setter. withdrawToken moves ERC-20 tokens only.

Whose money: an NFT project's royalties, so `whose` is operator. Payees: the first payee (0xbd58f63f); 256ART (0x4c1eafcb).

### Checks

- eth_getCode at block 26,709,000: 45 bytes
- EIP-1167 clone of 0x56f0b458d3d524f9ae792463cb0c1349d15db297 (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,709,000: no answer
- Etherscan for 0x7f687a5892bbdfa941b9f3631ebaed11691e0763: verified, name RoyaltySplitterV2
- Sourcify for 0x56f0b458d3d524f9ae792463cb0c1349d15db297: verified, name RoyaltySplitterV2
- value at block 26,709,000: 0.02 ETH + 1 priced token = $27
- Executed as read-only calls at the block: withdraw succeeds and reverts with code that writes storage at any one payee, whoever sends it.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40 (#4338, ruling 2 of 2026-12-22): the first scan's payout search missed code compiled this way.
- 2026-12-25: confirmed (#5440): withdraw re-run at the block, plain (it pays) and with storage-writing code at each payee in turn (it reverts for both). No owner, and withdrawToken moves only ERC-20s. INFORMATIONAL: PQ-40 under ruling 2 of #4338 and R3.
