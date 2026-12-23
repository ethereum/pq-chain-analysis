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

At the block, 6 accounts have a stake, 0.00199878 LP tokens in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. withdraw, which also pays rewards, fails for everyone tried; emergencyWithdraw, which gives them up, still works.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x1b927f5f, which has no code, can call emergencyWithdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
