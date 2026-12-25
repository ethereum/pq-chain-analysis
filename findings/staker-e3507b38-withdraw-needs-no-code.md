---
id: staker-e3507b38-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their POOF back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with a stake already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe3507b38342ccb9aa03e5af2dea6c1f54351f553"
  name: "Staker"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe3507b38342ccb9aa03e5af2dea6c1f54351f553#code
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
  source: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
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
  source: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  file: contracts/Staker.sol
  line: 51
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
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
  source: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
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
  source: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  file: contracts/Staker.sol
  line: 246
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000043c33c1937564800000'
  from: '0x347f946839e94d762c2daa474a9c0de7b5961a26'
  is: 0x
  says: an account without code can call withdraw for 20,000 POOF
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000043c33c1937564800000'
  from: '0x347f946839e94d762c2daa474a9c0de7b5961a26'
  override:
    '0x347f946839e94d762c2daa474a9c0de7b5961a26':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0050facd2c04930257438b213fe9e132a26e5a29'
  is: 8121000000000000000000
  says: 0x0050facd has 8,121 POOF in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x0050facd2c04930257438b213fe9e132a26e5a29'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000001b83d83c91913440000'
  from: '0x0050facd2c04930257438b213fe9e132a26e5a29'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000001b83d83c91913440000'
  from: '0x0050facd2c04930257438b213fe9e132a26e5a29'
  override:
    '0x0050facd2c04930257438b213fe9e132a26e5a29':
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
  - '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  is: 1533549883660134458207474
  says: the contract holds 1,533,549.88 POOF
  for:
  - whose
  - notes
- id: total
  call: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  fn: 'totalSupply()(uint256)'
  is: 51568000000000000000000
  says: 'the pool records 51,568 POOF staked in all'
  for:
  - notes
  - whose
- id: owner-take
  source: '0xe3507b38342ccb9aa03e5af2dea6c1f54351f553'
  file: 'contracts/Staker.sol'
  line: 351
  has: 'IERC20(tokenAddress).safeTransfer(msg.sender, tokenAmount);'
  says: 'the owner can transfer any token out with recoverERC20'
  for:
  - notes
- id: holder-1
  code: '0x347f946839e94d762c2daa474a9c0de7b5961a26'
  is: empty
  says: 'one of the nine stakers has no code'
  for:
  - notes
- id: holder-2
  code: '0xcfe3f9dcc6b580d953b6f62ba59cdd77afb679d2'
  is: empty
  says: 'one of the nine stakers has no code'
  for:
  - notes
- id: holder-3
  code: '0x5ca276a3ee8b01312d1a7bafb8d17b73be729969'
  is: empty
  says: 'one of the nine stakers has no code'
  for:
  - notes
- id: holder-4
  code: '0xac45768b01167402b283329805b4b794a8511d35'
  is: empty
  says: 'one of the nine stakers has no code'
  for:
  - notes
- id: holder-5
  code: '0xde680c2f5cf89f5fb713dc81a260e4e8e7aca43e'
  is: empty
  says: 'one of the nine stakers has no code'
  for:
  - notes
- id: holder-6
  code: '0x789e5227e345c22f3ffa7f434add5e577b876fda'
  is: empty
  says: 'one of the nine stakers has no code'
  for:
  - notes
- id: holder-7
  code: '0x5a8f751ae2b9983c1c186872a83eee24778a07e3'
  is: empty
  says: 'one of the nine stakers has no code'
  for:
  - notes
- id: holder-8
  code: '0xfc5c6462f4c7b3edc49df0a31f4a08a234fc685f'
  is: empty
  says: 'one of the nine stakers has no code'
  for:
  - notes

- id: head-code
  code: '0x0050facd2c04930257438b213fe9e132a26e5a29'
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
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node pass and match the verified source: withdraw and emergencyWithdraw carry notContract reading extcodesize(msg.sender), pay only msg.sender, and revert with 'contract not allowed' once the caller has code. The pool holds 1,533,549.88 POOF and records 51,568 staked; 0x0050facd holds 8,121 POOF with an EIP-7702 delegation, its withdrawal is refused today and passes once the delegation is cleared; the owner's recoverERC20 can move tokens out. No other card covers this address."
  claims: "13fca0621abad321830a51f5667d11ed27e6f8379c6265e3332a69f18b70d1ae"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "fe55d10b1ca8ded113d445a16a96a6b3589ffb3c85e6645e5ead223fe8b212b0"
related: []
---

## What happens

This POOF staking pool keeps the POOF that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its POOF back. One account with a stake already has code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xe3507b38342ccb9aa03e5af2dea6c1f54351f553#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x0050facd2c04930257438b213fe9e132a26e5a29) with 8,121 POOF in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can take any token out with recoverERC20, so it could repay a refused user by hand; nothing obliges it to.

At the block, 9 accounts have a stake, 51,568 POOF in all; 1 of them has code, all of it EIP-7702 delegations, with 8,121 POOF. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x347f9468, which has no code, can call withdraw, and is refused once it has one byte of code. 0x0050facd is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 9 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x0050facd2c04930257438b213fe9e132a26e5a29.
