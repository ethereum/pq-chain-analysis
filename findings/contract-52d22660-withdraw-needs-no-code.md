---
id: contract-52d22660-withdraw-needs-no-code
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
  address: '0x52d22660b7cfa8bb5452731658ea14f7d22c1d5d'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x52d22660b7cfa8bb5452731658ea14f7d22c1d5d#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: null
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: withdraw refuses a caller with code, 11 accounts owed 23,840.16 AOA with payout simulation, held AOA and earlier tx match."
  claims: "d57a6c6c8ed610e25ffdf326ad1202dc597ad8bfcd77fcc7ed16b26d203d25b5"
related: []
checks:
- id: plain
  call: '0x52d22660b7cfa8bb5452731658ea14f7d22c1d5d'
  data: '0x3ccfd60b'
  is: 0x
  from: '0xb2e5521fea446647299eaeba447ac48c6e4316de'
  says: an account without code can call withdraw
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: coded
  call: '0x52d22660b7cfa8bb5452731658ea14f7d22c1d5d'
  data: '0x3ccfd60b'
  reverts_with: sorry humans only
  from: '0xb2e5521fea446647299eaeba447ac48c6e4316de'
  override:
    '0xb2e5521fea446647299eaeba447ac48c6e4316de':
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
  call: '0x52d22660b7cfa8bb5452731658ea14f7d22c1d5d'
  data: '0xee0b5d8b000000000000000000000000b2e5521fea446647299eaeba447ac48c6e4316de'
  is: '0x000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c8f64443fd02afe61a00000000000000000000000000000000000000000000000205269c3b5bbd29b600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the game's own record says 0xb2e5521f is owed 3,744.36 AOA (winnings, dividends and referral shares)
  for:
  - what
  - evidence-2
  - notes
- id: held
  call: '0x9ab165d795019b6d8b3e971dda91071421305e5a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x52d22660b7cfa8bb5452731658ea14f7d22c1d5d'
  is: '26707339724008196557738'
  says: the game holds 26,707.34 AOA
  for:
  - what
  - whose
  - notes
- id: paid
  tx: '0x1f6626eac464924914dc3819ab7ff594e118adf22e1dca33964f67eabdb8477d'
  to: '0x52d22660b7cfa8bb5452731658ea14f7d22c1d5d'
  ok: true
  says: an earlier withdraw paid its caller in AOA
  for:
  - what
  - evidence-1
  - notes
- id: payout
  call: "0x52d22660b7cfa8bb5452731658ea14f7d22c1d5d"
  data: "0x3ccfd60b"
  from: "0xb2e5521fea446647299eaeba447ac48c6e4316de"
  override:
    "0x9ab165d795019b6d8b3e971dda91071421305e5a":
      code: "0x60043573b2e5521fea446647299eaeba447ac48c6e4316de14602657600160005260206000f35b6020602460003760206000fd"
  reverts_with: "0x0000000000000000000000000000000000000000000000cafb6ae0385e6d0fd0"
  says: "withdraw would transfer 3,744.36 AOA to the caller"
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
---

## What happens

This unverified FoMo3D-style game keeps what players have won or earned in AOA and pays it in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its AOA out.

## Evidence

- [An earlier withdraw](https://etherscan.io/tx/0x1f6626eac464924914dc3819ab7ff594e118adf22e1dca33964f67eabdb8477d) paid its caller in AOA. The same call from an account with code fails with "sorry humans only".
- [A player](https://etherscan.io/address/0xb2e5521fea446647299eaeba447ac48c6e4316de) owed 3,744.36 AOA can withdraw it today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw (0x3ccfd60b) reads the caller's code size and pays the caller's own player record. The getters are those of FoMo3D (getPlayerInfoByAddress gives winnings, dividends and referral shares), and the error is its isHuman check. At the block 11 accounts are owed 23,840.16 AOA in all; none of them has code. The game holds 26,707.34 AOA; the rest is the pot and anything outside this list. Another way to pay a refused player was not found in the code's function list. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- eth_getCode at block 26,660,000: 21,079 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Etherscan for 0x52d22660b7cfa8bb5452731658ea14f7d22c1d5d: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Executed as read-only calls at the block, with and without one byte of code at the player.
- Every account in the game's player mapping was listed, and what it is owed and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4717: checked; the exit, holders and guards re-read at block 26660000.
- 2026-12-24: #5097: at 26,690,000, 11 accounts; none has code at 26,699,774.
