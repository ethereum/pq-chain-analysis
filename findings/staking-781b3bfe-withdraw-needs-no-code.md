---
id: staking-781b3bfe-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their SHIBA back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 3 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8"
  name: "Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe31ec0a607cc2c6a85f9fa9d60455c3cc363413c"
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
  source: '0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8'
  file: Staking.sol
  line: 527
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8'
  file: Staking.sol
  line: 535
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8'
  file: Staking.sol
  lines:
  - 672
  - 674
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8'
  file: Staking.sol
  lines:
  - 696
  - 698
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8'
  file: Staking.sol
  line: 683
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8'
  data: '0x2e1a7d4d000000000000000000000000000000000000000c9f2c9cd02ab38082f1380000'
  from: '0x9ab7ac796b9fdfa3d6b122283ddffd31189f579c'
  is: 0x
  says: an account without code can call withdraw for 999,999,999,998 SHIBA
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8'
  data: '0x2e1a7d4d000000000000000000000000000000000000000c9f2c9cd02ab38082f1380000'
  from: '0x9ab7ac796b9fdfa3d6b122283ddffd31189f579c'
  override:
    '0x9ab7ac796b9fdfa3d6b122283ddffd31189f579c':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3be2a0727eb9dc377b62e5853f60d952667a1fea'
  is: 1000000000000000000
  says: 0x3be2a072 has 1 SHIBA in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x3be2a0727eb9dc377b62e5853f60d952667a1fea'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x3be2a0727eb9dc377b62e5853f60d952667a1fea'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x3be2a0727eb9dc377b62e5853f60d952667a1fea'
  override:
    '0x3be2a0727eb9dc377b62e5853f60d952667a1fea':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xfd1450a131599ff34f3be1775d8c8bf79e353d8c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8'
  is: 2099890797952482494294120558006
  says: the contract holds 2.1 trillion SHIBA
  for:
  - whose
  - notes
- id: total
  call: '0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8'
  fn: 'totalSupply()(uint256)'
  is: 1402000000056000290000000000000
  says: 'the pool records 1.402 trillion SHIBA staked in all'
  for:
  - notes
  - whose
- id: owner-take
  source: '0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8'
  file: 'Staking.sol'
  line: 779
  has: 'require(block.timestamp >= periodFinish + 2 hours, "Lock Time is not over");'
  says: 'the owner can take tokens out after the reward period'
  for:
  - notes
- id: code-2
  code: '0x515f7f172287452141614616cf6d31147508ebfa'
  is: delegation
  says: 'one of the three stakers with code has a delegation'
  for:
  - notes
- id: stake-2
  call: '0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x515f7f172287452141614616cf6d31147508ebfa'
  is: 1000000000000000000
  says: '0x515f7f17 has 1 SHIBA in it'
  for:
  - notes
- id: code-3
  code: '0x7f8aebab87a784b51421dba5f6d6826690bd3c1f'
  is: delegation
  says: 'one of the three stakers with code has a delegation'
  for:
  - notes
- id: stake-3
  call: '0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x7f8aebab87a784b51421dba5f6d6826690bd3c1f'
  is: 1000000000000000000
  says: '0x7f8aebab has 1 SHIBA in it'
  for:
  - notes

- id: head-code
  code: '0x3be2a0727eb9dc377b62e5853f60d952667a1fea'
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
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node pass and match the verified source: withdraw and emergencyWithdraw carry notContract reading extcodesize(msg.sender), pay only msg.sender, and revert with 'contract not allowed' once the caller has code. The pool holds 2.1 trillion SHIBA and records 1.402 trillion staked; 3 stakers have EIP-7702 delegations holding 1 SHIBA each (0x3be2a072, 0x515f7f17, 0x7f8aebab), their withdrawal is refused today and passes once the delegation is cleared; the owner's removeTokens is locked until two hours after the reward period. No other card covers this address."
  claims: "83efffd94f1110ecd3a41be1a574b7719a6f507e99fecbdd42b9327a936fb0a5"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "04e594b4aa2a33c5bab56c6c6dee37d95ed437eb2a96e1a6b13ec73af28c29ed"
related: []
---

## What happens

This SHIBA staking pool keeps the SHIBA that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its SHIBA back. 3 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x781b3bfee5bd9d173cb7ef4e8dc49fe2c54f2da8#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x3be2a0727eb9dc377b62e5853f60d952667a1fea) with 1 SHIBA in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can take any token out with removeTokens two hours after the reward period, so it could repay a refused user by hand; nothing obliges it to.

At the block, 61 accounts have a stake, 1.402 trillion SHIBA in all; 3 of them have code, all of it EIP-7702 delegations, with 3 SHIBA. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 3 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x9ab7ac79, which has no code, can call withdraw, and is refused once it has one byte of code. 0x3be2a072 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 61 accounts; at 26,699,774, 3 have EIP-7702 delegations: 0x3be2a0727eb9dc377b62e5853f60d952667a1fea, 0x515f7f172287452141614616cf6d31147508ebfa, 0x7f8aebab87a784b51421dba5f6d6826690bd3c1f.
