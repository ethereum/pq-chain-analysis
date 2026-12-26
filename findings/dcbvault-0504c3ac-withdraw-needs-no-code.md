---
id: dcbvault-0504c3ac-withdraw-needs-no-code
format: 2
title: 'Stakers of this Decubate vault whose account has code cannot leave'
status: confirmed
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 7 accounts with a stake already have some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x0504c3ac261e8119c7daffdbf487e318467f861a"
  name: "DCBVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0504c3ac261e8119c7daffdbf487e318467f861a#code
  proxy_of: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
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
  storage: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000378dd49c82c64152fbe0441391f564c4f59aea18'
  says: the proxy runs the code at 0x378dd49c
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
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
  source: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
  file: '@openzeppelin/contracts-upgradeable/utils/AddressUpgradeable.sol'
  line: 41
  has: return account.code.length > 0;
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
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
  source: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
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
  source: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
  file: project:/contracts/DCBVault.sol
  line: 240
  has: token.safeTransfer(msg.sender, currentAmount);
  says: the stake goes to the caller
  for:
  - what
  - notes
- id: plain-stake
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  data: '0xb9d02df40000000000000000000000000000000000000000000000000000000000000004000000000000000000000000d79b497c9bdf6e0d0fd0e57b9d965d107eec6aee'
  is: '0x0000000000000000000000000000000000000000000190109eb32f433a6849e300000000000000000000000000000000000000000000000000000000666a02d700000000000000000000000000000000000000000001b61c6414fec66df800000000000000000000000000000000000000000000000000000000000000000000'
  says: 0xd79b497c has 1,889,253.18 vault shares in pool 4
  for:
  - notes
- id: plain
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000190109eb32f433a6849e3'
  from: '0xd79b497c9bdf6e0d0fd0e57b9d965d107eec6aee'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  data: '0x441a3e7000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000190109eb32f433a6849e3'
  from: '0xd79b497c9bdf6e0d0fd0e57b9d965d107eec6aee'
  override:
    '0xd79b497c9bdf6e0d0fd0e57b9d965d107eec6aee':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0xa038df4fadf1948929fad6ec44650a73f47b31c4'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  data: '0xb9d02df40000000000000000000000000000000000000000000000000000000000000005000000000000000000000000a038df4fadf1948929fad6ec44650a73f47b31c4'
  is: '0x000000000000000000000000000000000000000000027b46536c66c8e300000000000000000000000000000000000000000000000000000000000000671976b3000000000000000000000000000000000000000000027b46536c66c8e30000000000000000000000000000000000000000000000000000000000000000000000'
  says: 0xa038df4f has 3,000,000 vault shares in pool 5
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000027b46536c66c8e3000000'
  from: '0xa038df4fadf1948929fad6ec44650a73f47b31c4'
  reverts_with: contract not allowed
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000027b46536c66c8e3000000'
  from: '0xa038df4fadf1948929fad6ec44650a73f47b31c4'
  override:
    '0xa038df4fadf1948929fad6ec44650a73f47b31c4':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: exit-harvest
  source: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
  file: project:/contracts/DCBVault.sol
  line: 249
  has: function harvest(uint256 _pid) public notContract whenNotPaused {
  says: harvest carries the same check
  for:
  - notes
- id: origin
  source: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
  file: project:/contracts/DCBVault.sol
  line: 53
  has: require(msg.sender == tx.origin, "proxy contract not allowed");
  says: the check also requires the caller to be the transaction's sender
  for:
  - notes
- id: rescue
  source: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
  file: project:/contracts/DCBVault.sol
  line: 177
  has: bool success = token.transfer(address(owner()), _amount);
  says: the owner's transferToken sends tokens only to the owner
  for:
  - notes
  - evidence-1
- id: masterchef
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  fn: masterchef()(address)
  is: '0xfd2acda628fbf0ef99d802052dd96cb9d4720fea'
  says: the vault stakes in the master contract at 0xfd2acda6
  for:
  - notes
  - whose
- id: mc-impl
  storage: '0xfd2acda628fbf0ef99d802052dd96cb9d4720fea'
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
  call: '0xfd2acda628fbf0ef99d802052dd96cb9d4720fea'
  fn: poolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 0
  is:
  - 183
  - 0
  - 637318047684738667985639
  - 1707070655
  - 1738681200
  - 5000000000000000000000000
  - '0xcdb4a8742ed7d0259b51e3454c46c9d6c48d5e88'
  says: pool 0 of the master contract stakes GPT (0xcdb4a874)
  for:
  - notes
- id: held-0
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  fn: balanceOf(uint256)(uint256)
  args:
  - 0
  is: 637318047684738667985639
  says: the vault's stake in pool 0 is 637,318.05 GPT
  for:
  - notes
  - whose
- id: pool-1
  call: '0xfd2acda628fbf0ef99d802052dd96cb9d4720fea'
  fn: poolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 1
  is:
  - 224
  - 90
  - 199687239399265329742560
  - 1707103187
  - 1754136000
  - 5000000000000000000000000
  - '0xcdb4a8742ed7d0259b51e3454c46c9d6c48d5e88'
  says: pool 1 of the master contract stakes GPT (0xcdb4a874)
  for:
  - notes
- id: held-1
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  fn: balanceOf(uint256)(uint256)
  args:
  - 1
  is: 199687239399265329742560
  says: the vault's stake in pool 1 is 199,687.24 GPT
  for:
  - notes
  - whose
- id: pool-2
  call: '0xfd2acda628fbf0ef99d802052dd96cb9d4720fea'
  fn: poolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 2
  is:
  - 264
  - 180
  - 3131465854910048013336182
  - 1707103319
  - 1769630400
  - 7500000000000000000000000
  - '0xcdb4a8742ed7d0259b51e3454c46c9d6c48d5e88'
  says: pool 2 of the master contract stakes GPT (0xcdb4a874)
  for:
  - notes
- id: held-2
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  fn: balanceOf(uint256)(uint256)
  args:
  - 2
  is: 3131465854910048013336182
  says: the vault's stake in pool 2 is 3,131,465.85 GPT
  for:
  - notes
  - whose
- id: pool-4
  call: '0xfd2acda628fbf0ef99d802052dd96cb9d4720fea'
  fn: poolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 4
  is:
  - 301
  - 365
  - 10899992922919192040660417
  - 1707103583
  - 1801771200
  - 12500000000000000000000000
  - '0xcdb4a8742ed7d0259b51e3454c46c9d6c48d5e88'
  says: pool 4 of the master contract stakes GPT (0xcdb4a874)
  for:
  - notes
- id: held-4
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  fn: balanceOf(uint256)(uint256)
  args:
  - 4
  is: 10899992922919192040660417
  says: the vault's stake in pool 4 is 10,899,992.92 GPT
  for:
  - notes
  - whose
- id: pool-5
  call: '0xfd2acda628fbf0ef99d802052dd96cb9d4720fea'
  fn: poolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 5
  is:
  - 150
  - 180
  - 3393194672580687149164495
  - 1729716119
  - 1751229660
  - 100000000000000000000000000
  - '0xcdb4a8742ed7d0259b51e3454c46c9d6c48d5e88'
  says: pool 5 of the master contract stakes GPT (0xcdb4a874)
  for:
  - notes
- id: held-5
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  fn: balanceOf(uint256)(uint256)
  args:
  - 5
  is: 3393194672580687149164495
  says: the vault's stake in pool 5 is 3,393,194.67 GPT
  for:
  - notes
  - whose
- id: mc-held
  call: '0xcdb4a8742ed7d0259b51e3454c46c9d6c48d5e88'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfd2acda628fbf0ef99d802052dd96cb9d4720fea'
  is: 7258685283603773239359217
  says: the master contract holds 7,258,685.28 GPT for all its stakers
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
  code: '0x089127f0b4d933d2beaf54267ea8bded85744899'
  is: delegation
  says: one of the 7 stakers with code has a delegation
  for:
  - notes
- id: stake-2
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  fn: users(uint256,address)(uint256,uint256,uint256,uint256)
  args:
  - 1
  - '0x089127f0b4d933d2beaf54267ea8bded85744899'
  is:
  - 15619155025440905461762
  - 1715836883
  - 16548170000000000000000
  - 0
  says: one of the 7 coded stakers has shares in pool 1
  for:
  - notes
- id: code-3
  code: '0x6bfa14a589a4213677cca49205537f3aa091a1b4'
  is: delegation
  says: one of the 7 stakers with code has a delegation
  for:
  - notes
- id: stake-3
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  fn: users(uint256,address)(uint256,uint256,uint256,uint256)
  args:
  - 2
  - '0x6bfa14a589a4213677cca49205537f3aa091a1b4'
  is:
  - 62017722209375567819084
  - 1711653755
  - 64080000000000000000000
  - 0
  says: one of the 7 coded stakers has shares in pool 2
  for:
  - notes
- id: code-4
  code: '0x880e14298dd46418806f7b5e12b92aa9873bb5d4'
  is: delegation
  says: one of the 7 stakers with code has a delegation
  for:
  - notes
- id: stake-4
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  fn: users(uint256,address)(uint256,uint256,uint256,uint256)
  args:
  - 2
  - '0x880e14298dd46418806f7b5e12b92aa9873bb5d4'
  is:
  - 61087743850598874174151
  - 1735674683
  - 77039680000000000000000
  - 0
  says: one of the 7 coded stakers has shares in pool 2
  for:
  - notes
- id: code-5
  code: '0xa5b7b4eb029295159d9b3df038b343a2169032d3'
  is: delegation
  says: one of the 7 stakers with code has a delegation
  for:
  - notes
- id: stake-5
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  fn: users(uint256,address)(uint256,uint256,uint256,uint256)
  args:
  - 0
  - '0xa5b7b4eb029295159d9b3df038b343a2169032d3'
  is:
  - 24743955534316508091076
  - 1709097851
  - 25000000000000000000000
  - 0
  says: one of the 7 coded stakers has shares in pool 0
  for:
  - notes
- id: code-6
  code: '0xad629e74ba0f553816e32df476d4422668708fd9'
  is: delegation
  says: one of the 7 stakers with code has a delegation
  for:
  - notes
- id: stake-6
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  fn: users(uint256,address)(uint256,uint256,uint256,uint256)
  args:
  - 2
  - '0xad629e74ba0f553816e32df476d4422668708fd9'
  is:
  - 58224171687843544020249
  - 1709089187
  - 58997100000000000000000
  - 0
  says: one of the 7 coded stakers has shares in pool 2
  for:
  - notes
- id: code-7
  code: '0xc0682d80cb3c6bc921f3f4672f814b6b4d476a70'
  is: delegation
  says: one of the 7 stakers with code has a delegation
  for:
  - notes
- id: stake-7
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  fn: users(uint256,address)(uint256,uint256,uint256,uint256)
  args:
  - 4
  - '0xc0682d80cb3c6bc921f3f4672f814b6b4d476a70'
  is:
  - 40712921433319093709506
  - 1715833907
  - 43511850000000000000000
  - 0
  says: one of the 7 coded stakers has shares in pool 4
  for:
  - notes
- id: vault-owner
  call: '0x0504c3ac261e8119c7daffdbf487e318467f861a'
  fn: owner()(address)
  is: '0xa038df4fadf1948929fad6ec44650a73f47b31c4'
  says: the vault's owner is 0xa038df4f, the staker with a delegation in pool 5
  for:
  - notes
- id: head-code
  code: '0xa038df4fadf1948929fad6ec44650a73f47b31c4'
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
  note: "tools/verify_card.py, another model, from --prepare: notContract gates withdraw, withdrawAll, harvest; a staker with code is refused, one without passes; 7 coded stakers read; transferToken pays only owners; ProxyAdmin owner is live"
  claims: "1cf34174c199caa4e8dc4793d20a89a5a2559392e9d85f0e074109be2aa4a72c"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "3099b1a705214ff1eec9f9ff3a6f78b6836740cdf5037298923479ca0120d667"
related: []
---

## What happens

This Decubate staking vault gives users their stake back only when the user itself calls. That call refuses an account that has code. A staker whose account moves to code can't leave until the contract is upgraded. 7 stakers already have code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0x378dd49c82c64152fbe0441391f564c4f59aea18#code) refuse a caller that has code. No other function returns a stake to its owner.
- [A staker](https://etherscan.io/address/0xa038df4fadf1948929fad6ec44650a73f47b31c4) with 3,000,000 vault shares in pool 5 already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x378dd49c. withdraw, withdrawAll and harvest carry notContract, which reads the caller's code size, and pay only the caller. notContract also requires the caller to be the transaction's sender, which a migrated account that sends its own transactions passes. The stakes sit in Decubate's master contract 0xfd2acda6, itself a proxy, not here: its pools 0, 1, 2, 4 and 5 stake GPT, 18,261,658.74 GPT recorded for this vault, the stakers' money; the master contract holds 7,258,685.28 GPT for all its stakers, less than it records for this vault. The owner's transferToken, here and in the master contract, sends tokens only to that owner; no function returns a stake to its holder. The vault's owner is 0xa038df4f, itself a staker with a delegation. The proxy's admin is a ProxyAdmin owned by 0x78b4fa34, an account without code that has sent transactions. It can replace the code, and only that would let an account with code out in place; nothing obliges it to.

At the block, 38 accounts have a stake in 5 pools; 7 of them have code, all of it EIP-7702 delegations. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 7 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0xd79b497c, which has no code, can leave, and is refused once it has one byte of code. 0xa038df4f is refused as it is.
- Every account that ever sent the vault a transaction or appears in its events was listed, and its shares in every pool of the master contract and its code read at the block; the shares found add up to each pool's total.
- Read at the block: the master contract's pools and implementation, the vault's stakes, what the master contract holds, the ProxyAdmin's owner and that owner's code and nonce.

### History
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: #4649: every claim checked against the chain at the block; holdings, rescue paths and the proxy's owner added. The counts of 38 stakers and 7 with code stand.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 38 accounts; at 26,699,774, 7 have EIP-7702 delegations: 0xa038df4fadf1948929fad6ec44650a73f47b31c4, 0x089127f0b4d933d2beaf54267ea8bded85744899, 0x6bfa14a589a4213677cca49205537f3aa091a1b4, 0x880e14298dd46418806f7b5e12b92aa9873bb5d4, 0xa5b7b4eb029295159d9b3df038b343a2169032d3, 0xad629e74ba0f553816e32df476d4422668708fd9, 0xc0682d80cb3c6bc921f3f4672f814b6b4d476a70.
