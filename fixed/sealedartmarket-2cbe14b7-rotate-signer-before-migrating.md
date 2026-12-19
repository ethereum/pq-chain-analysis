---
id: sealedartmarket-2cbe14b7-rotate-signer-before-migrating
format: 2
title: Art market halts signed payouts if its sequencer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the sequencer key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  name: SealedArtMarket
  code: verified
  code_url: https://etherscan.io/address/0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c#code
  copies: 2
  family: 4b5a2c8efebf6a968e3bac90bc071c7f
  upgradeable: 'no'
  admin: '0xe4fa009d01b2cd9c9b0f81fd3e45095ef0f1005c'
value:
  usd: 22120
  whose: users
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Replace the sequencer keys with changeSequencer before moving the sequencer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/EIP712.sol
  lines:
  - 47
  - 48
  has: ecrecover(
  says: signatures are recovered with raw ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: wseq
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  line: 137
  has: require(_verifyWithdrawal(packet) == sequencer, "!sequencer");
  says: a signed withdrawal needs the sequencer's signature
  for:
  - evidence-1
  - what
- id: sseq
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  line: 332
  has: require(_verifyBidWinner(bidWinner) == settleSequencer, "!settleSequencer");
  says: settling an auction needs the settleSequencer's signature
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  lines:
  - 75
  - 78
  has: function changeSequencer(address newSequencer, address newSettleSequencer) external onlyOwner {
  says: the owner can replace both sequencer keys
  for:
  - action
  - justification
- id: forced
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  lines:
  - 161
  - 165
  has: _withdraw(amount);
  says: a pending withdrawal pays out after the delay without a signature
  for:
  - what
- id: deposit
  source: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  file: contracts/SealedArtMarket.sol
  line: 122
  has: function deposit(address receiver) public payable {
  says: users deposit ETH into the market
  for:
  - what
  - whose
- id: owner
  call: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  fn: owner()(address)
  is: '0xe4fa009d01b2cd9c9b0f81fd3e45095ef0f1005c'
  says: the owner is set
  for:
  - action
  - justification
- id: ownercode
  code: '0xe4fa009d01b2cd9c9b0f81fd3e45095ef0f1005c'
  is: contract
  says: the owner is a contract
  for:
  - notes
- id: seq
  call: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  fn: sequencer()(address)
  is: '0xca2a693a03b49bbc3a25ae7ccc3c36335235eeac'
  says: the sequencer key at the block
  for:
  - what
- id: sseqv
  call: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  fn: settleSequencer()(address)
  is: '0xca2a693a03b49bbc3a25ae7ccc3c36335235eeac'
  says: the settle key is the same address
  for:
  - what
- id: delay
  call: '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  fn: forcedWithdrawDelay()(uint256)
  is: '172800'
  says: the forced withdrawal delay is two days
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c'
  is: '12257756838837213004'
  says: the market holds about 12.26 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2cbe14b7-r, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SealedArtMarket (verified): signed withdrawals, cancellations, auction settlements and order
    matches all need a signature from one stored key (sequencer and settleSequencer are the same account, 0xca2a...eeac,
    no code); the owner, a live 2-of-3 Safe, replaces it with changeSequencer. A sequencer that takes real code
    stops them: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact liveness, since users
    still withdraw ETH without a signature by startWithdrawal then executePendingWithdrawal after two days. The
    users'' own signed bids and offers are this address''s other rows. The refuter agreed. Read by the reader; no
    correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw, _cancelAuction, matchOrders and settleAuction compare ecrecover with the stored sequencer/settleSequencer (one EOA); changeSequencer (75-80) lets the Safe owner rotate"
  claims: "55e8720f01d633df1ff1e6675f4e5a281b79c0db7258775c31a54c782da4b869"
related: []
---

## What happens

The market holds users' ETH deposits and pays withdrawals, cancellations and sales only when one stored sequencer key signs them. If that key moves to real code, these stop; users can still withdraw after a two-day delay. An EIP-7702 delegation keeps working.

## Evidence

- [withdraw and settleAuction](https://etherscan.io/address/0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c#code) compare an ecrecover result with the stored sequencer and settleSequencer.

## Reviewer notes

### Mechanism

_verifySig (EIP712.sol, lines 45-50) returns the raw ecrecover of an EIP-712 digest. withdraw (SealedArtMarket.sol line 137), _cancelAuction (216) and matchOrders (440) require it to equal sequencer; settleAuction (332) requires settleSequencer. At the block both hold the same EOA 0xca2a693a03b49bbc3a25ae7ccc3c36335235eeac (no code, nonce 0: it only signs). changeSequencer (lines 75-80, onlyOwner) replaces both; the owner is a contract at 0xe4fa009d01b2cd9c9b0f81fd3e45095ef0f1005c. startWithdrawal and executePendingWithdrawal (147-166) pay a user's balance with no signature after forcedWithdrawDelay (172,800 s). Users' own bid and offer signatures are the other row's issue (signed-shortcut-lost).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a sequencer with code: _verifySig uses only ecrecover (EIP712.sol lines 45-50).
- Ruled out: a key fixed in code: changeSequencer replaces it (lines 75-80) and the owner is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
