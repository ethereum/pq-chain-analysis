---
id: constantreturnstaking-0a32749d-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their DYP back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x0a32749d95217b7ee50127e24711c97849b70c6a"
  name: "ConstantReturnStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0a32749d95217b7ee50127e24711c97849b70c6a#code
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
  source: '0x0a32749d95217b7ee50127e24711c97849b70c6a'
  file: ConstantReturnStaking.sol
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
  source: '0x0a32749d95217b7ee50127e24711c97849b70c6a'
  file: ConstantReturnStaking.sol
  line: 62
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x0a32749d95217b7ee50127e24711c97849b70c6a'
  file: ConstantReturnStaking.sol
  line: 685
  has: function unstake(uint amountToWithdraw) external noContractsAllowed
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencyunstake
  source: '0x0a32749d95217b7ee50127e24711c97849b70c6a'
  file: ConstantReturnStaking.sol
  line: 708
  has: function emergencyUnstake(uint amountToWithdraw) external noContractsAllowed
  says: emergencyUnstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x0a32749d95217b7ee50127e24711c97849b70c6a'
  file: ConstantReturnStaking.sol
  line: 696
  has: transfer(msg.sender, amountAfterFee)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x0a32749d95217b7ee50127e24711c97849b70c6a'
  data: '0x2e17de7800000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x3036fb1d762a6854637f0cebb453fa9fc80326ce'
  is: 0x
  says: an account without code can call unstake for 0.001 DYP
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x0a32749d95217b7ee50127e24711c97849b70c6a'
  data: '0x2e17de7800000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x3036fb1d762a6854637f0cebb453fa9fc80326ce'
  override:
    '0x3036fb1d762a6854637f0cebb453fa9fc80326ce':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x961c8c0b1aad0c0b10a51fef6a867e3091bcef17'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0a32749d95217b7ee50127e24711c97849b70c6a'
  is: 915581502812880096
  says: the contract holds 0.915582 DYP
  for:
  - whose
  - notes
  - evidence-2
- id: owner-fn
  source: '0x0a32749d95217b7ee50127e24711c97849b70c6a'
  file: ConstantReturnStaking.sol
  line: 783
  has: function transferAnyERC20Token(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: holders
  call: '0x0a32749d95217b7ee50127e24711c97849b70c6a'
  fn: 'getNumberOfHolders()(uint256)'
  is: 7
  says: '7 accounts have a stake'
  for:
  - notes
- id: owner-only
  source: '0x0a32749d95217b7ee50127e24711c97849b70c6a'
  file: ConstantReturnStaking.sol
  line: 783
  has: 'onlyOwner'
  says: 'only the owner can call transferAnyERC20Token'
  for:
  - notes
- id: owner-lock
  source: '0x0a32749d95217b7ee50127e24711c97849b70c6a'
  file: ConstantReturnStaking.sol
  line: 784
  has: 'require (tokenAddress != TRUSTED_TOKEN_ADDRESS || now > contractStartTime.add(ADMIN_CAN_CLAIM_AFTER), "Cannot Transfer Out main tokens!");'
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
  claims: "05ba8a6d301ce4dd5e9f81b9340d40f4fb3d89b61e05af23ed5a9554ccc85875"
related: []
---

## What happens

This DYP staking pool keeps the DYP that users put in and gives it back only to the user itself, in a call that refuses an account with code. It holds 0.915582 of the 3,975.77 DYP on record.

## Evidence

- [unstake and emergencyUnstake](https://etherscan.io/address/0x0a32749d95217b7ee50127e24711c97849b70c6a#code) refuse every account with code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x0a32749d95217b7ee50127e24711c97849b70c6a#code) holds 0.915582 DYP. 0x3036fb1d can take out 0.001 DYP today, but not once its account has code.

## Reviewer notes

### Mechanism

unstake and emergencyUnstake carry a check that reads the caller's code size, and pay only the caller. The check also requires the caller to be the transaction's origin, which a migrated account that sends its own transactions passes. The owner can move tokens out with transferAnyERC20Token once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 7 accounts have a stake, 3,975.77 DYP in all; none of them has code. The contract holds 0.915582 DYP, less than the recorded total, so not every stake can be paid in full, code or not. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x3036fb1d, which has no code, can call unstake, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 7 stakers, none with code.
- 2026-12-24: #5097: at 26,690,000, 7 accounts; none has code at 26,699,774.
