---
id: presale-15395602-rotate-signer-before-migrating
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
  address: '0x153956024667d29aa437ef26413f3539ef0af42a'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0x153956024667d29aa437ef26413f3539ef0af42a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf295c18789ceade8e696872fbf2b9dcf449cb81e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x153956024667d29aa437ef26413f3539ef0af42a'
  file: contracts/PreSale.sol
  line: 579
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x153956024667d29aa437ef26413f3539ef0af42a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x153956024667d29aa437ef26413f3539ef0af42a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x153956024667d29aa437ef26413f3539ef0af42a'
  file: contracts/PreSale.sol
  line: 274
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x153956024667d29aa437ef26413f3539ef0af42a'
  fn: signerWallet()(address)
  is: '0xa8338dced99c51922a32f1dee5a13615befd4e78'
  says: The signer it keeps in storage is 0xa8338dced99c51922a32f1dee5a13615befd4e78 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xa8338dced99c51922a32f1dee5a13615befd4e78'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-call
  source: '0x153956024667d29aa437ef26413f3539ef0af42a'
  file: 'contracts/PreSale.sol'
  line: 573
  has: '_verifyInRound(round);'
  says: '_validatePurchase, which both signed purchases call before _verifyMessage, checks the round'
  for:
  - what
  - justification
  - notes
- id: guard-condition
  source: '0x153956024667d29aa437ef26413f3539ef0af42a'
  file: 'contracts/Rounds.sol'
  lines:
  - 216
  - 217
  has: 'if (block.timestamp >= dataRound.endTime) { revert RoundEnded();'
  says: 'A purchase reverts once the round it names has ended'
  for:
  - what
  - justification
  - notes
- id: guard-round-count
  call: '0x153956024667d29aa437ef26413f3539ef0af42a'
  fn: 'getRoundCount()(uint32)'
  is: 5
  says: 'Round 5 is the last round created at the block'
  for:
  - what
  - evidence-2
  - notes
- id: guard-state
  call: '0x153956024667d29aa437ef26413f3539ef0af42a'
  fn: 'rounds(uint32)(uint256,uint256,uint256)'
  args:
  - 5
  is:
  - 1749477600
  - 1750255200
  - 385000000
  says: 'Round 5 ended at 1750255200 (2025-06-18), before the block; earlier rounds end before it starts, so the guard fails for every round'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x153956024667d29aa437ef26413f3539ef0af42a'
  file: 'contracts/Rounds.sol'
  line: 97
  has: 'function createNewRound(uint256 startTime, uint256 endTime, uint256 price) external onlyOwner {'
  says: 'The owner can open a new round with createNewRound'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x153956024667d29aa437ef26413f3539ef0af42a'
  fn: 'owner()(address)'
  is: '0xf295c18789ceade8e696872fbf2b9dcf449cb81e'
  says: 'The owner can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xf295c18789ceade8e696872fbf2b9dcf449cb81e'
  is: delegation
  says: 'The owner is a key-held account with an EIP-7702 delegation'
  for:
  - what
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0xf295c18789ceade8e696872fbf2b9dcf449cb81e'
  min: 1
  says: 'The owner has sent transactions'
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: dormant signed path: both signed purchases call _validatePurchase->_verifyInRound (PreSale.sol:573, Rounds.sol:216) before ECDSA; round 5 ended 2025-06-18; createNewRound onlyOwner reopens"
  claims: "e8e17e0fc1a78a53e1247f0e02c231c6d8261896dd42c37980f617ebe4bc9091"
related: []
---

## What happens

PreSale checks the signer's ECDSA signature for purchases, but its last sale round ended in June 2025. The owner can open a new round; then a signer that takes real code breaks signed purchases. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x153956024667d29aa437ef26413f3539ef0af42a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and createNewRound](https://etherscan.io/address/0x153956024667d29aa437ef26413f3539ef0af42a#code) change the signer and open a new sale round; every round has ended; only the owner can call them.
- The signer at the block is [0xa833…4e78](https://etherscan.io/address/0xa8338dced99c51922a32f1dee5a13615befd4e78), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/PreSale.sol, line 578) recovers a signer on line 579 and tests it on line 579 against the signer it keeps in storage (signerWallet() returns 0xa8338dced99c51922a32f1dee5a13615befd4e78). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 274) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getRoundCount() is 5 and round 5 ended on 2025-06-18, so purchaseNFTWithETH and purchaseNFTWithToken, the signed entries, revert in _verifyInRound (contracts/Rounds.sol, line 216, called at contracts/PreSale.sol, line 573) before the signature check. buyEnabled() is true. The owner, a key-held account with an EIP-7702 delegation that has sent transactions, can open a new round with createNewRound (contracts/Rounds.sol, line 97); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
