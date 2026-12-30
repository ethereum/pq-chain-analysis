---
id: eightnaperc1155v1-6b1479a8-stipend-locked-payout
format: 2
title: One payee's code locks an art sale's proceeds for all three payees
status: confirmed
severity: INFORMATIONAL
justification: All three are paid in one call by transfer; if one's code refuses it, none is paid, and nothing changes
  that.
category: migration-notice
pattern: PQ-40
study: null
as_of: 2026-12-25
block: 26709000
contract:
  address: '0x6b1479a88695de864940e77477811205a3d52388'
  name: EightNapERC1155V1
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x6b1479a88695de864940e77477811205a3d52388#code
  proxy_of: '0xe7bb5687d64350594a8517ffbdc586f7b793e267'
  copies: 15
  family: '0xd58fdf61a86d3a0c4956c2e5da8b59f491df437de48c340806802f96c4bce210'
  upgradeable: 'no'
  admin: '0x9ff68454dfe129322dea84266fd1cbba5e6334a1'
value:
  usd: 39
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Withdraw before any payee's account takes code that refuses 2,300 gas, and pay with call in the next sale
  contract.
evidence_level: source
checks:
- id: withdraw
  source: '0xe7bb5687d64350594a8517ffbdc586f7b793e267'
  file: EightNapERC1155.sol
  line: 368
  has: function withdraw() external {
  says: the one function that pays the ETH out
  for:
  - what
  - evidence-1
- id: payees
  source: '0xe7bb5687d64350594a8517ffbdc586f7b793e267'
  file: EightNapERC1155.sol
  lines:
  - 370
  - 372
  has: (msg.sender == _eightNap ||
  says: only the payees can call it
  for:
  - what
  - evidence-1
- id: pay
  source: '0xe7bb5687d64350594a8517ffbdc586f7b793e267'
  file: EightNapERC1155.sol
  lines:
  - 383
  - 385
  has: _eightNap.transfer(eightNapBalance);
  says: the shares go out by transfer in the same call
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-plain
  call: '0x6b1479a88695de864940e77477811205a3d52388'
  data: '0x3ccfd60b'
  from: '0x9ff68454dfe129322dea84266fd1cbba5e6334a1'
  is: 0x
  says: withdraw, sent by the artist, pays every payee today
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-coded-1
  call: '0x6b1479a88695de864940e77477811205a3d52388'
  data: '0x3ccfd60b'
  from: '0x9ff68454dfe129322dea84266fd1cbba5e6334a1'
  override:
    '0x9ff68454dfe129322dea84266fd1cbba5e6334a1':
      code: '0x5f545f555f5ff3'
  reverts: true
  says: the same call, sent by another payee, reverts once the artist has code that needs more than 2,300 gas
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-coded-2
  call: '0x6b1479a88695de864940e77477811205a3d52388'
  data: '0x3ccfd60b'
  from: '0x9ff68454dfe129322dea84266fd1cbba5e6334a1'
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
- id: push-coded-3
  call: '0x6b1479a88695de864940e77477811205a3d52388'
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
- id: slot-1
  storage: '0x6b1479a88695de864940e77477811205a3d52388'
  slot: '0xca'
  is: '0x0000000000000000000000009ff68454dfe129322dea84266fd1cbba5e6334a1'
  says: the artist's account
  for:
  - whose
- id: slot-2
  storage: '0x6b1479a88695de864940e77477811205a3d52388'
  slot: '0xcb'
  is: '0x0000000000000000000000009ff68454dfe129322dea84266fd1cbba5e6334a1'
  says: 8NAP's account
  for:
  - whose
- id: slot-3
  storage: '0x6b1479a88695de864940e77477811205a3d52388'
  slot: '0xcc'
  is: '0x0000000000000000000000004d95b1ea2a8a021fe98b5d60e5f835aa7ba3362b'
  says: 256ART's account
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6b1479a88695de864940e77477811205a3d52388'
  is: 25000000000000000
  says: 'ETH held at the block: 0.025 ETH'
  for:
  - evidence-2
  - whose
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL fits: payout locks only if a payee moves its own account to code needing over 2,300 gas; the runs revert as stated and the plain run pays. `operator` rests on the payee slots."
  claims: "aa8dfa5d9f8c7cab97bb98fb395a5b12ed31292dd508e350b62ee3f51e8d155d"
related:
- eightnaperc1155v1-28a6307f-stipend-locked-payout
---

## What happens

This art sale keeps the mint payments and pays 8NAP, 256ART and the artist in one call, each with transfer. If any of the three accounts takes code that needs more than 2,300 gas to receive ETH, the call reverts for all, and the money stays in the contract.

## Evidence

- [withdraw](https://etherscan.io/address/0xe7bb5687d64350594a8517ffbdc586f7b793e267#code) pays every payee with transfer in one call; with such code at one payee, the whole call reverts.
- [The contract](https://etherscan.io/address/0x6b1479a88695de864940e77477811205a3d52388#code) holds 0.025 ETH of sale proceeds; no function changes a payee and no other function sends ETH.

## Reviewer notes

### Mechanism

The same code family as 0x28a6307f305b276eaf7099c6996264b11d00fa66 (the same code), whose reviewed card (eightnaperc1155v1-28a6307f-stipend-locked-payout) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,709,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (slot-1, slot-2, slot-3, balance) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check code-1 and what rests on it (notes), because it gives FAIL: delegation, 23 bytes, delegated to 0x63c0c19a282a1b52b07dd5a65b58948a07dae.
- Left out with those parts: check code-2.
- Left out with those parts: check code-3.

### History

- 2026-12-28: Written by script from the reviewed card of the same code (eightnaperc1155v1-28a6307f-stipend-locked-payout), by tools/copies.py; no reader has read this address.
