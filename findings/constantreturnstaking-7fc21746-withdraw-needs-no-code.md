---
id: constantreturnstaking-7fc21746-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their DYP back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with a stake already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7fc2174670d672ad7f666af0704c2d961ef32c73"
  name: "ConstantReturnStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7fc2174670d672ad7f666af0704c2d961ef32c73#code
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
  source: '0x7fc2174670d672ad7f666af0704c2d961ef32c73'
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
  source: '0x7fc2174670d672ad7f666af0704c2d961ef32c73'
  file: ConstantReturnStaking.sol
  line: 62
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x7fc2174670d672ad7f666af0704c2d961ef32c73'
  file: ConstantReturnStaking.sol
  line: 685
  has: function unstake(uint amountToWithdraw) external noContractsAllowed
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencyunstake
  source: '0x7fc2174670d672ad7f666af0704c2d961ef32c73'
  file: ConstantReturnStaking.sol
  line: 708
  has: function emergencyUnstake(uint amountToWithdraw) external noContractsAllowed
  says: emergencyUnstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x7fc2174670d672ad7f666af0704c2d961ef32c73'
  file: ConstantReturnStaking.sol
  line: 696
  has: transfer(msg.sender, amountAfterFee)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x7fc2174670d672ad7f666af0704c2d961ef32c73'
  data: '0x2e17de7800000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x20fc74d2b8beba69ce1b27571c120c7ab6acfc3d'
  is: 0x
  says: an account without code can call unstake for 0.001 DYP
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x7fc2174670d672ad7f666af0704c2d961ef32c73'
  data: '0x2e17de7800000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x20fc74d2b8beba69ce1b27571c120c7ab6acfc3d'
  override:
    '0x20fc74d2b8beba69ce1b27571c120c7ab6acfc3d':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x7fc2174670d672ad7f666af0704c2d961ef32c73'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x766c2127e4f9c12455d6710e7fde46f4e02b7e57'
  is: 500000000000000000000
  says: 0x766c2127 has 500 DYP in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x766c2127e4f9c12455d6710e7fde46f4e02b7e57'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x7fc2174670d672ad7f666af0704c2d961ef32c73'
  data: '0x2e17de7800000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x766c2127e4f9c12455d6710e7fde46f4e02b7e57'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x7fc2174670d672ad7f666af0704c2d961ef32c73'
  data: '0x2e17de7800000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x766c2127e4f9c12455d6710e7fde46f4e02b7e57'
  override:
    '0x766c2127e4f9c12455d6710e7fde46f4e02b7e57':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x961c8c0b1aad0c0b10a51fef6a867e3091bcef17'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7fc2174670d672ad7f666af0704c2d961ef32c73'
  is: 409602627655957250
  says: the contract holds 0.409603 DYP
  for:
  - whose
  - notes
- id: owner-fn
  source: '0x7fc2174670d672ad7f666af0704c2d961ef32c73'
  file: ConstantReturnStaking.sol
  line: 783
  has: function transferAnyERC20Token(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: holders
  call: '0x7fc2174670d672ad7f666af0704c2d961ef32c73'
  fn: 'getNumberOfHolders()(uint256)'
  is: 14
  says: '14 accounts have a stake'
  for:
  - notes
- id: owner-only
  source: '0x7fc2174670d672ad7f666af0704c2d961ef32c73'
  file: ConstantReturnStaking.sol
  line: 783
  has: 'onlyOwner'
  says: 'only the owner can call transferAnyERC20Token'
  for:
  - notes
- id: owner-lock
  source: '0x7fc2174670d672ad7f666af0704c2d961ef32c73'
  file: ConstantReturnStaking.sol
  line: 784
  has: 'require (tokenAddress != TRUSTED_TOKEN_ADDRESS || now > contractStartTime.add(ADMIN_CAN_CLAIM_AFTER), "Cannot Transfer Out main tokens!");'
  says: 'transferAnyERC20Token only works after its waiting time'
  for:
  - notes
- id: head-code
  code: '0x766c2127e4f9c12455d6710e7fde46f4e02b7e57'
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
  claims: "46c741e2238c35b1b0bdc5fc3b5e02df6bc06c1fb9125303f998fffce2b95415"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "4f96664dc40a8808935202c48df6ffe6f464a4458da6fe4f559525f802722464"
related: []
---

## What happens

This DYP staking pool keeps the DYP that users put in and gives it back only to the user itself, in a call that refuses an account with code. It holds 0.409603 of the 34,401.18 DYP on record. One account with a stake already has code.

## Evidence

- [unstake and emergencyUnstake](https://etherscan.io/address/0x7fc2174670d672ad7f666af0704c2d961ef32c73#code) refuse every account with code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x766c2127e4f9c12455d6710e7fde46f4e02b7e57) with 500 DYP in it already has code, a delegation. Its unstake call is refused today.

## Reviewer notes

### Mechanism

unstake and emergencyUnstake carry a check that reads the caller's code size, and pay only the caller. The check also requires the caller to be the transaction's origin, which a migrated account that sends its own transactions passes. The owner can move tokens out with transferAnyERC20Token once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 14 accounts have a stake, 34,401.18 DYP in all; 1 of them has code, an EIP-7702 delegation, with 500 DYP. The contract holds 0.409603 DYP, less than the recorded total, so not every stake can be paid in full, code or not. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x20fc74d2, which has no code, can call unstake, and is refused once it has one byte of code. 0x766c2127 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 14 stakers, 1 with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 14 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x766c2127e4f9c12455d6710e7fde46f4e02b7e57.
