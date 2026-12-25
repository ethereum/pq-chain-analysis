---
id: yumidlevault-894ccdbe-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their DAI back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a deposit refuses an account with code; an account with a deposit already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x894ccdbed28e294482fecf10eac5962148bf4e15"
  name: "YumIdleVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x894ccdbed28e294482fecf10eac5962148bf4e15#code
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
  source: '0x894ccdbed28e294482fecf10eac5962148bf4e15'
  file: YumIdleVault.sol
  line: 3280
  has: '"Sorry we do not accept contract!"'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x894ccdbed28e294482fecf10eac5962148bf4e15'
  file: YumIdleVault.sol
  line: 134
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x894ccdbed28e294482fecf10eac5962148bf4e15'
  file: YumIdleVault.sol
  line: 3100
  has: function withdraw(uint256 _amount) external nonReentrant noContractAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x894ccdbed28e294482fecf10eac5962148bf4e15'
  file: YumIdleVault.sol
  line: 3107
  has: _withdrawFundsTo(msg.sender
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x894ccdbed28e294482fecf10eac5962148bf4e15'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000012a3cfab4afdd803793'
  from: '0x93fb4fee5f1125b7a85ce64a4973354719f4bd1e'
  is: '0x0000000000000000000000000000000000000000000001250391179816aaeeb600000000000000000000000000000000000000000000012a3cfab4afdd363d26'
  says: an account without code can call withdraw for 5,501.52 DAI
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x894ccdbed28e294482fecf10eac5962148bf4e15'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000012a3cfab4afdd803793'
  from: '0x93fb4fee5f1125b7a85ce64a4973354719f4bd1e'
  override:
    '0x93fb4fee5f1125b7a85ce64a4973354719f4bd1e':
      code: '0x00'
  reverts_with: Sorry we do not accept contract!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x894ccdbed28e294482fecf10eac5962148bf4e15'
  fn: getCdpTotalDeposited(address)(uint256)
  args:
  - '0x79230bb65942d075c5e9496277db39da175a5b71'
  is: 25099943106155779319
  says: 0x79230bb6 has 25.0999 DAI in it
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: their-code
  code: '0x79230bb65942d075c5e9496277db39da175a5b71'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: refused
  call: '0x894ccdbed28e294482fecf10eac5962148bf4e15'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000ae2a74a28a770a7b'
  from: '0x79230bb65942d075c5e9496277db39da175a5b71'
  reverts_with: Sorry we do not accept contract!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x894ccdbed28e294482fecf10eac5962148bf4e15'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000ae2a74a28a770a7b'
  from: '0x79230bb65942d075c5e9496277db39da175a5b71'
  override:
    '0x79230bb65942d075c5e9496277db39da175a5b71':
      code: 0x
  is: '0x000000000000000000000000000000000000000000000000ab1d6e27a5ef1f71000000000000000000000000000000000000000000000000ae2a74a289c2438e'
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x894ccdbed28e294482fecf10eac5962148bf4e15'
  fn: totalDeposited()(uint256)
  is: 11208474284356280169557
  says: the vault records 11,208.47 DAI for depositors
  for:
  - whose
  - notes

- id: head-code
  code: '0x79230bb65942d075c5e9496277db39da175a5b71'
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
  claims: "f9dab5e08ad16a6c1bfd3e7f5373b7692da7b64d9b20f20db19b2458df1d6ed5"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "cecabacb62fc966a5af5f2cc984cfc01fe8f04619835cfeb047f31e5fb188435"
related: []
---

## What happens

YumIdleVault keeps the DAI that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its DAI back. An account with a deposit already has code.

## Evidence

- [withdraw](https://etherscan.io/address/0x894ccdbed28e294482fecf10eac5962148bf4e15#code) refuses a caller that has code. No other function returns a deposit to its owner.
- [An account](https://etherscan.io/address/0x79230bb65942d075c5e9496277db39da175a5b71) with 25.0999 DAI in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. Governance can change the oracle, the limits and the vault adapter, but no function pays one account's deposit for it.

At the block, 26 accounts have a deposit, 11,208.47 DAI in all; one of them has code, an EIP-7702 delegation, with 25.0999 DAI. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. Most depositors have a loan against the deposit. repay and liquidate, which pay it down, refuse an account with code too, so such an account can neither close its loan nor withdraw. The deposits sit in a strategy, not in this contract. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x93fb4fee, which has no code, can call withdraw, and is refused once it has one byte of code. 0x79230bb6 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 26 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x79230bb65942d075c5e9496277db39da175a5b71.
