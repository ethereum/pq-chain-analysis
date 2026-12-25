---
id: farming-9e04b84b-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their YFB2 back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with a stake already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x9e04b84bfdcd26d740f2dd6ddbedd6971c2cf0d0"
  name: "Farming"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9e04b84bfdcd26d740f2dd6ddbedd6971c2cf0d0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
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
  source: '0x9e04b84bfdcd26d740f2dd6ddbedd6971c2cf0d0'
  file: Farming.sol
  line: 439
  has: require(!Address.isContract(_account), "Only external owned accounts allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x9e04b84bfdcd26d740f2dd6ddbedd6971c2cf0d0'
  file: Farming.sol
  line: 88
  has: codehash := extcodehash(account)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x9e04b84bfdcd26d740f2dd6ddbedd6971c2cf0d0'
  file: Farming.sol
  lines:
  - 488
  - 490
  has: isAccount(msg.sender)
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x9e04b84bfdcd26d740f2dd6ddbedd6971c2cf0d0'
  file: Farming.sol
  line: 228
  has: farmingToken.safeTransfer(msg.sender, _amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x9e04b84bfdcd26d740f2dd6ddbedd6971c2cf0d0'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000013f306a2409fc0000'
  from: '0x02f1a445431e13fac6a49b424a3913a104e569cb'
  is: 0x
  says: an account without code can call withdraw for 23 YFB2
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x9e04b84bfdcd26d740f2dd6ddbedd6971c2cf0d0'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000013f306a2409fc0000'
  from: '0x02f1a445431e13fac6a49b424a3913a104e569cb'
  override:
    '0x02f1a445431e13fac6a49b424a3913a104e569cb':
      code: '0x00'
  reverts_with: Only external owned accounts allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x9e04b84bfdcd26d740f2dd6ddbedd6971c2cf0d0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x81c1c2c0618c17373488afa0ad1afd6d5f437c09'
  is: 500000000000000000
  says: 0x81c1c2c0 has 0.5 YFB2 in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x81c1c2c0618c17373488afa0ad1afd6d5f437c09'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x9e04b84bfdcd26d740f2dd6ddbedd6971c2cf0d0'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000006f05b59d3b20000'
  from: '0x81c1c2c0618c17373488afa0ad1afd6d5f437c09'
  reverts_with: Only external owned accounts allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x9e04b84bfdcd26d740f2dd6ddbedd6971c2cf0d0'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000006f05b59d3b20000'
  from: '0x81c1c2c0618c17373488afa0ad1afd6d5f437c09'
  override:
    '0x81c1c2c0618c17373488afa0ad1afd6d5f437c09':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x59e7b5db9be0bdd26fa048d39e01fee456ab674e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9e04b84bfdcd26d740f2dd6ddbedd6971c2cf0d0'
  is: 59182100000000000000
  says: the contract holds 59.1821 YFB2
  for:
  - whose
  - notes
- id: owner-fn
  source: '0x9e04b84bfdcd26d740f2dd6ddbedd6971c2cf0d0'
  file: Farming.sol
  line: 561
  has: function withdrawFarmTokens(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: unfarm
  source: '0x9e04b84bfdcd26d740f2dd6ddbedd6971c2cf0d0'
  file: Farming.sol
  lines:
  - 476
  - 481
  has: 'withdraw(balanceOf(msg.sender));'
  says: 'unfarm routes through withdraw, so it is refused too'
  for:
  - notes
- id: distributor-only
  source: '0x9e04b84bfdcd26d740f2dd6ddbedd6971c2cf0d0'
  file: Farming.sol
  lines:
  - 561
  - 563
  has: 'onlyRewardsDistributor'
  says: 'only the rewards distributor can call withdrawFarmTokens'
  for:
  - notes
- id: head-code
  code: '0x81c1c2c0618c17373488afa0ad1afd6d5f437c09'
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
  claims: "291a8a7a21b3fe47666e1880aef36eb656b92f930d53d7341e99d02364a65475"
- who: "skylenet:T-01a2a058-257d-7426-8d64-497c13c8880c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: the gate refuses an account with code, exits pay only the caller, stakers and coded stakers match the block, no other return path; no duplicate card."
  claims: "dbe87456924e928cbae9ad78e7555c5c43a3707c57e681798c3d42511192ef03"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "49b69997ad0ef3a4e715ec55263544c602a52f1a9a670fdc95681db638138b65"
related: []
---

## What happens

This YFB2 farm keeps the YFB2 that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its YFB2 back. One account with a stake already has code.

## Evidence

- [withdraw](https://etherscan.io/address/0x9e04b84bfdcd26d740f2dd6ddbedd6971c2cf0d0#code) refuses every account with code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x81c1c2c0618c17373488afa0ad1afd6d5f437c09) with 0.5 YFB2 in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. unfarm calls withdraw, so it is refused too. The rewards distributor can take the farmed tokens out with withdrawFarmTokens, so it could repay a refused user by hand; nothing obliges it to.

At the block, 10 accounts have a stake, 59.1821 YFB2 in all; 1 of them has code, an EIP-7702 delegation, with 0.5 YFB2. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x02f1a445, which has no code, can call withdraw, and is refused once it has one byte of code. 0x81c1c2c0 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 10 stakers, 1 with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 10 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x81c1c2c0618c17373488afa0ad1afd6d5f437c09.
