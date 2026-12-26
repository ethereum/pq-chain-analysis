---
id: constantreturnstaking-036e336e-withdraw-needs-no-code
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
  address: "0x036e336ea3ac2e255124cf775c4fdab94b2c42e4"
  name: "ConstantReturnStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x036e336ea3ac2e255124cf775c4fdab94b2c42e4#code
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
  source: '0x036e336ea3ac2e255124cf775c4fdab94b2c42e4'
  file: ConstantReturnStaking.sol
  line: 551
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x036e336ea3ac2e255124cf775c4fdab94b2c42e4'
  file: ConstantReturnStaking.sol
  line: 62
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x036e336ea3ac2e255124cf775c4fdab94b2c42e4'
  file: ConstantReturnStaking.sol
  lines:
  - 685
  - 685
  has: noContractsAllowed
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencyunstake
  source: '0x036e336ea3ac2e255124cf775c4fdab94b2c42e4'
  file: ConstantReturnStaking.sol
  lines:
  - 708
  - 708
  has: noContractsAllowed
  says: emergencyUnstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x036e336ea3ac2e255124cf775c4fdab94b2c42e4'
  file: ConstantReturnStaking.sol
  line: 696
  has: transfer(msg.sender, amountAfterFee)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x036e336ea3ac2e255124cf775c4fdab94b2c42e4'
  data: '0x2e17de780000000000000000000000000000000000000000000000000339d4eaa27fa000'
  from: '0x14e1ada37eab7a522feaf2ab215acdeef5cb8096'
  is: 0x
  says: an account without code can call unstake for 0.232451 DYP
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x036e336ea3ac2e255124cf775c4fdab94b2c42e4'
  data: '0x2e17de780000000000000000000000000000000000000000000000000339d4eaa27fa000'
  from: '0x14e1ada37eab7a522feaf2ab215acdeef5cb8096'
  override:
    '0x14e1ada37eab7a522feaf2ab215acdeef5cb8096':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x036e336ea3ac2e255124cf775c4fdab94b2c42e4'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x3bd9176e152b9f7cd1f50dd8425e62d2cfd2b4f3'
  is: 955657962001351312067
  says: 0x3bd9176e has 955.658 DYP in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x3bd9176e152b9f7cd1f50dd8425e62d2cfd2b4f3'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x036e336ea3ac2e255124cf775c4fdab94b2c42e4'
  data: '0x2e17de780000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3bd9176e152b9f7cd1f50dd8425e62d2cfd2b4f3'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x036e336ea3ac2e255124cf775c4fdab94b2c42e4'
  data: '0x2e17de780000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3bd9176e152b9f7cd1f50dd8425e62d2cfd2b4f3'
  override:
    '0x3bd9176e152b9f7cd1f50dd8425e62d2cfd2b4f3':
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
  - '0x036e336ea3ac2e255124cf775c4fdab94b2c42e4'
  is: 450867850384647983
  says: the contract holds 0.450868 DYP
  for:
  - whose
  - notes
- id: owner-rescue
  source: '0x036e336ea3ac2e255124cf775c4fdab94b2c42e4'
  file: ConstantReturnStaking.sol
  line: 783
  has: function transferAnyERC20Token(address tokenAddress, address recipient, uint amount) external onlyOwner {
  says: the owner can move tokens out with transferAnyERC20Token
  for:
  - notes
- id: rescue-time
  source: '0x036e336ea3ac2e255124cf775c4fdab94b2c42e4'
  file: ConstantReturnStaking.sol
  line: 784
  has: require (tokenAddress != TRUSTED_TOKEN_ADDRESS || now > contractStartTime.add(ADMIN_CAN_CLAIM_AFTER), "Cannot Transfer Out main tokens!");
  says: the owner's rescue waits until the waiting time is over
  for:
  - notes
- id: head-code
  code: '0x3bd9176e152b9f7cd1f50dd8425e62d2cfd2b4f3'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f53-6a3b-72e4-8114-b9406c0a56f0, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake and emergencyUnstake, the delegated staker's refusal, the 0.450868 DYP held and every holder's code re-run at the block."
  claims: "5e32c3328044c794e7f2b9349c71d958d0193ced057288537d2d3d658ae1b5e2"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "a7dc5a1a789ff7b6e5db9daec369313e1dab5d03e758e063bd35d5330c74e535"
related: []
---

## What happens

This DYP staking pool keeps the DYP that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its DYP back. One account with a stake already has code.

## Evidence

- [unstake and emergencyUnstake](https://etherscan.io/address/0x036e336ea3ac2e255124cf775c4fdab94b2c42e4#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x3bd9176e152b9f7cd1f50dd8425e62d2cfd2b4f3) with 955.658 DYP in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

unstake and emergencyUnstake carry a check that reads the caller's code size, and pay only the caller. The owner can move tokens out with transferAnyERC20Token once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 7 accounts have a stake, 9,131.18 DYP in all; 1 of them has code, all of it EIP-7702 delegations, with 955.658 DYP. The contract holds 0.450868 DYP, less than the recorded total, so whoever withdraws first is paid first. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x14e1ada3, which has no code, can call unstake, and is refused once it has one byte of code. 0x3bd9176e is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 7 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x3bd9176e152b9f7cd1f50dd8425e62d2cfd2b4f3.
