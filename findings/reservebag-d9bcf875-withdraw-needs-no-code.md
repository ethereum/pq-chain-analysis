---
id: reservebag-d9bcf875-withdraw-needs-no-code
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
  address: "0xd9bcf875d0ca721ec89fe49b57c144e7c1f6451e"
  name: "ReserveBag"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd9bcf875d0ca721ec89fe49b57c144e7c1f6451e#code
  proxy_of:
  copies: 2
  family: "0xb37d38afa75dd242606cf57852a768b5508a82c1fa5e4ec85d8ff904038d8baf"
  upgradeable: "no"
  admin: "0x36653de42a90b53785fa592e4c1b9498fd9fd72d"
value:
  usd: 1455
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0xd9bcf875d0ca721ec89fe49b57c144e7c1f6451e'
  file: ReserveBag.sol
  line: 562
  has: require(_codeLength == 0, "sorry humans only");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xd9bcf875d0ca721ec89fe49b57c144e7c1f6451e'
  file: ReserveBag.sol
  line: 561
  has: _codeLength := extcodesize(_addr)
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: pay
  source: '0xd9bcf875d0ca721ec89fe49b57c144e7c1f6451e'
  file: ReserveBag.sol
  line: 705
  has: plyr_[_pID].addr.transfer(_eth);
  says: withdraw pays the player
  for:
  - what
  - notes
- id: plain-stake
  call: '0xd9bcf875d0ca721ec89fe49b57c144e7c1f6451e'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000032'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008e1bc9bf040000'
  says: 0x86566607 is owed 0.04 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0xd9bcf875d0ca721ec89fe49b57c144e7c1f6451e'
  data: '0x3ccfd60b'
  from: '0x86566607bcf96bc1ce245a2d19a50799757a4d76'
  is: 0x
  says: an account without code can take that out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xd9bcf875d0ca721ec89fe49b57c144e7c1f6451e'
  data: '0x3ccfd60b'
  from: '0x86566607bcf96bc1ce245a2d19a50799757a4d76'
  override:
    '0x86566607bcf96bc1ce245a2d19a50799757a4d76':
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
  - '0xd9bcf875d0ca721ec89fe49b57c144e7c1f6451e'
  is: 970539668908075673
  says: the game holds 0.97054 ETH
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a074-1298-7399-8af4-e60d5eebc092, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw carries isHuman and pays the caller's player id; an uncoded player succeeds and the same call with code reverts."
  claims: "9be664d94903f50ce49e2029362bac1be72b87d5666ef7472d652f4324cd30ba"
- who: "skylenet:T-01a2a074-1298-7399-8af4-e60d5eebc092, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw carries isHuman and pays the caller's player id; an uncoded player succeeds and the same call with code reverts."
  claims: "7f9b3e18bcb307ff29ee5c265338cfb65fef5461f4f595217b0a06fd2cfc72a8"
related: []
---

## What happens

This FoMo3D-style game keeps what players have won or earned and pays it only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out.

## Evidence

- [withdraw](https://etherscan.io/address/0xd9bcf875d0ca721ec89fe49b57c144e7c1f6451e#code) refuses a caller that has code, with "sorry humans only".
- [A player](https://etherscan.io/address/0x86566607bcf96bc1ce245a2d19a50799757a4d76) owed 0.04 ETH can withdraw it today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries isHuman, which reads the caller's code size, and pays the player id of the caller (plyr_[_pID].addr). No other function pays a player. The owner can point the game at another player book (setPlayerBookAddress), and a player book can set a player's address, so the owner could move a refused player's vault to another account; nothing obliges it to.

At the block, 18 players are owed 0.0720001 ETH in all; none of them has code. The game holds 0.97054 ETH; the rest is the pot and the operator's share. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x86566607, which has no code, can withdraw, and is refused once it has one byte of code.
- Every account that ever sent the game a transaction was listed, and its player id, the ETH its vaults hold and its code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4656: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 18 accounts; none has code at 26,699,774.
