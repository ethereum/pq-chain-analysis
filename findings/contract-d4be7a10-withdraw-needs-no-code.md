---
id: contract-d4be7a10-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their iDYP back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with one already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd4be7a106ed193bee39d6389a481ec76027b2660"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd4be7a106ed193bee39d6389a481ec76027b2660#code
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
- id: sel-exit
  selector: '0xd4be7a106ed193bee39d6389a481ec76027b2660'
  fn: unstake(uint256)
  says: the code has unstake
  for:
  - evidence-1
  - what
- id: sel-em
  selector: '0xd4be7a106ed193bee39d6389a481ec76027b2660'
  fn: emergencyUnstake(uint256)
  says: the code has emergencyUnstake
  for:
  - evidence-1
  - what
- id: plain
  call: '0xd4be7a106ed193bee39d6389a481ec76027b2660'
  data: '0x2e17de7800000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0xc173a9808cc2263b09ee6cf96eaaf5426639aa4d'
  is: 0x
  says: an account without code can call unstake for 0.001 iDYP
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xd4be7a106ed193bee39d6389a481ec76027b2660'
  data: '0x2e17de7800000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0xc173a9808cc2263b09ee6cf96eaaf5426639aa4d'
  override:
    '0xc173a9808cc2263b09ee6cf96eaaf5426639aa4d':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: em-plain
  call: '0xd4be7a106ed193bee39d6389a481ec76027b2660'
  data: '0x012ce50100000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0xc173a9808cc2263b09ee6cf96eaaf5426639aa4d'
  is: 0x
  says: that account can call emergencyUnstake too
  for: &id002
  - what
  - evidence-1
  - notes
- id: em-coded
  call: '0xd4be7a106ed193bee39d6389a481ec76027b2660'
  data: '0x012ce50100000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0xc173a9808cc2263b09ee6cf96eaaf5426639aa4d'
  override:
    '0xc173a9808cc2263b09ee6cf96eaaf5426639aa4d':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id002
- id: their-stake
  call: '0xd4be7a106ed193bee39d6389a481ec76027b2660'
  fn: depositedTokens(address)(uint256)
  args:
  - '0xf2581125a69afb1991a7982802c94aeaddacb84f'
  is: 9147053080130000000000
  says: 0xf2581125 has 9,147.05 iDYP in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0xf2581125a69afb1991a7982802c94aeaddacb84f'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xd4be7a106ed193bee39d6389a481ec76027b2660'
  data: '0x2e17de7800000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0xf2581125a69afb1991a7982802c94aeaddacb84f'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for: *id001
- id: cleared
  call: '0xd4be7a106ed193bee39d6389a481ec76027b2660'
  data: '0x2e17de7800000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0xf2581125a69afb1991a7982802c94aeaddacb84f'
  override:
    '0xf2581125a69afb1991a7982802c94aeaddacb84f':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xbd100d061e120b2c67a24453cf6368e63f1be056'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd4be7a106ed193bee39d6389a481ec76027b2660'
  is: 766191301259510444
  says: the contract holds 0.766191 iDYP
  for:
  - whose
  - notes
- id: owner-fn
  selector: '0xd4be7a106ed193bee39d6389a481ec76027b2660'
  fn: transferAnyERC20Token(address,address,uint256)
  says: the code has transferAnyERC20Token
  for:
  - notes
- id: owner-only
  call: '0xd4be7a106ed193bee39d6389a481ec76027b2660'
  data: '0xd493b9ac000000000000000000000000bd100d061e120b2c67a24453cf6368e63f1be0560000000000000000000000002b959d06ccbe862d7605e65d635e2f310a39d6c40000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: 'transferAnyERC20Token refuses an account that is not the owner'
  for:
  - notes
- id: head-code
  code: '0xf2581125a69afb1991a7982802c94aeaddacb84f'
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
  claims: "36374da2a4d85400d5b207fa32cb3e3ee9fe41c169b437e7177b817c365055db"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "a321984213c54b00073337fbab74ef7b606792acdf1d891d628390fb2bb1fa6a"
related: []
---

## What happens

This iDYP staking pool keeps the iDYP that users put in and gives it back only to the user itself, in a call that refuses an account with code. It holds 0.766191 of the 3,040,394.61 iDYP on record. One account with a stake already has code.

## Evidence

- [unstake and emergencyUnstake](https://etherscan.io/address/0xd4be7a106ed193bee39d6389a481ec76027b2660#code) refuse a caller that has code, and let the same account through without it.
- [An account](https://etherscan.io/address/0xf2581125a69afb1991a7982802c94aeaddacb84f) with 9,147.05 iDYP in it already has code, a delegation. Its unstake call is refused today.

## Reviewer notes

### Mechanism

The deployed code answers unstake and emergencyUnstake from a caller without code, and refuses the same calls with "No Contracts Allowed!" once the caller has one byte of code. Both pay the caller. The code also has an owner's transferAnyERC20Token, which could let the owner repay a refused user by hand; nothing obliges it to.

At the block, 10 accounts have a stake, 3,040,394.61 iDYP in all; 1 of them has code, an EIP-7702 delegation. The contract holds 0.766191 iDYP, less than the recorded total, so not every stake can be paid in full, code or not. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none is verified; the functions are named from their selectors, and every claim rests on calls and bytecode checks.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 10 stakers, 1 with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 10 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0xf2581125a69afb1991a7982802c94aeaddacb84f.
