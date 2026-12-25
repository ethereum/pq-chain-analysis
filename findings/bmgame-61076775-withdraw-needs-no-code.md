---
id: bmgame-61076775-withdraw-needs-no-code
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
  address: "0x610767757e285e00fa7631554698903288a800ee"
  name: "BMGame"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x610767757e285e00fa7631554698903288a800ee#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb544cead8b660aae9f2e37450f7be2ffbc501793"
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
- id: gate
  source: '0x610767757e285e00fa7631554698903288a800ee'
  file: BMGame.sol
  line: 399
  has: require(_codeLength == 0, "sorry humans only");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x610767757e285e00fa7631554698903288a800ee'
  file: BMGame.sol
  line: 398
  has: _codeLength := extcodesize(_addr)
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: pay
  source: '0x610767757e285e00fa7631554698903288a800ee'
  file: BMGame.sol
  line: 519
  has: plyr_[_pID].addr.transfer(_eth);
  says: the exit pays the player
  for:
  - what
  - notes
- id: plain-stake
  call: '0x610767757e285e00fa7631554698903288a800ee'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000ebbe64f39a82000000000000000000000000000000000000000000000000000155b83855b96f'
  says: 0xb5a2b224 is owed 0.000634928 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x610767757e285e00fa7631554698903288a800ee'
  data: '0x3ccfd60b'
  from: '0xb5a2b224a452f969831f2d777fa806729c43ba1d'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x610767757e285e00fa7631554698903288a800ee'
  data: '0x3ccfd60b'
  from: '0xb5a2b224a452f969831f2d777fa806729c43ba1d'
  override:
    '0xb5a2b224a452f969831f2d777fa806729c43ba1d':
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
  - '0x610767757e285e00fa7631554698903288a800ee'
  is: 924084539062500
  says: the contract holds 0.000924085 ETH
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: withdraw refuses a caller with code, pays an uncoded player, 3 players owed the stated total, held balance matches, source lines back each claim."
  claims: "162bfd77850b010315c79140ef417ed18ccacac4c0d9c6e616d2e131da00a284"
related: []
---

## What happens

This FoMo3D-style game keeps what players have won or earned and pays it only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out.

## Evidence

- [withdraw](https://etherscan.io/address/0x610767757e285e00fa7631554698903288a800ee#code) refuses every account with code, with "sorry humans only".
- [A player](https://etherscan.io/address/0xb5a2b224a452f969831f2d777fa806729c43ba1d) that is owed 0.000634928 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw reads the caller's code size and pays the player id of the caller. No other function of the source pays a player's vaults out.

At the block, 3 players are owed 0.000651081 ETH in all; none of them has code. The contract holds 0.000924085 ETH; the rest is the pot and the operator's share. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xb5a2b224, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every player in the game's player mapping was listed, and the ETH its vaults hold and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-23: #4717: checked; the exit, holders and guards re-read at block 26660000.
- 2026-12-24: #5097: at 26,690,000, 3 accounts; none has code at 26,699,774.
