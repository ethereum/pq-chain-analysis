---
id: cardrps-518631ef-rotate-signer-before-migrating
format: 2
title: 'CardRPS: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "All ETH is reserved. Reopening bets needs free backing and a VIP library that accepts the betting contract."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x518631efbe95b22ccb92805dc6db39cf55855c88'
  name: CardRPS
  code: verified
  code_url: https://etherscan.io/address/0x518631efbe95b22ccb92805dc6db39cf55855c88#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5473f69345942999e0f7f07a2f185fcec7bc3303'
value:
  usd: 90
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSecretSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x518631efbe95b22ccb92805dc6db39cf55855c88'
  file: CardRPS.sol
  line: 337
  has: require (secretSigner == ecrecover(messageHash, v, r, s), "ECDSA signature is not valid.");
  says: verifyCommit recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x518631efbe95b22ccb92805dc6db39cf55855c88'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x518631efbe95b22ccb92805dc6db39cf55855c88'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x518631efbe95b22ccb92805dc6db39cf55855c88'
  file: CardRPS.sol
  line: 282
  has: function setSecretSigner
  says: setSecretSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x518631efbe95b22ccb92805dc6db39cf55855c88'
  fn: secretSigner()(address)
  is: '0x5473f69345942999e0f7f07a2f185fcec7bc3303'
  says: The signer it keeps in storage is 0x5473f69345942999e0f7f07a2f185fcec7bc3303 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x5473f69345942999e0f7f07a2f185fcec7bc3303'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0x518631efbe95b22ccb92805dc6db39cf55855c88'
  file: CardRPS.sol
  line: 354
  has: amount * 5
  says: Fivefold backing for a bet
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x518631efbe95b22ccb92805dc6db39cf55855c88'
  file: CardRPS.sol
  line: 361
  has: lockedInBets +=
  says: New liability is added before comparing balances
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x518631efbe95b22ccb92805dc6db39cf55855c88'
  file: CardRPS.sol
  line: 364
  has: <= address(this).balance
  says: All liabilities must be covered
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  source: '0x518631efbe95b22ccb92805dc6db39cf55855c88'
  file: CardRPS.sol
  line: 416
  has: amount * 5
  says: The inviter entry has the same payout
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  source: '0x518631efbe95b22ccb92805dc6db39cf55855c88'
  file: CardRPS.sol
  line: 427
  has: <= address(this).balance
  says: The inviter entry also needs full backing
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  source: '0x518631efbe95b22ccb92805dc6db39cf55855c88'
  file: CardRPS.sol
  line: 278
  has: external payable
  says: The contract can receive additional ETH
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-7
  call: '0x518631efbe95b22ccb92805dc6db39cf55855c88'
  fn: thisBalance()(uint256)
  is: 50000000000000000
  says: The contract holds 0.05 ETH
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-8
  call: '0x518631efbe95b22ccb92805dc6db39cf55855c88'
  fn: lockedInBets()(uint128)
  is: 50000000000000000
  says: All held ETH is reserved
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-9
  call: '0x518631efbe95b22ccb92805dc6db39cf55855c88'
  fn: owner()(address)
  is: '0x5473f69345942999e0f7f07a2f185fcec7bc3303'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: vip-call
  source: '0x518631efbe95b22ccb92805dc6db39cf55855c88'
  file: CardRPS.sol
  line: 375
  has: vipLib.addUserExp
  says: A signed bet also requires the VIP library call to succeed
  for: [what, justification, notes]
- id: vip-setter
  source: '0x518631efbe95b22ccb92805dc6db39cf55855c88'
  file: CardRPS.sol
  line: 304
  has: function setVIPLibraryAddress(address payable addr) external onlyOwner
  says: The betting contract's owner may configure a compatible VIP library
  for: [what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both entries require fivefold backing, the full balance is locked, and the owner can select the VIP library required by the callback."
  claims: "dced662e775edc831b1a9b80b4bf370824a2558c2266cede8c81810e4ce5093a"
related: []
---

## What happens

CardRPS has no free ETH to back another bet. Reopening requires more backing and a VIP library that accepts its calls. The owner can change the library and signer. If the signer then takes real code its signatures fail; an EIP-7702 delegation still works.

## Evidence

- [Both betting methods](https://etherscan.io/address/0x518631efbe95b22ccb92805dc6db39cf55855c88#code) reserve five times the stake. The contract holds 0.05 ETH and has already reserved 0.05 ETH.
- [setSecretSigner](https://etherscan.io/address/0x518631efbe95b22ccb92805dc6db39cf55855c88#code) changes the signer; only the owner can call it.
- The signer at the block is [0x5473…3303](https://etherscan.io/address/0x5473f69345942999e0f7f07a2f185fcec7bc3303), an account without code.

## Reviewer notes

### Mechanism

verifyCommit (CardRPS.sol, line 330) recovers a signer on line 337 and tests it on line 337 against the signer it keeps in storage (secretSigner() returns 0x5473f69345942999e0f7f07a2f185fcec7bc3303). Neither isValidSignature selector is in the code, so that account is never asked. setSecretSigner (CardRPS.sol, line 282) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Adding the stake to the balance does not cover the fivefold increase in lockedInBets. Both entries share the solvency condition; the payable fallback accepts more backing.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
