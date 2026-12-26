---
id: farmprorata-8b0e324e-withdraw-needs-no-code
format: 2
title: 'Farmers whose account has code cannot get their LP tokens back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with a stake already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x8b0e324eede360cab670a6ad12940736d74f701e"
  name: "FarmProRata"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8b0e324eede360cab670a6ad12940736d74f701e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f"
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0x8b0e324eede360cab670a6ad12940736d74f701e'
  file: browser/staking14.sol
  line: 759
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x8b0e324eede360cab670a6ad12940736d74f701e'
  file: browser/staking14.sol
  line: 303
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x8b0e324eede360cab670a6ad12940736d74f701e'
  file: browser/staking14.sol
  lines:
  - 941
  - 941
  has: noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x8b0e324eede360cab670a6ad12940736d74f701e'
  file: browser/staking14.sol
  lines:
  - 960
  - 960
  has: noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x8b0e324eede360cab670a6ad12940736d74f701e'
  file: browser/staking14.sol
  line: 949
  has: transfer(msg.sender, amountToWithdraw)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x8b0e324eede360cab670a6ad12940736d74f701e'
  data: '0x5312ea8e000000000000000000000000000000000000000000000000000008ca5aaae68d'
  from: '0x4d55fb73c65de29b8251aba448fa9656fa30b573'
  is: 0x
  says: an account without code can call emergencyWithdraw for 9.6652e-06 LP tokens
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x8b0e324eede360cab670a6ad12940736d74f701e'
  data: '0x5312ea8e000000000000000000000000000000000000000000000000000008ca5aaae68d'
  from: '0x4d55fb73c65de29b8251aba448fa9656fa30b573'
  override:
    '0x4d55fb73c65de29b8251aba448fa9656fa30b573':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x8b0e324eede360cab670a6ad12940736d74f701e'
  fn: depositedTokens(address)(uint256)
  args:
  - '0xfeedfe9c2acb949ef80b0fa714e282d66bd2f955'
  is: 4916921683616
  says: 0xfeedfe9c has 4.91692e-06 LP tokens in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0xfeedfe9c2acb949ef80b0fa714e282d66bd2f955'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x8b0e324eede360cab670a6ad12940736d74f701e'
  data: '0x5312ea8e00000000000000000000000000000000000000000000000000000478cf5ecea0'
  from: '0xfeedfe9c2acb949ef80b0fa714e282d66bd2f955'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x8b0e324eede360cab670a6ad12940736d74f701e'
  data: '0x5312ea8e00000000000000000000000000000000000000000000000000000478cf5ecea0'
  from: '0xfeedfe9c2acb949ef80b0fa714e282d66bd2f955'
  override:
    '0xfeedfe9c2acb949ef80b0fa714e282d66bd2f955':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x44b77e9ce8a20160290fcbaa44196744f354c1b7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8b0e324eede360cab670a6ad12940736d74f701e'
  is: 15238119249197
  says: the contract holds 1.52381e-05 LP tokens
  for:
  - whose
  - notes
- id: holders
  call: '0x8b0e324eede360cab670a6ad12940736d74f701e'
  fn: 'getNumberOfHolders()(uint256)'
  is: 3
  says: 'three accounts have a stake'
  for:
  - notes
  - evidence-2
- id: total
  call: '0x8b0e324eede360cab670a6ad12940736d74f701e'
  fn: 'totalTokens()(uint256)'
  is: 15238119249197
  says: 'the farm records 0.0000152381 LP tokens staked in all'
  for:
  - notes
  - whose
- id: transfer-any
  source: '0x8b0e324eede360cab670a6ad12940736d74f701e'
  file: 'browser/staking14.sol'
  line: 1190
  has: 'require(_tokenAddr != trustedDepositTokenAddress, "Admin cannot transfer out deposit tokens from this vault!");'
  says: 'the owner cannot transfer out the deposited LP token'
  for:
  - notes
- id: holder-1
  code: '0x4d55fb73c65de29b8251aba448fa9656fa30b573'
  is: empty
  says: 'one of the three farmers has no code'
  for:
  - notes
- id: holder-2
  code: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  is: empty
  says: 'one of the three farmers has no code'
  for:
  - notes

- id: head-code
  code: '0xfeedfe9c2acb949ef80b0fa714e282d66bd2f955'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
- id: withdraw-short
  call: '0x8b0e324eede360cab670a6ad12940736d74f701e'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000000008ca5aaae68d'
  from: '0x4d55fb73c65de29b8251aba448fa9656fa30b573'
  reverts: true
  says: 'withdraw of the whole stake reverts today for 0x4d55fb73, which has no code'
  for:
  - notes
- id: weth-owed
  call: '0x8b0e324eede360cab670a6ad12940736d74f701e'
  fn: getPendingDivsEth(address)(uint256)
  args:
  - '0x4d55fb73c65de29b8251aba448fa9656fa30b573'
  is: 56172637687647843
  says: 'the farm owes 0x4d55fb73 0.05617264 WETH of rewards'
  for:
  - notes
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8b0e324eede360cab670a6ad12940736d74f701e'
  is: 468926348867243
  says: 'the farm holds 0.00046893 WETH'
  for:
  - notes
- id: withdraw-funded
  call: '0x8b0e324eede360cab670a6ad12940736d74f701e'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000000008ca5aaae68d'
  from: '0x4d55fb73c65de29b8251aba448fa9656fa30b573'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xd1de06953ad4cbebb1717b0435e735b037b07da8796cdf369b33ec28d45ca638': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
  is: 0x
  says: 'with 1,000 WETH in the farm, the same withdraw goes through'
  for:
  - notes
- id: withdraw-funded-coded
  call: '0x8b0e324eede360cab670a6ad12940736d74f701e'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000000008ca5aaae68d'
  from: '0x4d55fb73c65de29b8251aba448fa9656fa30b573'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xd1de06953ad4cbebb1717b0435e735b037b07da8796cdf369b33ec28d45ca638': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
    '0x4d55fb73c65de29b8251aba448fa9656fa30b573':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: 'with that WETH, withdraw still refuses the account once it has code'
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f53-5bfe-71d9-a198-59f55b8fb9b8, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node pass and match the verified source: withdraw and emergencyWithdraw carry noContractsAllowed on extcodesize(msg.sender), pay only the caller, and revert with 'No Contracts Allowed!' once the caller has code. The farm holds and records 0.0000152381 LP tokens for 3 stakers, one of them 0xfeedfe9c with an EIP-7702 delegation and 4.91692e-06 LP staked whose withdrawal is refused today and passes once its delegation is cleared; the owner cannot move the deposited token out. No other card covers this address."
  claims: "5f6e99f64e8c8341976f4345273a3cc337e7cf2eb4dd5b3a622a541be737f266"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "a384f0c43a0291810f94a14cb2f16344557dbaaeb50b2da85a5a4c214feddf29"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Read from the brief: every check reads as stated at the block. The farm holds less WETH than it owes the one account named; with WETH added withdraw pays it, and with code it reverts with No Contracts Allowed! emergencyWithdraw and the rest of the card are unchanged."
  claims: "697438d5fb9f4cb26b22f8a9a2014bf8bcc6787c99d54847b434aadd483a32a4"
- who: "skylenet:T-01a2b168-a48b-774a-a381-82dbcd0fb5b5, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block: both exits refuse an account with code, the delegated farmer's call is refused and passes once cleared, and the holdings and holders match."
  claims: "697438d5fb9f4cb26b22f8a9a2014bf8bcc6787c99d54847b434aadd483a32a4"
related: []
---

## What happens

This Uniswap LP farm keeps the LP tokens that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its LP tokens back. One account with a stake already has code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x8b0e324eede360cab670a6ad12940736d74f701e#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0xfeedfe9c2acb949ef80b0fa714e282d66bd2f955) with 4.91692e-06 LP tokens in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can't move the deposited tokens out: transferAnyERC20Token refuses them.

At the block, 3 accounts have a stake, 1.52381e-05 LP tokens in all; 1 of them has code, all of it EIP-7702 delegations, with 4.91692e-06 LP tokens. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. withdraw also pays the WETH reward and reverts today because the farm is short of WETH: it holds 0.00046893 and owes 0x4d55fb73 alone 0.05617264. Anyone can send it WETH; with enough of it, withdraw pays an account without code. emergencyWithdraw, which gives the rewards up, works today. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x4d55fb73, which has no code, can call emergencyWithdraw, and is refused once it has one byte of code. 0xfeedfe9c is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-23: #4825: withdraw was replayed with WETH in the farm: it is short of WETH, not broken; two sentences and five checks added.
- 2026-12-24: #5097: at 26,690,000, 3 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0xfeedfe9c2acb949ef80b0fa714e282d66bd2f955.
