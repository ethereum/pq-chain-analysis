---
id: constantreturnstaking-6579f9cc-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their VEN back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; some accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x6579f9cc2640e91d49cc4b9dac3fd224bba34b56"
  name: "ConstantReturnStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6579f9cc2640e91d49cc4b9dac3fd224bba34b56#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9146721b99bee0ac28d8ef70f6fd8a8bed852669"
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
  source: '0x6579f9cc2640e91d49cc4b9dac3fd224bba34b56'
  file: staking.sol
  line: 547
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x6579f9cc2640e91d49cc4b9dac3fd224bba34b56'
  file: staking.sol
  line: 62
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x6579f9cc2640e91d49cc4b9dac3fd224bba34b56'
  file: staking.sol
  line: 638
  has: function withdraw(uint amountToWithdraw) external noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x6579f9cc2640e91d49cc4b9dac3fd224bba34b56'
  file: staking.sol
  line: 661
  has: function emergencyWithdraw(uint amountToWithdraw) external noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x6579f9cc2640e91d49cc4b9dac3fd224bba34b56'
  file: staking.sol
  line: 649
  has: transfer(msg.sender, amountAfterFee)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x6579f9cc2640e91d49cc4b9dac3fd224bba34b56'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000007b0db3b1c536345d07'
  from: '0x9fa2ac1ac343fb9066d7812f2716eec50666814a'
  is: 0x
  says: an account without code can call withdraw for 2,269.94 VEN
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x6579f9cc2640e91d49cc4b9dac3fd224bba34b56'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000007b0db3b1c536345d07'
  from: '0x9fa2ac1ac343fb9066d7812f2716eec50666814a'
  override:
    '0x9fa2ac1ac343fb9066d7812f2716eec50666814a':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x6579f9cc2640e91d49cc4b9dac3fd224bba34b56'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x50a60cab62375e1207ee2770a3b11035793bd418'
  is: 2264437657045515083346
  says: 0x50a60cab has 2,264.44 VEN in it
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: their-code
  code: '0x50a60cab62375e1207ee2770a3b11035793bd418'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: refused
  call: '0x6579f9cc2640e91d49cc4b9dac3fd224bba34b56'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000007ac162a393f7bf9e52'
  from: '0x50a60cab62375e1207ee2770a3b11035793bd418'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x6579f9cc2640e91d49cc4b9dac3fd224bba34b56'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000007ac162a393f7bf9e52'
  from: '0x50a60cab62375e1207ee2770a3b11035793bd418'
  override:
    '0x50a60cab62375e1207ee2770a3b11035793bd418':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xe14e06671702f0db50055388c29adc66821d933b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6579f9cc2640e91d49cc4b9dac3fd224bba34b56'
  is: 56453835497843631161522
  says: the contract holds 56,453.84 VEN
  for:
  - whose
  - notes
- id: head-code
  code: '0x50a60cab62375e1207ee2770a3b11035793bd418'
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
- who: "skylenet:T-01a29e60-2bc9-75cb-99fd-2d11b440a26b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and emergencyWithdraw, the delegated staker's refusal and the VEN balance re-run at the block; no other function returns the stake."
  claims: "d6e259c04d5ef65fd0cb0d9fd3b63616cfb2de3f9eea279861f1465e60cde55d"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "712f83de01404dbd318878cfd2f202a0445abd01023cdbe9d0f87b9cf75d82e3"
related: []
---

## What happens

This VEN staking pool keeps the VEN that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its VEN back. Some accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x6579f9cc2640e91d49cc4b9dac3fd224bba34b56#code) refuse a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x50a60cab62375e1207ee2770a3b11035793bd418) with 2,264.44 VEN in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can move tokens out with transferAnyERC20Token once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 21 accounts have a stake, 11,871.91 VEN in all; 3 of them have code, all of it EIP-7702 delegations, with 3,404.59 VEN. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 3 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x9fa2ac1a, which has no code, can call withdraw, and is refused once it has one byte of code. 0x50a60cab is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 21 accounts; at 26,699,774, 3 have EIP-7702 delegations: 0x50a60cab62375e1207ee2770a3b11035793bd418, 0xa0ba9d15defb5e4667fd14d2a65be5b4b191948e, 0x6d82b45e9a59fbe228cf2373c6bc50667bb4c40f.
