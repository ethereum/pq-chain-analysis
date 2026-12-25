---
id: cookiemonsterstaking-de1c4dc2-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their COOKIE back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with a stake already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xde1c4dc290566dfd1a2add1f52b0c7ae327a7c40"
  name: "CookieMonsterStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xde1c4dc290566dfd1a2add1f52b0c7ae327a7c40#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd2b85070dce196a315f82aa9bbad9a2013ce0e9f"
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
  source: '0xde1c4dc290566dfd1a2add1f52b0c7ae327a7c40'
  file: CookieMonsterStaking.sol
  line: 516
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xde1c4dc290566dfd1a2add1f52b0c7ae327a7c40'
  file: CookieMonsterStaking.sol
  line: 524
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xde1c4dc290566dfd1a2add1f52b0c7ae327a7c40'
  file: CookieMonsterStaking.sol
  lines:
  - 638
  - 640
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xde1c4dc290566dfd1a2add1f52b0c7ae327a7c40'
  file: CookieMonsterStaking.sol
  lines:
  - 662
  - 664
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xde1c4dc290566dfd1a2add1f52b0c7ae327a7c40'
  file: CookieMonsterStaking.sol
  line: 649
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xde1c4dc290566dfd1a2add1f52b0c7ae327a7c40'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000bcbce7f1b1500000'
  from: '0xe31faa4b39a6ee928a4f30fb8ededf2fc0a9e2bd'
  is: 0x
  says: an account without code can call withdraw for 13,600,000,000 COOKIE
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xde1c4dc290566dfd1a2add1f52b0c7ae327a7c40'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000bcbce7f1b1500000'
  from: '0xe31faa4b39a6ee928a4f30fb8ededf2fc0a9e2bd'
  override:
    '0xe31faa4b39a6ee928a4f30fb8ededf2fc0a9e2bd':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xde1c4dc290566dfd1a2add1f52b0c7ae327a7c40'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b97eb170a57fa2b5ea499b9f0176ef587c6f54d'
  is: 376051001000000000
  says: 0x2b97eb17 has 376,051,001 COOKIE in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x2b97eb170a57fa2b5ea499b9f0176ef587c6f54d'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xde1c4dc290566dfd1a2add1f52b0c7ae327a7c40'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000053800649c08fa00'
  from: '0x2b97eb170a57fa2b5ea499b9f0176ef587c6f54d'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xde1c4dc290566dfd1a2add1f52b0c7ae327a7c40'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000053800649c08fa00'
  from: '0x2b97eb170a57fa2b5ea499b9f0176ef587c6f54d'
  override:
    '0x2b97eb170a57fa2b5ea499b9f0176ef587c6f54d':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x4841b8b72d357f0fae303ad35645fcaa0e68dbaf'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde1c4dc290566dfd1a2add1f52b0c7ae327a7c40'
  is: 42560612638697522963
  says: the contract holds 42,560,612,638.7 COOKIE
  for:
  - whose
  - notes
- id: owner-rescue
  source: '0xde1c4dc290566dfd1a2add1f52b0c7ae327a7c40'
  file: CookieMonsterStaking.sol
  line: 729
  has: function recoverERC20(address tokenAddress, uint256 tokenAmount)
  says: the owner can move tokens out with recoverERC20
  for:
  - notes
- id: rescue-time
  source: '0xde1c4dc290566dfd1a2add1f52b0c7ae327a7c40'
  file: CookieMonsterStaking.sol
  line: 733
  has: require(block.timestamp >= periodFinish + 2 hours, "Lock Time is not over");
  says: the owner's rescue waits until two hours after the reward period
  for:
  - notes
- id: head-code
  code: '0x2b97eb170a57fa2b5ea499b9f0176ef587c6f54d'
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
- who: "skylenet:T-01a29f53-6a3b-72e4-8114-b9406c0a56f0, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and emergencyWithdraw, the delegated staker's refusal, the 42,560,612,638.7 COOKIE held and every holder's code re-run at the block."
  claims: "dd5061c665bcdd3713e8480803523901d3465c91bbda61bd9d9996acf3ae20dc"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "ce1cbacbbafb7f451d19326d5c9ae1592e177b97029341ba0e664941b5860c4d"
related: []
---

## What happens

This COOKIE staking pool keeps the COOKIE that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its COOKIE back. One account with a stake already has code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xde1c4dc290566dfd1a2add1f52b0c7ae327a7c40#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x2b97eb170a57fa2b5ea499b9f0176ef587c6f54d) with 376,051,001 COOKIE in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can take any token out with recoverERC20 two hours after the reward period, so it could repay a refused user by hand; nothing obliges it to.

At the block, 15 accounts have a stake, 31,655,565,814.65 COOKIE in all; 1 of them has code, all of it EIP-7702 delegations, with 376,051,001 COOKIE. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xe31faa4b, which has no code, can call withdraw, and is refused once it has one byte of code. 0x2b97eb17 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 15 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x2b97eb170a57fa2b5ea499b9f0176ef587c6f54d.
