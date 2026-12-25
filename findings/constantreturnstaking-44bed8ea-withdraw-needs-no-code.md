---
id: constantreturnstaking-44bed8ea-withdraw-needs-no-code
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
  address: "0x44bed8ea3296bda44870d0da98575520de1735d4"
  name: "ConstantReturnStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x44bed8ea3296bda44870d0da98575520de1735d4#code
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
  source: '0x44bed8ea3296bda44870d0da98575520de1735d4'
  file: ConstantReturnStaking.sol
  line: 859
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x44bed8ea3296bda44870d0da98575520de1735d4'
  file: ConstantReturnStaking.sol
  line: 188
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x44bed8ea3296bda44870d0da98575520de1735d4'
  file: ConstantReturnStaking.sol
  lines:
  - 1184
  - 1184
  has: noContractsAllowed
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x44bed8ea3296bda44870d0da98575520de1735d4'
  file: ConstantReturnStaking.sol
  line: 1196
  has: IERC20(TRUSTED_DEPOSIT_TOKEN_ADDRESS).safeTransfer(msg.sender, amountAfterFee);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x44bed8ea3296bda44870d0da98575520de1735d4'
  data: '0xbd97b375000000000000000000000000000000000000000000000000002386f26fc1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000'
  from: '0xb437a90e59785740a67fc5376180acc3b705edc4'
  is: 0x
  says: an account without code can call unstake for 0.01 DYP
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x44bed8ea3296bda44870d0da98575520de1735d4'
  data: '0xbd97b375000000000000000000000000000000000000000000000000002386f26fc1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000'
  from: '0xb437a90e59785740a67fc5376180acc3b705edc4'
  override:
    '0xb437a90e59785740a67fc5376180acc3b705edc4':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x961c8c0b1aad0c0b10a51fef6a867e3091bcef17'
  fn: balanceOf(address)(uint256)
  args:
  - '0x44bed8ea3296bda44870d0da98575520de1735d4'
  is: 16607885877551614
  says: the contract holds 0.0166079 DYP
  for:
  - whose
  - notes
  - evidence-2
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f89-b152-75ad-822a-5dce49778d0e, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake, the holder list's 4 stakers and the DYP balance re-run at the block; no other function returns a stake."
  claims: "2ccf529ade3f68dc1fb4bc8bd4fc5f23b4b162149ecacc64219e39d68b0d1271"
related: []
---

## What happens

This DYP staking pool keeps the DYP that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its DYP back.

## Evidence

- [unstake](https://etherscan.io/address/0x44bed8ea3296bda44870d0da98575520de1735d4#code) refuses a caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x44bed8ea3296bda44870d0da98575520de1735d4#code) holds 0.0166079 DYP. 0xb437a90e can take out 0.01 DYP today, but not once its account has code.

## Reviewer notes

### Mechanism

unstake carries a check that reads the caller's code size, and pays only the caller. The owner can move tokens out with claimAnyToken once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 4 accounts have a stake, 1,830.02 DYP in all; none of them has code. The contract holds 0.0166079 DYP, less than the recorded total, so whoever withdraws first is paid first. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. The executed calls take out 0.01 DYP, because the pool holds too little for a full withdrawal.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xb437a90e, which has no code, can call unstake, and is refused once it has one byte of code.
- The contract's holder list was read at the block, and each holder's stake and code read.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 4 accounts; none has code at 26,699,774.
