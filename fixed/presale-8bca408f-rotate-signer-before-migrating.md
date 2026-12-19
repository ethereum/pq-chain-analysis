---
id: presale-8bca408f-rotate-signer-before-migrating
format: 2
title: 'PreSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Every sale round has ended. If the owner opens a round, a signer with real code breaks purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8bca408fc6d0a12725f5b8d33a57052e63ff90f6'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0x8bca408fc6d0a12725f5b8d33a57052e63ff90f6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe733a9b6db083c6219d18c25b90ad49f4e91509a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8bca408fc6d0a12725f5b8d33a57052e63ff90f6'
  file: contracts/PreSale.sol
  line: 523
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8bca408fc6d0a12725f5b8d33a57052e63ff90f6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8bca408fc6d0a12725f5b8d33a57052e63ff90f6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8bca408fc6d0a12725f5b8d33a57052e63ff90f6'
  file: contracts/PreSale.sol
  line: 250
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8bca408fc6d0a12725f5b8d33a57052e63ff90f6'
  fn: signerWallet()(address)
  is: '0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5'
  says: The signer it keeps in storage is 0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x8bca408fc6d0a12725f5b8d33a57052e63ff90f6'
  file: contracts/Rounds.sol
  lines:
  - 216
  - 217
  has: 'if (block.timestamp >= dataRound.endTime) { revert RoundEnded();'
  says: A purchase reverts once its round has ended
  for:
  - what
  - justification
  - notes
- id: guard-call
  source: '0x8bca408fc6d0a12725f5b8d33a57052e63ff90f6'
  file: contracts/PreSale.sol
  line: 494
  has: '_verifyInRound(round);'
  says: _validatePurchase, which both purchases run before the signature check, checks the round
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x8bca408fc6d0a12725f5b8d33a57052e63ff90f6'
  fn: getRoundCount()(uint32)
  is: 2
  says: Two rounds exist at the block
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-round-1
  call: '0x8bca408fc6d0a12725f5b8d33a57052e63ff90f6'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 1
  is:
  - 1751454000
  - 1751983200
  - 50000000000000000
  says: Round 1 ended at 1751983200 (July 2025)
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-round-2
  call: '0x8bca408fc6d0a12725f5b8d33a57052e63ff90f6'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 2
  is:
  - 1752058800
  - 1752588000
  - 80000000000000000
  says: Round 2, the last, ended at 1752588000 (July 2025), before the block
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x8bca408fc6d0a12725f5b8d33a57052e63ff90f6'
  file: contracts/Rounds.sol
  line: 97
  has: 'function createNewRound(uint256 startTime, uint256 endTime, uint256 price) external onlyOwner {'
  says: The owner can open a new round with createNewRound
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x8bca408fc6d0a12725f5b8d33a57052e63ff90f6'
  fn: owner()(address)
  is: '0xe733a9b6db083c6219d18c25b90ad49f4e91509a'
  says: The owner can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xe733a9b6db083c6219d18c25b90ad49f4e91509a'
  is: empty
  says: The owner is an account without code
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0xe733a9b6db083c6219d18c25b90ad49f4e91509a'
  min: 1
  says: The owner has sent transactions
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: PreSale.sol:523 compares ECDSA.recover only with stored signerWallet (0x8002\u2026, no code), no 1271 selector; owner-only changeSigner (line 250) rotates it and the owner is a live account"
  claims: "358962e327193fedc6f9b2514da5434dcb74b1fd1161b4d813c72ebafe0b4746"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both purchases (the only ones) run _validatePurchase->_verifyInRound (PreSale.sol:494) then the signature; rounds 1-2 ended July 2025; createNewRound onlyOwner, owner EOA"
  claims: "c911b100748d90517c11d113101c84365de5dbcfa8aed4bbb3e355278caab6fe"
related: []
---

## What happens

PreSale checks the stored signer's ECDSA signature on every purchase, but every sale round has ended. The owner can open a new round; then purchases fail if that signer takes real code. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x8bca408fc6d0a12725f5b8d33a57052e63ff90f6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and createNewRound](https://etherscan.io/address/0x8bca408fc6d0a12725f5b8d33a57052e63ff90f6#code) change the signer and open a round; the last of the two rounds ended in July 2025. Only the owner can call them.
- The signer at the block is [0x8002…b9d5](https://etherscan.io/address/0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/PreSale.sol, line 522) recovers a signer on line 523 and tests it on line 523 against the signer it keeps in storage (signerWallet() returns 0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 250) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getRoundCount() is 2 and round 2 ended at 1752588000, so _verifyInRound (PreSale.sol line 494, Rounds.sol line 216), which runs before the signature check, reverts for every round. The owner, an account without code that has sent transactions, can open a round with createNewRound (Rounds.sol line 97); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
