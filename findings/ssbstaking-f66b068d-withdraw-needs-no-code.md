---
id: ssbstaking-f66b068d-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their SSB back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 2 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf66b068d708a8853cffefe42521b32cd2c7858e2"
  name: "SSBStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf66b068d708a8853cffefe42521b32cd2c7858e2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4e8ea8458faafb176220ccd2d17a4da516d94521"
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
  source: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  file: contracts/SSBStaking.sol
  line: 86
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  file: contracts/SSBStaking.sol
  line: 94
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  file: contracts/SSBStaking.sol
  lines:
  - 230
  - 230
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  file: contracts/SSBStaking.sol
  lines:
  - 265
  - 265
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  file: contracts/SSBStaking.sol
  line: 252
  has: pool.lpToken.safeTransfer(address(msg.sender), amountCached);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: their-stake
  call: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  fn: userInfo(address)(uint256)
  args:
  - '0x2e71ead5c3aaf642526d898c55ac570c079fd8ae'
  is: 45706139355000000000000000000
  says: 0x2e71ead5 has 45,706,139,355 SSB in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x2e71ead5c3aaf642526d898c55ac570c079fd8ae'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  data: '0x3ccfd60b'
  from: '0x2e71ead5c3aaf642526d898c55ac570c079fd8ae'
  reverts_with: contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: held
  call: '0xcb781689de60d5c48037065a2cf5f837805ff133'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  is: 303297133267120299057750595350
  says: the contract holds 303,297,133,267.12 SSB
  for:
  - whose
  - notes
- id: total
  call: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  fn: 'totalStaked()(uint256)'
  is: 2096118261464673313469021202935
  says: 'the pool records 2.096 trillion SSB staked in all'
  for:
  - notes
  - whose
- id: emergency-admin
  source: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  file: 'contracts/SSBStaking.sol'
  line: 275
  has: 'function emergencyAdminWithdraw() public onlyOwner {'
  says: 'the owner can take the staked tokens out with emergencyAdminWithdraw'
  for:
  - notes
- id: recover-wrong
  source: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  file: 'contracts/SSBStaking.sol'
  line: 293
  has: 'function recoverWrongTokens(address _tokenAddress, uint256 _tokenAmount)'
  says: 'the owner can take tokens out with recoverWrongTokens after the reward period'
  for:
  - notes
- id: code-2
  code: '0x8b037dd8da22df1f9a6029089ecb4f9571119cbc'
  is: delegation
  says: 'one of the two stakers with code has a delegation'
  for:
  - notes
- id: stake-2
  call: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  fn: 'userInfo(address)(uint256)'
  args:
  - '0x8b037dd8da22df1f9a6029089ecb4f9571119cbc'
  is: 7847024589439842918040813147
  says: '0x8b037dd8 has 7,847,024,589.44 SSB in it'
  for:
  - notes
- id: token-paused
  call: '0xcb781689de60d5c48037065a2cf5f837805ff133'
  fn: 'paused()(bool)'
  is: true
  says: 'the SSB token is paused at the block'
  for:
  - notes
  - what
- id: token-owner
  call: '0xcb781689de60d5c48037065a2cf5f837805ff133'
  fn: 'owner()(address)'
  is: '0x4e8ea8458faafb176220ccd2d17a4da516d94521'
  says: 'the token owner is also the pool owner'
  for:
  - notes
- id: token-transfer
  source: '0xcb781689de60d5c48037065a2cf5f837805ff133'
  file: 'contracts/SatoshiStreetBets.sol'
  line: 135
  has: 'if (paused() && !whitelist[sender]) { revert ContractPaused(); }'
  says: 'the token refuses transfers while paused unless the sender is whitelisted'
  for:
  - notes
- id: token-unpause
  source: '0xcb781689de60d5c48037065a2cf5f837805ff133'
  file: 'contracts/SatoshiStreetBets.sol'
  line: 111
  has: 'function unpause() external onlyOwner {'
  says: 'the token owner can unpause the token'
  for:
  - notes
- id: cleared
  call: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  data: '0x3ccfd60b'
  from: '0x2e71ead5c3aaf642526d898c55ac570c079fd8ae'
  override:
    '0x2e71ead5c3aaf642526d898c55ac570c079fd8ae':
      code: '0x'
  reverts_with: '0xab35696f'
  says: 'with its delegation cleared, withdraw still reverts because the SSB token is paused'
  for:
  - notes
  - action
- id: plain
  call: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  data: '0x3ccfd60b'
  from: '0xd2da55fce79b425898ed0eb2d1f74db36d18ee5f'
  reverts_with: '0xab35696f'
  says: 'a staker without code cannot withdraw either while the token is paused'
  for:
  - notes

- id: head-code
  code: '0x2e71ead5c3aaf642526d898c55ac570c079fd8ae'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
- id: unpause-owner
  call: '0xcb781689de60d5c48037065a2cf5f837805ff133'
  data: '0x3f4ba83a'
  from: '0x4e8ea8458faafb176220ccd2d17a4da516d94521'
  is: '0x'
  says: the token's owner can lift the pause at the block with unpause
  for:
  - justification
  - notes
- id: unpaused-coded
  call: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  data: '0x3ccfd60b'
  from: '0x2e71ead5c3aaf642526d898c55ac570c079fd8ae'
  override:
    '0xcb781689de60d5c48037065a2cf5f837805ff133':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000004e8ea8458faafb176220ccd2d17a4da516d94521'
    '0x2e71ead5c3aaf642526d898c55ac570c079fd8ae':
      code: '0x00'
  reverts_with: contract not allowed
  says: with the pause lifted, withdraw refuses the staker once it has one byte of code
  for:
  - what
  - evidence-1
  - justification
- id: unpaused-plain
  call: '0xf66b068d708a8853cffefe42521b32cd2c7858e2'
  data: '0x3ccfd60b'
  from: '0x2e71ead5c3aaf642526d898c55ac570c079fd8ae'
  override:
    '0xcb781689de60d5c48037065a2cf5f837805ff133':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000004e8ea8458faafb176220ccd2d17a4da516d94521'
    '0x2e71ead5c3aaf642526d898c55ac570c079fd8ae':
      code: '0x'
  is: '0x'
  says: with the pause lifted, the same account without code withdraws its stake
  for:
  - what
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "53d7eeffdcb18dd1d9f10fca334c1a8302de0165fe139c55a0cac9abad071b0c"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and emergencyWithdraw carry a check on the caller's code size and pay only the caller. The pause does not clear the entry: the token's owner lifts it with unpause at the block, and with it lifted the staker is refused once it has one byte of code, while the same account without code withdraws. Two stakers already have a delegation. The owner can move the pool's tokens but owes no staker a payment, so no other exit exists for a coded account."
  claims: "138936de5314c54b813e87fe5e35b89cb4ddf2096fad50b37ccb52a152c7198d"
related: []
---

## What happens

This SSB staking pool keeps the SSB that users put in and gives it back only to the user itself. That call refuses an account that has code. The SSB token is paused, so withdraw reverts for all callers today; once unpaused, a coded account is refused. 2 accounts with a stake already have code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xf66b068d708a8853cffefe42521b32cd2c7858e2#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x2e71ead5c3aaf642526d898c55ac570c079fd8ae) with 45,706,139,355 SSB in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can take the staked tokens out with emergencyAdminWithdraw, so it could repay a refused user by hand; nothing obliges it to.

At the block, 29 accounts have a stake, 2.096 trillion SSB in all; 2 of them have code, all of it EIP-7702 delegations, with 53,553,163,944.44 SSB. The contract holds 303,297,133,267.12 SSB, less than the recorded total, so whoever withdraws first is paid first. A delegated account can clear its delegation with its key, but the SSB token is paused at the block, so withdraw still reverts with ContractPaused for all callers; the owner of the token and of the pool (0x4e8ea845) can unpause the token or whitelist the pool. Code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 2 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x2e71ead5 is refused as it is; with its delegation cleared, withdraw still reverts because the SSB token is paused. A staker without code also cannot withdraw while the token is paused.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #4660: confirmed. The pause is dormant, not a way out: the token's owner lifts it with unpause, and with it lifted a coded staker is refused while the same account without code withdraws.
- 2026-12-24: #5097: at 26,690,000, 29 accounts; at 26,699,774, 2 have EIP-7702 delegations: 0x2e71ead5c3aaf642526d898c55ac570c079fd8ae, 0x8b037dd8da22df1f9a6029089ecb4f9571119cbc.
