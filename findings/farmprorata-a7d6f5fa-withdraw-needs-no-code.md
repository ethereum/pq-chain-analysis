---
id: farmprorata-a7d6f5fa-withdraw-needs-no-code
format: 2
title: 'Farmers whose account has code cannot get their LP tokens back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 5 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e"
  name: "FarmProRata"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e#code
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
  source: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  file: browser/staking1.sol
  line: 759
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  file: browser/staking1.sol
  line: 303
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  file: browser/staking1.sol
  lines:
  - 941
  - 941
  has: noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  file: browser/staking1.sol
  lines:
  - 960
  - 960
  has: noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  file: browser/staking1.sol
  line: 949
  has: transfer(msg.sender, amountToWithdraw)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  data: '0x5312ea8e000000000000000000000000000000000000000000000001c3d831c6eb233ce4'
  from: '0x8c338a32060dc1627240a5f6cd08588a323742fd'
  is: 0x
  says: an account without code can call emergencyWithdraw for 32.5588 LP tokens
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  data: '0x5312ea8e000000000000000000000000000000000000000000000001c3d831c6eb233ce4'
  from: '0x8c338a32060dc1627240a5f6cd08588a323742fd'
  override:
    '0x8c338a32060dc1627240a5f6cd08588a323742fd':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x766c2127e4f9c12455d6710e7fde46f4e02b7e57'
  is: 5450282988529847957
  says: 0x766c2127 has 5.45028 LP tokens in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x766c2127e4f9c12455d6710e7fde46f4e02b7e57'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  data: '0x5312ea8e0000000000000000000000000000000000000000000000004ba34b8050ad0e95'
  from: '0x766c2127e4f9c12455d6710e7fde46f4e02b7e57'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  data: '0x5312ea8e0000000000000000000000000000000000000000000000004ba34b8050ad0e95'
  from: '0x766c2127e4f9c12455d6710e7fde46f4e02b7e57'
  override:
    '0x766c2127e4f9c12455d6710e7fde46f4e02b7e57':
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
  - '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  is: 130000100642809349589
  says: the contract holds 130 LP tokens
  for:
  - whose
  - notes
- id: their-stake-2
  call: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x2389b162e4d22ad91b8820da0652f6cf115f33d5'
  is: 4098388264757549095
  says: another holder with a stake has 4.09839 LP tokens
  for:
  - notes
- id: their-code-2
  code: '0x2389b162e4d22ad91b8820da0652f6cf115f33d5'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: their-stake-3
  call: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x45a05044bd538e8fe8f09e674d77fcc3baab2afa'
  is: 659253502869026251
  says: another holder with a stake has 6.59254e-1 LP tokens
  for:
  - notes
- id: their-code-3
  code: '0x45a05044bd538e8fe8f09e674d77fcc3baab2afa'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: their-stake-4
  call: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x5d48bbae07644efbdf837a1881e645353a0e2d8f'
  is: 1103109191914960796
  says: another holder with a stake has 1.10311 LP tokens
  for:
  - notes
- id: their-code-4
  code: '0x5d48bbae07644efbdf837a1881e645353a0e2d8f'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: their-stake-5
  call: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  fn: depositedTokens(address)(uint256)
  args:
  - '0xe1a16274d48bfded0db57ff6534caa270ff1f637'
  is: 827769950239022162
  says: another holder with a stake has 8.27770e-1 LP tokens
  for:
  - notes
- id: their-code-5
  code: '0xe1a16274d48bfded0db57ff6534caa270ff1f637'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - notes
- id: owner-rescue
  source: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  file: staking1.sol
  line: 1190
  has: require(_tokenAddr != trustedDepositTokenAddress, "Admin cannot transfer out deposit tokens from this vault!");
  says: the owner's rescue refuses the deposit token
  for:
  - notes
- id: head-code
  code: '0x766c2127e4f9c12455d6710e7fde46f4e02b7e57'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
- id: withdraw-short
  call: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000001c3d831c6eb233ce4'
  from: '0x8c338a32060dc1627240a5f6cd08588a323742fd'
  reverts: true
  says: 'withdraw of the whole stake reverts today for 0x8c338a32, which has no code'
  for:
  - notes
- id: weth-owed
  call: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  fn: getPendingDivsEth(address)(uint256)
  args:
  - '0x8c338a32060dc1627240a5f6cd08588a323742fd'
  is: 49610422323504120
  says: 'the farm owes 0x8c338a32 0.04961042 WETH of rewards'
  for:
  - notes
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  is: 47251716231133
  says: 'the farm holds 0.00004725 WETH'
  for:
  - notes
- id: withdraw-funded
  call: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000001c3d831c6eb233ce4'
  from: '0x8c338a32060dc1627240a5f6cd08588a323742fd'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xe98013adb33f95baa828de9b8dae5a6cb92c04316a624067188062dc13feb736': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
  is: 0x
  says: 'with 1,000 WETH in the farm, the same withdraw goes through'
  for:
  - notes
- id: withdraw-funded-coded
  call: '0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000001c3d831c6eb233ce4'
  from: '0x8c338a32060dc1627240a5f6cd08588a323742fd'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xe98013adb33f95baa828de9b8dae5a6cb92c04316a624067188062dc13feb736': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
    '0x8c338a32060dc1627240a5f6cd08588a323742fd':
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and emergencyWithdraw, the five delegated farmers' refusal, the 130 LP tokens held and every holder's code re-run at the block."
  claims: "069758e99771a5feb2ada692c71eaf4b38c731f91135b1dfd481ad416d956109"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "34a1302d6a0ea6f6788b38f81f8c393d5c2beb6eb2fbbab5dca3c7beda09ed7a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Read from the brief: every check reads as stated at the block. The farm holds less WETH than it owes the one account named; with WETH added withdraw pays it, and with code it reverts with No Contracts Allowed! emergencyWithdraw and the rest of the card are unchanged."
  claims: "2b475c2668641a79d2cc88af464ea3d2d6a0a7b27556e8fa2d4bd22a78b9b7cf"
- who: "skylenet:T-01a2b168-a48b-774a-a381-82dbcd0fb5b5, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block: both exits refuse an account with code, the delegated holder's call is refused and passes once cleared, and the five holders' stakes match."
  claims: "2b475c2668641a79d2cc88af464ea3d2d6a0a7b27556e8fa2d4bd22a78b9b7cf"
related: []
---

## What happens

This Uniswap LP farm keeps the LP tokens that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its LP tokens back. 5 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xa7d6f5fa9b0be0e98b3b40e6ac884e53f2f9460e#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x766c2127e4f9c12455d6710e7fde46f4e02b7e57) with 5.45028 LP tokens in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can't move the deposited tokens out: transferAnyERC20Token refuses them.

At the block, 29 accounts have a stake, 130 LP tokens in all; 5 of them have code, all of it EIP-7702 delegations, with 12.1388 LP tokens. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. withdraw also pays the WETH reward and reverts today because the farm is short of WETH: it holds 0.00004725 and owes 0x8c338a32 alone 0.04961042. Anyone can send it WETH; with enough of it, withdraw pays an account without code. emergencyWithdraw, which gives the rewards up, works today. At the head (block 26,691,755), all 5 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x8c338a32, which has no code, can call emergencyWithdraw, and is refused once it has one byte of code. 0x766c2127 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-23: #4825: withdraw was replayed with WETH in the farm: it is short of WETH, not broken; two sentences and five checks added.
- 2026-12-24: #5097: at 26,690,000, 29 accounts; at 26,699,774, 5 have EIP-7702 delegations: 0x5d48bbae07644efbdf837a1881e645353a0e2d8f, 0xe1a16274d48bfded0db57ff6534caa270ff1f637, 0x45a05044bd538e8fe8f09e674d77fcc3baab2afa, 0x2389b162e4d22ad91b8820da0652f6cf115f33d5, 0x766c2127e4f9c12455d6710e7fde46f4e02b7e57.
