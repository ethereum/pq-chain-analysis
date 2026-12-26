---
id: autohelix-abc7303d-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their HELIX back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 2 accounts with a stake already have some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xabc7303d27658a277830a1f64b3ca77dffa10483"
  name: "AutoHelix"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xabc7303d27658a277830a1f64b3ca77dffa10483#code
  proxy_of: '0xf11e35518f4fc8141bf5661130fcf75065bc35c8'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x39f746cc364417a3bee37595dec4d13ff87960b0"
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
  storage: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f11e35518f4fc8141bf5661130fcf75065bc35c8'
  says: the proxy runs the code at 0xf11e3551
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0xf11e35518f4fc8141bf5661130fcf75065bc35c8'
  file: contracts/staking/AutoHelix.sol
  line: 86
  has: 'require(!AddressUpgradeable.isContract(msg.sender), "AutoHelix: contract not allowed");'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xf11e35518f4fc8141bf5661130fcf75065bc35c8'
  file: '@openzeppelin/contracts-upgradeable/utils/AddressUpgradeable.sol'
  line: 41
  has: return account.code.length > 0;
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xf11e35518f4fc8141bf5661130fcf75065bc35c8'
  file: contracts/staking/AutoHelix.sol
  lines:
  - 305
  - 305
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-withdrawall
  source: '0xf11e35518f4fc8141bf5661130fcf75065bc35c8'
  file: contracts/staking/AutoHelix.sol
  lines:
  - 153
  - 153
  has: notContract
  says: withdrawAll carries that check
  for:
  - what
  - evidence-1
- id: plain-stake
  call: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  data: '0x1959a002000000000000000000000000de2ed29b1eae81c221b9fb4c72378e1dbe6cf53e'
  is: '0x000000000000000000000000000000000000000000003b1931ec1762799e77c90000000000000000000000000000000000000000000000000000000062dcf321000000000000000000000000000000000000000000005225bcbaf34cf74b57e60000000000000000000000000000000000000000000000000000000062fdf192'
  says: 0xde2ed29b has 279,084.39 vault shares
  for:
  - notes
- id: plain
  call: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000003b1931ec1762799e77c9'
  from: '0xde2ed29b1eae81c221b9fb4c72378e1dbe6cf53e'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000003b1931ec1762799e77c9'
  from: '0xde2ed29b1eae81c221b9fb4c72378e1dbe6cf53e'
  override:
    '0xde2ed29b1eae81c221b9fb4c72378e1dbe6cf53e':
      code: '0x00'
  reverts_with: 'AutoHelix: contract not allowed'
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x7d9f5398bb4c8967f71ba2e8b09bf2aa4746b809'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  data: '0x1959a0020000000000000000000000007d9f5398bb4c8967f71ba2e8b09bf2aa4746b809'
  is: '0x00000000000000000000000000000000000000000000046c114ccc63a24cdcfe00000000000000000000000000000000000000000000000000000000633c6ef30000000000000000000000000000000000000000000007dfd9107e91b17a0e7f00000000000000000000000000000000000000000000000000000000633c6ef3'
  says: 0x7d9f5398 has 20,882.96 vault shares
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000046c114ccc63a24cdcfe'
  from: '0x7d9f5398bb4c8967f71ba2e8b09bf2aa4746b809'
  reverts_with: 'AutoHelix: contract not allowed'
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000046c114ccc63a24cdcfe'
  from: '0x7d9f5398bb4c8967f71ba2e8b09bf2aa4746b809'
  override:
    '0x7d9f5398bb4c8967f71ba2e8b09bf2aa4746b809':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: origin
  source: '0xf11e35518f4fc8141bf5661130fcf75065bc35c8'
  file: contracts/staking/AutoHelix.sol
  line: 87
  has: 'require(msg.sender == tx.origin, "AutoHelix: proxy not allowed");'
  says: the same check refuses a caller that did not send the transaction
  for:
  - notes
- id: pay
  source: '0xf11e35518f4fc8141bf5661130fcf75065bc35c8'
  file: contracts/staking/AutoHelix.sol
  line: 342
  has: TransferHelper.safeTransfer(address(token), msg.sender, currentAmount);
  says: withdraw pays the caller
  for:
  - notes
- id: emergency
  source: '0xf11e35518f4fc8141bf5661130fcf75065bc35c8'
  file: contracts/staking/AutoHelix.sol
  line: 236
  has: IMasterChef(masterChef).emergencyWithdraw(0);
  says: the owner's emergency call brings the vault's stake back from MasterChef to the vault
  for:
  - notes
- id: stuck
  source: '0xf11e35518f4fc8141bf5661130fcf75065bc35c8'
  file: contracts/staking/AutoHelix.sol
  line: 243
  has: 'require(_token != address(token), "AutoHelix: invalid token");'
  says: the owner's token recovery refuses HELIX
  for:
  - notes
- id: owner
  call: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  fn: owner()(address)
  args: []
  is: '0x50aa3d33800a1bf4b8ed76740fd52dfb4bb503e7'
  says: the vault's owner is 0x50aa3d33
  for:
  - notes
- id: admin
  storage: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000039f746cc364417a3bee37595dec4d13ff87960b0'
  says: the proxy's admin is 0x39f746cc
  for:
  - notes
- id: admin-owner
  call: '0x39f746cc364417a3bee37595dec4d13ff87960b0'
  fn: owner()(address)
  args: []
  is: '0xb75a9f255767bbb6469308250dd09a132eb4b10e'
  says: that ProxyAdmin is owned by 0xb75a9f25
  for:
  - notes
- id: admin-owner-code
  code: '0xb75a9f255767bbb6469308250dd09a132eb4b10e'
  is: empty
  says: that owner is an account without code
  for:
  - notes
- id: admin-owner-nonce
  nonce: '0xb75a9f255767bbb6469308250dd09a132eb4b10e'
  min: 1
  says: that owner has sent transactions
  for:
  - notes
- id: held
  call: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  fn: balanceOf()(uint256)
  args: []
  is: 2485237031429450765724380
  says: the vault and its MasterChef stake hold 2,485,237.03 HELIX
  for:
  - whose
  - notes
- id: shares
  call: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  fn: totalShares()(uint256)
  args: []
  is: 740130693726933057906144
  says: the vault records 740,130.69 shares
  for:
  - notes
- id: code-2
  code: '0xfbe6006a193560150f63902b7c8b69fa8739bc95'
  is: delegation
  says: 'one of the 2 stakers with code has a delegation'
  for:
  - notes
- id: stake-2
  call: '0xabc7303d27658a277830a1f64b3ca77dffa10483'
  data: '0x1959a002000000000000000000000000fbe6006a193560150f63902b7c8b69fa8739bc95'
  is: '0x00000000000000000000000000000000000000000000013ec1b8e5bdfbd112080000000000000000000000000000000000000000000000000000000062e4467c00000000000000000000000000000000000000000000018645b6fe31b660eb790000000000000000000000000000000000000000000000000000000062e4467c'
  says: 'one of the 2 coded stakers has its vault shares'
  for:
  - notes
- id: head-code
  code: '0x7d9f5398bb4c8967f71ba2e8b09bf2aa4746b809'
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
  note: "tools/verify_card.py, another model, from --prepare: notContract gates withdraw and withdrawAll; 2 coded depositors read, 0x7d9f5398 refused today and passes once cleared; owner functions pay no depositor; ProxyAdmin owner is live"
  claims: "ce7f3ff6d3861665dab844cbab20570cc9be28d90ce669990f5769fcfb613195"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "f54b99d874c9802f13313f9fa83125849030879c12e363c02a18addbb6652fc2"
related: []
---

## What happens

This vault stakes the HELIX that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can't leave until the contract is upgraded. 2 stakers already have code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0xf11e35518f4fc8141bf5661130fcf75065bc35c8#code) refuse a caller that has code. No other function returns a deposit to its owner.
- [A staker](https://etherscan.io/address/0x7d9f5398bb4c8967f71ba2e8b09bf2aa4746b809) with 20,882.96 vault shares already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0xf11e3551. withdraw and withdrawAll carry notContract, which reads the caller's code size, and pay only the caller; notContract also refuses a caller that did not send the transaction itself. Shares are recorded per account and can't be transferred. The vault's owner, 0x50aa3d33, can bring the vault's stake back from MasterChef and recover tokens other than HELIX; none of its functions pays a depositor. The proxy's admin is a ProxyAdmin owned by 0xb75a9f25, an account without code that has sent transactions. Only its upgrade would let an account with code out in place; nothing obliges it to.

At the block, 56 accounts have 740,130.69 vault shares; 2 of them have code, all of it EIP-7702 delegations, with 26,762.98 shares. The vault holds 2,485,237.03 HELIX, most of it staked in MasterChef. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 2 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0xde2ed29b, which has no code, can leave, and is refused once it has one byte of code. 0x7d9f5398 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its shares and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 56 accounts; at 26,699,774, 2 have EIP-7702 delegations: 0x7d9f5398bb4c8967f71ba2e8b09bf2aa4746b809, 0xfbe6006a193560150f63902b7c8b69fa8739bc95.
