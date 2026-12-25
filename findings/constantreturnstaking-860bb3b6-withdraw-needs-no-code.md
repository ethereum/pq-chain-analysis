---
id: constantreturnstaking-860bb3b6-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their CRAZ back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x860bb3b6cdf18819f73139da8d5be40da239d35f"
  name: "ConstantReturnStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x860bb3b6cdf18819f73139da8d5be40da239d35f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf00f86d98e6c05caa5194c8f3c2a774fefd03204"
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
  source: '0x860bb3b6cdf18819f73139da8d5be40da239d35f'
  file: ConstantReturnStaking.sol
  line: 567
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: size
  source: '0x860bb3b6cdf18819f73139da8d5be40da239d35f'
  file: ConstantReturnStaking.sol
  line: 62
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x860bb3b6cdf18819f73139da8d5be40da239d35f'
  file: ConstantReturnStaking.sol
  line: 717
  has: function unstake(uint amountToWithdraw) external noContractsAllowed
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencyunstake
  source: '0x860bb3b6cdf18819f73139da8d5be40da239d35f'
  file: ConstantReturnStaking.sol
  line: 746
  has: function emergencyUnstake(uint amountToWithdraw) external noContractsAllowed
  says: emergencyUnstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x860bb3b6cdf18819f73139da8d5be40da239d35f'
  file: ConstantReturnStaking.sol
  line: 728
  has: transfer(msg.sender, amountAfterFee)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x860bb3b6cdf18819f73139da8d5be40da239d35f'
  data: '0x2e17de7800000000000000000000000000000000000000000000000029a2241af62c0000'
  from: '0x0438331a6fb1ef9ac41cb80c896658ee572f364c'
  is: 0x
  says: an account without code can call unstake for 3 CRAZ
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x860bb3b6cdf18819f73139da8d5be40da239d35f'
  data: '0x2e17de7800000000000000000000000000000000000000000000000029a2241af62c0000'
  from: '0x0438331a6fb1ef9ac41cb80c896658ee572f364c'
  override:
    '0x0438331a6fb1ef9ac41cb80c896658ee572f364c':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xc931a78c34b9f8a4436f7058cbcf0e91c80ef9e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x860bb3b6cdf18819f73139da8d5be40da239d35f'
  is: 3000000000000000000
  says: the contract holds 3 CRAZ
  for:
  - whose
  - notes
  - evidence-2
- id: owner-fn
  source: '0x860bb3b6cdf18819f73139da8d5be40da239d35f'
  file: ConstantReturnStaking.sol
  line: 839
  has: function transferAnyERC20Token(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: holders
  call: '0x860bb3b6cdf18819f73139da8d5be40da239d35f'
  fn: 'getNumberOfHolders()(uint256)'
  is: 1
  says: '1 account has a stake'
  for:
  - notes
- id: owner-only
  source: '0x860bb3b6cdf18819f73139da8d5be40da239d35f'
  file: ConstantReturnStaking.sol
  line: 839
  has: 'onlyOwner'
  says: 'only the owner can call transferAnyERC20Token'
  for:
  - notes
- id: owner-lock
  source: '0x860bb3b6cdf18819f73139da8d5be40da239d35f'
  file: ConstantReturnStaking.sol
  line: 840
  has: 'require (now > adminClaimableTime, "Contract not expired yet!");'
  says: 'transferAnyERC20Token only works after its waiting time'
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
  claims: "c79c7571891e4c9125f05d7a447d0440e75a5d59c18730029173f381ed8f6b7e"
related: []
---

## What happens

This CRAZ staking pool keeps the CRAZ that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its CRAZ back.

## Evidence

- [unstake and emergencyUnstake](https://etherscan.io/address/0x860bb3b6cdf18819f73139da8d5be40da239d35f#code) refuse every account with code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x860bb3b6cdf18819f73139da8d5be40da239d35f#code) holds 3 CRAZ. 0x0438331a can take out 3 CRAZ today, but not once its account has code.

## Reviewer notes

### Mechanism

unstake and emergencyUnstake carry a check that reads the caller's code size, and pay only the caller. The check also requires the caller to be the transaction's origin, which a migrated account that sends its own transactions passes. The owner can move tokens out with transferAnyERC20Token once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 1 account has a stake, 3 CRAZ in all; it has no code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x0438331a, which has no code, can call unstake, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 1 staker, none with code.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
