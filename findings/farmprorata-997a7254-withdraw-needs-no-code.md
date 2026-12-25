---
id: farmprorata-997a7254-withdraw-needs-no-code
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
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw once rewards can be paid.'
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
  - notes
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
- id: holders
  call: '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  fn: 'getNumberOfHolders()(uint256)'
  is: 19
  says: '19 accounts have a stake'
  for:
  - notes
- id: owner-only
  source: '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  file: FarmProRata.sol
  line: 1603
  has: 'onlyOwner'
  says: 'only the owner can call claimAnyToken'
  for:
  - notes
- id: owner-lock
  source: '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  file: FarmProRata.sol
  line: 1605
  has: 'require(now > adminClaimableTime, "Contract not expired yet!");'
  says: 'claimAnyToken only works after its waiting time'
  for:
  - notes
- id: code-1
  code: '0x7acc52714368f2e3d86f7f331905f6b8c22ead8a'
  is: delegation
  says: 'one of the 3 stakers with code has a delegation'
  for:
  - notes
- id: stake-1
  call: '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  fn: 'depositedTokens(address)(uint256)'
  args:
  - '0x7acc52714368f2e3d86f7f331905f6b8c22ead8a'
  is: 18466794727498547809
  says: 'that coded staker has 18.466794727 LP tokens in it'
  for:
  - notes
- id: code-2
  code: '0x8157a72cf6ec98a9b2d58321892569a3ddbc2eaf'
  is: delegation
  says: 'one of the 3 stakers with code has a delegation'
  for:
  - notes
- id: stake-2
  call: '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  fn: 'depositedTokens(address)(uint256)'
  args:
  - '0x8157a72cf6ec98a9b2d58321892569a3ddbc2eaf'
  is: 10577714510060371649
  says: 'that coded staker has 10.57771451 LP tokens in it'
  for:
  - notes
- id: code-3
  code: '0xb60b9f0e40489f613a4f6d452d56bd843abfbf50'
  is: delegation
  says: 'one of the 3 stakers with code has a delegation'
  for:
  - notes
- id: stake-3
  call: '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  fn: 'depositedTokens(address)(uint256)'
  args:
  - '0xb60b9f0e40489f613a4f6d452d56bd843abfbf50'
  is: 260554918392503897
  says: 'that coded staker has 0.260554918 LP tokens in it'
  for:
  - notes
- id: refused
  call: '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  from: '0x7acc52714368f2e3d86f7f331905f6b8c22ead8a'
  data: '0xa6f5388c000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000ffffffffffffffff0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'No Contracts Allowed!'
  says: 'that coded staker''s own call is refused today'
  for:
  - what
  - justification
  - action
  - notes
- id: cleared
  call: '0x997a7254e5567d0a70329defcc1e4d29d71ba224'
  from: '0x7acc52714368f2e3d86f7f331905f6b8c22ead8a'
  data: '0xa6f5388c000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000ffffffffffffffff0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7acc52714368f2e3d86f7f331905f6b8c22ead8a':
      code: 0x
  reverts_with: 'SafeERC20: low-level call failed'
  says: 'with the delegation cleared the call passes the code check and fails at the reward payment'
  for:
  - action
  - notes
- id: head-code
  code: '0x7acc52714368f2e3d86f7f331905f6b8c22ead8a'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a058-257d-7426-8d64-497c13c8880c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: the gate refuses an account with code, exits pay only the caller, stakers and coded stakers match the block, no other return path; no duplicate card."
  claims: "4d1e5b2647ed60636382691905bd8b7e3ef0f160f43c66a6eb792668a87e1854"
- who: "skylenet:T-01a2a058-257d-7426-8d64-497c13c8880c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: the gate refuses an account with code, exits pay only the caller, stakers and coded stakers match the block, no other return path; no duplicate card."
  claims: "13fde687fdf96fb89fda41f36ced94a771986ae19d30069814076a0e1cd7eb56"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "62d9155c012bef617c8dd82b35ed41794eb95ebd7d3b3dd459b877bb64b56f7d"
related: []
---

## What happens

This DYP farm keeps users' iDYP/WETH LP tokens and pays them out only to the user itself, in a call that refuses an account with code. It holds 0.561963 of the 555.562 LP tokens on record. 3 accounts with a stake already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0x997a7254e5567d0a70329defcc1e4d29d71ba224#code) refuses every account with code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x997a7254e5567d0a70329defcc1e4d29d71ba224#code) holds 0.561963 LP tokens. 0x4dcc533b, with 151.979 on record, can take out 0.001 today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, turns the LP tokens into the token the caller names and pays the caller. The check also requires the caller to be the transaction's origin, which a migrated account that sends its own transactions passes. Its owner can move any token out with claimAnyToken once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 19 accounts have a stake, 555.562 LP tokens in all; 3 of them have code, EIP-7702 delegations. The contract holds 0.561963, so most of the stakes can't be paid, code or not. A withdrawal first pays the caller's pending rewards; for 18 of the 19 accounts that payment fails at the block, so a withdrawal of 0.001 LP tokens fails for them even without code, until the farm holds enough rewards. For the 3 coded stakers the cleared call passes the code check and then fails at that reward payment. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. At the head (block 26,691,755), all 3 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x4dcc533b, which has no code, can withdraw, and is refused once it has one byte of code. The same call was tried for every account with a stake, with its code removed.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 19 stakers, 3 with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 19 accounts; at 26,699,774, 3 have EIP-7702 delegations: 0xb60b9f0e40489f613a4f6d452d56bd843abfbf50, 0x8157a72cf6ec98a9b2d58321892569a3ddbc2eaf, 0x7acc52714368f2e3d86f7f331905f6b8c22ead8a.
