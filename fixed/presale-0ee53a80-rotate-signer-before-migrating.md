---
id: presale-0ee53a80-rotate-signer-before-migrating
format: 2
title: 'PreSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Sale rounds have ended. If the owner opens a new round, a signer with real code breaks purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ee53a802f7a0d9c89666fb11aed70db5a2c00e9'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0x0ee53a802f7a0d9c89666fb11aed70db5a2c00e9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x865b9255f1f3ec0cbf1cc627d795fe9f8dd9172a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 287
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0ee53a802f7a0d9c89666fb11aed70db5a2c00e9'
  file: contracts/PreSale.sol
  line: 816
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0ee53a802f7a0d9c89666fb11aed70db5a2c00e9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0ee53a802f7a0d9c89666fb11aed70db5a2c00e9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0ee53a802f7a0d9c89666fb11aed70db5a2c00e9'
  file: contracts/PreSale.sol
  line: 315
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0ee53a802f7a0d9c89666fb11aed70db5a2c00e9'
  fn: signerWallet()(address)
  is: '0x00678d602c598b9c010824c4e2ed50f42434cda3'
  says: The signer it keeps in storage is 0x00678d602c598b9c010824c4e2ed50f42434cda3 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x00678d602c598b9c010824c4e2ed50f42434cda3'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x5e4bebd949da3088e6c6d9b00cbb12138d209742136bfe73e25e1704d1adade6'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: guard-condition
  source: '0x0ee53a802f7a0d9c89666fb11aed70db5a2c00e9'
  file: contracts/Rounds.sol
  line: 216
  has: if (block.timestamp >= dataRound.endTime) {
  says: Every signed purchase reverts in _verifyInRound once the round's end time has passed
  for:
  - what
  - justification
  - notes
- id: guard-call
  source: '0x0ee53a802f7a0d9c89666fb11aed70db5a2c00e9'
  file: contracts/PreSale.sol
  line: 787
  has: _verifyInRound(round);
  says: _validatePurchase checks the round before the signature is checked
  for:
  - what
  - notes
- id: guard-count
  call: '0x0ee53a802f7a0d9c89666fb11aed70db5a2c00e9'
  fn: getRoundCount()(uint32)
  is: 3
  says: At the block round 3 is the last round created; a later round has no end time and counts as ended
  for:
  - what
  - evidence-2
  - notes
- id: guard-state
  call: '0x0ee53a802f7a0d9c89666fb11aed70db5a2c00e9'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 3
  is:
  - 1794312120
  - 1794312180
  - 40000000000000000
  says: Round 3 ended at 1794312180, before the block, so the guard fails for every round
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x0ee53a802f7a0d9c89666fb11aed70db5a2c00e9'
  file: contracts/Rounds.sol
  line: 97
  has: function createNewRound(uint256 startTime, uint256 endTime, uint256 price) external onlyOwner {
  says: The owner can open a new sale round with createNewRound
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x0ee53a802f7a0d9c89666fb11aed70db5a2c00e9'
  fn: owner()(address)
  is: '0x865b9255f1f3ec0cbf1cc627d795fe9f8dd9172a'
  says: The owner can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x865b9255f1f3ec0cbf1cc627d795fe9f8dd9172a'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: The owner's account holds an EIP-7702 delegation, so an ECDSA key controls it
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0x865b9255f1f3ec0cbf1cc627d795fe9f8dd9172a'
  min: 1
  says: The owner's account has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: signed purchases run _verifyInRound before the signature (PreSale.sol:787,876,892); round 3, the last, ended 1794312180 before block time 1794969479; the owner can reopen with createNewRound (Rounds.sol:97)"
  claims: "609c32b3b2327b8c23383859e3266e9aceebcc4babb3af2a6ba92b2c2b079dc1"
related: []
---

## What happens

PreSale checks the signer's ECDSA signature for every purchase, but its last sale round has ended. The owner can open a new round; then a signer that takes real code breaks purchases. EIP-7702 delegations still work. changeSigner changes the signer.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x0ee53a802f7a0d9c89666fb11aed70db5a2c00e9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and createNewRound](https://etherscan.io/address/0x0ee53a802f7a0d9c89666fb11aed70db5a2c00e9#code) change the signer and open a new sale round; every round has ended, and only the owner can call them.
- The signer at the block is [0x0067…cda3](https://etherscan.io/address/0x00678d602c598b9c010824c4e2ed50f42434cda3), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/PreSale.sol, line 815) recovers a signer on line 816 and tests it on line 816 against the signer it keeps in storage (signerWallet() returns 0x00678d602c598b9c010824c4e2ed50f42434cda3). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 315) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: round 3, the last round created, ended in November 2026 (end time 1794312180, before the block), and a later round has no end time, so every signed purchase reverts in _verifyInRound (Rounds.sol, line 216), which _validatePurchase calls before the signature check (PreSale.sol, line 787). The owner, an account with an EIP-7702 delegation that has sent transactions, can open a new round with createNewRound (Rounds.sol, line 97, onlyOwner); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
