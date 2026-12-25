---
id: constantreturnstaking-eb7dd6b5-withdraw-needs-no-code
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
  address: "0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d"
  name: "ConstantReturnStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d#code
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
  source: '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  file: ConstantReturnStaking.sol
  line: 566
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  file: ConstantReturnStaking.sol
  line: 62
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  file: ConstantReturnStaking.sol
  lines:
  - 716
  - 716
  has: noContractsAllowed
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencyunstake
  source: '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  file: ConstantReturnStaking.sol
  lines:
  - 739
  - 739
  has: noContractsAllowed
  says: emergencyUnstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  file: ConstantReturnStaking.sol
  line: 727
  has: transfer(msg.sender, amountAfterFee)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  data: '0x2e17de7800000000000000000000000000000000000000000000000003069e391663a000'
  from: '0x4ddde166169de8b5653432d7e4e2c9c9aa028721'
  is: 0x
  says: an account without code can call unstake for 0.218036 DYP
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  data: '0x2e17de7800000000000000000000000000000000000000000000000003069e391663a000'
  from: '0x4ddde166169de8b5653432d7e4e2c9c9aa028721'
  override:
    '0x4ddde166169de8b5653432d7e4e2c9c9aa028721':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x5626a105751c110a13cfd36275fd438659bbb8bc'
  is: 558298858191081635903
  says: 0x5626a105 has 558.299 DYP in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x5626a105751c110a13cfd36275fd438659bbb8bc'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  data: '0x2e17de780000000000000000000000000000000000000000000000000000000000000001'
  from: '0x5626a105751c110a13cfd36275fd438659bbb8bc'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  data: '0x2e17de780000000000000000000000000000000000000000000000000000000000000001'
  from: '0x5626a105751c110a13cfd36275fd438659bbb8bc'
  override:
    '0x5626a105751c110a13cfd36275fd438659bbb8bc':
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
  - '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  is: 480495542281207379
  says: the contract holds 0.480496 DYP
  for:
  - whose
  - notes
- id: owner-rescue
  source: '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  file: ConstantReturnStaking.sol
  line: 832
  has: function transferAnyERC20Token(address tokenAddress, address recipient, uint amount) external onlyOwner {
  says: the owner can move tokens out with transferAnyERC20Token
  for:
  - notes
- id: rescue-time
  source: '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  file: ConstantReturnStaking.sol
  line: 833
  has: require (now > adminClaimableTime, "Contract not expired yet!");
  says: the owner's rescue waits until adminClaimableTime
  for:
  - notes
- id: no-upgradeto
  selector: '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
- id: no-upgrade
  selector: '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  fn: upgrade(address,address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
- id: no-impl-slot
  storage: '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: f4-in-metadata
  bytecode: '0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d'
  has: 'a264697066735822122080a21edb1bc0fa0c30b5c2be8db8df4efe91e0d3df23411b81e09b0dbaf49ff464736f6c634300060b0033'
  says: the code ends in the compiler's metadata, which holds the one 0xf4 byte the scaffold read as a DELEGATECALL
  for:
  - upgradeable
  - notes
- id: head-code
  code: '0x5626a105751c110a13cfd36275fd438659bbb8bc'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake and emergencyUnstake, the delegated staker's refusal, the 0.480496 DYP held, every holder's code and the empty upgrade slots re-run at the block."
  claims: "8b001bb178f148194c6d4123aaa719907430695c78f0079f3c927b89a62319e1"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "c4a924faff81878b8863e2bf2312560338038213be7b1f383d5879d05abf493a"
related: []
---

## What happens

This DYP staking pool keeps the DYP that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its DYP back. One account with a stake already has code.

## Evidence

- [unstake and emergencyUnstake](https://etherscan.io/address/0xeb7dd6b50db34f7ff14898d0be57a99a9f158c4d#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x5626a105751c110a13cfd36275fd438659bbb8bc) with 558.299 DYP in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

unstake and emergencyUnstake carry a check that reads the caller's code size, and pay only the caller. The owner can move tokens out with transferAnyERC20Token once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to.

At the block, 11 accounts have a stake, 7,514.59 DYP in all; 1 of them has code, all of it EIP-7702 delegations, with 558.299 DYP. The contract holds 0.480496 DYP, less than the recorded total, so whoever withdraws first is paid first. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x4ddde166, which has no code, can call unstake, and is refused once it has one byte of code. 0x5626a105 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 11 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x5626a105751c110a13cfd36275fd438659bbb8bc.
