---
id: yumethvespervault-b642eb5f-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their ETH back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a deposit refuses an account with code; some accounts with a deposit already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb642eb5faf7e731ff62823515b3ff82b45d385bc"
  name: "YumEthVesperVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb642eb5faf7e731ff62823515b3ff82b45d385bc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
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
  source: '0xb642eb5faf7e731ff62823515b3ff82b45d385bc'
  file: ethvault.sol
  line: 3329
  has: '"Sorry we do not accept contract!"'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xb642eb5faf7e731ff62823515b3ff82b45d385bc'
  file: ethvault.sol
  line: 134
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xb642eb5faf7e731ff62823515b3ff82b45d385bc'
  file: ethvault.sol
  line: 3134
  has: function withdraw(uint256 _amount) external nonReentrant noContractAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xb642eb5faf7e731ff62823515b3ff82b45d385bc'
  file: ethvault.sol
  line: 3141
  has: _withdrawFundsTo(msg.sender
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xb642eb5faf7e731ff62823515b3ff82b45d385bc'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000004ef7548463af6ac'
  from: '0x734c8ec2ed630a55ee074678b8085720b1da1fd5'
  is: '0x00000000000000000000000000000000000000000000000004ef7548463af6ab00000000000000000000000000000000000000000000000004ef7548463af6ab'
  says: an account without code can call withdraw for 0.355632 ETH
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xb642eb5faf7e731ff62823515b3ff82b45d385bc'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000004ef7548463af6ac'
  from: '0x734c8ec2ed630a55ee074678b8085720b1da1fd5'
  override:
    '0x734c8ec2ed630a55ee074678b8085720b1da1fd5':
      code: '0x00'
  reverts_with: Sorry we do not accept contract!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xb642eb5faf7e731ff62823515b3ff82b45d385bc'
  fn: getCdpTotalDeposited(address)(uint256)
  args:
  - '0x0d30ca8dc55d1b5ef9cba4fa504da8341e252cec'
  is: 14620453833391
  says: 0x0d30ca8d has 1.46205e-05 ETH in it
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: their-code
  code: '0x0d30ca8dc55d1b5ef9cba4fa504da8341e252cec'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: refused
  call: '0xb642eb5faf7e731ff62823515b3ff82b45d385bc'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000000d4c16f50aaf'
  from: '0x0d30ca8dc55d1b5ef9cba4fa504da8341e252cec'
  reverts_with: Sorry we do not accept contract!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xb642eb5faf7e731ff62823515b3ff82b45d385bc'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000000d4c16f50aaf'
  from: '0x0d30ca8dc55d1b5ef9cba4fa504da8341e252cec'
  override:
    '0x0d30ca8dc55d1b5ef9cba4fa504da8341e252cec':
      code: 0x
  is: '0x00000000000000000000000000000000000000000000000000000d4c16f50aad00000000000000000000000000000000000000000000000000000d4c16f50aae'
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xb642eb5faf7e731ff62823515b3ff82b45d385bc'
  fn: totalDeposited()(uint256)
  is: 1012646223512721738
  says: the vault records 1.01265 ETH for depositors
  for:
  - whose
  - notes

- id: head-code
  code: '0x0d30ca8dc55d1b5ef9cba4fa504da8341e252cec'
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
- who: "skylenet:T-01a29e60-2bc9-75cb-99fd-2d11b440a26b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw, the delegated depositor's refusal and the vault's recorded deposits re-run at the block; no other function pays a deposit."
  claims: "256ed8406a1c0f4b58b56b3f1e10260e2e06431fa8b67e8eb3e2213b63e5471f"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "4516a4e2222748bab2178e00ff92ea1308d6079a91660918b3c372f2ede36e38"
related: []
---

## What happens

YumEthVesperVault keeps the ETH that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its ETH back. Some accounts with a deposit already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0xb642eb5faf7e731ff62823515b3ff82b45d385bc#code) refuses a caller that has code. No other function returns a deposit to its owner.
- [An account](https://etherscan.io/address/0x0d30ca8dc55d1b5ef9cba4fa504da8341e252cec) with 1.46205e-05 ETH in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. Governance can change the oracle, the limits and the vault adapter, but no function pays one account's deposit for it.

At the block, 60 accounts have a deposit, 1.01265 ETH in all; 3 of them have code, all of it EIP-7702 delegations, with 1.55713e-05 ETH. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. Most depositors have a loan against the deposit. repay and liquidate, which pay it down, refuse an account with code too, so such an account can neither close its loan nor withdraw. The deposits sit in a strategy, not in this contract. At the head (block 26,691,755), all 3 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x734c8ec2, which has no code, can call withdraw, and is refused once it has one byte of code. 0x0d30ca8d is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 60 accounts; at 26,699,774, 3 have EIP-7702 delegations: 0xf81ed26699f13cd2d93b9b79d2efcef6e5dbf745, 0x34cdfeb92f7dd096ebb8c618875b8eca8fd50d83, 0x0d30ca8dc55d1b5ef9cba4fa504da8341e252cec.
