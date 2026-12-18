---
id: digiminerslottery-5a8ad630-rotate-signer-before-migrating
format: 2
title: 'DigiMinersLottery: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "Round 3 has ended. The owner can start another round and rotate the ticket signer."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a8ad630ce5eda30e9291841e699c3ba50581c07'
  name: DigiMinersLottery
  code: verified
  code_url: https://etherscan.io/address/0x5a8ad630ce5eda30e9291841e699c3ba50581c07#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb3f7eabd1298299e5a2512afb5f5251e775021af'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSignerwallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5a8ad630ce5eda30e9291841e699c3ba50581c07'
  file: DigiMinersLottery.sol
  line: 1601
  has: checkSign(
  says: buyTickets recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5a8ad630ce5eda30e9291841e699c3ba50581c07'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5a8ad630ce5eda30e9291841e699c3ba50581c07'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5a8ad630ce5eda30e9291841e699c3ba50581c07'
  file: DigiMinersLottery.sol
  line: 1608
  has: ) != signerWallet
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5a8ad630ce5eda30e9291841e699c3ba50581c07'
  file: DigiMinersLottery.sol
  line: 1525
  has: function changeSignerwallet
  says: changeSignerwallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-1
  source: '0x5a8ad630ce5eda30e9291841e699c3ba50581c07'
  file: DigiMinersLottery.sol
  line: 1617
  has: if (round.endTime < block.timestamp)
  says: 'Verified guard or reopening control: if (round.endTime < block.timestamp)'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x5a8ad630ce5eda30e9291841e699c3ba50581c07'
  file: DigiMinersLottery.sol
  line: 1545
  has: function startRound
  says: 'Verified guard or reopening control: function startRound'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x5a8ad630ce5eda30e9291841e699c3ba50581c07'
  file: DigiMinersLottery.sol
  line: 1551
  has: RoundDetails[LotteryRounds] = LotteryRound
  says: 'Verified guard or reopening control: RoundDetails[LotteryRounds] = LotteryRound'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  call: '0x5a8ad630ce5eda30e9291841e699c3ba50581c07'
  fn: currentRound()(uint256)
  is: 3
  says: currentRound at the card block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0x5a8ad630ce5eda30e9291841e699c3ba50581c07'
  fn: RoundDetails(uint256)(uint256,uint256,uint256,uint256,uint256)
  args:
  - 3
  is:
  - 3
  - 1697156100
  - 1697760900
  - 39
  - 0
  says: The selected round and its start, end, sales and claims
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  call: '0x5a8ad630ce5eda30e9291841e699c3ba50581c07'
  fn: owner()(address)
  is: '0xb3f7eabd1298299e5a2512afb5f5251e775021af'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buyTickets checks the ECDSA-recovered address against stored signerWallet (line 1608), no 1271 selector; onlyOwner changeSignerwallet (1525) rotates it and the owner is a live EOA."
  claims: "1c991477f2157917f7d69eeb833424a2ace81103df6f8d14302f0127d9185524"
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Round 3 has ended. The owner can start another round and rotate the ticket signer."
  claims: "d684fa9a0b22067c049435272698c80b67a094184c023f1146ca74b6150f6382"
related: []
---

## What happens

Round 3 has ended, so the lottery refuses signed ticket purchases. The owner can start a new round. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- [Ticket purchases](https://etherscan.io/address/0x5a8ad630ce5eda30e9291841e699c3ba50581c07#code) use the current round and stop after its end time.
- [changeSignerwallet](https://etherscan.io/address/0x5a8ad630ce5eda30e9291841e699c3ba50581c07#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

buyTickets (DigiMinersLottery.sol, line 1584) recovers a signer on line 1601 and tests it on line 1608 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeSignerwallet (DigiMinersLottery.sol, line 1525) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Round 3 has ended. The owner can start another round and rotate the ticket signer.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
