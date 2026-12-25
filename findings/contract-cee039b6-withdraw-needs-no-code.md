---
id: contract-cee039b6-withdraw-needs-no-code
format: 2
title: Players whose account has code cannot withdraw their AOA from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then withdraw, its payout, refuses it.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xcee039b61da4a54401490a573b483624e3990f44'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xcee039b61da4a54401490a573b483624e3990f44#code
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: withdraw refuses a caller with code, a coded player is refused today and passes cleared, payouts, held AOA and earlier tx match."
  claims: "96c8074ff406643c770f4fcc8eeda351d6cd9939d88edcbb89232526a5ce2d08"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "5a4c2b0736f1a9b7cda07b978f511226ce62a311968f59b6e686e304db416de7"
related: []
checks:
- id: plain
  call: '0xcee039b61da4a54401490a573b483624e3990f44'
  data: '0x3ccfd60b'
  is: 0x
  from: '0xb08eed9500dd74a6adf59f7fad7a14de0fde4b3d'
  says: an account without code can call withdraw
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: coded
  call: '0xcee039b61da4a54401490a573b483624e3990f44'
  data: '0x3ccfd60b'
  reverts_with: sorry humans only
  from: '0xb08eed9500dd74a6adf59f7fad7a14de0fde4b3d'
  override:
    '0xb08eed9500dd74a6adf59f7fad7a14de0fde4b3d':
      code: '0x00'
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - action
  - notes
- id: their-code
  code: '0x3d67cdea40d140e686be8810feb6d441b0eb82db'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - what
  - notes
- id: refused
  call: '0xcee039b61da4a54401490a573b483624e3990f44'
  data: '0x3ccfd60b'
  reverts_with: sorry humans only
  from: '0x3d67cdea40d140e686be8810feb6d441b0eb82db'
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xcee039b61da4a54401490a573b483624e3990f44'
  data: '0x3ccfd60b'
  is: 0x
  from: '0x3d67cdea40d140e686be8810feb6d441b0eb82db'
  override:
    '0x3d67cdea40d140e686be8810feb6d441b0eb82db':
      code: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: owed
  call: '0xcee039b61da4a54401490a573b483624e3990f44'
  data: '0xee0b5d8b000000000000000000000000b08eed9500dd74a6adf59f7fad7a14de0fde4b3d'
  is: '0x000000000000000000000000000000000000000000000000000000000000000373756d70756e6b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000056fc06c27cc249cb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the game's own record says 0xb08eed95 is owed 6.27 AOA (winnings, dividends and referral shares)
  for:
  - what
  - evidence-2
  - notes
- id: held
  call: '0x9ab165d795019b6d8b3e971dda91071421305e5a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcee039b61da4a54401490a573b483624e3990f44'
  is: '17289934956248658878'
  says: the game holds 17.29 AOA
  for:
  - what
  - whose
  - notes
- id: their-owed
  call: '0xcee039b61da4a54401490a573b483624e3990f44'
  data: '0xee0b5d8b0000000000000000000000003d67cdea40d140e686be8810feb6d441b0eb82db'
  is: '0x000000000000000000000000000000000000000000000000000000000000000679797920310000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000171b6119a42cb41700000000000000000000000000000000000000000000000021ad9210f15d31ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 0x3d67cdea is owed 4.09 AOA
  for:
  - evidence-2
  - notes
- id: paid
  tx: '0xdcfd4a0fc2a15d18a7610adede1853402b36d21010bdccfcc770147a0206e579'
  to: '0xcee039b61da4a54401490a573b483624e3990f44'
  ok: true
  says: an earlier withdraw paid its caller in AOA
  for:
  - what
  - evidence-1
  - notes
- id: payout
  call: "0xcee039b61da4a54401490a573b483624e3990f44"
  data: "0x3ccfd60b"
  from: "0xb08eed9500dd74a6adf59f7fad7a14de0fde4b3d"
  override:
    "0x9ab165d795019b6d8b3e971dda91071421305e5a":
      code: "0x60043573b08eed9500dd74a6adf59f7fad7a14de0fde4b3d14602657600160005260206000f35b6020602460003760206000fd"
  reverts_with: "0x00000000000000000000000000000000000000000000000056fc06c27cc249cb"
  says: "withdraw would transfer 6.27 AOA to the caller"
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: head-code
  code: '0x3d67cdea40d140e686be8810feb6d441b0eb82db'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
---

## What happens

This unverified FoMo3D-style game keeps what players have won or earned in AOA and pays it in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its AOA out. One such player already has code.

## Evidence

- [An earlier withdraw](https://etherscan.io/tx/0xdcfd4a0fc2a15d18a7610adede1853402b36d21010bdccfcc770147a0206e579) paid its caller in AOA. The same call from an account with code fails with "sorry humans only".
- [A player](https://etherscan.io/address/0x3d67cdea40d140e686be8810feb6d441b0eb82db) owed 4.09 AOA already has code, a delegation. Its withdraw is refused today.

## Reviewer notes

### Mechanism

withdraw (0x3ccfd60b) reads the caller's code size and pays the caller's own player record. The getters are those of FoMo3D (getPlayerInfoByAddress gives winnings, dividends and referral shares), and the error is its isHuman check. At the block 4 accounts are owed 14.65 AOA in all; one of them has code. The game holds 17.29 AOA; the rest is the pot and anything outside this list. Another way to pay a refused player was not found in the code's function list. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- eth_getCode at block 26,660,000: 21,079 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Etherscan for 0xcee039b61da4a54401490a573b483624e3990f44: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Executed as read-only calls at the block, with and without one byte of code at the player.
- Every account in the game's player mapping was listed, and what it is owed and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4717: checked; the exit, holders and guards re-read at block 26660000.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 4 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x3d67cdea40d140e686be8810feb6d441b0eb82db.
