---
id: contract-756f5dae-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot withdraw once FANV can move again'
status: confirmed
severity: INFORMATIONAL
justification: 'Withdrawals are closed today; once the token owner opens transfers, an account with code is still refused.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x756f5dae15630a3fd14621fa1da17fbd1868ab83"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x756f5dae15630a3fd14621fa1da17fbd1868ab83#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc57a986ea2a5e85e52b5578139d3a92828fd286d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Let stakers withdraw to another address, or return the FANV by hand, before or when transfers open.'
evidence_level: onchain
checks:
- id: closed
  call: '0x756f5dae15630a3fd14621fa1da17fbd1868ab83'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1c7aebfedfc8a9780937f977698381d5bcbea9b3'
  reverts_with: Trading not yet enabled.
  says: today the withdrawal of a deposit fails for an account without code, because the token refuses to move
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: open
  call: '0x756f5dae15630a3fd14621fa1da17fbd1868ab83'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1c7aebfedfc8a9780937f977698381d5bcbea9b3'
  is: 0x
  override:
    '0x43835ca7646c07b6933d0c1c16ddc41c4cb5600e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000016': '0x0000000000000000000000000000000000000000000000000000000000010100'
  says: with the token's trading switch on, an account without code can withdraw its deposit
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: coded
  call: '0x756f5dae15630a3fd14621fa1da17fbd1868ab83'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1c7aebfedfc8a9780937f977698381d5bcbea9b3'
  override:
    '0x43835ca7646c07b6933d0c1c16ddc41c4cb5600e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000016': '0x0000000000000000000000000000000000000000000000000000000000010100'
    '0x1c7aebfedfc8a9780937f977698381d5bcbea9b3':
      code: '0x00'
  reverts_with: no contracts
  says: with the switch on, the same call is refused once that account has one byte of code
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: owner
  call: '0x43835ca7646c07b6933d0c1c16ddc41c4cb5600e'
  fn: owner()(address)
  is: '0xc57a986ea2a5e85e52b5578139d3a92828fd286d'
  says: the token has one owner
  for:
  - evidence-2
  - notes
- id: setter
  call: '0x43835ca7646c07b6933d0c1c16ddc41c4cb5600e'
  data: '0x2d4103d600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xc57a986ea2a5e85e52b5578139d3a92828fd286d'
  is: 0x
  says: the owner can turn trading on
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: setter-other
  call: '0x43835ca7646c07b6933d0c1c16ddc41c4cb5600e'
  data: '0x2d4103d600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  reverts: true
  says: nobody else can
  for:
  - evidence-2
  - notes
- id: owner-code
  code: '0xc57a986ea2a5e85e52b5578139d3a92828fd286d'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: total
  storage: '0x756f5dae15630a3fd14621fa1da17fbd1868ab83'
  slot: '0x2'
  is: '0x000000000000000000000000000000000000000000000000000000000036ee80'
  says: the contract records the sum of its deposits
  for:
  - whose
  - notes
- id: held
  call: '0x43835ca7646c07b6933d0c1c16ddc41c4cb5600e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x756f5dae15630a3fd14621fa1da17fbd1868ab83'
  is: 3604080
  says: the FANV it holds
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a193-7f9f-7654-bc90-2a628ccb135a, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The contract holds the 0.0036 FANV of 5 deposits; withdraw refuses any account with code and FANV transfers are off; the token owner can open trading by a direct call, and none of the 5 has code."
  claims: "c068b56a458a24aae086893625aa3773ea80918bfe4f9b0665fb98c4ba7745e5"
related: []
---

## What happens

This contract keeps the FANV that 5 accounts locked. withdraw pays a deposit to its owner and refuses an account that has code. Nobody can withdraw today, because FANV's transfers are switched off. If the token's owner turns them on, only accounts without code get their deposit back.

## Evidence

- [withdraw](https://etherscan.io/address/0x756f5dae15630a3fd14621fa1da17fbd1868ab83#code) pays an account without code and refuses it with "no contracts" once it has code, both run with the token's switch on.
- [FANV](https://etherscan.io/address/0x43835ca7646c07b6933d0c1c16ddc41c4cb5600e) refuses every transfer today ("Trading not yet enabled"). [Its owner](https://etherscan.io/address/0xc57a986ea2a5e85e52b5578139d3a92828fd286d) can turn transfers on by a direct call.

## Reviewer notes

### Mechanism

withdraw takes the number of a deposit, reads the caller's code size, checks that the lock has ended, and sends the deposit to the caller. It has no other exit: the owner's functions pause withdrawals, set the emergency unlock and give up or pass on the ownership, and none sends tokens. The path is dormant. What reopens it is FANV's openTrading(bool,uint256), 0x2d4103d6, which only the token's owner can call; it sets the flag in byte 1 of the token's slot 0x16. FANV lets its own owner send while the switch is off, so the owner could return deposits by hand from its own FANV; nothing obliges it to.

### Checks

- eth_getCode at block 26,660,000: 5,859 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0xc57a986ea2a5e85e52b5578139d3a92828fd286d
- Sourcify and Routescan for 0x756f5dae15630a3fd14621fa1da17fbd1868ab83: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Five accounts have a deposit; the deposits add up to the 0.0036 FANV the contract records. None of the five has code.
- The larger copy of this staking contract is contract-f3fcf2b0-withdraw-needs-no-code.
- FANV has no price source here, so the value on this card leaves it out.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as dormant on the lead's answer (03:52 UTC): closed for everyone today, and an owner can open it.
- 2026-12-24: #5097: at 26,690,000, 5 accounts; no refused account is established at 26,699,774.
