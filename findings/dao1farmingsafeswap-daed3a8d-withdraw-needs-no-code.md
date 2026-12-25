---
id: dao1farmingsafeswap-daed3a8d-withdraw-needs-no-code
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
  address: "0xdaed3a8da5429706710f14afeacd12a33d5e6731"
  name: "DAO1FarmingSafeswap"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdaed3a8da5429706710f14afeacd12a33d5e6731#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd8d18765c477bd6404732d50f264a1fe5c26a3cf"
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
  source: '0xdaed3a8da5429706710f14afeacd12a33d5e6731'
  file: DAO1FarmingSafeswap.sol
  line: 553
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: size
  source: '0xdaed3a8da5429706710f14afeacd12a33d5e6731'
  file: DAO1FarmingSafeswap.sol
  line: 306
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xdaed3a8da5429706710f14afeacd12a33d5e6731'
  file: DAO1FarmingSafeswap.sol
  line: 653
  has: function withdraw(uint amountToWithdraw) external noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xdaed3a8da5429706710f14afeacd12a33d5e6731'
  file: DAO1FarmingSafeswap.sol
  line: 676
  has: function emergencyWithdraw(uint amountToWithdraw) external noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xdaed3a8da5429706710f14afeacd12a33d5e6731'
  file: DAO1FarmingSafeswap.sol
  line: 665
  has: transfer(msg.sender, amountAfterFee)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xdaed3a8da5429706710f14afeacd12a33d5e6731'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000013ff3f7ff4090'
  from: '0xa38b541150e4639b43f3c7dd5902c4d8583ef28f'
  is: 0x
  says: an account without code can call withdraw for 0.000351792 LP tokens
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xdaed3a8da5429706710f14afeacd12a33d5e6731'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000013ff3f7ff4090'
  from: '0xa38b541150e4639b43f3c7dd5902c4d8583ef28f'
  override:
    '0xa38b541150e4639b43f3c7dd5902c4d8583ef28f':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x8d695abdb93dd5337641066fefa3b36548de4408'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdaed3a8da5429706710f14afeacd12a33d5e6731'
  is: 351792047014032
  says: the contract holds 0.000351792 LP tokens
  for:
  - whose
  - notes
  - evidence-2
- id: owner-fn
  source: '0xdaed3a8da5429706710f14afeacd12a33d5e6731'
  file: DAO1FarmingSafeswap.sol
  line: 772
  has: function transferAnyERC20Token(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: holders
  call: '0xdaed3a8da5429706710f14afeacd12a33d5e6731'
  fn: 'getNumberOfHolders()(uint256)'
  is: 1
  says: '1 account has a stake'
  for:
  - notes
- id: claim-pay
  source: '0xdaed3a8da5429706710f14afeacd12a33d5e6731'
  file: DAO1FarmingSafeswap.sol
  line: 591
  has: 'require(Token(trustedRewardTokenAddress).transfer(account, pendingDivs), "Could not transfer tokens.");'
  says: 'claim pays the reward token, not the deposited token'
  for:
  - notes
- id: owner-only
  source: '0xdaed3a8da5429706710f14afeacd12a33d5e6731'
  file: DAO1FarmingSafeswap.sol
  line: 772
  has: 'onlyOwner'
  says: 'only the owner can call transferAnyERC20Token'
  for:
  - notes
- id: owner-refuse
  source: '0xdaed3a8da5429706710f14afeacd12a33d5e6731'
  file: DAO1FarmingSafeswap.sol
  line: 774
  has: 'require(_tokenAddr != trustedDepositTokenAddress, "Admin cannot transfer out deposit tokens from this vault!");'
  says: 'transferAnyERC20Token refuses the deposited token'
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
  claims: "1d25328c7cdf28268ce399decac67c2d32c577b3b850c893a84f39ae8455a894"
related: []
---

## What happens

This DAO1 farm keeps the LP tokens that users put in and gives them back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get them back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xdaed3a8da5429706710f14afeacd12a33d5e6731#code) refuse every account with code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0xdaed3a8da5429706710f14afeacd12a33d5e6731#code) holds 0.000351792 LP tokens. 0xa38b5411 can take out 0.000351792 LP tokens today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The check also requires the caller to be the transaction's origin, which a migrated account that sends its own transactions passes. claim pays only the reward token, not the deposit. The owner can't move the deposited tokens out: transferAnyERC20Token refuses them.

At the block, 1 account has a stake, 0.000351792 LP tokens in all; it has no code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xa38b5411, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 1 staker, none with code.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
