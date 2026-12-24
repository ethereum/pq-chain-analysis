---
id: gamelotto-03b33346-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless the player moves its account to code; then withdraw and receiveAward refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x03b33346b0c9349692fb78ab4092cb4e5da85a64"
  name: "gameLotto"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x03b33346b0c9349692fb78ab4092cb4e5da85a64#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 71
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
  source: '0x03b33346b0c9349692fb78ab4092cb4e5da85a64'
  file: gameLotto.sol
  line: 1221
  has: require(_codeLength == 0, "Sender not authorized!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x03b33346b0c9349692fb78ab4092cb4e5da85a64'
  file: gameLotto.sol
  line: 1220
  has: _codeLength := extcodesize(_addr)
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: pay
  source: '0x03b33346b0c9349692fb78ab4092cb4e5da85a64'
  file: gameLotto.sol
  line: 1515
  has: return player_[pid].addr.transfer(balance);
  says: the exit pays the player
  for:
  - what
  - notes
- id: plain-stake
  call: '0x03b33346b0c9349692fb78ab4092cb4e5da85a64'
  data: '0xb81d3c0a000000000000000000000000000000000000000000000000000000000001e241'
  is: '0x000000000000000000000000000000000000000000000000000000000001e241000000000000000000000000d5ef5a7cc2270361bf5c7aa02e910602c9a3f9e20000000000000000000000000000000000000000000000000008e1bc9bf04000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005bddc449'
  says: 0xd5ef5a7c is owed 0.0025 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x03b33346b0c9349692fb78ab4092cb4e5da85a64'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000000000000001e241'
  from: '0xd5ef5a7cc2270361bf5c7aa02e910602c9a3f9e2'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x03b33346b0c9349692fb78ab4092cb4e5da85a64'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000000000000001e241'
  from: '0xd5ef5a7cc2270361bf5c7aa02e910602c9a3f9e2'
  override:
    '0xd5ef5a7cc2270361bf5c7aa02e910602c9a3f9e2':
      code: '0x00'
  reverts_with: Sender not authorized!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: also-1
  source: '0x03b33346b0c9349692fb78ab4092cb4e5da85a64'
  file: gameLotto.sol
  line: 1648
  has: function receiveAward(uint256 index) safe() external{
  says: receiveAward also carries the same code check and pays a player's lottery award
  for:
  - what
  - justification
  - notes
- id: also-2
  source: '0x03b33346b0c9349692fb78ab4092cb4e5da85a64'
  file: gameLotto.sol
  line: 1721
  has: function closeGame() external safe() {
  says: closeGame selfdestructs to the admin behind the same check
  for:
  - notes
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x03b33346b0c9349692fb78ab4092cb4e5da85a64'
  is: 47429392045972820
  says: the contract holds 0.0474294 ETH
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and receiveAward refuse coded callers and pay uncoded players; closeGame is admin-only; no other player payout."
  claims: "a143876859446edab9c5ab7d7a9caaf9b378a8fca7cdee0f6e3fa935469b202a"
related: []
---

## What happens

This lottery keeps what players are owed and pays it in withdraw and receiveAward, both of which refuse a caller that has code. A player whose account moves to code can no longer get its ETH out.

## Evidence

- [withdraw](https://etherscan.io/address/0x03b33346b0c9349692fb78ab4092cb4e5da85a64#code) refuses any caller that has code, with "Sender not authorized!".
- [The only player](https://etherscan.io/address/0xd5ef5a7cc2270361bf5c7aa02e910602c9a3f9e2) that is owed 0.0025 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries safe, which reads the caller's code size, and pays the caller its recorded balance. receiveAward carries the same check and pays a player's lottery award; closeGame selfdestructs to the admin behind the same check and the admin's call.

At the block, 1 player is owed 0.0025 ETH; it has no code. The contract holds 0.0474294 ETH; the rest is the pot and the operator's share. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xd5ef5a7c, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and its player id, its recorded balance and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
