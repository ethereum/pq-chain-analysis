---
id: twofivesixprojectdefaultv2-841b883e-stipend-locked-payout
format: 2
title: One payee's code locks an art sale's proceeds for artist and platform
status: candidate
severity: INFORMATIONAL
justification: Artist and platform are paid in one call by transfer; if the platform's code refuses it, the artist
  is not paid either.
category: migration-notice
pattern: PQ-40
study: null
as_of: 2026-12-25
block: 26709000
contract:
  address: '0x841b883e0967a447a55c210571a8edf954e99e8a'
  name: TwoFiveSixProjectDefaultV2
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x841b883e0967a447a55c210571a8edf954e99e8a#code
  proxy_of: '0x3c3a6ae1cc64cc514d554856d34c7f86c244abc8'
  copies: 31
  family: '0xfd8403552268d6d995b9c08e303043536e4a96b855e6d5181a3eff3f9c40462f'
  upgradeable: 'no'
  admin: '0x6f95f5eb03496765742b3dbeabd885d605946af0'
value:
  usd: 11
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Withdraw before either payee's account takes code that refuses 2,300 gas, and pay with call in the next
  sale contract.
evidence_level: source
checks:
- id: withdraw
  source: '0x3c3a6ae1cc64cc514d554856d34c7f86c244abc8'
  file: TwoFiveSixProjectDefault.sol
  line: 337
  has: function withdraw() public {
  says: the one function that pays the ETH out
  for:
  - what
  - evidence-1
- id: payees
  source: '0x3c3a6ae1cc64cc514d554856d34c7f86c244abc8'
  file: TwoFiveSixProjectDefault.sol
  lines:
  - 339
  - 340
  has: msg.sender != project.receivers[0] &&
  says: only the payees can call it
  for:
  - whose
  - what
  - evidence-1
  - notes
- id: pay
  source: '0x3c3a6ae1cc64cc514d554856d34c7f86c244abc8'
  file: TwoFiveSixProjectDefault.sol
  line: 390
  has: project.receivers[i].transfer(payment);
  says: the shares go out by transfer in the same call
  for:
  - whose
  - what
  - evidence-1
  - justification
  - action
- id: pay-rest
  source: '0x3c3a6ae1cc64cc514d554856d34c7f86c244abc8'
  file: TwoFiveSixProjectDefault.sol
  line: 397
  has: payable(owner()).transfer(remainingBalance);
  says: the rest goes out by transfer in the same call
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-plain
  call: '0x841b883e0967a447a55c210571a8edf954e99e8a'
  data: '0x3ccfd60b'
  from: '0x6f95f5eb03496765742b3dbeabd885d605946af0'
  is: 0x
  says: withdraw, sent by the artist, pays every payee today
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-coded-1
  call: '0x841b883e0967a447a55c210571a8edf954e99e8a'
  data: '0x3ccfd60b'
  from: '0x4c1eafcbb3394044009012736293e00cec6e67e2'
  override:
    '0x6f95f5eb03496765742b3dbeabd885d605946af0':
      code: '0x5f545f555f5ff3'
  reverts: true
  says: the same call, sent by another payee, reverts once the artist has code that needs more than 2,300 gas
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-coded-2
  call: '0x841b883e0967a447a55c210571a8edf954e99e8a'
  data: '0x3ccfd60b'
  from: '0x6f95f5eb03496765742b3dbeabd885d605946af0'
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
  code: '0x6f95f5eb03496765742b3dbeabd885d605946af0'
  is: empty
  says: the artist has no code at the block
  for:
  - notes
- id: code-2
  code: '0x4c1eafcbb3394044009012736293e00cec6e67e2'
  is: empty
  says: 256ART has no code at the block
  for:
  - notes
- id: slot-1
  storage: '0x841b883e0967a447a55c210571a8edf954e99e8a'
  slot: '0xc03004e3ce0784bf68186394306849f9b7b1200073105cd9aeb554a1802b58fd'
  is: '0x0000000000000000000000006f95f5eb03496765742b3dbeabd885d605946af0'
  says: the first receiver is the artist
  for:
  - notes
- id: slot-2
  storage: '0x841b883e0967a447a55c210571a8edf954e99e8a'
  slot: '0xc03004e3ce0784bf68186394306849f9b7b1200073105cd9aeb554a1802b58fe'
  is: '0x0000000000000000000000004c1eafcbb3394044009012736293e00cec6e67e2'
  says: the second receiver is 256ART's account
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x841b883e0967a447a55c210571a8edf954e99e8a'
  is: 6900000000000000
  says: 'ETH held at the block: 0.0069 ETH'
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
- twofivesixprojectdefaultv2-f89c950b-stipend-locked-payout
---

## What happens

This art sale keeps the mint payments and pays the platform 256ART and the artist in one call, each with transfer. If the platform's account takes code that needs more than 2,300 gas to receive ETH, the call reverts for both, and the artist's share stays in the contract.

## Evidence

- [withdraw](https://etherscan.io/address/0x3c3a6ae1cc64cc514d554856d34c7f86c244abc8#code) pays every payee with transfer in one call; with such code at one payee, the whole call reverts.
- [The contract](https://etherscan.io/address/0x841b883e0967a447a55c210571a8edf954e99e8a#code) holds 0.0069 ETH of sale proceeds; the owner has no setter for the platform's account, and no other function sends that ETH.

## Reviewer notes

### Mechanism

The same code family as 0xf89c950bb25f9a0f0c8a9c9ae2dd8ca6d745464d (the same code), whose reviewed card (twofivesixprojectdefaultv2-f89c950b-stipend-locked-payout) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,709,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (slot-1, slot-2, balance) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Whose money it is was judged from this address: `payees`, `pay`.

### History

- 2026-12-28: Written by script from the reviewed card of the same code (twofivesixprojectdefaultv2-f89c950b-stipend-locked-payout), by tools/copies.py; no reader has read this address.
- 2026-12-30: a note said whose was left out, though it is filled in; it now names the checks (#209).
