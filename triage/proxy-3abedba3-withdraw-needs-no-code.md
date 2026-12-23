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
  says: 0x7647e9ec has EtherOrcs NFT 796 staked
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
- id: game-admin
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  fn: 'admin()(address)'
  is: '0xdcc9a456b0fbe5f8ac6bcd61fb668991f7bbbadb'
  says: the game's admin is 0xdcc9a456
  for:
  - notes
- id: admin-live
  nonce: '0xdcc9a456b0fbe5f8ac6bcd61fb668991f7bbbadb'
  min: 1
  says: that admin is an account that has sent transactions
  for:
  - notes
- id: admin-plain
  code: '0xdcc9a456b0fbe5f8ac6bcd61fb668991f7bbbadb'
  is: empty
  says: that admin has no code
  for:
  - notes
- id: setauth
  source: '0x25ed7235a171bf8a281aa2807a3ca6f21b80f833'
  file: src/mainnet/EtherOrcs.sol
  lines:
  - 272
  - 274
  has: require(msg.sender == admin);
  says: only the admin can let an account through
  for:
  - notes
- id: castle
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  fn: 'castle()(address)'
  is: '0x2f3f840d17eb61020680c1f4b00510c3caa7df63'
  says: the game's castle is 0x2f3f840d
  for:
  - notes
- id: castle-auth
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  fn: 'auth(address)(bool)'
  args:
  - '0x2f3f840d17eb61020680c1f4b00510c3caa7df63'
  is: true
  says: the castle is let through the code check
  for:
  - notes
- id: pull
  source: '0x25ed7235a171bf8a281aa2807a3ca6f21b80f833'
  file: src/mainnet/EtherOrcs.sol
  lines:
  - 252
  - 256
  has: _doAction(ids[index], owner_, Actions.UNSTAKED, owner_);
  says: pull, which only a contract the game lets through may call, unstakes a token and moves it to that contract
  for:
  - notes
- id: travel
  source: '0x44f85c712aa99aca4c00aa0b1ced4924c42b701b'
  file: src/Castle.sol
  lines:
  - 42
  - 53
  has: _pullIds(orcs, orcIds);
  says: the castle's travel pulls the caller's orcs to send them to Polygon, with no check of the caller's code
  for:
  - notes
- id: travel-coded
  call: '0x2f3f840d17eb61020680c1f4b00510c3caa7df63'
  data: '0x773e19f9000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000004480000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7c6553933a471b43ce3a76a02245c5162c82522c'
  is: 0x
  says: the staker with code can send its staked orc 1096 through the castle today
  for:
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
  says: 0x7c655393 has EtherOrcs NFT 1096 staked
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
- id: code-2
  code: '0x06396502eeea082f1778ebe86efc026e8f958139'
  is: delegation
  says: 'one of the 10 stakers with code has a delegation'
  for:
  - notes
- id: stake-2
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  fn: 'activities(uint256)(address)'
  args:
  - 1996
  is: '0x06396502eeea082f1778ebe86efc026e8f958139'
  says: 'that staker has EtherOrcs NFT 1996 staked'
  for:
  - notes
- id: code-3
  code: '0x20335c504a4f0d8db934e9f77a67b55e6ae8e1e1'
  is: delegation
  says: 'one of the 10 stakers with code has a delegation'
  for:
  - notes
- id: stake-3
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  fn: 'activities(uint256)(address)'
  args:
  - 1867
  is: '0x20335c504a4f0d8db934e9f77a67b55e6ae8e1e1'
  says: 'that staker has EtherOrcs NFT 1867 staked'
  for:
  - notes
- id: code-4
  code: '0x26013b787aac632a92483f669e2de85103ad2536'
  is: delegation
  says: 'one of the 10 stakers with code has a delegation'
  for:
  - notes
- id: stake-4
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  fn: 'activities(uint256)(address)'
  args:
  - 4548
  is: '0x26013b787aac632a92483f669e2de85103ad2536'
  says: 'that staker has EtherOrcs NFT 4548 staked'
  for:
  - notes
- id: code-5
  code: '0x51d38938bb62b87c7c40317e7c4054a5191dd136'
  is: delegation
  says: 'one of the 10 stakers with code has a delegation'
  for:
  - notes
- id: stake-5
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  fn: 'activities(uint256)(address)'
  args:
  - 3507
  is: '0x51d38938bb62b87c7c40317e7c4054a5191dd136'
  says: 'that staker has EtherOrcs NFT 3507 staked'
  for:
  - notes
- id: code-6
  code: '0x65cbd6decf896eb1dc281e014f0ad3bec2811a3c'
  is: delegation
  says: 'one of the 10 stakers with code has a delegation'
  for:
  - notes
- id: stake-6
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  fn: 'activities(uint256)(address)'
  args:
  - 3201
  is: '0x65cbd6decf896eb1dc281e014f0ad3bec2811a3c'
  says: 'that staker has EtherOrcs NFT 3201 staked'
  for:
  - notes
- id: code-7
  code: '0x97f50652a201eb3f8fb9ddb33766c7157224c45b'
  is: delegation
  says: 'one of the 10 stakers with code has a delegation'
  for:
  - notes
- id: stake-7
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  fn: 'activities(uint256)(address)'
  args:
  - 3097
  is: '0x97f50652a201eb3f8fb9ddb33766c7157224c45b'
  says: 'that staker has EtherOrcs NFT 3097 staked'
  for:
  - notes
- id: code-8
  code: '0x9eb3a30117810d5a36568714eb5350480942f644'
  is: delegation
  says: 'one of the 10 stakers with code has a delegation'
  for:
  - notes
- id: stake-8
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  fn: 'activities(uint256)(address)'
  args:
  - 4975
  is: '0x9eb3a30117810d5a36568714eb5350480942f644'
  says: 'that staker has EtherOrcs NFT 4975 staked'
  for:
  - notes
- id: code-9
  code: '0xb188ee1daca51ce6b58ccf8a81ce4025a714bc73'
  is: delegation
  says: 'one of the 10 stakers with code has a delegation'
  for:
  - notes
- id: stake-9
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  fn: 'activities(uint256)(address)'
  args:
  - 1721
  is: '0xb188ee1daca51ce6b58ccf8a81ce4025a714bc73'
  says: 'that staker has EtherOrcs NFT 1721 staked'
  for:
  - notes
- id: code-10
  code: '0xe41a26bf902930b5ef6998bb4e53dc0ad7fee599'
  is: delegation
  says: 'one of the 10 stakers with code has a delegation'
  for:
  - notes
- id: stake-10
  call: '0x3abedba3052845ce3f57818032bfa747cded3fca'
  fn: 'activities(uint256)(address)'
  args:
  - 2188
  is: '0xe41a26bf902930b5ef6998bb4e53dc0ad7fee599'
  says: 'that staker has EtherOrcs NFT 2188 staked'
  for:
  - notes
- id: head-code
  code: '0x7c6553933a471b43ce3a76a02245c5162c82522c'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "1d2c963029b173acda530c26b5dfe923bf6e6076bce31416c9d34af4d491780a"
related: []
---

## What happens

This game holds the EtherOrcs NFTs that users stake and releases them when the staker itself calls. That call refuses an account that has code. A staker whose account moves to code can't leave until the game's owner lets it. 10 stakers already have code.

## Evidence

- [doAction](https://etherscan.io/address/0x25ed7235a171bf8a281aa2807a3ca6f21b80f833#code), which unstakes a token, refuses a caller that has code. claim, which pays the staking rewards, refuses it too.
- [A staker](https://etherscan.io/address/0x7c6553933a471b43ce3a76a02245c5162c82522c) with 4 EtherOrcs NFTs staked already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x25ed7235. doAction with the action UNSTAKED returns a token to its recorded staker. It carries noCheaters, which reads the caller's code size. doActionWithManyOrcs has no such check, but unstaking a token through it claims first, and the claim carries noCheaters. The game's admin, 0xdcc9a456 (no code, has sent transactions), can let an account through with setAuth, and can replace the code; nothing obliges it to.

The game's castle, which the game lets through, has travel: it pulls the caller's orcs, staked ones included, and sends them to Polygon, and it does not check the caller's code. A staker with code can call it today.

At the block, 87 accounts have 150 EtherOrcs NFTs staked; 10 of them have code, all of it EIP-7702 delegations, with 17 NFTs. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 10 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0x7647e9ec, which has no code, can leave, and is refused once it has one byte of code. 0x7c655393 is refused as it is.
- Every token id from 0 to 5,050 was read with activities at the block: 150 are staked by 87 accounts. Each staker's code was read at the block; each staker with code has a check.
- The castle's travel, run from the staker with code at the block, succeeds. The Polygon side was not read.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: #4649: checked; every token read again (counts unchanged). Kept a candidate: the castle's travel moves a staked orc for a staker with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.

### Questions

- Does the castle's bridge to Polygon still deliver, and can an orc come back? Coming back, the castle hands the orc to its owner with no code check. If both work, a staker with code has a way out, and the card overstates.
