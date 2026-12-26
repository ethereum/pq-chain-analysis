---
id: farmprorata-c0c135d2-withdraw-needs-no-code
format: 2
title: 'Farmers whose account has code cannot get their LP tokens back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; some accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc0c135d29ba6bb1ca5f88571a0c45807c3015c64"
  name: "FarmProRata"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc0c135d29ba6bb1ca5f88571a0c45807c3015c64#code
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
  source: '0xc0c135d29ba6bb1ca5f88571a0c45807c3015c64'
  file: farmprorata.sol
  line: 549
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xc0c135d29ba6bb1ca5f88571a0c45807c3015c64'
  file: farmprorata.sol
  line: 302
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xc0c135d29ba6bb1ca5f88571a0c45807c3015c64'
  file: farmprorata.sol
  line: 649
  has: function withdraw(uint amountToWithdraw) external noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xc0c135d29ba6bb1ca5f88571a0c45807c3015c64'
  file: farmprorata.sol
  line: 672
  has: function emergencyWithdraw(uint amountToWithdraw) external noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xc0c135d29ba6bb1ca5f88571a0c45807c3015c64'
  file: farmprorata.sol
  line: 661
  has: transfer(msg.sender, amountAfterFee)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xc0c135d29ba6bb1ca5f88571a0c45807c3015c64'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000299f05d0b490b46a'
  from: '0xcca0c8e8e8207d1d604ebd035079016949526938'
  is: 0x
  says: an account without code can call withdraw for 2.99912 LP tokens
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xc0c135d29ba6bb1ca5f88571a0c45807c3015c64'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000299f05d0b490b46a'
  from: '0xcca0c8e8e8207d1d604ebd035079016949526938'
  override:
    '0xcca0c8e8e8207d1d604ebd035079016949526938':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xc0c135d29ba6bb1ca5f88571a0c45807c3015c64'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x8b3f14f0582fbf275be87d265c931b4dfd5f13b7'
  is: 116668878926828301
  says: 0x8b3f14f0 has 0.116669 LP tokens in it
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: their-code
  code: '0x8b3f14f0582fbf275be87d265c931b4dfd5f13b7'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: refused
  call: '0xc0c135d29ba6bb1ca5f88571a0c45807c3015c64'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000019e7dba2cc6d30d'
  from: '0x8b3f14f0582fbf275be87d265c931b4dfd5f13b7'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xc0c135d29ba6bb1ca5f88571a0c45807c3015c64'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000019e7dba2cc6d30d'
  from: '0x8b3f14f0582fbf275be87d265c931b4dfd5f13b7'
  override:
    '0x8b3f14f0582fbf275be87d265c931b4dfd5f13b7':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xf4cd3d3fda8d7fd6c5a500203e38640a70bf9577'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc0c135d29ba6bb1ca5f88571a0c45807c3015c64'
  is: 4766223025367492084
  says: the contract holds 4.76622 LP tokens
  for:
  - whose
  - notes
- id: head-code
  code: '0x8b3f14f0582fbf275be87d265c931b4dfd5f13b7'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and emergencyWithdraw, the delegated farmer's refusal and the LP balance re-run at the block; no other function returns the stake."
  claims: "b8bcb87296b210037e11f50f3ebfecd6884d9775b6bb181cb1892f29f0817e7b"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "e0358f54edabcc971b6dde117721d4c42c5d2bc7dc9e0331f3d2e496d5a70831"
related: []
---

## What happens

This Yf-DAI farm keeps the LP tokens that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its LP tokens back. Some accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xc0c135d29ba6bb1ca5f88571a0c45807c3015c64#code) refuse a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x8b3f14f0582fbf275be87d265c931b4dfd5f13b7) with 0.116669 LP tokens in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can't move the deposited tokens out: transferAnyERC20Token refuses them.

At the block, 14 accounts have a stake, 4.76622 LP tokens in all; 2 of them have code, all of it EIP-7702 delegations, with 0.116676 LP tokens. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 2 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xcca0c8e8, which has no code, can call withdraw, and is refused once it has one byte of code. 0x8b3f14f0 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 14 accounts; at 26,699,774, 2 have EIP-7702 delegations: 0x50a60cab62375e1207ee2770a3b11035793bd418, 0x8b3f14f0582fbf275be87d265c931b4dfd5f13b7.
