---
id: proxy-3abedba3-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot unstake their EtherOrcs NFTs'
status: candidate
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 10 accounts with a stake already have some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x3abedba3052845ce3f57818032bfa747cded3fca"
  name: "Proxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3abedba3052845ce3f57818032bfa747cded3fca#code
  proxy_of: '0x25ed7235a171bf8a281aa2807a3ca6f21b80f833'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xdcc9a456b0fbe5f8ac6bcd61fb668991f7bbbadb"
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
  storage: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000025ed7235a171bf8a281aa2807a3ca6f21b80f833'
  says: the proxy runs the code at 0x25ed7235
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: upgrade
  source: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  file: src/Proxy.sol
  line: 25
  has: function setImplementation(address newImpl) public
  says: the proxy's admin can replace that code
  for:
  - upgradeable
  - notes
- id: gate
  source: '0x25ed7235a171bf8a281aa2807a3ca6f21b80f833'
  file: src/mainnet/EtherOrcs.sol
  line: 89
  has: require(auth[msg.sender] || (msg.sender == tx.origin && size == 0), "you're trying to cheat!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x25ed7235a171bf8a281aa2807a3ca6f21b80f833'
  file: src/mainnet/EtherOrcs.sol
  line: 87
  has: size := extcodesize(acc)
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-doaction
  source: '0x25ed7235a171bf8a281aa2807a3ca6f21b80f833'
  file: src/mainnet/EtherOrcs.sol
  lines:
  - 121
  - 121
  has: noCheaters
  says: doAction carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x25ed7235a171bf8a281aa2807a3ca6f21b80f833'
  file: src/mainnet/EtherOrcs.sol
  line: 140
  has: if (action_ == Actions.UNSTAKED) _transfer(address(this), orcOwner, id);
  says: the stake goes to the caller
  for:
  - what
  - notes
- id: plain-stake
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  data: '0x0d1657e8000000000000000000000000000000000000000000000000000000000000031c'
  is: '0x0000000000000000000000007647e9ecb95e13596607236421705ee2c345067c0000000000000000000000000000000000000000000000000000000062f44cdb0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x7647e9ec has 14 EtherOrcs NFTs staked
  for:
  - notes
- id: plain
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  data: '0x76f0d51a000000000000000000000000000000000000000000000000000000000000031c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7647e9ecb95e13596607236421705ee2c345067c'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  data: '0x76f0d51a000000000000000000000000000000000000000000000000000000000000031c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7647e9ecb95e13596607236421705ee2c345067c'
  override:
    '0x7647e9ecb95e13596607236421705ee2c345067c':
      code: '0x00'
  reverts_with: you're trying to cheat!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x7c6553933a471b43ce3a76a02245c5162c82522c'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  data: '0x0d1657e80000000000000000000000000000000000000000000000000000000000000448'
  is: '0x0000000000000000000000007c6553933a471b43ce3a76a02245c5162c82522c0000000000000000000000000000000000000000000000000000000061e47df80000000000000000000000000000000000000000000000000000000000000001'
  says: 0x7c655393 has 4 EtherOrcs NFTs staked
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  data: '0x76f0d51a00000000000000000000000000000000000000000000000000000000000004480000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7c6553933a471b43ce3a76a02245c5162c82522c'
  reverts_with: you're trying to cheat!
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  data: '0x76f0d51a00000000000000000000000000000000000000000000000000000000000004480000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7c6553933a471b43ce3a76a02245c5162c82522c'
  override:
    '0x7c6553933a471b43ce3a76a02245c5162c82522c':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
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

This game holds the EtherOrcs NFTs that users stake and releases them when the staker itself calls. That call refuses an account that has code. A staker whose account moves to code can't leave until the game's owner lets it. 10 stakers already have code.

## Evidence

- [doAction](https://etherscan.io/address/0x25ed7235a171bf8a281aa2807a3ca6f21b80f833#code), which unstakes a token, refuses a caller that has code. claim, which pays the staking rewards, refuses it too.
- [A staker](https://etherscan.io/address/0x7c6553933a471b43ce3a76a02245c5162c82522c) with 4 EtherOrcs NFTs staked already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x25ed7235. doAction with the action UNSTAKED returns a token to its recorded staker. It carries noCheaters, which reads the caller's code size. The game's owner can let an account through with setAuth, and the proxy's admin can replace the code; nothing obliges either to.

At the block, 87 accounts have 150 EtherOrcs NFTs staked; 10 of them have code, all of it EIP-7702 delegations, with 17 NFTs. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0x7647e9ec, which has no code, can leave, and is refused once it has one byte of code. 0x7c655393 is refused as it is.
- Every token was listed, and its recorded staker and that staker's code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
