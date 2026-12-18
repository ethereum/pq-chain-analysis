---
id: presale-f72317f4-rotate-signer-before-migrating
format: 2
title: 'PreSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No sale round is open. If the owner opens one, a signer with real code breaks purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf72317f4cdd5bd2b6bb805687949b5cab5b043c4'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0xf72317f4cdd5bd2b6bb805687949b5cab5b043c4#code
  copies: 4
  family: 92a6b3c14869af24ee5eff2425c311f6
  admin: '0xbc5031c5aa0e730b97a5fb16725bfac9480fa727'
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
  source: '0xf72317f4cdd5bd2b6bb805687949b5cab5b043c4'
  file: contracts/PreSale.sol
  line: 820
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf72317f4cdd5bd2b6bb805687949b5cab5b043c4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf72317f4cdd5bd2b6bb805687949b5cab5b043c4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf72317f4cdd5bd2b6bb805687949b5cab5b043c4'
  file: contracts/PreSale.sol
  line: 319
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf72317f4cdd5bd2b6bb805687949b5cab5b043c4'
  fn: signerWallet()(address)
  is: '0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5'
  says: The signer it keeps in storage is 0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5 at the block
  for:
  - action
  - evidence-3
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
  source: '0xf72317f4cdd5bd2b6bb805687949b5cab5b043c4'
  file: contracts/Rounds.sol
  lines:
  - 216
  - 217
  has: 'if (block.timestamp >= dataRound.endTime) { revert RoundEnded();'
  says: A purchase reverts unless its round is open; a round never created has end time 0
  for:
  - what
  - justification
  - notes
- id: guard-call
  source: '0xf72317f4cdd5bd2b6bb805687949b5cab5b043c4'
  file: contracts/PreSale.sol
  line: 791
  has: '_verifyInRound(round);'
  says: _validatePurchase, which every signed purchase runs before the signature check, checks the round
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xf72317f4cdd5bd2b6bb805687949b5cab5b043c4'
  fn: getRoundCount()(uint32)
  is: 0
  says: No round has been created at the block
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-round-1
  call: '0xf72317f4cdd5bd2b6bb805687949b5cab5b043c4'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 1
  is:
  - 0
  - 0
  - 0
  says: Round 1 does not exist; its end time is 0
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xf72317f4cdd5bd2b6bb805687949b5cab5b043c4'
  file: contracts/Rounds.sol
  line: 97
  has: 'function createNewRound(uint256 startTime, uint256 endTime, uint256 price) external onlyOwner {'
  says: The owner can open a round with createNewRound
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xf72317f4cdd5bd2b6bb805687949b5cab5b043c4'
  fn: owner()(address)
  is: '0xbc5031c5aa0e730b97a5fb16725bfac9480fa727'
  says: The owner can open it
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xbc5031c5aa0e730b97a5fb16725bfac9480fa727'
  is: empty
  says: The owner is an account without code
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0xbc5031c5aa0e730b97a5fb16725bfac9480fa727'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PreSale.sol:820 recovers vs signerWallet (EOA); signed purchases run _verifyInRound (791) first; getRoundCount 0 so every round has endTime 0 and reverts; createNewRound onlyOwner"
  claims: "80fd65cb14e345a6de4ddfccc1b850db95d1e726024ac537d4fbee5b568d5920"
related: []
---

## What happens

PreSale checks the stored signer's ECDSA signature on every signed purchase, but no sale round has been opened. The owner can open a round; then purchases fail if that signer takes real code. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0xf72317f4cdd5bd2b6bb805687949b5cab5b043c4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and createNewRound](https://etherscan.io/address/0xf72317f4cdd5bd2b6bb805687949b5cab5b043c4#code) change the signer and open a round; no round has been opened yet. Only the owner can call them.
- The signer at the block is [0x8002…b9d5](https://etherscan.io/address/0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/PreSale.sol, line 819) recovers a signer on line 820 and tests it on line 820 against the signer it keeps in storage (signerWallet() returns 0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 319) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getRoundCount() is 0 and rounds(1) is empty, so every round has end time 0 and _verifyInRound (PreSale.sol line 791, Rounds.sol line 216), which runs before the signature check, reverts. The owner, an account without code that has sent transactions, can open a round with createNewRound (Rounds.sol line 97); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
