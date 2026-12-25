---
id: constantreturnstaking-41b8a58f-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their iDYP back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x41b8a58f4307ea722ad0a964966caa18a6011d93"
  name: "ConstantReturnStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x41b8a58f4307ea722ad0a964966caa18a6011d93#code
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
  source: '0x41b8a58f4307ea722ad0a964966caa18a6011d93'
  file: ConstantReturnStaking.sol
  line: 563
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x41b8a58f4307ea722ad0a964966caa18a6011d93'
  file: ConstantReturnStaking.sol
  line: 62
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x41b8a58f4307ea722ad0a964966caa18a6011d93'
  file: ConstantReturnStaking.sol
  line: 712
  has: function unstake(uint amountToWithdraw) external noContractsAllowed
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencyunstake
  source: '0x41b8a58f4307ea722ad0a964966caa18a6011d93'
  file: ConstantReturnStaking.sol
  line: 735
  has: function emergencyUnstake(uint amountToWithdraw) external noContractsAllowed
  says: emergencyUnstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x41b8a58f4307ea722ad0a964966caa18a6011d93'
  file: ConstantReturnStaking.sol
  line: 723
  has: transfer(msg.sender, amountAfterFee)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x41b8a58f4307ea722ad0a964966caa18a6011d93'
  data: '0x2e17de78000000000000000000000000000000000000000000000423a119583ced65a36b'
  from: '0x65c3d0f9438644945df5bf321c9f0fcf333302b8'
  is: 0x
  says: an account without code can call unstake for 19,546.71 iDYP
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x41b8a58f4307ea722ad0a964966caa18a6011d93'
  data: '0x2e17de78000000000000000000000000000000000000000000000423a119583ced65a36b'
  from: '0x65c3d0f9438644945df5bf321c9f0fcf333302b8'
  override:
    '0x65c3d0f9438644945df5bf321c9f0fcf333302b8':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xbd100d061e120b2c67a24453cf6368e63f1be056'
  fn: balanceOf(address)(uint256)
  args:
  - '0x41b8a58f4307ea722ad0a964966caa18a6011d93'
  is: 311217937278920489513992
  says: the contract holds 311,217.94 iDYP
  for:
  - whose
  - notes
  - evidence-2
- id: holder-1
  code: '0x249aee79335b0de10f75f924eee47543f94e3d63'
  is: empty
  says: one of the five stakers has no code
  for:
  - notes
- id: holder-2
  code: '0x62fe21195ed84d2d9299b5d66c99ce49b52d89be'
  is: empty
  says: one of the five stakers has no code
  for:
  - notes
- id: holder-3
  code: '0x65c3d0f9438644945df5bf321c9f0fcf333302b8'
  is: empty
  says: one of the five stakers has no code
  for:
  - notes
- id: holder-4
  code: '0xa51765674e3e4c7056b99713778a601667b667b2'
  is: empty
  says: one of the five stakers has no code
  for:
  - notes
- id: holder-5
  code: '0xbf8bc0660f96b1068e21e0f28614148dfa758cec'
  is: empty
  says: one of the five stakers has no code
  for:
  - notes
- id: owner-rescue
  source: '0x41b8a58f4307ea722ad0a964966caa18a6011d93'
  file: ConstantReturnStaking.sol
  line: 828
  has: function transferAnyERC20Token(address tokenAddress, address recipient, uint amount) external onlyOwner {
  says: the owner can move tokens out with transferAnyERC20Token
  for:
  - notes
- id: rescue-time
  source: '0x41b8a58f4307ea722ad0a964966caa18a6011d93'
  file: ConstantReturnStaking.sol
  line: 829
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
- who: "skylenet:T-01a29e60-2bc9-75cb-99fd-2d11b440a26b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake and emergencyUnstake, the owner's timed rescue, the held iDYP and every holder's code re-run at the block; the holder count matches the recorded stakes."
  claims: "5e0d702713c64342aef38251279dd47dacf99863cc3da874d12c715e7d3b5dc4"
related: []
---

## What happens

This iDYP staking pool keeps the iDYP that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its iDYP back.

## Evidence

- [unstake and emergencyUnstake](https://etherscan.io/address/0x41b8a58f4307ea722ad0a964966caa18a6011d93#code) refuse a caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x41b8a58f4307ea722ad0a964966caa18a6011d93#code) holds 311,217.94 iDYP. 0x65c3d0f9 can take out 19,546.71 iDYP today, but not once its account has code.

## Reviewer notes

### Mechanism

unstake and emergencyUnstake carry a check that reads the caller's code size, and pay only the caller. The owner can move tokens out with transferAnyERC20Token once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 5 accounts have a stake, 2,991,100.14 iDYP in all; none of them has code. The contract holds 311,217.94 iDYP, less than the recorded total, so whoever withdraws first is paid first. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x65c3d0f9, which has no code, can call unstake, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 5 accounts; none has code at 26,699,774.
