---
id: lottolottery-3f052a6c-rotate-signer-before-migrating
format: 2
title: 'LottoLottery: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  name: LottoLottery
  code: verified
  code_url: https://etherscan.io/address/0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf5fb690db50c1cf047eda8ef5a44a4eb338176f1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  file: LottoLottery.sol
  line: 1659
  has: require(signer == ECDSA.recover(hash, v, r, s), "Invalid sig");
  says: buyTickets recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  file: LottoLottery.sol
  line: 2016
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  fn: signer()(address)
  is: '0xf5fb690db50c1cf047eda8ef5a44a4eb338176f1'
  says: The signer it keeps in storage is 0xf5fb690db50c1cf047eda8ef5a44a4eb338176f1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf5fb690db50c1cf047eda8ef5a44a4eb338176f1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: current-round
  call: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  fn: currentLotteryId()(uint256)
  is: 1
  says: Only the first round has been created.
  for: [what, evidence-1, notes]
- id: round-state
  call: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  fn: viewLottery(uint256)((uint8,uint256,uint256,uint256,uint256[3],uint256[3],uint256[3],uint256,uint256,uint256))
  args: [1]
  is: [0, 1703143832, 1705822232, 0, [50, 25, 10], [0, 0, 0], [0, 0, 0], 0, 0, 0]
  says: The first round is expired and has collected nothing.
  for: [what, evidence-1, notes]
- id: window
  source: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  file: LottoLottery.sol
  lines: [1634, 1659]
  has: 'block.timestamp < _lotteries[_lotteryId].endTime'
  says: Ticket purchases require an unexpired round before checking the signature.
  for: [what, evidence-1, notes]
- id: owner
  call: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  fn: owner()(address)
  is: '0xf5fb690db50c1cf047eda8ef5a44a4eb338176f1'
  says: The code-free signer is also the owner.
  for: [what, evidence-2, action, notes]
- id: round-start
  source: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  file: LottoLottery.sol
  lines: [1578, 1622]
  has: '(_lotteries[currentLotteryId].status == Status.Claimable)'
  says: The owner starts another round after settling the current round.
  for: [what, evidence-2, notes]
- id: settlement
  source: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  file: LottoLottery.sol
  lines: [1722, 1790]
  has: '_lotteries[_lotteryId].status = Status.Claimable;'
  says: Owner settlement calls both distribution dependencies.
  for: [notes, evidence-2]
- id: injection
  source: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  file: LottoLottery.sol
  lines: [1920, 1930]
  has: '_lotteries[_lotteryId].amountCollected += _amount;'
  says: The owner can fund the expired but still open round before closing it.
  for: [notes, evidence-2]
- id: dependencies-replaceable
  source: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  file: LottoLottery.sol
  lines: [1490, 1505]
  has: 'cashFlowTokenLock = IDeposit(_cashFlow);'
  says: The owner can replace either distribution contract if settlement needs it.
  for: [what, evidence-2, notes]
- id: close-round
  source: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  file: LottoLottery.sol
  lines: [1969, 1985]
  has: '_lotteries[_lotteryId].status = Status.Close;'
  says: The owner can close an expired open round.
  for: [notes, evidence-2]
- id: zero-distribution
  call: '0x3021e3674c7f95dda73c97157b20147013c5f223'
  fn: lock(uint256)()
  args: [0]
  from: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  reverts: true
  says: The current BigEuro dependency rejects a zero distribution.
  for: [notes]
- id: zero-deposit
  call: '0x1582018eff5f6101ab20cd4a3834539e3cf3a2f5'
  fn: deposit(uint256)(bool)
  args: [0]
  from: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  reverts: true
  says: The current CashFlow dependency rejects a zero distribution.
  for: [notes]
- id: bigeuro-address
  call: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  fn: bigEuroTokenLock()(address)
  is: '0x3021e3674c7f95dda73c97157b20147013c5f223'
  says: This is the configured BigEuro dependency.
  for: [notes]
- id: cashflow-address
  call: '0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43'
  fn: cashFlowTokenLock()(address)
  is: '0x1582018eff5f6101ab20cd4a3834539e3cf3a2f5'
  says: This is the configured CashFlow dependency.
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buyTickets checks signer == ECDSA.recover (LottoLottery.sol:1659) with no ERC-1271 path; onlyOwner updateSigner (2016) rotates it; signer 0xf5fb\u202676f1 has no code."
  claims: "5d7bc181ee5d45e06edc5050c7c11307481f4f3037ffa5defb00fb4a81b13c2c"
- who: "skylenet:T-01a25b83-6cf6-70e8-921f-77953ab8ad80, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyTickets requires ECDSA recovery (1659); updateSigner rotates the key (2016), and owner-controlled settlement and dependency replacement permit a new round despite the expired window."
  claims: "133a0892f6af60c173207d48173cce5571abf8be9f2456c7534d051cc1657df3"
related: []
---

## What happens

LottoLottery's ticket window has ended. Its owner can settle this round and start another. If reopened after the signer moves to real code, EIP-8151 refuses its signatures; an EIP-7702 delegation still works. The owner can replace the signer first.

## Evidence

- [buyTickets](https://etherscan.io/address/0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43#code) requires an unexpired round. The only round's ticket window has ended.
- The [owner](https://etherscan.io/address/0x3f052a6c08d6f2770fdec590b5aaefe23f7fdb43#code) can fund, close and settle the round, replace distribution contracts, start another round and change the signer.
- The signer at the block is [0xf5fb…76f1](https://etherscan.io/address/0xf5fb690db50c1cf047eda8ef5a44a4eb338176f1), an account without code.

## Reviewer notes

### Mechanism

buyTickets (LottoLottery.sol, line 1634) recovers a signer on line 1659 and tests it on line 1659 against the signer it keeps in storage (signer() returns 0xf5fb690db50c1cf047eda8ef5a44a4eb338176f1). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (LottoLottery.sol, line 2006) writes it, called by updateSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Round 1 is the sole round: status Open, start1703143832, end1705822232, amountCollected0. Its end precedes timestamp1794969479. updateStartEndTime cannot extend a round that has already started.
- The owner can injectFunds while the expired round remains Open, then closeLottery and drawFinalNumberAndMakeLotteryClaimable, then startLottery. Settlement calls the two distribution contracts; both currently reject zero-amount calls from the lottery. Fund the round first or replace the dependencies using updateBigEuro/updateCashFlow. Direct token transfers do not change amountCollected. A new round still requires future times and reward shares summing to the configured percentages.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: guard review finds the sole ticket window expired and the owner-controlled new-round route.
