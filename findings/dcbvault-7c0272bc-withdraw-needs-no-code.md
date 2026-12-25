---
id: dcbvault-7c0272bc-withdraw-needs-no-code
format: 2
title: 'Stakers of this Decubate vault whose account has code cannot leave'
status: confirmed
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 4 accounts with a stake already have some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7c0272bc4f1f2547d53e8529aca32f6d581603c3"
  name: "DCBVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7c0272bc4f1f2547d53e8529aca32f6d581603c3#code
  proxy_of: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  copies: 1
  family:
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
  storage: '0x7c0272bc4f1f2547d53e8529aca32f6d581603c3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009847526aea83fee3a442f1fc77b4eb794c1f0f94'
  says: the proxy runs the code at 0x9847526a
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  line: 52
  has: require(!msg.sender.isContract(), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: '@openzeppelin/contracts-upgradeable/utils/AddressUpgradeable.sol'
  line: 45
  has: return account.code.length > 0;
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  lines:
  - 218
  - 218
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-withdrawall
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  lines:
  - 121
  - 121
  has: notContract
  says: withdrawAll carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  line: 240
  has: token.safeTransfer(msg.sender, currentAmount);
  says: the stake goes to the caller
  for:
  - what
  - notes
- id: plain-stake
  call: '0x7c0272bc4f1f2547d53e8529aca32f6d581603c3'
  data: '0xb9d02df40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ff355226d4975a50b9dcbf3ebdbd1a946677f80d'
  is: '0x000000000000000000000000000000000000000000001e92c86d7a7d95247c750000000000000000000000000000000000000000000000000000000066337793000000000000000000000000000000000000000000001ea109fcf3bf4ba400000000000000000000000000000000000000000000000000000000000000000000'
  says: 0xff355226 has 144,378.66 vault shares in pool 1
  for:
  - notes
- id: plain
  call: '0x7c0272bc4f1f2547d53e8529aca32f6d581603c3'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000001e92c86d7a7d95247c75'
  from: '0xff355226d4975a50b9dcbf3ebdbd1a946677f80d'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x7c0272bc4f1f2547d53e8529aca32f6d581603c3'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000001e92c86d7a7d95247c75'
  from: '0xff355226d4975a50b9dcbf3ebdbd1a946677f80d'
  override:
    '0xff355226d4975a50b9dcbf3ebdbd1a946677f80d':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x0a00cdb9d8f21015f0a64c21c4e30e6181720a53'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x7c0272bc4f1f2547d53e8529aca32f6d581603c3'
  data: '0xb9d02df400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00cdb9d8f21015f0a64c21c4e30e6181720a53'
  is: '0x0000000000000000000000000000000000000000000003a14b2de5851363c2200000000000000000000000000000000000000000000000000000000066a24b230000000000000000000000000000000000000000000003b2fa14472dbbb000000000000000000000000000000000000000000000000000000000000000000000'
  says: 0x0a00cdb9 has 17,142.44 vault shares in pool 0
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x7c0272bc4f1f2547d53e8529aca32f6d581603c3'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003a14b2de5851363c220'
  from: '0x0a00cdb9d8f21015f0a64c21c4e30e6181720a53'
  reverts_with: contract not allowed
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x7c0272bc4f1f2547d53e8529aca32f6d581603c3'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003a14b2de5851363c220'
  from: '0x0a00cdb9d8f21015f0a64c21c4e30e6181720a53'
  override:
    '0x0a00cdb9d8f21015f0a64c21c4e30e6181720a53':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: exit-harvest
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  line: 249
  has: function harvest(uint256 _pid) public notContract whenNotPaused {
  says: harvest carries the same check
  for:
  - notes
- id: origin
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  line: 53
  has: require(msg.sender == tx.origin, "proxy contract not allowed");
  says: the check also requires the caller to be the transaction's sender
  for:
  - notes
- id: rescue
  source: '0x9847526aea83fee3a442f1fc77b4eb794c1f0f94'
  file: project:/contracts/DCBVault.sol
  line: 177
  has: bool success = token.transfer(address(owner()), _amount);
  says: the owner's transferToken sends tokens only to the owner
  for:
  - notes
  - evidence-1
- id: masterchef
  call: '0x7c0272bc4f1f2547d53e8529aca32f6d581603c3'
  fn: masterchef()(address)
  is: '0x4166b7ebfc2dbf652b65af2c657b828d97575320'
  says: the vault stakes in the master contract at 0x4166b7eb
  for:
  - notes
  - whose
- id: mc-impl
  storage: '0x4166b7ebfc2dbf652b65af2c657b828d97575320'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e23fa346eac4316bc2b070382461cd78c078a9e9'
  says: the master contract is a proxy that runs the code at 0xe23fa346
  for:
  - notes
- id: mc-rescue
  source: '0xe23fa346eac4316bc2b070382461cd78c078a9e9'
  file: project:/contracts/DecubateMasterChef.sol
  line: 108
  has: bool success = token.transfer(address(owner()), _amount);
  says: the master contract's transferToken sends tokens only to its owner
  for:
  - notes
  - evidence-1
- id: mc-unstake
  source: '0xe23fa346eac4316bc2b070382461cd78c078a9e9'
  file: project:/contracts/DecubateMasterChef.sol
  line: 340
  has: User storage user = users[_pid][msg.sender];
  says: the master contract's unStake pays only the staker that calls it, here the vault
  for:
  - notes
- id: pool-0
  call: '0x4166b7ebfc2dbf652b65af2c657b828d97575320'
  fn: poolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 0
  is:
  - 80
  - 30
  - 233216292007040740682185
  - 1714052159
  - 1748180100
  - 300000000000000000000000
  - '0xc5ba042bf8832999b17c9036e8212f49dce0501a'
  says: pool 0 of the master contract stakes YOURAI (0xc5ba042b)
  for:
  - notes
- id: held-0
  call: '0x7c0272bc4f1f2547d53e8529aca32f6d581603c3'
  fn: balanceOf(uint256)(uint256)
  args:
  - 0
  is: 233216292007040740682185
  says: the vault's stake in pool 0 is 233,216.29 YOURAI
  for:
  - notes
  - whose
- id: pool-1
  call: '0x4166b7ebfc2dbf652b65af2c657b828d97575320'
  fn: poolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 1
  is:
  - 120
  - 90
  - 301065571111131952172471
  - 1714052327
  - 1753363800
  - 300000000000000000000000
  - '0xc5ba042bf8832999b17c9036e8212f49dce0501a'
  says: pool 1 of the master contract stakes YOURAI (0xc5ba042b)
  for:
  - notes
- id: held-1
  call: '0x7c0272bc4f1f2547d53e8529aca32f6d581603c3'
  fn: balanceOf(uint256)(uint256)
  args:
  - 1
  is: 301065571111131952172471
  says: the vault's stake in pool 1 is 301,065.57 YOURAI
  for:
  - notes
  - whose
- id: pool-2
  call: '0x4166b7ebfc2dbf652b65af2c657b828d97575320'
  fn: poolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 2
  is:
  - 170
  - 180
  - 714565280893538314167162
  - 1714052519
  - 1761140460
  - 700000000000000000000000
  - '0xc5ba042bf8832999b17c9036e8212f49dce0501a'
  says: pool 2 of the master contract stakes YOURAI (0xc5ba042b)
  for:
  - notes
- id: held-2
  call: '0x7c0272bc4f1f2547d53e8529aca32f6d581603c3'
  fn: balanceOf(uint256)(uint256)
  args:
  - 2
  is: 714565280893538314167162
  says: the vault's stake in pool 2 is 714,565.28 YOURAI
  for:
  - notes
  - whose
- id: pool-3
  call: '0x4166b7ebfc2dbf652b65af2c657b828d97575320'
  fn: poolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 3
  is:
  - 230
  - 360
  - 430464208657545922703907
  - 1714052747
  - 1779284580
  - 700000000000000000000000
  - '0xc5ba042bf8832999b17c9036e8212f49dce0501a'
  says: pool 3 of the master contract stakes YOURAI (0xc5ba042b)
  for:
  - notes
- id: held-3
  call: '0x7c0272bc4f1f2547d53e8529aca32f6d581603c3'
  fn: balanceOf(uint256)(uint256)
  args:
  - 3
  is: 430464208657545922703907
  says: the vault's stake in pool 3 is 430,464.21 YOURAI
  for:
  - notes
  - whose
- id: mc-held
  call: '0xc5ba042bf8832999b17c9036e8212f49dce0501a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4166b7ebfc2dbf652b65af2c657b828d97575320'
  is: 1292013247703101567070907
  says: the master contract holds 1,292,013.25 YOURAI for all its stakers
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
- id: code-2
  code: '0xc12e9bcc66e6aa384c7bb8b0544d90e2600ed5dc'
  is: delegation
  says: one of the 4 stakers with code has a delegation
  for:
  - notes
- id: stake-2
  call: '0x7c0272bc4f1f2547d53e8529aca32f6d581603c3'
  fn: users(uint256,address)(uint256,uint256,uint256,uint256)
  args:
  - 0
  - '0xc12e9bcc66e6aa384c7bb8b0544d90e2600ed5dc'
  is:
  - 24114714153176711783
  - 1716686519
  - 24250000000000000000
  - 0
  says: one of the 4 coded stakers has shares in pool 0
  for:
  - notes
- id: code-3
  code: '0xf9fd96afd6b207e01ce1ea422b3d4728e4b6008f'
  is: delegation
  says: one of the 4 stakers with code has a delegation
  for:
  - notes
- id: stake-3
  call: '0x7c0272bc4f1f2547d53e8529aca32f6d581603c3'
  fn: users(uint256,address)(uint256,uint256,uint256,uint256)
  args:
  - 3
  - '0xf9fd96afd6b207e01ce1ea422b3d4728e4b6008f'
  is:
  - 61946067626336435542
  - 1716798707
  - 62350000000000000000
  - 0
  says: one of the 4 coded stakers has shares in pool 3
  for:
  - notes
- id: head-code
  code: '0x0a00cdb9d8f21015f0a64c21c4e30e6181720a53'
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
  note: "tools/verify_card.py, another model, from --prepare: notContract gates withdraw, withdrawAll, harvest; a staker with code is refused, one without passes; 4 coded stakers read (filed as 3); transferToken pays only owners; ProxyAdmin owner is live"
  claims: "b64784e922748f0da784b9afc700cf6f1bacb82572abc51a98c718941801e977"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "808ed6727cb158008f20162989693c1e24cbeb1b2c12c3b3d496a8084004bc54"
related: []
---

## What happens

This Decubate staking vault gives users their stake back only when the user itself calls. That call refuses an account that has code. A staker whose account moves to code can't leave until the contract is upgraded. 4 stakers already have code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0x9847526aea83fee3a442f1fc77b4eb794c1f0f94#code) refuse a caller that has code. No other function returns a stake to its owner.
- [A staker](https://etherscan.io/address/0x0a00cdb9d8f21015f0a64c21c4e30e6181720a53) with 17,142.44 vault shares in pool 0 already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x9847526a. withdraw, withdrawAll and harvest carry notContract, which reads the caller's code size, and pay only the caller. notContract also requires the caller to be the transaction's sender, which a migrated account that sends its own transactions passes. The stakes sit in Decubate's master contract 0x4166b7eb, itself a proxy, not here: its pools 0 to 3 stake YOURAI, 1,679,311.35 YOURAI recorded for this vault, the stakers' money; the master contract holds 1,292,013.25 YOURAI for all its stakers, less than it records for this vault. The owner's transferToken, here and in the master contract, sends tokens only to that owner; no function returns a stake to its holder. The proxy's admin is a ProxyAdmin owned by 0x78b4fa34, an account without code that has sent transactions. It can replace the code, and only that would let an account with code out in place; nothing obliges it to.

At the block, 23 accounts have a stake in 4 pools; 4 of them have code, all of it EIP-7702 delegations. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 4 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0xff355226, which has no code, can leave, and is refused once it has one byte of code. 0x0a00cdb9 is refused as it is.
- Every account that ever sent the vault a transaction or appears in its events was listed, and its shares in every pool of the master contract and its code read at the block; the shares found add up to each pool's total.
- Read at the block: the master contract's pools and implementation, the vault's stakes, what the master contract holds, the ProxyAdmin's owner and that owner's code and nonce.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: #4649: every claim checked against the chain at the block; holdings, rescue paths and the proxy's owner added. 4 stakers have code, not 3, all delegations; corrected.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 23 accounts; at 26,699,774, 3 have EIP-7702 delegations: 0x0a00cdb9d8f21015f0a64c21c4e30e6181720a53, 0xf9fd96afd6b207e01ce1ea422b3d4728e4b6008f, 0xc12e9bcc66e6aa384c7bb8b0544d90e2600ed5dc.
