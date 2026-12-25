---
id: dcbvault-83c9f265-withdraw-needs-no-code
format: 2
title: 'Stakers of this Decubate vault whose account has code cannot leave'
status: confirmed
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 1 account with a stake already has some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x83c9f265f8ce7518d332a9232e3b815608fc7499"
  name: "DCBVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x83c9f265f8ce7518d332a9232e3b815608fc7499#code
  proxy_of: '0xb798af3aa1afb0215492e5b0d8ad4d928826ee1e'
  copies: 3
  family: "0x3bf3844c89bd138e934fb6ea206dbceed771c602e65f076a7d843b07b81a9f65"
  upgradeable: "yes"
  admin: "0x94bc6ef6fd7062698f91ee5aa2c92f0d1bf4aca4"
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
  storage: '0x83c9f265f8ce7518d332a9232e3b815608fc7499'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b798af3aa1afb0215492e5b0d8ad4d928826ee1e'
  says: the proxy runs the code at 0xb798af3a
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0xb798af3aa1afb0215492e5b0d8ad4d928826ee1e'
  file: project:/contracts/DCBVault.sol
  line: 47
  has: require(!msg.sender.isContract(), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xb798af3aa1afb0215492e5b0d8ad4d928826ee1e'
  file: '@openzeppelin/contracts-upgradeable/utils/AddressUpgradeable.sol'
  line: 41
  has: return account.code.length > 0;
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xb798af3aa1afb0215492e5b0d8ad4d928826ee1e'
  file: project:/contracts/DCBVault.sol
  lines:
  - 213
  - 213
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-withdrawall
  source: '0xb798af3aa1afb0215492e5b0d8ad4d928826ee1e'
  file: project:/contracts/DCBVault.sol
  lines:
  - 116
  - 116
  has: notContract
  says: withdrawAll carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xb798af3aa1afb0215492e5b0d8ad4d928826ee1e'
  file: project:/contracts/DCBVault.sol
  line: 235
  has: token.safeTransfer(msg.sender, currentAmount);
  says: the stake goes to the caller
  for:
  - what
  - notes
- id: plain-stake
  call: '0x83c9f265f8ce7518d332a9232e3b815608fc7499'
  data: '0xb9d02df40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cba0223a47039419d4193c684523f9d3e2b050f7'
  is: '0x00000000000000000000000000000000000000000000000000000a68c75790b4000000000000000000000000000000000000000000000000000000006780a25300000000000000000000000000000000000000000000000000000f18059ff2000000000000000000000000000000000000000000000000000000022bdf56e12e'
  says: 0xcba0223a has 114,451.37 vault shares in pool 1
  for:
  - notes
- id: plain
  call: '0x83c9f265f8ce7518d332a9232e3b815608fc7499'
  data: '0x441a3e70000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000a68c75790b4'
  from: '0xcba0223a47039419d4193c684523f9d3e2b050f7'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x83c9f265f8ce7518d332a9232e3b815608fc7499'
  data: '0x441a3e70000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000a68c75790b4'
  from: '0xcba0223a47039419d4193c684523f9d3e2b050f7'
  override:
    '0xcba0223a47039419d4193c684523f9d3e2b050f7':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x8cda054c36562f4a0a3a77a7fb20b9d333d245b0'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x83c9f265f8ce7518d332a9232e3b815608fc7499'
  data: '0xb9d02df400000000000000000000000000000000000000000000000000000000000000000000000000000000000000008cda054c36562f4a0a3a77a7fb20b9d333d245b0'
  is: '0x00000000000000000000000000000000000000000000000000000037b501df000000000000000000000000000000000000000000000000000000000068e8c4af00000000000000000000000000000000000000000000000000000037b501df000000000000000000000000000000000000000000000000000000000000000000'
  says: 0x8cda054c has 2,392.6 vault shares in pool 0
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x83c9f265f8ce7518d332a9232e3b815608fc7499'
  data: '0x441a3e70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000037b501df00'
  from: '0x8cda054c36562f4a0a3a77a7fb20b9d333d245b0'
  reverts_with: contract not allowed
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x83c9f265f8ce7518d332a9232e3b815608fc7499'
  data: '0x441a3e70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000037b501df00'
  from: '0x8cda054c36562f4a0a3a77a7fb20b9d333d245b0'
  override:
    '0x8cda054c36562f4a0a3a77a7fb20b9d333d245b0':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: exit-harvest
  source: '0xb798af3aa1afb0215492e5b0d8ad4d928826ee1e'
  file: project:/contracts/DCBVault.sol
  line: 244
  has: function harvest(uint256 _pid) public notContract whenNotPaused {
  says: harvest carries the same check
  for:
  - notes
- id: origin
  source: '0xb798af3aa1afb0215492e5b0d8ad4d928826ee1e'
  file: project:/contracts/DCBVault.sol
  line: 48
  has: require(msg.sender == tx.origin, "proxy contract not allowed");
  says: the check also requires the caller to be the transaction's sender
  for:
  - notes
- id: rescue
  source: '0xb798af3aa1afb0215492e5b0d8ad4d928826ee1e'
  file: project:/contracts/DCBVault.sol
  line: 172
  has: bool success = token.transfer(address(owner()), _amount);
  says: the owner's transferToken sends tokens only to the owner
  for:
  - notes
  - evidence-1
- id: masterchef
  call: '0x83c9f265f8ce7518d332a9232e3b815608fc7499'
  fn: masterchef()(address)
  is: '0x02a31476db944b0338078efdb277b9e8d060d1e8'
  says: the vault stakes in the master contract at 0x02a31476
  for:
  - notes
  - whose
- id: mc-impl
  storage: '0x02a31476db944b0338078efdb277b9e8d060d1e8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000069e465a593e76bb90502fbb02989852991ff60b'
  says: the master contract is a proxy that runs the code at 0x069e465a
  for:
  - notes
- id: mc-rescue
  source: '0x069e465a593e76bb90502fbb02989852991ff60b'
  file: project:/contracts/DecubateMasterChef.sol
  line: 108
  has: bool success = token.transfer(address(owner()), _amount);
  says: the master contract's transferToken sends tokens only to its owner
  for:
  - notes
  - evidence-1
- id: mc-unstake
  source: '0x069e465a593e76bb90502fbb02989852991ff60b'
  file: project:/contracts/DecubateMasterChef.sol
  line: 340
  has: User storage user = users[_pid][msg.sender];
  says: the master contract's unStake pays only the staker that calls it, here the vault
  for:
  - notes
- id: pool-0
  call: '0x02a31476db944b0338078efdb277b9e8d060d1e8'
  fn: poolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 0
  is:
  - 160
  - 30
  - 251877127632
  - 1699628927
  - 1765375320
  - 50000000000000
  - '0xadbbb02e20c44779e87f7ea90c47c9a7a8a93fee'
  says: pool 0 of the master contract stakes BCY (0xadbbb02e)
  for:
  - notes
- id: held-0
  call: '0x83c9f265f8ce7518d332a9232e3b815608fc7499'
  fn: balanceOf(uint256)(uint256)
  args:
  - 0
  is: 251877127632
  says: the vault's stake in pool 0 is 2,518.77 BCY
  for:
  - notes
  - whose
- id: pool-1
  call: '0x02a31476db944b0338078efdb277b9e8d060d1e8'
  fn: poolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 1
  is:
  - 390
  - 90
  - 24511383583881
  - 1699629215
  - 1757679180
  - 25000000000000
  - '0xadbbb02e20c44779e87f7ea90c47c9a7a8a93fee'
  says: pool 1 of the master contract stakes BCY (0xadbbb02e)
  for:
  - notes
- id: held-1
  call: '0x83c9f265f8ce7518d332a9232e3b815608fc7499'
  fn: balanceOf(uint256)(uint256)
  args:
  - 1
  is: 24511383583881
  says: the vault's stake in pool 1 is 245,113.84 BCY
  for:
  - notes
  - whose
- id: mc-held
  call: '0xadbbb02e20c44779e87f7ea90c47c9a7a8a93fee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x02a31476db944b0338078efdb277b9e8d060d1e8'
  is: 24116862766966
  says: the master contract holds 241,168.63 BCY for all its stakers
  for:
  - notes
- id: proxy-owner
  call: '0x94bc6ef6fd7062698f91ee5aa2c92f0d1bf4aca4'
  fn: owner()(address)
  is: '0x78b4fa341952b38396755af9c2031c5a588d6806'
  says: the proxy's admin, a ProxyAdmin, is owned by 0x78b4fa34
  for:
  - notes
  - justification
- id: proxy-owner-code
  code: '0x78b4fa341952b38396755af9c2031c5a588d6806'
  is: empty
  says: that owner has no code
  for:
  - notes
- id: proxy-owner-nonce
  nonce: '0x78b4fa341952b38396755af9c2031c5a588d6806'
  min: 1
  says: that owner has sent transactions
  for:
  - notes
- id: head-code
  code: '0x8cda054c36562f4a0a3a77a7fb20b9d333d245b0'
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
- who: "skylenet:T-01a29fd6-ddf4-749b-9ec1-29aacddc4e9c, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: notContract gates withdraw, withdrawAll, harvest; a staker with code is refused, one without passes; its one coded staker read; transferToken pays only owners; ProxyAdmin owner is live"
  claims: "414040824941c4d7d470ae668c14ded37c43c5508c78d8224e20c0911951f8df"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "03dd6916af51ef11e42054b532310fa99441b657f05946c75181132cd0403325"
related: []
---

## What happens

This Decubate staking vault gives users their stake back only when the user itself calls. That call refuses an account that has code. A staker whose account moves to code can't leave until the contract is upgraded. 1 staker already has code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0xb798af3aa1afb0215492e5b0d8ad4d928826ee1e#code) refuse a caller that has code. No other function returns a stake to its owner.
- [A staker](https://etherscan.io/address/0x8cda054c36562f4a0a3a77a7fb20b9d333d245b0) with 2,392.6 vault shares in pool 0 already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0xb798af3a. withdraw, withdrawAll and harvest carry notContract, which reads the caller's code size, and pay only the caller. notContract also requires the caller to be the transaction's sender, which a migrated account that sends its own transactions passes. The stakes sit in Decubate's master contract 0x02a31476, itself a proxy, not here: its pools 0 and 1 stake BCY, 247,632.61 BCY recorded for this vault, the stakers' money; the master contract holds 241,168.63 BCY for all its stakers, less than it records for this vault. The owner's transferToken, here and in the master contract, sends tokens only to that owner; no function returns a stake to its holder. The proxy's admin is a ProxyAdmin owned by 0x78b4fa34, an account without code that has sent transactions. It can replace the code, and only that would let an account with code out in place; nothing obliges it to.

At the block, 7 accounts have a stake in 2 pools; 1 of them has code, an EIP-7702 delegation. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0xcba0223a, which has no code, can leave, and is refused once it has one byte of code. 0x8cda054c is refused as it is.
- Every account that ever sent the vault a transaction or appears in its events was listed, and its shares in every pool of the master contract and its code read at the block; the shares found add up to each pool's total.
- Read at the block: the master contract's pools and implementation, the vault's stakes, what the master contract holds, the ProxyAdmin's owner and that owner's code and nonce.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: #4649: every claim checked against the chain at the block; holdings, rescue paths and the proxy's owner added. The share amounts were stated at 18 decimals; the shares have 8, as BCY does, and are corrected. The count of 1 staker with code stands.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 7 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x8cda054c36562f4a0a3a77a7fb20b9d333d245b0.
