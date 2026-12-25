---
id: contract-f3fcf2b0-withdraw-needs-no-code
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
  address: "0xf3fcf2b0b21875a1e6225b462b86e9a7bc4a5908"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf3fcf2b0b21875a1e6225b462b86e9a7bc4a5908#code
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
  call: '0xf3fcf2b0b21875a1e6225b462b86e9a7bc4a5908'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7704d5ebe2beb89fd94691818d15292b2a464f5b'
  reverts_with: Trading not yet enabled.
  says: today the withdrawal of a deposit fails for an account without code, because the token refuses to move
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: open
  call: '0xf3fcf2b0b21875a1e6225b462b86e9a7bc4a5908'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7704d5ebe2beb89fd94691818d15292b2a464f5b'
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
  call: '0xf3fcf2b0b21875a1e6225b462b86e9a7bc4a5908'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7704d5ebe2beb89fd94691818d15292b2a464f5b'
  override:
    '0x43835ca7646c07b6933d0c1c16ddc41c4cb5600e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000016': '0x0000000000000000000000000000000000000000000000000000000000010100'
    '0x7704d5ebe2beb89fd94691818d15292b2a464f5b':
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
  storage: '0xf3fcf2b0b21875a1e6225b462b86e9a7bc4a5908'
  slot: '0x2'
  is: '0x000000000000000000000000000000000000000000000000020677f128fb6eb0'
  says: the contract records the sum of its deposits
  for:
  - whose
  - notes
- id: held
  call: '0x43835ca7646c07b6933d0c1c16ddc41c4cb5600e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf3fcf2b0b21875a1e6225b462b86e9a7bc4a5908'
  is: 145649583251189823
  says: the FANV it holds
  for:
  - whose
  - notes
- id: already
  code: '0xa2727ba9b5497060e15d760051c8ed32edc5135e'
  is: delegation
  target: '0x7702cb554e6bfb442cb743a7df23154544a7176c'
  says: a staker with 2,031,112.75 FANV locked already has code
  for:
  - evidence-3
  - notes
- id: already-refused
  call: '0xf3fcf2b0b21875a1e6225b462b86e9a7bc4a5908'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa2727ba9b5497060e15d760051c8ed32edc5135e'
  override:
    '0x43835ca7646c07b6933d0c1c16ddc41c4cb5600e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000016': '0x0000000000000000000000000000000000000000000000000000000000010100'
  reverts_with: no contracts
  says: with the switch on, that staker is refused as it is
  for:
  - evidence-3
  - notes
- id: head-code
  code: '0xa2727ba9b5497060e15d760051c8ed32edc5135e'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: The contract holds 145,649,583.25 FANV for 175 accounts; withdraw refuses coded accounts and FANV transfers are off; the token owner can open trading by a direct call; 11 stakers already have code."
  claims: "efa5d89ff32560ad54f57f7689d54e89d23889d56a1d601643a1ccfcf7e1679c"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (with trading on, the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "98823386943b02eb0135eae25f52b6a66d612b214b2226182ea56114abeb65da"
related: []
---

## What happens

This contract keeps the FANV that 175 accounts locked. withdraw pays a deposit to its owner and refuses an account that has code. Nobody can withdraw today, because FANV's transfers are switched off. If the token's owner turns them on, only accounts without code get their deposit back.

## Evidence

- [withdraw](https://etherscan.io/address/0xf3fcf2b0b21875a1e6225b462b86e9a7bc4a5908#code) pays an account without code and refuses it with "no contracts" once it has code, both run with the token's switch on.
- [FANV](https://etherscan.io/address/0x43835ca7646c07b6933d0c1c16ddc41c4cb5600e) refuses every transfer today ("Trading not yet enabled"). [Its owner](https://etherscan.io/address/0xc57a986ea2a5e85e52b5578139d3a92828fd286d) can turn transfers on by a direct call.
- [A staker](https://etherscan.io/address/0xa2727ba9b5497060e15d760051c8ed32edc5135e) with 2,031,112.75 FANV already has code. Ten more do.

## Reviewer notes

### Mechanism

withdraw takes the number of a deposit, reads the caller's code size, checks that the lock has ended, and sends the deposit to the caller. It has no other exit: the owner's functions pause withdrawals, set the emergency unlock and give up or pass on the ownership, and none sends tokens. The path is dormant. What reopens it is FANV's openTrading(bool,uint256), 0x2d4103d6, which only the token's owner can call; it sets the flag in byte 1 of the token's slot 0x16. FANV lets its own owner send while the switch is off, so the owner could return deposits by hand from its own FANV; nothing obliges it to. At the head (block 26,691,755), all 11 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- eth_getCode at block 26,660,000: 5,858 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0xc57a986ea2a5e85e52b5578139d3a92828fd286d
- Sourcify and Routescan for 0xf3fcf2b0b21875a1e6225b462b86e9a7bc4a5908: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Every deposit was read from the contract's own list of stakers (slot 6) at the block: 284 deposits by 176 accounts, 175 of which still have one. They add up to the 145,935,915.59 FANV the contract records. It holds 145,649,583.25, 0.2% less.
- 11 of the 175 accounts have code; they locked 2,942,066.45 FANV. A delegated account can clear its delegation first; code adopted in place under EIP-8298 would stay.
- FANV has no price source here, so the value on this card leaves it out.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as dormant on the lead's answer (03:52 UTC): closed for everyone today, and an owner can open it.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 175 accounts; at 26,699,774, 11 are refused, all EIP-7702 delegations at 26,691,755; read: 0xa2727ba9b5497060e15d760051c8ed32edc5135e (EIP-7702 delegation).
