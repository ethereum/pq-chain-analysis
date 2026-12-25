---
id: contract-f5f126c7-withdraw-needs-no-code
format: 2
title: Players whose account has code cannot withdraw their SOS from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then withdraw, its payout, refuses it.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xf5f126c7eece345e6f5bf330375c4fe77837ea04'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xf5f126c7eece345e6f5bf330375c4fe77837ea04#code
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: withdraw refuses a caller with code, an earlier withdraw paid in SOS, 1 account owed 807,960 SOS with payout simulation, held balance matches."
  claims: "45b7be4ba7cde4283596a43b62603ff0487d7a48af44f5e570d89d5f6a25ff68"
related: []
checks:
- id: plain
  call: '0xf5f126c7eece345e6f5bf330375c4fe77837ea04'
  data: '0x3ccfd60b'
  is: 0x
  from: '0x6cd692b5dfd9a5d123839f34775415cda36e0f3c'
  says: an account without code can call withdraw
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: coded
  call: '0xf5f126c7eece345e6f5bf330375c4fe77837ea04'
  data: '0x3ccfd60b'
  reverts_with: sorry humans only
  from: '0x6cd692b5dfd9a5d123839f34775415cda36e0f3c'
  override:
    '0x6cd692b5dfd9a5d123839f34775415cda36e0f3c':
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
  call: '0xf5f126c7eece345e6f5bf330375c4fe77837ea04'
  data: '0xee0b5d8b0000000000000000000000006cd692b5dfd9a5d123839f34775415cda36e0f3c'
  is: '0x00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ab17996fec74816000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000cb49b44ba602d800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ab17996fec7481600000'
  says: the game's own record shows 0x6cd692b5
  for:
  - what
  - evidence-2
  - notes
- id: held
  call: '0x3b484b82567a09e2588a13d54d032153f0c0aee0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf5f126c7eece345e6f5bf330375c4fe77837ea04'
  is: '13871160000000000000000000'
  says: the game holds 13,871,160.00 SOS
  for:
  - what
  - whose
  - notes
- id: paid
  tx: '0x7f505b2b4bcc707e5cc20eef0e0d6b4eb8964ef9e0cb010151d8c096346e2616'
  to: '0xf5f126c7eece345e6f5bf330375c4fe77837ea04'
  ok: true
  says: an earlier withdraw paid its caller in SOS
  for:
  - what
  - evidence-1
  - notes
- id: payout
  call: "0xf5f126c7eece345e6f5bf330375c4fe77837ea04"
  data: "0x3ccfd60b"
  from: "0x6cd692b5dfd9a5d123839f34775415cda36e0f3c"
  override:
    "0x3b484b82567a09e2588a13d54d032153f0c0aee0":
      code: "0x600435736cd692b5dfd9a5d123839f34775415cda36e0f3c14602657600160005260206000f35b6020602460003760206000fd"
  reverts_with: "0x00000000000000000000000000000000000000000000ab17996fec7481600000"
  says: "withdraw would transfer 807,960.00 SOS to the caller"
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
---

## What happens

This unverified FoMo3D-style game keeps what players have won or earned in SOS and pays it in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its SOS out.

## Evidence

- [An earlier withdraw](https://etherscan.io/tx/0x7f505b2b4bcc707e5cc20eef0e0d6b4eb8964ef9e0cb010151d8c096346e2616) paid its caller in SOS. The same call from an account with code fails with "sorry humans only".
- [A player](https://etherscan.io/address/0x6cd692b5dfd9a5d123839f34775415cda36e0f3c) owed 807,960.00 SOS can withdraw it today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw (0x3ccfd60b) reads the caller's code size and pays the caller's own player record. The getters are those of FoMo3D (getPlayerInfoByAddress gives winnings, dividends and referral shares), and the error is its isHuman check. At the block 1 account is owed 807,960.00 SOS in all; none of them has code. The game holds 13,871,160.00 SOS; the rest is the pot and anything outside this list. Another way to pay a refused player was not found in the code's function list. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- eth_getCode at block 26,660,000: 15,292 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Etherscan for 0xf5f126c7eece345e6f5bf330375c4fe77837ea04: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Executed as read-only calls at the block, with and without one byte of code at the player.
- Every account in the game's player mapping was listed, and what it is owed and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4717: checked; the exit, holders and guards re-read at block 26660000.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
