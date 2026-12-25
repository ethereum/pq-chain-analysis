---
id: fomoinsurance-a4e5fb80-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless the player moves its account to code; then withdraw, the only payout, refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa4e5fb80dad1ef521d93a7d8d0fa76bc73adec1b"
  name: "FoMoInsurance"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa4e5fb80dad1ef521d93a7d8d0fa76bc73adec1b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0xa4e5fb80dad1ef521d93a7d8d0fa76bc73adec1b'
  file: FoMoInsurance.sol
  line: 197
  has: require(_codeLength == 0, "sorry humans only");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xa4e5fb80dad1ef521d93a7d8d0fa76bc73adec1b'
  file: FoMoInsurance.sol
  line: 196
  has: _codeLength := extcodesize(_addr)
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: pay
  source: '0xa4e5fb80dad1ef521d93a7d8d0fa76bc73adec1b'
  file: FoMoInsurance.sol
  line: 497
  has: msg.sender.transfer(_eth);
  says: the exit pays the player
  for:
  - what
  - notes
- id: plain-stake
  call: '0xa4e5fb80dad1ef521d93a7d8d0fa76bc73adec1b'
  data: '0x4c54e1b50000000000000000000000002aba45ce8144b8825f43210407c9cd683aa730df'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003736861726b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bd04125a350f000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000545fde59f2624a0000000000000000000000000000000000000000000000022b16b7ea3ad58c9f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000458600000000000000000000000000000000000000000000000000057babd0444a0e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000bd04125a350f'
  says: 0x2aba45ce is owed about 0.000244331 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0xa4e5fb80dad1ef521d93a7d8d0fa76bc73adec1b'
  data: '0x3ccfd60b'
  from: '0x2aba45ce8144b8825f43210407c9cd683aa730df'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xa4e5fb80dad1ef521d93a7d8d0fa76bc73adec1b'
  data: '0x3ccfd60b'
  from: '0x2aba45ce8144b8825f43210407c9cd683aa730df'
  override:
    '0x2aba45ce8144b8825f43210407c9cd683aa730df':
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
  - '0xa4e5fb80dad1ef521d93a7d8d0fa76bc73adec1b'
  is: 244331474598766
  says: the contract holds 0.000244331 ETH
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: isHuman refuses a caller with code, withdraw pays an uncoded player, 1 player owed the stated amount, held balance matches."
  claims: "da755c665da2fa291fff6dcc9b997691fb269c4b322efbe99772ce509a44eaaa"
related: []
---

## What happens

This insurance game for FoMo3D players keeps what buyers have earned and pays it only in withdraw, which refuses a caller that has code. A buyer whose account moves to code can no longer get its ETH out.

## Evidence

- [withdraw](https://etherscan.io/address/0xa4e5fb80dad1ef521d93a7d8d0fa76bc73adec1b#code) refuses every account with code, with "sorry humans only".
- [The only player](https://etherscan.io/address/0x2aba45ce8144b8825f43210407c9cd683aa730df) that is owed about 0.000244331 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries isHuman, which reads the caller's code size, and pays the caller its share of later sales and its referral income. claim, the insurance payout, carries the same check.

At the block, 1 player is owed 0.000244331 ETH; it has no code. The contract holds 0.000244331 ETH. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x2aba45ce, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and whether withdraw pays it, and how much and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-23: #4717: checked; the exit, holders and guards re-read at block 26660000.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
