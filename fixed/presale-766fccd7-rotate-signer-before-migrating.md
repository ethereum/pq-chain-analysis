---
id: presale-766fccd7-rotate-signer-before-migrating
format: 2
title: 'PreSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Every sale round has ended. If the owner opens a new round, a signer with real code breaks signed purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x766fccd76346cd34c2cfdb81e11902e9561a3d05'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0x766fccd76346cd34c2cfdb81e11902e9561a3d05#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc75ed5af2a7da9a2e4d6653eaf2bc311f3f2d7be'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x766fccd76346cd34c2cfdb81e11902e9561a3d05'
  file: contracts/PreSale.sol
  line: 759
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x766fccd76346cd34c2cfdb81e11902e9561a3d05'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x766fccd76346cd34c2cfdb81e11902e9561a3d05'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x766fccd76346cd34c2cfdb81e11902e9561a3d05'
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
  call: '0x766fccd76346cd34c2cfdb81e11902e9561a3d05'
  fn: signerWallet()(address)
  is: '0x1059ef575920befa6bb9929374ac46df3131c7c4'
  says: The signer it keeps in storage is 0x1059ef575920befa6bb9929374ac46df3131c7c4 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x1059ef575920befa6bb9929374ac46df3131c7c4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-call
  source: '0x766fccd76346cd34c2cfdb81e11902e9561a3d05'
  file: 'contracts/PreSale.sol'
  line: 709
  has: '_verifyInRound(round);'
  says: '_validatePurchase, which both signed purchases call before _verifyMessage, checks the round'
  for:
  - what
  - justification
  - notes
- id: guard-condition
  source: '0x766fccd76346cd34c2cfdb81e11902e9561a3d05'
  file: 'contracts/Rounds.sol'
  lines:
  - 262
  - 263
  has: 'if (block.timestamp >= dataRound.endTime) { revert RoundEnded();'
  says: 'A purchase reverts once the round it names has ended'
  for:
  - what
  - justification
  - notes
- id: guard-round-count
  call: '0x766fccd76346cd34c2cfdb81e11902e9561a3d05'
  fn: 'getRoundCount()(uint32)'
  is: 1
  says: 'Round 1 is the last round created at the block'
  for:
  - what
  - evidence-2
  - notes
- id: guard-state
  call: '0x766fccd76346cd34c2cfdb81e11902e9561a3d05'
  fn: 'rounds(uint32)(uint256,uint256,uint256,bool,bool)'
  args:
  - 1
  is:
  - 1782035400
  - 1782658800
  - 6000000000000000
  - false
  - false
  says: 'Round 1 ended at 1782658800 (2026-06-28), before the block, so the guard fails for every round'
  for:
  - what
  - evidence-2
  - notes
- id: guard-ongoing
  call: '0x766fccd76346cd34c2cfdb81e11902e9561a3d05'
  fn: 'getCurrentOngoingRound()(uint32)'
  is: 0
  says: 'No round is open at the block'
  for:
  - what
  - notes
- id: guard-setter
  source: '0x766fccd76346cd34c2cfdb81e11902e9561a3d05'
  file: 'contracts/Rounds.sol'
  lines:
  - 107
  - 113
  has: 'function createNewRound( uint256 startTime, uint256 endTime, uint256 price, bool isGemsRound, bool isSpecialRound ) external onlyOwner {'
  says: 'The owner can open a new round with createNewRound'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x766fccd76346cd34c2cfdb81e11902e9561a3d05'
  fn: 'owner()(address)'
  is: '0xc75ed5af2a7da9a2e4d6653eaf2bc311f3f2d7be'
  says: 'The owner can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: owner-safe
  bytecode: '0xc75ed5af2a7da9a2e4d6653eaf2bc311f3f2d7be'
  has: 'a619486e'
  says: 'The owner''s code is a Safe proxy: it answers masterCopy()'
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: both signed purchases call _validatePurchase->_verifyInRound (PreSale.sol:709); round 1, the only one, ended 1782658800; getCurrentOngoingRound 0; createNewRound onlyOwner, owner a Safe"
  claims: "183da154943cb1449847bb15fd1b7fec9eb59798cbfa813f8e0a6485025ba8e6"
related: []
---

## What happens

PreSale checks the signer's ECDSA signature for purchases, but its only sale round ended in June 2026. The owner can open a new round; then a signer that takes real code breaks signed purchases. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x766fccd76346cd34c2cfdb81e11902e9561a3d05#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and createNewRound](https://etherscan.io/address/0x766fccd76346cd34c2cfdb81e11902e9561a3d05#code) change the signer and open a new sale round; every round has ended; only the owner can call them.
- The signer at the block is [0x1059…c7c4](https://etherscan.io/address/0x1059ef575920befa6bb9929374ac46df3131c7c4), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/PreSale.sol, line 758) recovers a signer on line 759 and tests it on line 759 against the signer it keeps in storage (signerWallet() returns 0x1059ef575920befa6bb9929374ac46df3131c7c4). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 319) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getRoundCount() is 1, round 1 ended on 2026-06-28 and getCurrentOngoingRound() is 0, so purchaseTokenWithETH and purchaseTokenWithToken, the signed entries, revert in _verifyInRound (contracts/Rounds.sol, line 262, called at contracts/PreSale.sol, line 709) before the signature check. buyEnabled() is true. The owner, a Safe multisig, can open a new round with createNewRound (contracts/Rounds.sol, line 107); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
