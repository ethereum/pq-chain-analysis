---
id: farmprorata-997a7254-withdraw-needs-no-code
format: 2
title: 'Farmers whose account has code cannot get their LP tokens back'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x997a7254e5567d0a70329defcc1e4d29d71ba224"
  name: "FarmProRata"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x997a7254e5567d0a70329defcc1e4d29d71ba224#code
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
  source: '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  file: FarmProRata.sol
  line: 1006
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  file: FarmProRata.sol
  line: 429
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  file: FarmProRata.sol
  lines:
  - 1326
  - 1337
  has: ) public noContractsAllowed {
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  file: FarmProRata.sol
  line: 1356
  has: IERC20(withdrawAsToken).safeTransfer(msg.sender, withdrawTokenReceived);
  says: the proceeds are paid to the caller
  for:
  - what
  - notes
- id: rewards
  source: '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  file: FarmProRata.sol
  line: 1282
  has: updateAccount(msg.sender, /*_amountOutMin_claimAsToken_dyp*/
  says: a withdrawal first pays the caller's pending rewards
  for:
  - notes
- id: plain
  call: '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  data: '0xa6f5388c000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000ffffffffffffffff0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4dcc533b18baa4d85686a079c77edcccfc2ea7c7'
  is: 0x
  says: an account without code can withdraw 0.001 LP tokens
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  data: '0xa6f5388c000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000ffffffffffffffff0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4dcc533b18baa4d85686a079c77edcccfc2ea7c7'
  override:
    '0x4dcc533b18baa4d85686a079c77edcccfc2ea7c7':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: their-stake
  call: '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x4dcc533b18baa4d85686a079c77edcccfc2ea7c7'
  is: 151978688081401928334
  says: 0x4dcc533b has 151.979 LP tokens in it
  for:
  - evidence-2
  - notes
- id: held
  call: '0x7463286a379f6f128058bb92b355e3d6e8bdb219'
  fn: balanceOf(address)(uint256)
  args:
  - '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  is: 561962755936880452
  says: the farm holds 0.561963 LP tokens
  for:
  - whose
  - what
  - evidence-2
  - notes
- id: owner-fn
  source: '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  file: FarmProRata.sol
  line: 1603
  has: function claimAnyToken(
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

This DYP farm keeps users' iDYP/WETH LP tokens and pays them out only to the user itself, in a call that refuses an account with code. It holds 0.561963 of the 555.562 LP tokens on record. 3 accounts with a stake already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0x997a7254e5567d0a70329defcc1e4d29d71ba224#code) refuses any caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x997a7254e5567d0a70329defcc1e4d29d71ba224#code) holds 0.561963 LP tokens. 0x4dcc533b, with 151.979 on record, can take out 0.001 today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, turns the LP tokens into the token the caller names and pays the caller. Its owner can move any token out with claimAnyToken once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 19 accounts have a stake, 555.562 LP tokens in all; 3 of them have code, EIP-7702 delegations. The contract holds 0.561963, so most of the stakes can't be paid, code or not. A withdrawal first pays the caller's pending rewards; for 18 of the 19 accounts that payment fails at the block, so a withdrawal of 0.001 LP tokens fails for them even without code, until the farm holds enough rewards. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x4dcc533b, which has no code, can withdraw, and is refused once it has one byte of code. The same call was tried for every account with a stake, with its code removed.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
