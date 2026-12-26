---
id: dcbvault-09148910-withdraw-needs-no-code
format: 2
title: 'Stakers of this Decubate vault whose account has code cannot leave'
status: confirmed
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 3 accounts with a stake already have some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x091489106a7fda3f78e6de19b22bc746b4b66d34"
  name: "DCBVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x091489106a7fda3f78e6de19b22bc746b4b66d34#code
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
  storage: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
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
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  data: '0xb9d02df40000000000000000000000000000000000000000000000000000000000000003000000000000000000000000a4a582d84a9d89f510de5bc21ad5ace7d5e181be'
  is: '0x0000000000000000000000000000000000000000000007c1a715a10c7c0559b1000000000000000000000000000000000000000000000000000000006617dcd70000000000000000000000000000000000000000000007c1a959d04b277300000000000000000000000000000000000000000000000000000000000000000000'
  says: 0xa4a582d8 has 36,628.83 vault shares in pool 3
  for:
  - notes
- id: plain
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000007c1a715a10c7c0559b1'
  from: '0xa4a582d84a9d89f510de5bc21ad5ace7d5e181be'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000007c1a715a10c7c0559b1'
  from: '0xa4a582d84a9d89f510de5bc21ad5ace7d5e181be'
  override:
    '0xa4a582d84a9d89f510de5bc21ad5ace7d5e181be':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x959f593150b07f0f881f733dc0dafc63e7508967'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  data: '0xb9d02df40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000959f593150b07f0f881f733dc0dafc63e7508967'
  is: '0x0000000000000000000000000000000000000000000006b7fcfaa09bf3f94a2900000000000000000000000000000000000000000000000000000000661a3fcf0000000000000000000000000000000000000000000006b9f6a7f9d4948e00000000000000000000000000000000000000000000000000000000000000000000'
  says: 0x959f5931 has 31,728.18 vault shares in pool 1
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000006b7fcfaa09bf3f94a29'
  from: '0x959f593150b07f0f881f733dc0dafc63e7508967'
  reverts_with: contract not allowed
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000006b7fcfaa09bf3f94a29'
  from: '0x959f593150b07f0f881f733dc0dafc63e7508967'
  override:
    '0x959f593150b07f0f881f733dc0dafc63e7508967':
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
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  fn: masterchef()(address)
  is: '0x7579305abc879da031e3219522e3eb5051ab523d'
  says: the vault stakes in the master contract at 0x7579305a
  for:
  - notes
  - whose
- id: mc-impl
  storage: '0x7579305abc879da031e3219522e3eb5051ab523d'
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
  call: '0x7579305abc879da031e3219522e3eb5051ab523d'
  fn: poolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 0
  is:
  - 460
  - 365
  - 967913274139960174528
  - 1712792399
  - 1744956000
  - 3333333000000000000000000
  - '0x908ddb096bfb3acb19e2280aad858186ea4935c4'
  says: pool 0 of the master contract stakes ESE (0x908ddb09)
  for:
  - notes
- id: held-0
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  fn: balanceOf(uint256)(uint256)
  args:
  - 0
  is: 957913274139960174528
  says: the vault's stake in pool 0 is 957.91 ESE
  for:
  - notes
  - whose
- id: pool-1
  call: '0x7579305abc879da031e3219522e3eb5051ab523d'
  fn: poolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 1
  is:
  - 340
  - 180
  - 58897130213315072061270
  - 1712792927
  - 1728972000
  - 3333333000000000000000000
  - '0x908ddb096bfb3acb19e2280aad858186ea4935c4'
  says: pool 1 of the master contract stakes ESE (0x908ddb09)
  for:
  - notes
- id: held-1
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  fn: balanceOf(uint256)(uint256)
  args:
  - 1
  is: 58897130213315072061270
  says: the vault's stake in pool 1 is 58,897.13 ESE
  for:
  - notes
  - whose
- id: pool-2
  call: '0x7579305abc879da031e3219522e3eb5051ab523d'
  fn: poolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 2
  is:
  - 280
  - 90
  - 45664283845530375164616
  - 1712793083
  - 1721181600
  - 1666667000000000000000000
  - '0x908ddb096bfb3acb19e2280aad858186ea4935c4'
  says: pool 2 of the master contract stakes ESE (0x908ddb09)
  for:
  - notes
- id: held-2
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  fn: balanceOf(uint256)(uint256)
  args:
  - 2
  is: 45664283845530375164616
  says: the vault's stake in pool 2 is 45,664.28 ESE
  for:
  - notes
  - whose
- id: pool-3
  call: '0x7579305abc879da031e3219522e3eb5051ab523d'
  fn: poolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 3
  is:
  - 200
  - 30
  - 49782889699052180325699
  - 1712793347
  - 1716012000
  - 1666667000000000000000000
  - '0x908ddb096bfb3acb19e2280aad858186ea4935c4'
  says: pool 3 of the master contract stakes ESE (0x908ddb09)
  for:
  - notes
- id: held-3
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  fn: balanceOf(uint256)(uint256)
  args:
  - 3
  is: 49782889699052180325699
  says: the vault's stake in pool 3 is 49,782.89 ESE
  for:
  - notes
  - whose
- id: mc-held
  call: '0x908ddb096bfb3acb19e2280aad858186ea4935c4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7579305abc879da031e3219522e3eb5051ab523d'
  is: 173015399740487381276137
  says: the master contract holds 173,015.40 ESE for all its stakers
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
  code: '0x03e54e02a566f664772cde4cde48fae3832a42b3'
  is: delegation
  says: one of the 3 stakers with code has a delegation
  for:
  - notes
- id: stake-2
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  fn: users(uint256,address)(uint256,uint256,uint256,uint256)
  args:
  - 2
  - '0x03e54e02a566f664772cde4cde48fae3832a42b3'
  is:
  - 4581770738179028513043
  - 1712980763
  - 4584400000000000000000
  - 0
  says: one of the 3 coded stakers has shares in pool 2
  for:
  - notes
- id: code-3
  code: '0x57e8eb411085c7d70ed72de4df430c34fe74345f'
  is: delegation
  says: one of the 3 stakers with code has a delegation
  for:
  - notes
- id: stake-3
  call: '0x091489106a7fda3f78e6de19b22bc746b4b66d34'
  fn: users(uint256,address)(uint256,uint256,uint256,uint256)
  args:
  - 0
  - '0x57e8eb411085c7d70ed72de4df430c34fe74345f'
  is:
  - 600520000000000000000
  - 1712857451
  - 600520000000000000000
  - 0
  says: one of the 3 coded stakers has shares in pool 0
  for:
  - notes
- id: head-code
  code: '0x959f593150b07f0f881f733dc0dafc63e7508967'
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
  note: "tools/verify_card.py, another model, from --prepare: notContract gates withdraw, withdrawAll, harvest; a staker with code is refused, one without passes; 3 coded stakers read; transferToken pays only owners; ProxyAdmin owner is live"
  claims: "d3f1b22e9028bd2e0cd927f98b41ad33167843d780e07a681f76a398cb20c0f0"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "28875e81d2dc85062d7f79263622717eac328d42bfcbf92d983be4542c91b7f5"
related: []
---

## What happens

This Decubate staking vault gives users their stake back only when the user itself calls. That call refuses an account that has code. A staker whose account moves to code can't leave until the contract is upgraded. 3 stakers already have code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0x9847526aea83fee3a442f1fc77b4eb794c1f0f94#code) refuse a caller that has code. No other function returns a stake to its owner.
- [A staker](https://etherscan.io/address/0x959f593150b07f0f881f733dc0dafc63e7508967) with 31,728.18 vault shares in pool 1 already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x9847526a. withdraw, withdrawAll and harvest carry notContract, which reads the caller's code size, and pay only the caller. notContract also requires the caller to be the transaction's sender, which a migrated account that sends its own transactions passes. The stakes sit in Decubate's master contract 0x7579305a, itself a proxy, not here: its pools 0 to 3 stake ESE, 155,302.22 ESE recorded for this vault, the stakers' money; the master contract holds 173,015.40 ESE for all its stakers. The owner's transferToken, here and in the master contract, sends tokens only to that owner; no function returns a stake to its holder. The proxy's admin is a ProxyAdmin owned by 0x78b4fa34, an account without code that has sent transactions. It can replace the code, and only that would let an account with code out in place; nothing obliges it to.

At the block, 22 accounts have a stake in 4 pools; 3 of them have code, all of it EIP-7702 delegations. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 3 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0xa4a582d8, which has no code, can leave, and is refused once it has one byte of code. 0x959f5931 is refused as it is.
- Every account that ever sent the vault a transaction or appears in its events was listed, and its shares in every pool of the master contract and its code read at the block; the shares found add up to each pool's total.
- Read at the block: the master contract's pools and implementation, the vault's stakes, what the master contract holds, the ProxyAdmin's owner and that owner's code and nonce.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: #4649: every claim checked against the chain at the block; holdings, rescue paths and the proxy's owner added. The counts of 22 stakers and 3 with code stand.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 22 accounts; at 26,699,774, 3 have EIP-7702 delegations: 0x959f593150b07f0f881f733dc0dafc63e7508967, 0x03e54e02a566f664772cde4cde48fae3832a42b3, 0x57e8eb411085c7d70ed72de4df430c34fe74345f.
