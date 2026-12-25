---
id: farmprorata-512ff873-withdraw-needs-no-code
format: 2
title: 'Farmers whose account has code cannot get their LP tokens back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 2 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x512ff8739d39e55d75d80046921e7de20c3e9bff"
  name: "FarmProRata"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x512ff8739d39e55d75d80046921e7de20c3e9bff#code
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
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then call emergencyWithdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  file: browser/staking4.sol
  line: 759
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  file: browser/staking4.sol
  line: 303
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  file: browser/staking4.sol
  lines:
  - 941
  - 941
  has: noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  file: browser/staking4.sol
  lines:
  - 960
  - 960
  has: noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  file: browser/staking4.sol
  line: 949
  has: transfer(msg.sender, amountToWithdraw)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000022c22237d3985ad14'
  from: '0x2a3dde331267856a917ff27483af5128aa1360de'
  is: 0x
  says: an account without code can call withdraw for 40.0736 LP tokens
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000022c22237d3985ad14'
  from: '0x2a3dde331267856a917ff27483af5128aa1360de'
  override:
    '0x2a3dde331267856a917ff27483af5128aa1360de':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x2b91ea7b82c3a49694cc6ad92bf819e2ea0e7941'
  is: 2998411010769592406
  says: 0x2b91ea7b has 2.99841 LP tokens in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x2b91ea7b82c3a49694cc6ad92bf819e2ea0e7941'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000299c7eed938aa056'
  from: '0x2b91ea7b82c3a49694cc6ad92bf819e2ea0e7941'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: held
  call: '0xba7872534a6c9097d805d8bee97e030f4e372e54'
  fn: balanceOf(address)(uint256)
  args:
  - '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  is: 532194557928831997154
  says: the contract holds 532.195 LP tokens
  for:
  - whose
  - notes
- id: holders
  call: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  fn: 'getNumberOfHolders()(uint256)'
  is: 46
  says: '46 accounts have a stake'
  for:
  - notes
  - evidence-2
- id: total
  call: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  fn: 'totalTokens()(uint256)'
  is: 532194557928831997154
  says: 'the farm records 532.195 LP tokens staked in all'
  for:
  - notes
  - whose
- id: transfer-any
  source: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  file: 'browser/staking4.sol'
  line: 1190
  has: 'require(_tokenAddr != trustedDepositTokenAddress, "Admin cannot transfer out deposit tokens from this vault!");'
  says: 'the owner cannot transfer out the deposited LP token'
  for:
  - notes
- id: code-2
  code: '0x85ebc7d2098428dc4c4b3c71b28ff0e921fece37'
  is: delegation
  says: 'one of the two stakers with code has a delegation'
  for:
  - notes
- id: stake-2
  call: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  fn: 'depositedTokens(address)(uint256)'
  args:
  - '0x85ebc7d2098428dc4c4b3c71b28ff0e921fece37'
  is: 2814292001564014077
  says: '0x85ebc7d2 has 2.81429 LP tokens in it'
  for:
  - notes
- id: cleared-em
  call: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  data: '0x5312ea8e000000000000000000000000000000000000000000000000299c7eed938aa056'
  from: '0x2b91ea7b82c3a49694cc6ad92bf819e2ea0e7941'
  override:
    '0x2b91ea7b82c3a49694cc6ad92bf819e2ea0e7941':
      code: '0x'
  is: '0x'
  says: 'emergencyWithdraw goes through once the delegation is cleared'
  for:
  - action
  - notes
- id: weth-short
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  is: 636583182686095
  says: 'the contract holds 0.0006366 WETH'
  for:
  - notes
- id: pending-weth
  call: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  fn: 'getPendingDivsEth(address)(uint256)'
  args:
  - '0x2b91ea7b82c3a49694cc6ad92bf819e2ea0e7941'
  is: 41823084447234316
  says: '0x2b91ea7b is owed 0.04182 WETH'
  for:
  - notes
- id: withdraw-short
  call: '0x512ff8739d39e55d75d80046921e7de20c3e9bff'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000299c7eed938aa056'
  from: '0x2b91ea7b82c3a49694cc6ad92bf819e2ea0e7941'
  override:
    '0x2b91ea7b82c3a49694cc6ad92bf819e2ea0e7941':
      code: '0x'
  reverts: true
  says: 'withdraw still reverts for that account after clearing because the contract cannot pay its pending WETH'
  for:
  - notes

- id: head-code
  code: '0x2b91ea7b82c3a49694cc6ad92bf819e2ea0e7941'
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
- who: "skylenet:T-01a29f53-5bfe-71d9-a198-59f55b8fb9b8, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node pass and match the verified source: withdraw and emergencyWithdraw carry noContractsAllowed on extcodesize(msg.sender), pay only msg.sender, and revert with 'No Contracts Allowed!' once the caller has code. The farm holds and records 532.195 LP tokens for 46 stakers; 2 have EIP-7702 delegations with 2.99841 and 2.81429 LP, their calls revert today, emergencyWithdraw goes through once the delegation is cleared, and withdraw still reverts because the contract's WETH balance is below the pending WETH. The owner cannot move the deposited token out. No other card covers this address."
  claims: "1ee98e37559fd0b4bb6b73194c12c860f19c0fc31b1a07786ee9f854fc7b29f9"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "5721ad0fe2db16496ddf78c78606253ee4383c5209bf3087fcd245472e49367f"
related: []
---

## What happens

This Uniswap LP farm keeps the LP tokens that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its LP tokens back. 2 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x512ff8739d39e55d75d80046921e7de20c3e9bff#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x2b91ea7b82c3a49694cc6ad92bf819e2ea0e7941) with 2.99841 LP tokens in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can't move the deposited tokens out: transferAnyERC20Token refuses them.

At the block, 46 accounts have a stake, 532.195 LP tokens in all; 2 of them have code, all of it EIP-7702 delegations, with 5.8127 LP tokens. A delegated account can clear its delegation with its key and then call emergencyWithdraw; withdraw still reverts for 0x2b91ea7b after clearing because the contract's WETH balance (0.0006366) is less than its pending WETH rewards (0.04182). Code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 2 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x2a3dde33, which has no code, can call withdraw, and is refused once it has one byte of code. 0x2b91ea7b is refused as it is; with its delegation cleared, emergencyWithdraw goes through while withdraw still reverts because of unpaid WETH.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 46 accounts; at 26,699,774, 2 have EIP-7702 delegations: 0x2b91ea7b82c3a49694cc6ad92bf819e2ea0e7941, 0x85ebc7d2098428dc4c4b3c71b28ff0e921fece37.
