---
id: i7staking72hrlock-a92ff61b-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their i7 back'
status: confirmed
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
  - notes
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
- id: holders
  call: '0xa92ff61be891b302413e0608c67fba7d7cfebc76'
  fn: 'getNumberOfHolders()(uint256)'
  is: 6
  says: '6 accounts have a stake'
  for:
  - notes
- id: owner-only
  source: '0xa92ff61be891b302413e0608c67fba7d7cfebc76'
  file: VenStaking.sol
  line: 741
  has: 'onlyOwner'
  says: 'only the owner can call transferAnyERC20Token'
  for:
  - notes
- id: owner-lock
  source: '0xa92ff61be891b302413e0608c67fba7d7cfebc76'
  file: VenStaking.sol
  line: 742
  has: 'require (tokenAddress != TRUSTED_TOKEN_ADDRESS || now > contractStartTime.add(ADMIN_CAN_CLAIM_AFTER), "Cannot Transfer Out main tokens!");'
  says: 'transferAnyERC20Token cannot move the staked token until 395 days after deployment'
  for:
  - notes
- id: head-code
  code: '0xe484a76aadfbceaafeaae60b8bfc3749ad78a628'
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
  claims: "0146519818fe30cfc58c2da12a3f0c5bb15c4c50b5420df9ed10fc959e6fddce"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "5cd1bbfd401d22aa06807093fc6580d07278878705e934c0cc664d6328d78a7d"
related: []
---

## What happens

This i7 staking pool keeps the i7 that users put in and gives it back only to the user itself, in a call that refuses an account with code. It holds 0.988784 of the 8,514.53 i7 on record. One account with a stake already has code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xa92ff61be891b302413e0608c67fba7d7cfebc76#code) refuse every account with code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0xe484a76aadfbceaafeaae60b8bfc3749ad78a628) with 2,410.65 i7 in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The check also requires the caller to be the transaction's origin, which a migrated account that sends its own transactions passes. The owner can move tokens out with transferAnyERC20Token once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 6 accounts have a stake, 8,514.53 i7 in all; 1 of them has code, an EIP-7702 delegation, with 2,410.65 i7. The contract holds 0.988784 i7, less than the recorded total, so not every stake can be paid in full, code or not. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xa8ae184d, which has no code, can call withdraw, and is refused once it has one byte of code. 0xe484a76a is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 6 stakers, 1 with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 6 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0xe484a76aadfbceaafeaae60b8bfc3749ad78a628.
