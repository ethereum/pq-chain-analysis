---
id: constantreturnstaking-92a84052-withdraw-needs-no-code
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
  address: "0x92a84052fe6945949a295af14a7506e3dc085492"
  name: "ConstantReturnStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x92a84052fe6945949a295af14a7506e3dc085492#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x65c3d0f9438644945df5bf321c9f0fcf333302b8"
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
  source: '0x92a84052fe6945949a295af14a7506e3dc085492'
  file: ConstantReturnStaking.sol
  line: 567
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x92a84052fe6945949a295af14a7506e3dc085492'
  file: ConstantReturnStaking.sol
  line: 62
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x92a84052fe6945949a295af14a7506e3dc085492'
  file: ConstantReturnStaking.sol
  lines:
  - 717
  - 717
  has: noContractsAllowed
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencyunstake
  source: '0x92a84052fe6945949a295af14a7506e3dc085492'
  file: ConstantReturnStaking.sol
  lines:
  - 741
  - 741
  has: noContractsAllowed
  says: emergencyUnstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x92a84052fe6945949a295af14a7506e3dc085492'
  file: ConstantReturnStaking.sol
  line: 728
  has: transfer(msg.sender, amountAfterFee)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x92a84052fe6945949a295af14a7506e3dc085492'
  data: '0x2e17de7800000000000000000000000000000000000000000000014c59100e101750c702'
  from: '0x0a1ec6206fa3d082b776894092be941dd3a31ff3'
  is: 0x
  says: an account without code can call unstake for 6,130.74 DYP
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x92a84052fe6945949a295af14a7506e3dc085492'
  data: '0x2e17de7800000000000000000000000000000000000000000000014c59100e101750c702'
  from: '0x0a1ec6206fa3d082b776894092be941dd3a31ff3'
  override:
    '0x0a1ec6206fa3d082b776894092be941dd3a31ff3':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x39b46b212bdf15b42b166779b9d1787a68b9d0c3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x92a84052fe6945949a295af14a7506e3dc085492'
  is: 6245736677402847528706
  says: the contract holds 6,245.74 DYP
  for:
  - whose
  - notes
  - evidence-2
- id: holder-1
  code: '0x0a1ec6206fa3d082b776894092be941dd3a31ff3'
  is: empty
  says: one of the three stakers has no code
  for:
  - notes
- id: holder-2
  code: '0x65c3d0f9438644945df5bf321c9f0fcf333302b8'
  is: empty
  says: one of the three stakers has no code
  for:
  - notes
- id: holder-3
  code: '0xbf8bc0660f96b1068e21e0f28614148dfa758cec'
  is: empty
  says: one of the three stakers has no code
  for:
  - notes
- id: owner-rescue
  source: '0x92a84052fe6945949a295af14a7506e3dc085492'
  file: ConstantReturnStaking.sol
  line: 827
  has: function transferAnyERC20Token(address tokenAddress, address recipient, uint amount) external onlyOwner {
  says: the owner can move tokens out with transferAnyERC20Token
  for:
  - notes
- id: rescue-time
  source: '0x92a84052fe6945949a295af14a7506e3dc085492'
  file: ConstantReturnStaking.sol
  line: 828
  has: require (now > adminClaimableTime, "Contract not expired yet!");
  says: the owner's rescue waits until adminClaimableTime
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake and emergencyUnstake, the owner's timed rescue, the 6,245.74 DYP held and the three holders' code re-run at the block."
  claims: "c2d6f667c6c642b2a31b697cd5a9564036be6852b6becba839fa3b08509a9151"
related: []
---

## What happens

This DYP staking pool keeps the DYP that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its DYP back.

## Evidence

- [unstake and emergencyUnstake](https://etherscan.io/address/0x92a84052fe6945949a295af14a7506e3dc085492#code) refuse any caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x92a84052fe6945949a295af14a7506e3dc085492#code) holds 6,245.74 DYP. 0x0a1ec620 can take out 6,130.74 DYP today, but not once its account has code.

## Reviewer notes

### Mechanism

unstake and emergencyUnstake carry a check that reads the caller's code size, and pay only the caller. The owner can move tokens out with transferAnyERC20Token once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 3 accounts have a stake, 6,245.74 DYP in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x0a1ec620, which has no code, can call unstake, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 3 accounts; none has code at 26,699,774.
