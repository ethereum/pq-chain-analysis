---
id: presale-310e7d93-rotate-signer-before-migrating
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
  address: '0x310e7d93675dc72c5e02796d91d147f1a7023c49'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0x310e7d93675dc72c5e02796d91d147f1a7023c49#code
  copies: 1
  admin: '0x1a21480ba1a3bb5b6a070b3bd47a21f917607dff'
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
  source: '0x310e7d93675dc72c5e02796d91d147f1a7023c49'
  file: contracts/PreSale.sol
  line: 649
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x310e7d93675dc72c5e02796d91d147f1a7023c49'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x310e7d93675dc72c5e02796d91d147f1a7023c49'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x310e7d93675dc72c5e02796d91d147f1a7023c49'
  file: contracts/PreSale.sol
  line: 269
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x310e7d93675dc72c5e02796d91d147f1a7023c49'
  fn: signerWallet()(address)
  is: '0x3088149945e0dfdf78f10650a36cd0c1fb8816eb'
  says: The signer it keeps in storage is 0x3088149945e0dfdf78f10650a36cd0c1fb8816eb at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3088149945e0dfdf78f10650a36cd0c1fb8816eb'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-call
  source: '0x310e7d93675dc72c5e02796d91d147f1a7023c49'
  file: 'contracts/PreSale.sol'
  line: 620
  has: '_verifyInRound(round);'
  says: '_validatePurchase, which every signed purchase calls before _verifyMessage, checks the round'
  for:
  - what
  - justification
  - notes
- id: guard-condition
  source: '0x310e7d93675dc72c5e02796d91d147f1a7023c49'
  file: 'contracts/Rounds.sol'
  lines:
  - 199
  - 200
  has: 'if (block.timestamp >= dataRound.endTime) { revert RoundEnded();'
  says: 'A purchase reverts once the round it names has ended'
  for:
  - what
  - justification
  - notes
- id: guard-round-count
  call: '0x310e7d93675dc72c5e02796d91d147f1a7023c49'
  fn: 'getRoundCount()(uint32)'
  is: 1
  says: 'Round 1 is the last round created at the block'
  for:
  - what
  - evidence-2
  - notes
- id: guard-state
  call: '0x310e7d93675dc72c5e02796d91d147f1a7023c49'
  fn: 'rounds(uint32)(uint256,uint256,uint256)'
  args:
  - 1
  is:
  - 1713855600
  - 1714399200
  - 70000000000000000
  says: 'Round 1 ended at 1714399200 (2024-04-29), before the block, so the guard fails for every round'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x310e7d93675dc72c5e02796d91d147f1a7023c49'
  file: 'contracts/Rounds.sol'
  line: 97
  has: 'function createNewRound(uint256 startTime, uint256 endTime, uint256 price) external onlyOwner {'
  says: 'The owner can open a new round with createNewRound'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x310e7d93675dc72c5e02796d91d147f1a7023c49'
  fn: 'owner()(address)'
  is: '0x1a21480ba1a3bb5b6a070b3bd47a21f917607dff'
  says: 'The owner can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x1a21480ba1a3bb5b6a070b3bd47a21f917607dff'
  is: empty
  says: 'The owner is an account without code'
  for:
  - what
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x1a21480ba1a3bb5b6a070b3bd47a21f917607dff'
  min: 1
  says: 'The owner has sent transactions'
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyMessage (PreSale.sol:649) checks only an ECDSA recovery against stored signerWallet with no 1271 path; owner-only changeSigner (l.269) replaces it; signer 0x3088\u202616eb has no code."
  claims: "47762b12b1bbd177361b5ecc0c5a917a1d0f1ada01ef61f2c22ccf342bb67735"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: dormant signed path: all four signed purchases run _validatePurchase->_verifyInRound (PreSale.sol:620, Rounds.sol:199) before _verifyCode; round 1 ended 2024-04-29; owner-only createNewRound reopens"
  claims: "e4a9b3c27a4471791072d252b95a9be69ee86311a4ad0641b020f42b35159062"
related: []
---

## What happens

PreSale checks the signer's ECDSA signature for purchases, but its only sale round ended in April 2024. The owner can open a new round; then a signer that takes real code breaks signed purchases. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x310e7d93675dc72c5e02796d91d147f1a7023c49#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and createNewRound](https://etherscan.io/address/0x310e7d93675dc72c5e02796d91d147f1a7023c49#code) change the signer and open a new sale round; every round has ended; only the owner can call them.
- The signer at the block is [0x3088…16eb](https://etherscan.io/address/0x3088149945e0dfdf78f10650a36cd0c1fb8816eb), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/PreSale.sol, line 648) recovers a signer on line 649 and tests it on line 649 against the signer it keeps in storage (signerWallet() returns 0x3088149945e0dfdf78f10650a36cd0c1fb8816eb). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 269) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getRoundCount() is 1 and round 1 ended on 2024-04-29, so the four signed purchase functions revert in _verifyInRound (contracts/Rounds.sol, line 199, called at contracts/PreSale.sol, line 620) before the signature check. buyEnable() is true. The owner, an account without code that has sent transactions, can open a new round with createNewRound (contracts/Rounds.sol, line 97); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
