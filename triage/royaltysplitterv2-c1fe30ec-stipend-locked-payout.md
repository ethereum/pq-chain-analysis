---
id: royaltysplitterv2-c1fe30ec-stipend-locked-payout
format: 2
title: One payee's code locks both payees' royalties in a splitter
status: candidate
severity: INFORMATIONAL
justification: Both payees are paid in one call by transfer; if one's code refuses it, neither is paid, and nothing
  changes that.
category: migration-notice
pattern: PQ-40
study: null
as_of: 2026-12-25
block: 26709000
contract:
  address: '0xc1fe30ec7386002fd6853ce70f05b8c0c450dcda'
  name: RoyaltySplitterV2
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xc1fe30ec7386002fd6853ce70f05b8c0c450dcda#code
  proxy_of: '0x56f0b458d3d524f9ae792463cb0c1349d15db297'
  copies: 39
  family: '0x28f677481b07c38fa00be13cdf717266e94940ff1ce58e4f1fbeeb615da0d17d'
  upgradeable: 'no'
  admin: null
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Withdraw before either payee's account takes code that refuses 2,300 gas, then point the royalties at a
  new splitter.
evidence_level: source
checks:
- id: withdraw
  source: '0x56f0b458d3d524f9ae792463cb0c1349d15db297'
  file: RoyaltySplitter.sol
  line: 49
  has: function withdraw() public {
  says: the one function that pays the ETH out
  for:
  - what
  - evidence-1
- id: payees
  source: '0x56f0b458d3d524f9ae792463cb0c1349d15db297'
  file: RoyaltySplitter.sol
  line: 51
  has: (msg.sender == receivers[0] || msg.sender == receivers[1]),
  says: only the payees can call it
  for:
  - whose
  - what
  - evidence-1
  - notes
- id: pay
  source: '0x56f0b458d3d524f9ae792463cb0c1349d15db297'
  file: RoyaltySplitter.sol
  line: 60
  has: receivers[i].transfer(payment);
  says: the shares go out by transfer in the same call
  for:
  - whose
  - what
  - evidence-1
  - justification
  - action
- id: pay-rest
  source: '0x56f0b458d3d524f9ae792463cb0c1349d15db297'
  file: RoyaltySplitter.sol
  line: 67
  has: receivers[0].transfer(remainingBalance);
  says: the rest goes out by transfer in the same call
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-plain
  call: '0xc1fe30ec7386002fd6853ce70f05b8c0c450dcda'
  data: '0x3ccfd60b'
  from: '0xc522f69ca20cba1d6ea3da33da3181adbf149aff'
  is: 0x
  says: withdraw, sent by the first payee, pays every payee today
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-coded-1
  call: '0xc1fe30ec7386002fd6853ce70f05b8c0c450dcda'
  data: '0x3ccfd60b'
  from: '0x4c1eafcbb3394044009012736293e00cec6e67e2'
  override:
    '0xc522f69ca20cba1d6ea3da33da3181adbf149aff':
      code: '0x5f545f555f5ff3'
  reverts: true
  says: the same call, sent by another payee, reverts once the first payee has code that needs more than 2,300 gas
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-coded-2
  call: '0xc1fe30ec7386002fd6853ce70f05b8c0c450dcda'
  data: '0x3ccfd60b'
  from: '0xc522f69ca20cba1d6ea3da33da3181adbf149aff'
  override:
    '0x4c1eafcbb3394044009012736293e00cec6e67e2':
      code: '0x5f545f555f5ff3'
  reverts: true
  says: the same call, sent by another payee, reverts once 256ART has code that needs more than 2,300 gas
  for:
  - what
  - evidence-1
  - justification
  - action
- id: code-1
  code: '0xc522f69ca20cba1d6ea3da33da3181adbf149aff'
  is: empty
  says: the first payee has no code at the block
  for:
  - notes
- id: code-2
  code: '0x4c1eafcbb3394044009012736293e00cec6e67e2'
  is: empty
  says: 256ART has no code at the block
  for:
  - notes
- id: slot-1
  storage: '0xc1fe30ec7386002fd6853ce70f05b8c0c450dcda'
  slot: '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563'
  is: '0x000000000000000000000000c522f69ca20cba1d6ea3da33da3181adbf149aff'
  says: the first payee
  for:
  - notes
- id: slot-2
  storage: '0xc1fe30ec7386002fd6853ce70f05b8c0c450dcda'
  slot: '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564'
  is: '0x0000000000000000000000004c1eafcbb3394044009012736293e00cec6e67e2'
  says: the second payee, 256ART's account
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc1fe30ec7386002fd6853ce70f05b8c0c450dcda'
  is: 275000000000000
  says: 'ETH held at the block: 0.000275 ETH'
  for:
  - evidence-2
  - notes
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related:
- royaltysplitterv2-7f687a58-stipend-locked-payout
---

## What happens

This splitter collects an NFT project's royalties and pays its two payees in one call, each with transfer. If either payee's account takes code that needs more than 2,300 gas to receive ETH, the call reverts for both, and the royalties stay in the contract.

## Evidence

- [withdraw](https://etherscan.io/address/0x56f0b458d3d524f9ae792463cb0c1349d15db297#code) pays every payee with transfer in one call; with such code at one payee, the whole call reverts.
- [The contract](https://etherscan.io/address/0xc1fe30ec7386002fd6853ce70f05b8c0c450dcda#code) holds 0.000275 ETH; it has no owner, no function changes a payee, and no other function sends ETH.

## Reviewer notes

### Mechanism

The same code family as 0x7f687a5892bbdfa941b9f3631ebaed11691e0763 (the same code), whose reviewed card (royaltysplitterv2-7f687a58-stipend-locked-payout) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,709,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (slot-1, slot-2, balance) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Whose money it is was judged from this address: `payees`, `pay`.

### History

- 2026-12-28: Written by script from the reviewed card of the same code (royaltysplitterv2-7f687a58-stipend-locked-payout), by tools/copies.py; no reader has read this address.
- 2026-12-30: a note said whose was left out, though it is filled in; it now names the checks (#209).
