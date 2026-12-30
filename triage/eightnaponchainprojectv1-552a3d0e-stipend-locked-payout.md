---
id: eightnaponchainprojectv1-552a3d0e-stipend-locked-payout
format: 2
title: One payee's code locks an NFT sale's proceeds for both teams
status: candidate
severity: INFORMATIONAL
justification: Both teams are paid in one call by transfer; if one's code refuses it, neither is paid, and nothing
  changes that.
category: migration-notice
pattern: PQ-40
study: null
as_of: 2026-12-25
block: 26709000
contract:
  address: '0x552a3d0ec3a0dd400d39e64c01f8675151fad618'
  name: EightNapOnChainProjectV1
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x552a3d0ec3a0dd400d39e64c01f8675151fad618#code
  proxy_of: '0x7c47f8cc97dde2b2dd91171682fc1ab9e48323a1'
  copies: 2
  family: '0xd4e611344175274d945ccced8f235642224fcaa541ae8576aa81478470bd20b5'
  upgradeable: 'no'
  admin: '0x9ff68454dfe129322dea84266fd1cbba5e6334a1'
value:
  usd: 31
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Withdraw before either team's account takes code that refuses 2,300 gas, and pay with call in the next sale
  contract.
evidence_level: source
checks:
- id: withdraw
  source: '0x7c47f8cc97dde2b2dd91171682fc1ab9e48323a1'
  file: EightNapOnChainProject.sol
  line: 500
  has: function withdraw() public {
  says: the one function that pays the ETH out
  for:
  - what
  - evidence-1
- id: payees
  source: '0x7c47f8cc97dde2b2dd91171682fc1ab9e48323a1'
  file: EightNapOnChainProject.sol
  lines:
  - 502
  - 504
  has: (msg.sender == project.eightNap ||
  says: only the payees can call it
  for:
  - whose
  - what
  - evidence-1
- id: pay
  source: '0x7c47f8cc97dde2b2dd91171682fc1ab9e48323a1'
  file: EightNapOnChainProject.sol
  lines:
  - 517
  - 519
  has: project.eightNap.transfer(eightNapBalance);
  says: the shares go out by transfer in the same call
  for:
  - whose
  - what
  - evidence-1
  - justification
  - action
- id: push-plain
  call: '0x552a3d0ec3a0dd400d39e64c01f8675151fad618'
  data: '0x3ccfd60b'
  from: '0x9ff68454dfe129322dea84266fd1cbba5e6334a1'
  is: 0x
  says: withdraw, sent by 8NAP, pays every payee today
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-coded-1
  call: '0x552a3d0ec3a0dd400d39e64c01f8675151fad618'
  data: '0x3ccfd60b'
  from: '0x4d95b1ea2a8a021fe98b5d60e5f835aa7ba3362b'
  override:
    '0x9ff68454dfe129322dea84266fd1cbba5e6334a1':
      code: '0x5f545f555f5ff3'
  reverts: true
  says: the same call, sent by another payee, reverts once 8NAP has code that needs more than 2,300 gas
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-coded-2
  call: '0x552a3d0ec3a0dd400d39e64c01f8675151fad618'
  data: '0x3ccfd60b'
  from: '0x9ff68454dfe129322dea84266fd1cbba5e6334a1'
  override:
    '0x4d95b1ea2a8a021fe98b5d60e5f835aa7ba3362b':
      code: '0x5f545f555f5ff3'
  reverts: true
  says: the same call, sent by another payee, reverts once 256ART has code that needs more than 2,300 gas
  for:
  - what
  - evidence-1
  - justification
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x552a3d0ec3a0dd400d39e64c01f8675151fad618'
  is: 20000000000000000
  says: 'ETH held at the block: 0.02 ETH'
  for:
  - evidence-2
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related:
- eightnaponchainprojectv1-73d9ac8d-stipend-locked-payout
---

## What happens

This NFT sale keeps the mint payments and pays 8NAP and 256ART their shares in one call, each with transfer. If either team's account takes code that needs more than 2,300 gas to receive ETH, the call reverts for both, and the money stays in the contract.

## Evidence

- [withdraw](https://etherscan.io/address/0x7c47f8cc97dde2b2dd91171682fc1ab9e48323a1#code) pays every payee with transfer in one call; with such code at one payee, the whole call reverts.
- [The contract](https://etherscan.io/address/0x552a3d0ec3a0dd400d39e64c01f8675151fad618#code) holds 0.02 ETH, all of it sale proceeds; no function changes a payee and no other function sends that ETH.

## Reviewer notes

### Mechanism

The same code family as 0x73d9ac8dd051597788b76606011bef8941aa24e8 (the same code), whose reviewed card (eightnaponchainprojectv1-73d9ac8d-stipend-locked-payout) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,709,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (balance) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check slot-1 and what rests on it (notes, whose), because it gives FAIL: 0x00000000000000000000000000000000000000000000000000470de4df820000.
- Left out here: check slot-3 and what rests on it (notes, whose), because it gives FAIL: 0x00000151800000006b28b9589ff68454dfe129322dea84266fd1cbba5e6334a1.
- Left out here: check slot-4 and what rests on it (notes, whose), because it gives FAIL: 0x0000000000038d7ea4c680004d95b1ea2a8a021fe98b5d60e5f835aa7ba3362b.
- Whose money it is was judged from this address: `payees`, `pay`.
- Left out with those parts: check code-1.
- Left out with those parts: check code-2.
- Left out with those parts: check slot-2.

### History

- 2026-12-28: Written by script from the reviewed card of the same code (eightnaponchainprojectv1-73d9ac8d-stipend-locked-payout), by tools/copies.py; no reader has read this address.
- 2026-12-30: a note said whose was left out, though it is filled in; it now names the checks (#209).
