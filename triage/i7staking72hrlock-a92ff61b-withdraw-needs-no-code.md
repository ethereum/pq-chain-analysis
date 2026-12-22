---
id: i7staking72hrlock-a92ff61b-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their i7 back'
status: candidate
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with a stake already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa92ff61be891b302413e0608c67fba7d7cfebc76"
  name: "i7Staking72hrLock"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa92ff61be891b302413e0608c67fba7d7cfebc76#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe2f5a761d36ed97d2df28f07d7dac92dcaee04a9"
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
  source: '0xa92ff61be891b302413e0608c67fba7d7cfebc76'
  file: VenStaking.sol
  line: 551
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xa92ff61be891b302413e0608c67fba7d7cfebc76'
  file: VenStaking.sol
  line: 66
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xa92ff61be891b302413e0608c67fba7d7cfebc76'
  file: VenStaking.sol
  line: 642
  has: function withdraw(uint amountToWithdraw) external noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xa92ff61be891b302413e0608c67fba7d7cfebc76'
  file: VenStaking.sol
  line: 665
  has: function emergencyWithdraw(uint amountToWithdraw) external noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xa92ff61be891b302413e0608c67fba7d7cfebc76'
  file: VenStaking.sol
  line: 653
  has: transfer(msg.sender, amountAfterFee)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xa92ff61be891b302413e0608c67fba7d7cfebc76'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0xa8ae184d6b2b4e2169623ce93828ef087350e059'
  is: 0x
  says: an account without code can call withdraw for 0.001 i7
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xa92ff61be891b302413e0608c67fba7d7cfebc76'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0xa8ae184d6b2b4e2169623ce93828ef087350e059'
  override:
    '0xa8ae184d6b2b4e2169623ce93828ef087350e059':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xa92ff61be891b302413e0608c67fba7d7cfebc76'
  fn: depositedTokens(address)(uint256)
  args:
  - '0xe484a76aadfbceaafeaae60b8bfc3749ad78a628'
  is: 2410649600000000000000
  says: 0xe484a76a has 2,410.65 i7 in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0xe484a76aadfbceaafeaae60b8bfc3749ad78a628'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xa92ff61be891b302413e0608c67fba7d7cfebc76'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0xe484a76aadfbceaafeaae60b8bfc3749ad78a628'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xa92ff61be891b302413e0608c67fba7d7cfebc76'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0xe484a76aadfbceaafeaae60b8bfc3749ad78a628'
  override:
    '0xe484a76aadfbceaafeaae60b8bfc3749ad78a628':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x560cc7de81b2a594f6518713cbe122bcf297a6e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa92ff61be891b302413e0608c67fba7d7cfebc76'
  is: 988784209018264843
  says: the contract holds 0.988784 i7
  for:
  - whose
  - notes
- id: owner-fn
  source: '0xa92ff61be891b302413e0608c67fba7d7cfebc76'
  file: VenStaking.sol
  line: 741
  has: function transferAnyERC20Token(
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

This i7 staking pool keeps the i7 that users put in and gives it back only to the user itself, in a call that refuses an account with code. It holds 0.988784 of the 8,514.53 i7 on record. One account with a stake already has code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xa92ff61be891b302413e0608c67fba7d7cfebc76#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0xe484a76aadfbceaafeaae60b8bfc3749ad78a628) with 2,410.65 i7 in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can move tokens out with transferAnyERC20Token once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 6 accounts have a stake, 8,514.53 i7 in all; 1 of them has code, an EIP-7702 delegation, with 2,410.65 i7. The contract holds 0.988784 i7, less than the recorded total, so not every stake can be paid in full, code or not. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xa8ae184d, which has no code, can call withdraw, and is refused once it has one byte of code. 0xe484a76a is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
