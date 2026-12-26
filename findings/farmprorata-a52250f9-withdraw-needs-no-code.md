---
id: farmprorata-a52250f9-withdraw-needs-no-code
format: 2
title: 'Farmers whose account has code cannot get their LP tokens back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa52250f98293c17c894d58cf4f78c925dc8955d0"
  name: "FarmProRata"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa52250f98293c17c894d58cf4f78c925dc8955d0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f"
value:
  usd: 0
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
  source: '0xa52250f98293c17c894d58cf4f78c925dc8955d0'
  file: browser/staking10.sol
  line: 759
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xa52250f98293c17c894d58cf4f78c925dc8955d0'
  file: browser/staking10.sol
  line: 303
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xa52250f98293c17c894d58cf4f78c925dc8955d0'
  file: browser/staking10.sol
  lines:
  - 941
  - 941
  has: noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xa52250f98293c17c894d58cf4f78c925dc8955d0'
  file: browser/staking10.sol
  lines:
  - 960
  - 960
  has: noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xa52250f98293c17c894d58cf4f78c925dc8955d0'
  file: browser/staking10.sol
  line: 949
  has: transfer(msg.sender, amountToWithdraw)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xa52250f98293c17c894d58cf4f78c925dc8955d0'
  data: '0x5312ea8e0000000000000000000000000000000000000000000000000004c0c93f74186e'
  from: '0x1b927f5f8680b660be3f545a36bffca62628d762'
  is: 0x
  says: an account without code can call emergencyWithdraw for 0.00133787 LP tokens
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xa52250f98293c17c894d58cf4f78c925dc8955d0'
  data: '0x5312ea8e0000000000000000000000000000000000000000000000000004c0c93f74186e'
  from: '0x1b927f5f8680b660be3f545a36bffca62628d762'
  override:
    '0x1b927f5f8680b660be3f545a36bffca62628d762':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xabd9c284116b2e757e3d4f6e36c5050aead24e0c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa52250f98293c17c894d58cf4f78c925dc8955d0'
  is: 1998777842818440
  says: the contract holds 0.00199878 LP tokens
  for:
  - whose
  - notes
  - evidence-2
- id: holder-1
  code: '0x1b927f5f8680b660be3f545a36bffca62628d762'
  is: empty
  says: one of the six farmers has no code
  for:
  - notes
- id: holder-2
  code: '0x7e2ac9710df5a3fa4833d753f103312c5296f617'
  is: empty
  says: one of the six farmers has no code
  for:
  - notes
- id: holder-3
  code: '0x8dcfe2ce4805b7a648a818b92c654eaf3956ec20'
  is: empty
  says: one of the six farmers has no code
  for:
  - notes
- id: holder-4
  code: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  is: empty
  says: one of the six farmers has no code
  for:
  - notes
- id: holder-5
  code: '0x9d7d0ed0834df24d26a6968d0925c635ab7eff7b'
  is: empty
  says: one of the six farmers has no code
  for:
  - notes
- id: holder-6
  code: '0xf809f2f3a2e3f028aad26a809b6acb79584b0734'
  is: empty
  says: one of the six farmers has no code
  for:
  - notes
- id: owner-rescue
  source: '0xa52250f98293c17c894d58cf4f78c925dc8955d0'
  file: staking10.sol
  line: 1190
  has: require(_tokenAddr != trustedDepositTokenAddress, "Admin cannot transfer out deposit tokens from this vault!");
  says: the owner's rescue refuses the deposit token
  for:
  - notes
- id: withdraw-short
  call: '0xa52250f98293c17c894d58cf4f78c925dc8955d0'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000004c0c93f74186e'
  from: '0x1b927f5f8680b660be3f545a36bffca62628d762'
  reverts: true
  says: 'withdraw of the whole stake reverts today for 0x1b927f5f, which has no code'
  for:
  - notes
- id: weth-owed
  call: '0xa52250f98293c17c894d58cf4f78c925dc8955d0'
  fn: getPendingDivsEth(address)(uint256)
  args:
  - '0x1b927f5f8680b660be3f545a36bffca62628d762'
  is: 134258260803326864
  says: 'the farm owes 0x1b927f5f 0.13425826 WETH of rewards'
  for:
  - notes
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa52250f98293c17c894d58cf4f78c925dc8955d0'
  is: 1177485553845
  says: 'the farm holds 0.00000118 WETH'
  for:
  - notes
- id: withdraw-funded
  call: '0xa52250f98293c17c894d58cf4f78c925dc8955d0'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000004c0c93f74186e'
  from: '0x1b927f5f8680b660be3f545a36bffca62628d762'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x3582500f6102c874342fba6a77345f65df07feaea0cfb6fc369457bf812d85c4': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
  is: 0x
  says: 'with 1,000 WETH in the farm, the same withdraw goes through'
  for:
  - notes
- id: withdraw-funded-coded
  call: '0xa52250f98293c17c894d58cf4f78c925dc8955d0'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000004c0c93f74186e'
  from: '0x1b927f5f8680b660be3f545a36bffca62628d762'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x3582500f6102c874342fba6a77345f65df07feaea0cfb6fc369457bf812d85c4': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
    '0x1b927f5f8680b660be3f545a36bffca62628d762':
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
- who: "skylenet:T-01a29f53-6a3b-72e4-8114-b9406c0a56f0, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and emergencyWithdraw, the 0.00199878 LP tokens held and the six farmers' code re-run at the block; the owner's rescue refuses the deposit token."
  claims: "b7a65cb4c5294da9bd8268f5eb7c4d432692b3d00d9a63a2db6bbe5b98b57a45"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Read from the brief: every check reads as stated at the block. The farm holds less WETH than it owes the one account named; with WETH added withdraw pays it, and with code it reverts with No Contracts Allowed! emergencyWithdraw and the rest of the card are unchanged."
  claims: "ace898e2212ab3e92698bf424f8af733ef225a94e2312a0f80c57978818191a1"
- who: "skylenet:T-01a2b168-a48b-774a-a381-82dbcd0fb5b5, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block: both exits refuse an account with code, the farmer's call passes without code and is refused with one byte, and the holdings match."
  claims: "ace898e2212ab3e92698bf424f8af733ef225a94e2312a0f80c57978818191a1"
related: []
---

## What happens

This Uniswap LP farm keeps the LP tokens that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its LP tokens back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xa52250f98293c17c894d58cf4f78c925dc8955d0#code) refuse any caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0xa52250f98293c17c894d58cf4f78c925dc8955d0#code) holds 0.00199878 LP tokens. 0x1b927f5f can take out 0.00133787 LP tokens today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can't move the deposited tokens out: transferAnyERC20Token refuses them.

At the block, 6 accounts have a stake, 0.00199878 LP tokens in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. withdraw also pays the WETH reward and reverts today because the farm is short of WETH: it holds 0.00000118 and owes 0x1b927f5f alone 0.13425826. Anyone can send it WETH; with enough of it, withdraw pays an account without code. emergencyWithdraw, which gives the rewards up, works today.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x1b927f5f, which has no code, can call emergencyWithdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4825: withdraw was replayed with WETH in the farm: it is short of WETH, not broken; two sentences and five checks added.
- 2026-12-24: #5097: at 26,690,000, 6 accounts; none has code at 26,699,774.
