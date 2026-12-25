---
id: ibclotterygame-c7a8bdeb-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless the player moves its account to code; then withdraw, the only ETH payout, refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c"
  name: "IBCLotteryGame"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c#code
  proxy_of:
  copies: 2
  family: '0xfcad13faf0c0dcb3f61bca7da88b4d4e4b8b5065c1ab0e4409a82308c9b375dc'
  upgradeable: "no"
  admin:
value:
  usd: 8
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
  source: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  file: IBCLotteryGame.sol
  line: 467
  has: require(_codeLength == 0, "sorry humans only");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  file: IBCLotteryGame.sol
  line: 466
  has: _codeLength := extcodesize(_addr)
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: pay
  source: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  file: IBCLotteryGame.sol
  line: 634
  has: plyr_[_pID].addr.transfer(_eth);
  says: the exit pays the player
  for:
  - what
  - notes
- id: plain-stake
  call: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000005dcd22dfb7390000000000000000000000000000000000000000000000000000a8d7a52c49cd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000025854126494a0'
  says: 0x889b0695 is owed 0.00462048 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  data: '0x3ccfd60b'
  from: '0x889b06952d4710cd4ef2dc5a410f6008c16a8cc0'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  data: '0x3ccfd60b'
  from: '0x889b06952d4710cd4ef2dc5a410f6008c16a8cc0'
  override:
    '0x889b06952d4710cd4ef2dc5a410f6008c16a8cc0':
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: also-1
  source: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  file: IBCLotteryGame.sol
  lines: [1338, 1348]
  has: ibcToken_.transfer(_playerAddress, _refund);
  says: refundTicket sends IBC tokens to a player without the code check
  for:
  - notes
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  is: 5280544500000000
  says: the contract holds 0.00528054 ETH
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a09b-c6b9-71da-8c34-48cb3c5895c7, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw refuses a coded caller; refundTicket sends only IBC tokens; no other ETH payout reaches the balance."
  claims: "697e2758b753387131268c685e8349e88eb39a8bef400a94f46136ebd0c1a4db"
related: []
---

## What happens

This FoMo3D-style game keeps what players have won or earned and pays a player's ETH only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out.

## Evidence

- [withdraw](https://etherscan.io/address/0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c#code) refuses any caller that has code, with "sorry humans only".
- [The only player](https://etherscan.io/address/0x889b06952d4710cd4ef2dc5a410f6008c16a8cc0) that is owed 0.00462048 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw reads the caller's code size and pays the player id of the caller. No other function of the source pays a player's vaults out. refundTicket sends IBC tokens, not ETH, to a player and has no code check.

At the block, 1 player is owed 0.00462048 ETH; it has no code. The contract holds 0.00528054 ETH; the rest is the pot and the operator's share. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x889b0695, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and its player id, the ETH its vaults hold and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
