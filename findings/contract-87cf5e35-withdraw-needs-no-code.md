---
id: contract-87cf5e35-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x87cf5e35a8e57a12e513fd8bb4e5a708245632dc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x87cf5e35a8e57a12e513fd8bb4e5a708245632dc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: exit
  selector: '0x87cf5e35a8e57a12e513fd8bb4e5a708245632dc'
  fn: withdraw()
  says: the code has withdraw(), the players' payout
  for:
  - what
  - evidence-1
  - justification
  - action
- id: plain-stake
  call: '0x87cf5e35a8e57a12e513fd8bb4e5a708245632dc'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000009'
  is: '0x00000000000000000000000000000000000000000000000000005ddc1f5740010000000000000000000000000000000000000000000000000000f46d3c488bfb0000000000000000000000000000000000000000000000000000000000000000'
  says: 0x00c9c7c5 is owed 0.00037195 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x87cf5e35a8e57a12e513fd8bb4e5a708245632dc'
  data: '0x3ccfd60b'
  from: '0x00c9c7c50db252ae8813a8857f02918933eadd30'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x87cf5e35a8e57a12e513fd8bb4e5a708245632dc'
  data: '0x3ccfd60b'
  from: '0x00c9c7c50db252ae8813a8857f02918933eadd30'
  override:
    '0x00c9c7c50db252ae8813a8857f02918933eadd30':
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x87cf5e35a8e57a12e513fd8bb4e5a708245632dc'
  is: 495700000000000
  says: the contract holds 0.0004957 ETH
  for:
  - whose
  - notes
- id: not-proxy
  storage: '0x87cf5e35a8e57a12e513fd8bb4e5a708245632dc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
  - notes
- id: plain-stake-2
  call: "0x87cf5e35a8e57a12e513fd8bb4e5a708245632dc"
  data: "0x630664340000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002d79883d2000"
  says: "0x00de30e1 is owed 0.00005 ETH"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a0c2-f48c-72d9-89c8-36634b6820e3, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: the exit refuses an account with code, pays an uncoded holder, 4 players owed the stated total, held balance and non-proxy match."
  claims: "b6beb3d2356bf8f4b15677af8308dd737e4c20c2f7c59807d6efe1e51bdbbd7a"
related: []
---

## What happens

This FoMo3D-style game keeps what players have won or earned and pays it only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out.

## Evidence

- [withdraw](https://etherscan.io/address/0x87cf5e35a8e57a12e513fd8bb4e5a708245632dc#code) refuses every account with code, with "sorry humans only".
- [A player](https://etherscan.io/address/0x00c9c7c50db252ae8813a8857f02918933eadd30) that is owed 0.00037195 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw reads the caller's code size and pays the player id of the caller. By their public signatures, where one is known, the code's other functions buy keys, spend a player's vaults on keys, register names, run the game or read it.

At the block, 4 players are owed 0.00044195 ETH in all; none of them has code. The contract holds 0.0004957 ETH; the rest is the pot and the operator's share. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code; function names come from public signature lists.
- Executed as read-only calls at the block: 0x00c9c7c5, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every player in the game's player mapping was listed, and the ETH its vaults hold and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-23: #4717: checked; the exit, holders and guards re-read at block 26660000.
- 2026-12-24: #5097: at 26,690,000, 4 accounts; none has code at 26,699,774.
