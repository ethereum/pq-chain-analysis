---
id: contract-f04637bf-withdraw-needs-no-code
format: 2
title: Players whose account has code cannot withdraw their MAYA from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then withdraw, its payout, refuses it.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xf04637bf49eb4f469da13e57f4bcaeb1753eaf12'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xf04637bf49eb4f469da13e57f4bcaeb1753eaf12#code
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: withdraw refuses a caller with code, 275 accounts owed 1,125,419 MAYA with payout simulation, held MAYA and earlier tx match."
  claims: "5b494560b4841ded947e2577583617d9fec183d1c35341435dd41f00f584669b"
related: []
checks:
- id: plain
  call: '0xf04637bf49eb4f469da13e57f4bcaeb1753eaf12'
  data: '0x3ccfd60b'
  is: 0x
  from: '0xf79abc73a9fc7e460599f3b60581ad155df6c571'
  says: an account without code can call withdraw
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: coded
  call: '0xf04637bf49eb4f469da13e57f4bcaeb1753eaf12'
  data: '0x3ccfd60b'
  reverts_with: sorry humans only
  from: '0xf79abc73a9fc7e460599f3b60581ad155df6c571'
  override:
    '0xf79abc73a9fc7e460599f3b60581ad155df6c571':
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
  call: '0xf04637bf49eb4f469da13e57f4bcaeb1753eaf12'
  data: '0xee0b5d8b000000000000000000000000f79abc73a9fc7e460599f3b60581ad155df6c571'
  is: '0x000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000008908b620af51fce49714000000000000000000000000000000000000000000000e370811371091a368c700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de09ff6e3457000'
  says: the game's own record shows 0xf79abc73
  for:
  - what
  - evidence-2
  - notes
- id: held
  call: '0x79dcd7320f227a368f0b73b0af2997d2cb3888d6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf04637bf49eb4f469da13e57f4bcaeb1753eaf12'
  is: '1161406688019329833862656'
  says: the game holds 1,161,406.69 MAYA
  for:
  - what
  - whose
  - notes
- id: paid
  tx: '0x1dd55e8839303fe64eefac9a938f50e78d92612b6b8d96cb78e023be97cd7b0e'
  to: '0xf04637bf49eb4f469da13e57f4bcaeb1753eaf12'
  ok: true
  says: an earlier withdraw paid its caller in MAYA
  for:
  - what
  - evidence-1
  - notes
- id: payout
  call: "0xf04637bf49eb4f469da13e57f4bcaeb1753eaf12"
  data: "0x3ccfd60b"
  from: "0xf79abc73a9fc7e460599f3b60581ad155df6c571"
  override:
    "0x79dcd7320f227a368f0b73b0af2997d2cb3888d6":
      code: "0x60043573f79abc73a9fc7e460599f3b60581ad155df6c57114602657600160005260206000f35b6020602460003760206000fd"
  reverts_with: "0x00000000000000000000000000000000000000000000a2f58a3d79c76024888f"
  says: "withdraw would transfer 769,552.78 MAYA to the caller"
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
---

## What happens

This unverified FoMo3D-style game keeps what players have won or earned in MAYA and pays it in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its MAYA out.

## Evidence

- [An earlier withdraw](https://etherscan.io/tx/0x1dd55e8839303fe64eefac9a938f50e78d92612b6b8d96cb78e023be97cd7b0e) paid its caller in MAYA. The same call from an account with code fails with "sorry humans only".
- [A player](https://etherscan.io/address/0xf79abc73a9fc7e460599f3b60581ad155df6c571) owed 769,552.78 MAYA can withdraw it today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw (0x3ccfd60b) reads the caller's code size and pays the caller's own player record. The getters are those of FoMo3D (getPlayerInfoByAddress gives winnings, dividends and referral shares), and the error is its isHuman check. At the block 275 accounts are owed 1,125,419.19 MAYA in all; none of them has code. The game holds 1,161,406.69 MAYA; the rest is the pot and anything outside this list. Another way to pay a refused player was not found in the code's function list. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- eth_getCode at block 26,660,000: 22,865 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Etherscan for 0xf04637bf49eb4f469da13e57f4bcaeb1753eaf12: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Executed as read-only calls at the block, with and without one byte of code at the player.
- Every account in the game's player mapping was listed, and what it is owed and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4717: checked; the exit, holders and guards re-read at block 26660000.
- 2026-12-24: #5097: at 26,690,000, 275 accounts; none has code at 26,699,774.
