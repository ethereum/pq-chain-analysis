---
id: shik20staking-5a0be76d-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their SHIK2.0 back'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5a0be76d66dcb519d0e2da11ad62bebd005b482c"
  name: "Shik20Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5a0be76d66dcb519d0e2da11ad62bebd005b482c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0051020ce1805d7021edb515b7002499e2f932fb"
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  file: Shik20Staking.sol
  line: 516
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  file: Shik20Staking.sol
  line: 524
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  file: Shik20Staking.sol
  lines:
  - 646
  - 648
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  file: Shik20Staking.sol
  lines:
  - 670
  - 672
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  file: Shik20Staking.sol
  line: 657
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000003635c9adc5a3053600'
  from: '0x5936c0076d86ba1958041971ec3eb45bfade19c8'
  is: 0x
  says: an account without code can call withdraw for 999,999,999,999 SHIK2.0
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000003635c9adc5a3053600'
  from: '0x5936c0076d86ba1958041971ec3eb45bfade19c8'
  override:
    '0x5936c0076d86ba1958041971ec3eb45bfade19c8':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xff1eb85b41e67147a0394ed77b3b69f633520cef'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  is: 2948666130730425363930
  says: the contract holds 2.949 trillion SHIK2.0
  for:
  - whose
  - notes
  - evidence-2
- id: owner-fn
  source: '0x5a0be76d66dcb519d0e2da11ad62bebd005b482c'
  file: Shik20Staking.sol
  line: 737
  has: function removeTokens(
  says: the function the notes name for the owner or admin
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This SHIK2.0 staking pool keeps the SHIK2.0 that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its SHIK2.0 back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x5a0be76d66dcb519d0e2da11ad62bebd005b482c#code) refuse any caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x5a0be76d66dcb519d0e2da11ad62bebd005b482c#code) holds 2.949 trillion SHIK2.0. 0x5936c007 can take out 999,999,999,999 SHIK2.0 today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. exit calls withdraw, so it is refused too. The owner can take any token out with removeTokens two hours after the reward period ends, so it could repay a refused user by hand; nothing obliges it to.

At the block, 10 accounts have a stake, 1.682 trillion SHIK2.0 in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x5936c007, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
