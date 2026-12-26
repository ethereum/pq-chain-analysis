---
id: farmprorata-16caad63-withdraw-needs-no-code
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
  address: "0x16caad63bdfc3ec4a2850336b28efe17e802b896"
  name: "FarmProRata"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x16caad63bdfc3ec4a2850336b28efe17e802b896#code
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
  source: '0x16caad63bdfc3ec4a2850336b28efe17e802b896'
  file: browser/staking3.sol
  line: 759
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x16caad63bdfc3ec4a2850336b28efe17e802b896'
  file: browser/staking3.sol
  line: 303
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x16caad63bdfc3ec4a2850336b28efe17e802b896'
  file: browser/staking3.sol
  lines:
  - 941
  - 941
  has: noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x16caad63bdfc3ec4a2850336b28efe17e802b896'
  file: browser/staking3.sol
  lines:
  - 960
  - 960
  has: noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x16caad63bdfc3ec4a2850336b28efe17e802b896'
  file: browser/staking3.sol
  line: 949
  has: transfer(msg.sender, amountToWithdraw)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x16caad63bdfc3ec4a2850336b28efe17e802b896'
  data: '0x5312ea8e00000000000000000000000000000000000000000000000200671858b9190e3a'
  from: '0x0ab03c0604a1acebea8275845768aafd551bab80'
  is: 0x
  says: an account without code can call emergencyWithdraw for 36.9225 LP tokens
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x16caad63bdfc3ec4a2850336b28efe17e802b896'
  data: '0x5312ea8e00000000000000000000000000000000000000000000000200671858b9190e3a'
  from: '0x0ab03c0604a1acebea8275845768aafd551bab80'
  override:
    '0x0ab03c0604a1acebea8275845768aafd551bab80':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x16caad63bdfc3ec4a2850336b28efe17e802b896'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x199f89ce02a219657f1ee083d2afc52753b53d13'
  is: 2314396394854448063
  says: 0x199f89ce has 2.3144 LP tokens in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x199f89ce02a219657f1ee083d2afc52753b53d13'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x16caad63bdfc3ec4a2850336b28efe17e802b896'
  data: '0x5312ea8e000000000000000000000000000000000000000000000000201e634248be7bbf'
  from: '0x199f89ce02a219657f1ee083d2afc52753b53d13'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x16caad63bdfc3ec4a2850336b28efe17e802b896'
  data: '0x5312ea8e000000000000000000000000000000000000000000000000201e634248be7bbf'
  from: '0x199f89ce02a219657f1ee083d2afc52753b53d13'
  override:
    '0x199f89ce02a219657f1ee083d2afc52753b53d13':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xba7872534a6c9097d805d8bee97e030f4e372e54'
  fn: balanceOf(address)(uint256)
  args:
  - '0x16caad63bdfc3ec4a2850336b28efe17e802b896'
  is: 67457466819335259096
  says: the contract holds 67.4575 LP tokens
  for:
  - whose
  - notes
- id: owner-rescue
  source: '0x16caad63bdfc3ec4a2850336b28efe17e802b896'
  file: staking3.sol
  line: 1190
  has: require(_tokenAddr != trustedDepositTokenAddress, "Admin cannot transfer out deposit tokens from this vault!");
  says: the owner's rescue refuses the deposit token
  for:
  - notes
- id: head-code
  code: '0x199f89ce02a219657f1ee083d2afc52753b53d13'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
- id: withdraw-short
  call: '0x16caad63bdfc3ec4a2850336b28efe17e802b896'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000200671858b9190e3a'
  from: '0x0ab03c0604a1acebea8275845768aafd551bab80'
  reverts: true
  says: 'withdraw of the whole stake reverts today for 0x0ab03c06, which has no code'
  for:
  - notes
- id: weth-owed
  call: '0x16caad63bdfc3ec4a2850336b28efe17e802b896'
  fn: getPendingDivsEth(address)(uint256)
  args:
  - '0x0ab03c0604a1acebea8275845768aafd551bab80'
  is: 2273996109413817124
  says: 'the farm owes 0x0ab03c06 2.27399611 WETH of rewards'
  for:
  - notes
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x16caad63bdfc3ec4a2850336b28efe17e802b896'
  is: 9395935611471
  says: 'the farm holds 0.0000094 WETH'
  for:
  - notes
- id: withdraw-funded
  call: '0x16caad63bdfc3ec4a2850336b28efe17e802b896'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000200671858b9190e3a'
  from: '0x0ab03c0604a1acebea8275845768aafd551bab80'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xd94be69c1967315e9d24bee9fbf9a53548896dced8fb99bbbf3b46e6861f064e': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
  is: 0x
  says: 'with 1,000 WETH in the farm, the same withdraw goes through'
  for:
  - notes
- id: withdraw-funded-coded
  call: '0x16caad63bdfc3ec4a2850336b28efe17e802b896'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000200671858b9190e3a'
  from: '0x0ab03c0604a1acebea8275845768aafd551bab80'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xd94be69c1967315e9d24bee9fbf9a53548896dced8fb99bbbf3b46e6861f064e': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
    '0x0ab03c0604a1acebea8275845768aafd551bab80':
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and emergencyWithdraw, the delegated farmer's refusal, the 67.4575 LP tokens held and every holder's code re-run at the block."
  claims: "4d62a6ce0df73d29be6c64ce55a6f01226e6b7b07701b07493fc2744e700f515"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "9208f720010f27518705419e292eab2fe974d0beec8985452faa98985b4f7e2b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Read from the brief: every check reads as stated at the block. The farm holds less WETH than it owes the one account named; with WETH added withdraw pays it, and with code it reverts with No Contracts Allowed! emergencyWithdraw and the rest of the card are unchanged."
  claims: "8288a1062cf521bd3e5500656e66b10a54043a5e39d4ad7e1773a7f61f48df84"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks and the header facts re-ran ok at the card's block. The 12-23 correction since its last outside confirmation adds checks that show what the exit does today for an account with no code (it reverts only for lack of funds, or the other payout refuses code too), and the account census is History. Only the holder who moves its account to code loses, so INFORMATIONAL holds."
  claims: "8288a1062cf521bd3e5500656e66b10a54043a5e39d4ad7e1773a7f61f48df84"
related: []
---

## What happens

This Uniswap LP farm keeps the LP tokens that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its LP tokens back. One account with a stake already has code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x16caad63bdfc3ec4a2850336b28efe17e802b896#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x199f89ce02a219657f1ee083d2afc52753b53d13) with 2.3144 LP tokens in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can't move the deposited tokens out: transferAnyERC20Token refuses them.

At the block, 7 accounts have a stake, 67.4575 LP tokens in all; 1 of them has code, all of it EIP-7702 delegations, with 2.3144 LP tokens. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. withdraw also pays the WETH reward and reverts today because the farm is short of WETH: it holds 0.0000094 and owes 0x0ab03c06 alone 2.27399611. Anyone can send it WETH; with enough of it, withdraw pays an account without code. emergencyWithdraw, which gives the rewards up, works today. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x0ab03c06, which has no code, can call emergencyWithdraw, and is refused once it has one byte of code. 0x199f89ce is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-23: #4825: withdraw was replayed with WETH in the farm: it is short of WETH, not broken; two sentences and five checks added.
- 2026-12-24: #5097: at 26,690,000, 7 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x199f89ce02a219657f1ee083d2afc52753b53d13.
