---
id: farmprorata-2b5d7a86-withdraw-needs-no-code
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
  address: "0x2b5d7a865a3888836d15d69dccbad682663dcdbb"
  name: "FarmProRata"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2b5d7a865a3888836d15d69dccbad682663dcdbb#code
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
  source: '0x2b5d7a865a3888836d15d69dccbad682663dcdbb'
  file: browser/staking9.sol
  line: 759
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x2b5d7a865a3888836d15d69dccbad682663dcdbb'
  file: browser/staking9.sol
  line: 303
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x2b5d7a865a3888836d15d69dccbad682663dcdbb'
  file: browser/staking9.sol
  lines:
  - 941
  - 941
  has: noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x2b5d7a865a3888836d15d69dccbad682663dcdbb'
  file: browser/staking9.sol
  lines:
  - 960
  - 960
  has: noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x2b5d7a865a3888836d15d69dccbad682663dcdbb'
  file: browser/staking9.sol
  line: 949
  has: transfer(msg.sender, amountToWithdraw)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x2b5d7a865a3888836d15d69dccbad682663dcdbb'
  data: '0x5312ea8e0000000000000000000000000000000000000000000000000000e35fa931a000'
  from: '0x507b0ca2cf7f8a6369be80b748ccc30f47b673c8'
  is: 0x
  says: an account without code can call emergencyWithdraw for 0.00025 LP tokens
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x2b5d7a865a3888836d15d69dccbad682663dcdbb'
  data: '0x5312ea8e0000000000000000000000000000000000000000000000000000e35fa931a000'
  from: '0x507b0ca2cf7f8a6369be80b748ccc30f47b673c8'
  override:
    '0x507b0ca2cf7f8a6369be80b748ccc30f47b673c8':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xabd9c284116b2e757e3d4f6e36c5050aead24e0c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b5d7a865a3888836d15d69dccbad682663dcdbb'
  is: 377572900273090
  says: the contract holds 0.000377573 LP tokens
  for:
  - whose
  - notes
  - evidence-2
- id: holder-1
  code: '0x06aaa5bf005a913298066d9d48a625a82bda9562'
  is: empty
  says: one of the five farmers has no code
  for:
  - notes
- id: holder-2
  code: '0x507b0ca2cf7f8a6369be80b748ccc30f47b673c8'
  is: empty
  says: one of the five farmers has no code
  for:
  - notes
- id: holder-3
  code: '0x50d0d93f9bbc464a189bff73b376d5388c877b6e'
  is: empty
  says: one of the five farmers has no code
  for:
  - notes
- id: holder-4
  code: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  is: empty
  says: one of the five farmers has no code
  for:
  - notes
- id: holder-5
  code: '0xc7527528abccebb6eb34a6090135816e4020f34d'
  is: empty
  says: one of the five farmers has no code
  for:
  - notes
- id: owner-rescue
  source: '0x2b5d7a865a3888836d15d69dccbad682663dcdbb'
  file: staking9.sol
  line: 1190
  has: require(_tokenAddr != trustedDepositTokenAddress, "Admin cannot transfer out deposit tokens from this vault!");
  says: the owner's rescue refuses the deposit token
  for:
  - notes
- id: withdraw-short
  call: '0x2b5d7a865a3888836d15d69dccbad682663dcdbb'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000e35fa931a000'
  from: '0x507b0ca2cf7f8a6369be80b748ccc30f47b673c8'
  reverts: true
  says: 'withdraw of the whole stake reverts today for 0x507b0ca2, which has no code'
  for:
  - notes
- id: weth-owed
  call: '0x2b5d7a865a3888836d15d69dccbad682663dcdbb'
  fn: getPendingDivsEth(address)(uint256)
  args:
  - '0x507b0ca2cf7f8a6369be80b748ccc30f47b673c8'
  is: 97375040096077760
  says: 'the farm owes 0x507b0ca2 0.09737504 WETH of rewards'
  for:
  - notes
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b5d7a865a3888836d15d69dccbad682663dcdbb'
  is: 13549636232247
  says: 'the farm holds 0.00001355 WETH'
  for:
  - notes
- id: withdraw-funded
  call: '0x2b5d7a865a3888836d15d69dccbad682663dcdbb'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000e35fa931a000'
  from: '0x507b0ca2cf7f8a6369be80b748ccc30f47b673c8'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xfa493b0a542e8cdf9308aa6f356750340bd8b644f47cb3abb78762d699640f42': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
  is: 0x
  says: 'with 1,000 WETH in the farm, the same withdraw goes through'
  for:
  - notes
- id: withdraw-funded-coded
  call: '0x2b5d7a865a3888836d15d69dccbad682663dcdbb'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000e35fa931a000'
  from: '0x507b0ca2cf7f8a6369be80b748ccc30f47b673c8'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xfa493b0a542e8cdf9308aa6f356750340bd8b644f47cb3abb78762d699640f42': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
    '0x507b0ca2cf7f8a6369be80b748ccc30f47b673c8':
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and emergencyWithdraw, the 0.000377573 LP tokens held and the five farmers' code re-run at the block; the owner's rescue refuses the deposit token."
  claims: "84cca187e03b2c9b4022f96e325cb0df94e478aa1baf170aef9d4bcb2d528e45"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Read from the brief: every check reads as stated at the block. The farm holds less WETH than it owes the one account named; with WETH added withdraw pays it, and with code it reverts with No Contracts Allowed! emergencyWithdraw and the rest of the card are unchanged."
  claims: "5db4be9fb987c61518700a416eb5fb9ebf3cd2f8e4939388418a0e3c426842c6"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks and the header facts re-ran ok at the card's block. The 12-23 correction since its last outside confirmation adds checks that show what the exit does today for an account with no code (it reverts only for lack of funds, or the other payout refuses code too), and the account census is History. Only the holder who moves its account to code loses, so INFORMATIONAL holds."
  claims: "5db4be9fb987c61518700a416eb5fb9ebf3cd2f8e4939388418a0e3c426842c6"
related: []
---

## What happens

This Uniswap LP farm keeps the LP tokens that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its LP tokens back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x2b5d7a865a3888836d15d69dccbad682663dcdbb#code) refuse any caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x2b5d7a865a3888836d15d69dccbad682663dcdbb#code) holds 0.000377573 LP tokens. 0x507b0ca2 can take out 0.00025 LP tokens today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can't move the deposited tokens out: transferAnyERC20Token refuses them.

At the block, 5 accounts have a stake, 0.000377573 LP tokens in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. withdraw also pays the WETH reward and reverts today because the farm is short of WETH: it holds 0.00001355 and owes 0x507b0ca2 alone 0.09737504. Anyone can send it WETH; with enough of it, withdraw pays an account without code. emergencyWithdraw, which gives the rewards up, works today.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x507b0ca2, which has no code, can call emergencyWithdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4825: withdraw was replayed with WETH in the farm: it is short of WETH, not broken; two sentences and five checks added.
- 2026-12-24: #5097: at 26,690,000, 5 accounts; none has code at 26,699,774.
