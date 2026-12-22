---
id: staking-c8525268-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their OBTC back'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc8525268ca10c349f229b93a6a5c39866e1caf1c"
  name: "Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc8525268ca10c349f229b93a6a5c39866e1caf1c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa9ae43d7a45209f2a6c3feff2061bf5765f3d060"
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
  source: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  file: Staking.sol
  line: 652
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  file: Staking.sol
  line: 660
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  file: Staking.sol
  lines:
  - 802
  - 804
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  file: Staking.sol
  lines:
  - 824
  - 826
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  file: Staking.sol
  line: 811
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000056bc75e2d63100000'
  from: '0xbbe24e13023836637c7a34598f759dd54e481aa8'
  is: 0x
  says: an account without code can call withdraw for 100 OBTC
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000056bc75e2d63100000'
  from: '0xbbe24e13023836637c7a34598f759dd54e481aa8'
  override:
    '0xbbe24e13023836637c7a34598f759dd54e481aa8':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xbfba57800bce200915499078289299c86af4a379'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  is: 1908686445796535336668
  says: the contract holds 1,908.69 OBTC
  for:
  - whose
  - notes
  - evidence-2
- id: owner-fn
  source: '0xc8525268ca10c349f229b93a6a5c39866e1caf1c'
  file: Staking.sol
  line: 889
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

This OBTC staking pool keeps the OBTC that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its OBTC back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xc8525268ca10c349f229b93a6a5c39866e1caf1c#code) refuse any caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0xc8525268ca10c349f229b93a6a5c39866e1caf1c#code) holds 1,908.69 OBTC. 0xbbe24e13 can take out 100 OBTC today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. exit calls withdraw, so it is refused too. The owner can take any token out with removeTokens two hours after the reward period ends, so it could repay a refused user by hand; nothing obliges it to.

At the block, 5 accounts have a stake, 332.788 OBTC in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xbbe24e13, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
