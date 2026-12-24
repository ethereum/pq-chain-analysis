---
id: dao1farminguniswap-a193b7d0-withdraw-needs-no-code
format: 2
title: 'Farmers whose account has code cannot get their LP tokens back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with a stake already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa193b7d01e0e03b8f26214a54c7a515d9b4c8d43"
  name: "DAO1FarmingUniswap"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa193b7d01e0e03b8f26214a54c7a515d9b4c8d43#code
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
  source: '0xa193b7d01e0e03b8f26214a54c7a515d9b4c8d43'
  file: DAO1FarmingUniswap.sol
  line: 553
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xa193b7d01e0e03b8f26214a54c7a515d9b4c8d43'
  file: DAO1FarmingUniswap.sol
  line: 306
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xa193b7d01e0e03b8f26214a54c7a515d9b4c8d43'
  file: DAO1FarmingUniswap.sol
  lines:
  - 653
  - 653
  has: noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xa193b7d01e0e03b8f26214a54c7a515d9b4c8d43'
  file: DAO1FarmingUniswap.sol
  lines:
  - 676
  - 676
  has: noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xa193b7d01e0e03b8f26214a54c7a515d9b4c8d43'
  file: DAO1FarmingUniswap.sol
  line: 665
  has: transfer(msg.sender, amountAfterFee)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: their-stake
  call: '0xa193b7d01e0e03b8f26214a54c7a515d9b4c8d43'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x19796cdee4b4eeffe8020787c9ed20a1738a3ff4'
  is: 17019429460950
  says: 0x19796cde has 1.70194e-05 LP tokens in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x19796cdee4b4eeffe8020787c9ed20a1738a3ff4'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xa193b7d01e0e03b8f26214a54c7a515d9b4c8d43'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000000f7aa50c1bd6'
  from: '0x19796cdee4b4eeffe8020787c9ed20a1738a3ff4'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xa193b7d01e0e03b8f26214a54c7a515d9b4c8d43'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000000f7aa50c1bd6'
  from: '0x19796cdee4b4eeffe8020787c9ed20a1738a3ff4'
  override:
    '0x19796cdee4b4eeffe8020787c9ed20a1738a3ff4':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xf94556124786e08171d278a75cf1b46ee9592227'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa193b7d01e0e03b8f26214a54c7a515d9b4c8d43'
  is: 17019429460950
  says: the contract holds 1.70194e-05 LP tokens
  for:
  - whose
  - notes
- id: owner-rescue
  source: '0xa193b7d01e0e03b8f26214a54c7a515d9b4c8d43'
  file: DAO1FarmingUniswap.sol
  line: 774
  has: require(_tokenAddr != trustedDepositTokenAddress, "Admin cannot transfer out deposit tokens from this vault!");
  says: the owner's rescue refuses the deposit token
  for:
  - notes
- id: head-code
  code: '0x19796cdee4b4eeffe8020787c9ed20a1738a3ff4'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and emergencyWithdraw, the delegated farmer's refusal, the 1.70194e-05 LP tokens held and the farmer's code re-run at the block."
  claims: "37bb6b8f85ffda8e908145c952c21d6f025f2fc0aabe1fa1506409ecec7be7a5"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "d717b17801a304422d43088bae9cbb8d736d5e296ec22dbc459e96be9771542a"
related: []
---

## What happens

This Uniswap LP farm keeps the LP tokens that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its LP tokens back. One account with a stake already has code.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xa193b7d01e0e03b8f26214a54c7a515d9b4c8d43#code) refuse any caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x19796cdee4b4eeffe8020787c9ed20a1738a3ff4) with 1.70194e-05 LP tokens in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can't move the deposited tokens out: transferAnyERC20Token refuses them.

At the block, 1 account has a stake, 1.70194e-05 LP tokens in all; 1 of them has code, all of it EIP-7702 delegations, with 1.70194e-05 LP tokens. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: withdraw goes through once the account's delegation is cleared. 0x19796cde is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 1 account; at 26,699,774, 1 has an EIP-7702 delegation: 0x19796cdee4b4eeffe8020787c9ed20a1738a3ff4.
