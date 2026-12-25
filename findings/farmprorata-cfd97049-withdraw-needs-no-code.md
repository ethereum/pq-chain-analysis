---
id: farmprorata-cfd97049-withdraw-needs-no-code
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
  address: "0xcfd970494a0b3c52a81dce1ecbff2245e6b0b0e7"
  name: "FarmProRata"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcfd970494a0b3c52a81dce1ecbff2245e6b0b0e7#code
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
  source: '0xcfd970494a0b3c52a81dce1ecbff2245e6b0b0e7'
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
  source: '0xcfd970494a0b3c52a81dce1ecbff2245e6b0b0e7'
  file: FarmProRata.sol
  line: 429
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xcfd970494a0b3c52a81dce1ecbff2245e6b0b0e7'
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
  source: '0xcfd970494a0b3c52a81dce1ecbff2245e6b0b0e7'
  file: FarmProRata.sol
  line: 1356
  has: IERC20(withdrawAsToken).safeTransfer(msg.sender, withdrawTokenReceived);
  says: the proceeds are paid to the caller
  for:
  - what
  - notes
- id: rewards
  source: '0xcfd970494a0b3c52a81dce1ecbff2245e6b0b0e7'
  file: FarmProRata.sol
  line: 1282
  has: updateAccount(msg.sender, /*_amountOutMin_claimAsToken_dyp*/
  says: a withdrawal first pays the caller's pending rewards
  for:
  - notes
- id: plain
  call: '0xcfd970494a0b3c52a81dce1ecbff2245e6b0b0e7'
  data: '0xa6f5388c000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000ffffffffffffffff0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3acdaf1cf7f7a282748cd2ede677aadfd62aa76d'
  is: 0x
  says: an account without code can withdraw 0.001 LP tokens
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xcfd970494a0b3c52a81dce1ecbff2245e6b0b0e7'
  data: '0xa6f5388c000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000ffffffffffffffff0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3acdaf1cf7f7a282748cd2ede677aadfd62aa76d'
  override:
    '0x3acdaf1cf7f7a282748cd2ede677aadfd62aa76d':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: their-stake
  call: '0xcfd970494a0b3c52a81dce1ecbff2245e6b0b0e7'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x3acdaf1cf7f7a282748cd2ede677aadfd62aa76d'
  is: 38029397843224488998
  says: 0x3acdaf1c has 38.0294 LP tokens in it
  for:
  - evidence-2
  - notes
- id: held
  call: '0x7463286a379f6f128058bb92b355e3d6e8bdb219'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcfd970494a0b3c52a81dce1ecbff2245e6b0b0e7'
  is: 369719504387267346
  says: the farm holds 0.36972 LP tokens
  for:
  - whose
  - what
  - evidence-2
  - notes
- id: owner-fn
  source: '0xcfd970494a0b3c52a81dce1ecbff2245e6b0b0e7'
  file: FarmProRata.sol
  line: 1603
  has: function claimAnyToken(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: holders
  call: '0xcfd970494a0b3c52a81dce1ecbff2245e6b0b0e7'
  fn: 'getNumberOfHolders()(uint256)'
  is: 19
  says: '19 accounts have a stake'
  for:
  - notes
- id: owner-only
  source: '0xcfd970494a0b3c52a81dce1ecbff2245e6b0b0e7'
  file: FarmProRata.sol
  line: 1603
  has: 'onlyOwner'
  says: 'only the owner can call claimAnyToken'
  for:
  - notes
- id: owner-lock
  source: '0xcfd970494a0b3c52a81dce1ecbff2245e6b0b0e7'
  file: FarmProRata.sol
  line: 1605
  has: 'require(now > adminClaimableTime, "Contract not expired yet!");'
  says: 'claimAnyToken only works after its waiting time'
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
  claims: "7abc4f56f0e5059258a1ca0b842ef020e30df4290853ad1e4de9c82a9ae601e2"
- who: "skylenet:T-01a2a058-257d-7426-8d64-497c13c8880c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: the gate refuses an account with code, exits pay only the caller, stakers and coded stakers match the block, no other return path; no duplicate card."
  claims: "01cf810d530ebd8615116de5aca59e1e22fc71233707b1fdc78e243397d3b6a5"
related: []
---

## What happens

This DYP farm keeps users' iDYP/WETH LP tokens and pays them out only to the user itself, in a call that refuses an account with code. It holds 0.36972 of the 298.37 LP tokens on record.

## Evidence

- [withdraw](https://etherscan.io/address/0xcfd970494a0b3c52a81dce1ecbff2245e6b0b0e7#code) refuses every account with code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0xcfd970494a0b3c52a81dce1ecbff2245e6b0b0e7#code) holds 0.36972 LP tokens. 0x3acdaf1c, with 38.0294 on record, can take out 0.001 today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, turns the LP tokens into the token the caller names and pays the caller. The check also requires the caller to be the transaction's origin, which a migrated account that sends its own transactions passes. Its owner can move any token out with claimAnyToken once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 19 accounts have a stake, 298.37 LP tokens in all; none of them has code. The contract holds 0.36972, so most of the stakes can't be paid, code or not. A withdrawal first pays the caller's pending rewards; for 18 of the 19 accounts that payment fails at the block, so a withdrawal of 0.001 LP tokens fails for them even without code, until the farm holds enough rewards. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x3acdaf1c, which has no code, can withdraw, and is refused once it has one byte of code. The same call was tried for every account with a stake, with its code removed.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 19 stakers, none with code.
- 2026-12-24: #5097: at 26,690,000, 19 accounts; none has code at 26,699,774.
