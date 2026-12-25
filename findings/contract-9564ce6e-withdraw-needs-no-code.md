---
id: contract-9564ce6e-withdraw-needs-no-code
format: 2
title: Players whose account has code cannot withdraw their MITC from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then withdraw, its payout, refuses it.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x9564ce6e33d6da95048ce0043a3c73f72a05714a'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x9564ce6e33d6da95048ce0043a3c73f72a05714a#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.
evidence_level: onchain
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a0c2-f48c-72d9-89c8-36634b6820e3, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: withdraw refuses a caller with code, 1 account owed 7.36 MITC with payout simulation, held MITC matches."
  claims: "abc292bf17a61422162300bc50828b7df5984bd4d3c997b2633b03f9bd40d5ad"
related: []
checks:
- id: plain
  call: '0x9564ce6e33d6da95048ce0043a3c73f72a05714a'
  data: '0x3ccfd60b'
  is: 0x
  from: '0xf95c33be203bdc822ef0bac2889de40e69bfd9d6'
  says: an account without code can call withdraw
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: coded
  call: '0x9564ce6e33d6da95048ce0043a3c73f72a05714a'
  data: '0x3ccfd60b'
  reverts_with: sorry no permissions
  from: '0xf95c33be203bdc822ef0bac2889de40e69bfd9d6'
  override:
    '0xf95c33be203bdc822ef0bac2889de40e69bfd9d6':
      code: '0x00'
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - action
  - notes
- id: owed
  call: '0x9564ce6e33d6da95048ce0043a3c73f72a05714a'
  data: '0xee0b5d8b000000000000000000000000f95c33be203bdc822ef0bac2889de40e69bfd9d6'
  is: '0x0000000000000000000000000000000000000000000000008ac722f3e0cfa4c900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008cdc991f9587db80'
  says: the game's own record for 0xf95c33be
  for:
  - what
  - evidence-2
  - notes
- id: held
  call: '0x647f24fc14b75335adf97eb9792ce004471bf35a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9564ce6e33d6da95048ce0043a3c73f72a05714a'
  is: '10150156021118000000'
  says: the game holds 10.15 MITC
  for:
  - what
  - whose
  - notes
- id: payout
  call: "0x9564ce6e33d6da95048ce0043a3c73f72a05714a"
  data: "0x3ccfd60b"
  from: "0xf95c33be203bdc822ef0bac2889de40e69bfd9d6"
  override:
    "0x647f24fc14b75335adf97eb9792ce004471bf35a":
      code: "0x60043573f95c33be203bdc822ef0bac2889de40e69bfd9d614602657600160005260206000f35b6020602460003760206000fd"
  reverts_with: "0x000000000000000000000000000000000000000000000000661fef03b2cf4be7"
  says: "withdraw would transfer 7.36 MITC to the caller"
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
---

## What happens

This unverified FoMo3D-style game keeps what players have won or earned in MITC and pays it in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its MITC out.

## Evidence

- [withdraw](https://etherscan.io/address/0x9564ce6e33d6da95048ce0043a3c73f72a05714a#code) from an account with code fails with "sorry no permissions".
- [A player](https://etherscan.io/address/0xf95c33be203bdc822ef0bac2889de40e69bfd9d6) owed 7.36 MITC can withdraw it today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw (0x3ccfd60b) reads the caller's code size and pays the caller's own player record. The getters are those of FoMo3D (getPlayerInfoByAddress gives winnings, dividends and referral shares), and the check is its isHuman with another text. At the block one account, without code, is owed 7.36 MITC. The game holds 10.15 MITC. Another way to pay a refused player was not found in the code's function list. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- eth_getCode at block 26,660,000: 12,553 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Etherscan for 0x9564ce6e33d6da95048ce0043a3c73f72a05714a: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Executed as read-only calls at the block, with and without one byte of code at the player.
- Every account that ever sent the game a transaction was listed, and what it is owed and its code read at the block; an account whose only trace is a referral is not in that list.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4717: checked; the exit, holders and guards re-read at block 26660000.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
