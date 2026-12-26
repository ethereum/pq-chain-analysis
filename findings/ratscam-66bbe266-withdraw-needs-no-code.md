---
id: ratscam-66bbe266-withdraw-needs-no-code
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
  address: "0x66bbe26673c760f9a7637baffea4d63d6e89fd75"
  name: "RatScam"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x66bbe26673c760f9a7637baffea4d63d6e89fd75#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 3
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
  source: '0x66bbe26673c760f9a7637baffea4d63d6e89fd75'
  file: RatScam.sol
  line: 177
  has: require(_codeLength == 0, "non smart contract address only");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x66bbe26673c760f9a7637baffea4d63d6e89fd75'
  file: RatScam.sol
  line: 176
  has: _codeLength := extcodesize(_addr)
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: pay
  source: '0x66bbe26673c760f9a7637baffea4d63d6e89fd75'
  file: RatScam.sol
  line: 475
  has: plyr_[_pID].addr.transfer(_eth);
  says: the exit pays the player
  for:
  - what
  - notes
- id: plain-stake
  call: '0x66bbe26673c760f9a7637baffea4d63d6e89fd75'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000000000000000000000000000000082f79cd900000000000000000000000000000000000000000000000000000003ad53b757afec0000000000000000000000000000000000000000000000000000000000000000'
  says: 0xfadb9139 is owed 0.001179 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x66bbe26673c760f9a7637baffea4d63d6e89fd75'
  data: '0x3ccfd60b'
  from: '0xfadb9139a33a4f2fe67d340b6aaef0d04e9d5681'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x66bbe26673c760f9a7637baffea4d63d6e89fd75'
  data: '0x3ccfd60b'
  from: '0xfadb9139a33a4f2fe67d340b6aaef0d04e9d5681'
  override:
    '0xfadb9139a33a4f2fe67d340b6aaef0d04e9d5681':
      code: '0x00'
  reverts_with: non smart contract address only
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
  - '0x66bbe26673c760f9a7637baffea4d63d6e89fd75'
  is: 1747355694325585
  says: the contract holds 0.00174736 ETH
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw refuses a coded caller and pays an uncoded player; no other function reaches the player balance."
  claims: "1bdeaa285840e8d65131d7b0c432c2054098d95c7fbb59f22cad704f57ea157b"
related: []
---

## What happens

This FoMo3D-style game keeps what players have won or earned and pays it only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer get its ETH out.

## Evidence

- [withdraw](https://etherscan.io/address/0x66bbe26673c760f9a7637baffea4d63d6e89fd75#code) refuses any caller that has code, with "non smart contract address only".
- [A player](https://etherscan.io/address/0xfadb9139a33a4f2fe67d340b6aaef0d04e9d5681) that is owed 0.001179 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw reads the caller's code size and pays the player id of the caller. No other function of the source pays a player's vaults out.

At the block, 2 players are owed 0.00123075 ETH in all; none of them has code. The contract holds 0.00174736 ETH; the rest is the pot and the operator's share. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xfadb9139, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and its player id, the ETH its vaults hold and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 2 accounts; none has code at 26,699,774.
