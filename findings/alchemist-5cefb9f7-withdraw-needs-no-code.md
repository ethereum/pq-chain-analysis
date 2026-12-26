---
id: alchemist-5cefb9f7-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their DAI back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a deposit refuses an account with code; some accounts with a deposit already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5cefb9f7c53a1b0c78e239b2445ddd2d362b7076"
  name: "Alchemist"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5cefb9f7c53a1b0c78e239b2445ddd2d362b7076#code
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
  source: '0x5cefb9f7c53a1b0c78e239b2445ddd2d362b7076'
  file: Alchemist.sol
  line: 3301
  has: '"Sorry we do not accept contract!"'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x5cefb9f7c53a1b0c78e239b2445ddd2d362b7076'
  file: Alchemist.sol
  line: 134
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x5cefb9f7c53a1b0c78e239b2445ddd2d362b7076'
  file: Alchemist.sol
  line: 3116
  has: function withdraw(uint256 _amount) external nonReentrant noContractAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x5cefb9f7c53a1b0c78e239b2445ddd2d362b7076'
  file: Alchemist.sol
  line: 3123
  has: _withdrawFundsTo(msg.sender
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x5cefb9f7c53a1b0c78e239b2445ddd2d362b7076'
  data: '0x415f124000000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x7d8c2329440d615cdabe7a1055a560ad6a4c0b8d'
  is: '0x00000000000000000000000000000000000000000000000000038d7ea4c67fff00000000000000000000000000000000000000000000000000038d7ea4c67fff'
  says: an account without code can call liquidate for 0.001 DAI
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x5cefb9f7c53a1b0c78e239b2445ddd2d362b7076'
  data: '0x415f124000000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x7d8c2329440d615cdabe7a1055a560ad6a4c0b8d'
  override:
    '0x7d8c2329440d615cdabe7a1055a560ad6a4c0b8d':
      code: '0x00'
  reverts_with: Sorry we do not accept contract!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x5cefb9f7c53a1b0c78e239b2445ddd2d362b7076'
  fn: getCdpTotalDeposited(address)(uint256)
  args:
  - '0x79230bb65942d075c5e9496277db39da175a5b71'
  is: 80373532348597239360
  says: 0x79230bb6 has 80.3735 DAI in it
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
  call: '0x5cefb9f7c53a1b0c78e239b2445ddd2d362b7076'
  data: '0x415f124000000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x79230bb65942d075c5e9496277db39da175a5b71'
  reverts_with: Sorry we do not accept contract!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x5cefb9f7c53a1b0c78e239b2445ddd2d362b7076'
  data: '0x415f124000000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x79230bb65942d075c5e9496277db39da175a5b71'
  override:
    '0x79230bb65942d075c5e9496277db39da175a5b71':
      code: 0x
  is: '0x00000000000000000000000000000000000000000000000000038d7ea4c67fff00000000000000000000000000000000000000000000000000038d7ea4c67fff'
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x5cefb9f7c53a1b0c78e239b2445ddd2d362b7076'
  fn: totalDeposited()(uint256)
  is: 15124060236081683383532
  says: the vault records 15,124.06 DAI for depositors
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and liquidate, the delegated depositor's refusal and the vault's recorded deposits re-run at the block; no other function pays a depositor."
  claims: "6b3c183a2864943fae11f058a0015819dee8301602825b14413957ad6bda16f5"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "834c894a7fcdf20839806f4c1ce4fb650d52757a4a0ce108c2efcaaeeb0ffc04"
related: []
---

## What happens

This DAI vault keeps the DAI that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its DAI back. Some accounts with a deposit already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0x5cefb9f7c53a1b0c78e239b2445ddd2d362b7076#code) refuses a caller that has code. No other function returns a deposit to its owner.
- [An account](https://etherscan.io/address/0x79230bb65942d075c5e9496277db39da175a5b71) with 80.3735 DAI in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. Governance can change the oracle, the limits and the vault adapter, but no function pays one account's deposit for it.

At the block, 49 accounts have a deposit, 15,124.06 DAI in all; 4 of them have code, all of it EIP-7702 delegations, with 80.3735 DAI. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. The executed call is liquidate for 0.001 DAI. Most depositors have a loan against the deposit. repay and liquidate, which pay it down, refuse an account with code too, so such an account can neither close its loan nor withdraw. The deposits sit in a strategy, not in this contract. At the head (block 26,691,755), all 4 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x7d8c2329, which has no code, can call liquidate, and is refused once it has one byte of code. 0x79230bb6 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 49 accounts; at 26,699,774, 4 have EIP-7702 delegations: 0xc7beb811cf44f76191f0311c5c762aa1a600899d, 0x1a12459b5d9d8f37038205079787f05495254545, 0x79230bb65942d075c5e9496277db39da175a5b71, 0x32519a4e46fe578d06064c2183dd7bcd633d24a9.
