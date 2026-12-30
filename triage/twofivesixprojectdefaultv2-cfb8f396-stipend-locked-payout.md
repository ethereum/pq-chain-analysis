---
id: twofivesixprojectdefaultv2-cfb8f396-stipend-locked-payout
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
  address: '0xcfb8f39609acb0e26397a640387e37d9e1ede736'
  name: TwoFiveSixProjectDefaultV2
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xcfb8f39609acb0e26397a640387e37d9e1ede736#code
  proxy_of: '0x3c3a6ae1cc64cc514d554856d34c7f86c244abc8'
  copies: 31
  family: '0xfd8403552268d6d995b9c08e303043536e4a96b855e6d5181a3eff3f9c40462f'
  upgradeable: 'no'
  admin: '0x9bdce45a073e42b157b808e9b5a97f0e467889fb'
value:
  usd: 7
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
  call: '0xcfb8f39609acb0e26397a640387e37d9e1ede736'
  data: '0x3ccfd60b'
  from: '0x9bdce45a073e42b157b808e9b5a97f0e467889fb'
  is: 0x
  says: withdraw, sent by the artist, pays every payee today
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-coded-1
  call: '0xcfb8f39609acb0e26397a640387e37d9e1ede736'
  data: '0x3ccfd60b'
  from: '0x4c1eafcbb3394044009012736293e00cec6e67e2'
  override:
    '0x9bdce45a073e42b157b808e9b5a97f0e467889fb':
      code: '0x5f545f555f5ff3'
  reverts: true
  says: the same call, sent by another payee, reverts once the artist has code that needs more than 2,300 gas
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-coded-2
  call: '0xcfb8f39609acb0e26397a640387e37d9e1ede736'
  data: '0x3ccfd60b'
  from: '0x9bdce45a073e42b157b808e9b5a97f0e467889fb'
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
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcfb8f39609acb0e26397a640387e37d9e1ede736'
  is: 4200000000000000
  says: 'ETH held at the block: 0.0042 ETH'
  for:
  - evidence-2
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
- [The contract](https://etherscan.io/address/0xcfb8f39609acb0e26397a640387e37d9e1ede736#code) holds 0.0042 ETH of sale proceeds; the owner has no setter for the platform's account, and no other function sends that ETH.

## Reviewer notes

### Mechanism

The same code family as 0xf89c950bb25f9a0f0c8a9c9ae2dd8ca6d745464d (the same code), whose reviewed card (twofivesixprojectdefaultv2-f89c950b-stipend-locked-payout) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,709,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (balance) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check code-1 and what rests on it (notes), because it gives FAIL: delegation, 23 bytes, delegated to 0x63c0c19a282a1b52b07dd5a65b58948a07dae.
- Whose money it is was judged from this address: `payees`, `pay`.
- Left out with those parts: check code-2.
- Left out with those parts: check slot-1.
- Left out with those parts: check slot-2.

### History

- 2026-12-28: Written by script from the reviewed card of the same code (twofivesixprojectdefaultv2-f89c950b-stipend-locked-payout), by tools/copies.py; no reader has read this address.
- 2026-12-30: a note said whose was left out, though it is filled in; it now names the checks (#209).
