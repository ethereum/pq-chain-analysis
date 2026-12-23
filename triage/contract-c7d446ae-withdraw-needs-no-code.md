---
id: contract-c7d446ae-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their DIONE back'
status: candidate
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 32 accounts with a stake already have some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc7d446ae32791d96ef04983d5c9233348ae4bbaf"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc7d446ae32791d96ef04983d5c9233348ae4bbaf#code
  proxy_of: '0x7eb03a3444eb02a5fec71a91d3ce0e22bd623111'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x9b9e861dcef6ff24e68dbddd7eb95fbed1a83d6c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'In the next upgrade, let an account with code leave; a delegated staker can clear its delegation first and then leave.'
evidence_level: onchain
checks:
- id: impl
  storage: '0xc7d446ae32791d96ef04983d5c9233348ae4bbaf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007eb03a3444eb02a5fec71a91d3ce0e22bd623111'
  says: the proxy runs the code at 0x7eb03a34
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: exit
  selector: '0x7eb03a3444eb02a5fec71a91d3ce0e22bd623111'
  fn: withdraw()
  says: the code has withdraw(), the exit
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain-stake
  call: '0xc7d446ae32791d96ef04983d5c9233348ae4bbaf'
  data: '0x1959a00200000000000000000000000095e0917317a09def8a98a48982bdbe92b659864b'
  is: '0x00000000000000000000000000000000000000000000000001a5c26e00b527380000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006426ef0f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000089b7a688115b2'
  says: 0x95e09173 has 118,714,742.91 DIONE staked
  for:
  - notes
- id: plain
  call: '0xc7d446ae32791d96ef04983d5c9233348ae4bbaf'
  data: '0x3ccfd60b'
  from: '0x95e0917317a09def8a98a48982bdbe92b659864b'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xc7d446ae32791d96ef04983d5c9233348ae4bbaf'
  data: '0x3ccfd60b'
  from: '0x95e0917317a09def8a98a48982bdbe92b659864b'
  override:
    '0x95e0917317a09def8a98a48982bdbe92b659864b':
      code: '0x00'
  reverts_with: 'DioneStaking: ONLY_EOA_ALLOWED'
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-1
- id: their-code
  code: '0x878c23428843f6a10472f68067384bc1c88631a1'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0xc7d446ae32791d96ef04983d5c9233348ae4bbaf'
  data: '0x1959a002000000000000000000000000878c23428843f6a10472f68067384bc1c88631a1'
  is: '0x000000000000000000000000000000000000000000000000015c39c8a8b339160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006426da1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000071b4d3ce98900'
  says: 0x878c2342 has 98,016,825.88 DIONE staked
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xc7d446ae32791d96ef04983d5c9233348ae4bbaf'
  data: '0x3ccfd60b'
  from: '0x878c23428843f6a10472f68067384bc1c88631a1'
  reverts_with: 'DioneStaking: ONLY_EOA_ALLOWED'
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xc7d446ae32791d96ef04983d5c9233348ae4bbaf'
  data: '0x3ccfd60b'
  from: '0x878c23428843f6a10472f68067384bc1c88631a1'
  override:
    '0x878c23428843f6a10472f68067384bc1c88631a1':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x89b69f2d1adffa9a253d40840b6baa7fc903d697'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc7d446ae32791d96ef04983d5c9233348ae4bbaf'
  is: 1005223684378846501
  says: the contract holds 1,005,223,684.38 DIONE
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This pool keeps the DIONE that users stake and gives it back only to the staker itself. That call refuses an account that has code. A staker whose account moves to code can't leave until the contract is upgraded. 32 stakers already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0x7eb03a3444eb02a5fec71a91d3ce0e22bd623111#code) refuses any caller that has code. The decompiled code shows no other call that returns a stake to its owner.
- [A staker](https://etherscan.io/address/0x878c23428843f6a10472f68067384bc1c88631a1) with 98,016,825.88 DIONE staked already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x7eb03a34, whose source is not verified. withdraw() pays the caller's whole stake and requires that the caller has no code ("ONLY_EOA_ALLOWED"). The proxy's admin can replace the code, and only that would let an account with code out in place; nothing obliges it to.

At the block, 360 accounts have 1,043,183,096.5 DIONE staked; 32 of them have code, all of it EIP-7702 delegations, with 134,908,802.17 DIONE. The contract holds 1,005,223,684.38 DIONE, less than the recorded total, so whoever leaves first is paid first. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as read-only calls at the block, through the proxy: 0x95e09173, which has no code, can leave, and is refused once it has one byte of code. 0x878c2342 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
