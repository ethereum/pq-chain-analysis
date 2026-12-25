---
id: staker-bd3d1cc9-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their POOF back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; some accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xbd3d1cc90c890ab1803c259010319173491ceb6f"
  name: "Staker"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbd3d1cc90c890ab1803c259010319173491ceb6f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4064abf89bb6a7999483806461bf3ce65f27a5b2"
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
  source: '0xbd3d1cc90c890ab1803c259010319173491ceb6f'
  file: contracts/Staker.sol
  line: 43
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xbd3d1cc90c890ab1803c259010319173491ceb6f'
  file: contracts/Staker.sol
  line: 51
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xbd3d1cc90c890ab1803c259010319173491ceb6f'
  file: contracts/Staker.sol
  lines:
  - 237
  - 239
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xbd3d1cc90c890ab1803c259010319173491ceb6f'
  file: contracts/Staker.sol
  lines:
  - 264
  - 266
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xbd3d1cc90c890ab1803c259010319173491ceb6f'
  file: contracts/Staker.sol
  line: 246
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xbd3d1cc90c890ab1803c259010319173491ceb6f'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000483ff26c11e7c7580000'
  from: '0xdba529800c8ef2b886d63b1d99394f01b7c71605'
  is: 0x
  says: an account without code can call withdraw for 341,190 POOF
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xbd3d1cc90c890ab1803c259010319173491ceb6f'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000483ff26c11e7c7580000'
  from: '0xdba529800c8ef2b886d63b1d99394f01b7c71605'
  override:
    '0xdba529800c8ef2b886d63b1d99394f01b7c71605':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xbd3d1cc90c890ab1803c259010319173491ceb6f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x05dc467b8173a6c4e8fb222df4e6b3a80b9d1673'
  is: 35587000000000000000000
  says: 0x05dc467b has 35,587 POOF in it
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: their-code
  code: '0x05dc467b8173a6c4e8fb222df4e6b3a80b9d1673'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: refused
  call: '0xbd3d1cc90c890ab1803c259010319173491ceb6f'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000007892cd5affe422c0000'
  from: '0x05dc467b8173a6c4e8fb222df4e6b3a80b9d1673'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xbd3d1cc90c890ab1803c259010319173491ceb6f'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000007892cd5affe422c0000'
  from: '0x05dc467b8173a6c4e8fb222df4e6b3a80b9d1673'
  override:
    '0x05dc467b8173a6c4e8fb222df4e6b3a80b9d1673':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbd3d1cc90c890ab1803c259010319173491ceb6f'
  is: 1486397508329433039324420
  says: the contract holds 1,486,397.51 POOF
  for:
  - whose
  - notes
- id: head-code
  code: '0x05dc467b8173a6c4e8fb222df4e6b3a80b9d1673'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and emergencyWithdraw, the delegated staker's refusal and the POOF balance re-run at the block; no other function returns the stake."
  claims: "b55199db820b582722c0a29c4ce9c9e02c0bb604af4d1adbadc8d9f8a9e1bf21"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "db51f3b8e2a04414218c331a547bd0357382f77000f0f789f76c23828c21d205"
related: []
---

## What happens

This POOF staking pool keeps the POOF that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its POOF back. Some accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xbd3d1cc90c890ab1803c259010319173491ceb6f#code) refuse a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x05dc467b8173a6c4e8fb222df4e6b3a80b9d1673) with 35,587 POOF in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can take any token out with recoverERC20, so it could repay a refused user by hand; nothing obliges it to.

At the block, 29 accounts have a stake, 1,073,697.1 POOF in all; 2 of them have code, all of it EIP-7702 delegations, with 35,587.1 POOF. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 2 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xdba52980, which has no code, can call withdraw, and is refused once it has one byte of code. 0x05dc467b is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 29 accounts; at 26,699,774, 2 have EIP-7702 delegations: 0x05dc467b8173a6c4e8fb222df4e6b3a80b9d1673, 0x3bc88c22def7a96c3422871ad141e886802d3f11.
