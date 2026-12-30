---
id: royaltysplitter-2227bb6e-stipend-locked-payout
format: 2
title: One payee's code locks both teams' royalties in a splitter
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
  address: '0x2227bb6ed020300d0966c93381ee0b4d89b2aecf'
  name: RoyaltySplitter
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x2227bb6ed020300d0966c93381ee0b4d89b2aecf#code
  proxy_of: '0xf2887490c01300c31a98c91ca00ed95db515f83d'
  copies: 25
  family: '0x964df36796a6eedc59a09873e794936f6bbbc8cbdbb380918333c604ed857b4e'
  upgradeable: 'no'
  admin: null
value:
  usd: 22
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
  source: '0xf2887490c01300c31a98c91ca00ed95db515f83d'
  file: RoyaltySplitter.sol
  line: 40
  has: function withdraw() public {
  says: the one function that pays the ETH out
  for:
  - what
  - evidence-1
- id: payees
  source: '0xf2887490c01300c31a98c91ca00ed95db515f83d'
  file: RoyaltySplitter.sol
  lines:
  - 42
  - 44
  has: (msg.sender == eightNap ||
  says: only the payees can call it
  for:
  - whose
  - what
  - evidence-1
  - notes
- id: pay
  source: '0xf2887490c01300c31a98c91ca00ed95db515f83d'
  file: RoyaltySplitter.sol
  lines:
  - 53
  - 55
  has: eightNap.transfer(eightNapBalance);
  says: the shares go out by transfer in the same call
  for:
  - whose
  - what
  - evidence-1
  - justification
  - action
- id: push-plain
  call: '0x2227bb6ed020300d0966c93381ee0b4d89b2aecf'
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
  call: '0x2227bb6ed020300d0966c93381ee0b4d89b2aecf'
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
  call: '0x2227bb6ed020300d0966c93381ee0b4d89b2aecf'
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
- id: code-1
  code: '0x9ff68454dfe129322dea84266fd1cbba5e6334a1'
  is: delegation
  says: 8NAP has an EIP-7702 delegation at the block
  for:
  - notes
- id: code-2
  code: '0x4d95b1ea2a8a021fe98b5d60e5f835aa7ba3362b'
  is: empty
  says: 256ART has no code at the block
  for:
  - notes
- id: slot-1
  storage: '0x2227bb6ed020300d0966c93381ee0b4d89b2aecf'
  slot: '0x0'
  is: '0x000000000000000000009ff68454dfe129322dea84266fd1cbba5e6334a10001'
  says: the first payee is 8NAP's account
  for:
  - notes
- id: slot-2
  storage: '0x2227bb6ed020300d0966c93381ee0b4d89b2aecf'
  slot: '0x1'
  is: '0x4d95b1ea2a8a021fe98b5d60e5f835aa7ba3362b0000000000000000000007d0'
  says: 256ART's account
  for:
  - notes
- id: slot-3
  storage: '0x2227bb6ed020300d0966c93381ee0b4d89b2aecf'
  slot: '0x2'
  is: '0x9ff68454dfe129322dea84266fd1cbba5e6334a10000000000000000000001f4'
  says: the artist is 8NAP's account
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2227bb6ed020300d0966c93381ee0b4d89b2aecf'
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
- royaltysplitter-fbe7d92c-stipend-locked-payout
---

## What happens

This splitter collects an NFT project's royalties and pays 8NAP and 256ART in one call, each with transfer. If either team's account takes code that needs more than 2,300 gas to receive ETH, the call reverts for both, and the royalties stay in the contract.

## Evidence

- [withdraw](https://etherscan.io/address/0xf2887490c01300c31a98c91ca00ed95db515f83d#code) pays every payee with transfer in one call; with such code at one payee, the whole call reverts.
- [The contract](https://etherscan.io/address/0x2227bb6ed020300d0966c93381ee0b4d89b2aecf#code) holds 0.0069 ETH; it has no owner, no function changes a payee, and no other function sends ETH.

## Reviewer notes

### Mechanism

The same code family as 0xfbe7d92c9c3d6961384d93ca6f5b8c1ca82d1591 (the same code), whose reviewed card (royaltysplitter-fbe7d92c-stipend-locked-payout) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,709,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (balance) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Whose money it is was judged from this address: `payees`, `pay`.

### History

- 2026-12-28: Written by script from the reviewed card of the same code (royaltysplitter-fbe7d92c-stipend-locked-payout), by tools/copies.py; no reader has read this address.
- 2026-12-30: a note said whose was left out, though it is filled in; it now names the checks (#209).
