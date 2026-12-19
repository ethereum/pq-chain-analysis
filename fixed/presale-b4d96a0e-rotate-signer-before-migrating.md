---
id: presale-b4d96a0e-rotate-signer-before-migrating
format: 2
title: 'PreSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Every sale round has ended. If the owner opens a round, a signer with real code breaks purchases.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4d96a0e7cd5905a441d1dbb8b92fa204a11a0e0'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0xb4d96a0e7cd5905a441d1dbb8b92fa204a11a0e0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x24c53d76e1949bd8cba393103e46b7b7ad6d0bcb'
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
  source: '0xb4d96a0e7cd5905a441d1dbb8b92fa204a11a0e0'
  file: contracts/PreSale.sol
  line: 450
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb4d96a0e7cd5905a441d1dbb8b92fa204a11a0e0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb4d96a0e7cd5905a441d1dbb8b92fa204a11a0e0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb4d96a0e7cd5905a441d1dbb8b92fa204a11a0e0'
  file: contracts/PreSale.sol
  line: 219
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb4d96a0e7cd5905a441d1dbb8b92fa204a11a0e0'
  fn: signerWallet()(address)
  is: '0x7654222301a7efc63acfe67d59fb3ee89e3c5081'
  says: The signer it keeps in storage is 0x7654222301a7efc63acfe67d59fb3ee89e3c5081 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7654222301a7efc63acfe67d59fb3ee89e3c5081'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xb4d96a0e7cd5905a441d1dbb8b92fa204a11a0e0'
  file: 'contracts/Rounds.sol'
  line: 199
  has: 'if (block.timestamp >= dataRound.endTime) {'
  says: 'every purchase reverts unless its round is open'
  for: [what, justification, notes]
- id: shut-count
  call: '0xb4d96a0e7cd5905a441d1dbb8b92fa204a11a0e0'
  fn: 'getRoundCount()(uint32)'
  is: 1
  says: 'the number of rounds created'
  for: [what, evidence-2, notes]
- id: shut-flag
  call: '0xb4d96a0e7cd5905a441d1dbb8b92fa204a11a0e0'
  fn: 'rounds(uint32)(uint256,uint256,uint256)'
  args: [1]
  is: [1722864960, 1723728960, 12000000000000000]
  says: 'round 1, the last, ended in August 2024; each round starts after the one before ends'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xb4d96a0e7cd5905a441d1dbb8b92fa204a11a0e0'
  file: 'contracts/Rounds.sol'
  line: 97
  has: 'function createNewRound(uint256 startTime, uint256 endTime, uint256 price) external onlyOwner {'
  says: 'the owner can open a round'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xb4d96a0e7cd5905a441d1dbb8b92fa204a11a0e0'
  fn: 'owner()(address)'
  is: '0x24c53d76e1949bd8cba393103e46b7b7ad6d0bcb'
  says: 'the owner can open a round'
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0x24c53d76e1949bd8cba393103e46b7b7ad6d0bcb'
  is: empty
  says: 'the owner is an account without code'
  for: [notes]
- id: shut-owner-nonce
  nonce: '0x24c53d76e1949bd8cba393103e46b7b7ad6d0bcb'
  min: 1
  says: 'the owner has sent transactions'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyMessage (PreSale.sol:450) compares ECDSA.recover only with stored signerWallet (0x7654\u20265081, no code), no 1271 selector; owner-only changeSigner (line 219) replaces it."
  claims: "0b4bbb6013f8cd69a8454c05ca27be96612fa0ef2418e23f88cca5e93b734dff"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getRoundCount is 1 and round 1 ended 1723728960, so _verifyInRound reverts (Rounds.sol:199); createNewRound is onlyOwner, owner codeless"
  claims: "99e42fdb4e4596c651816f10b815675defcc7eb5d6962544f38dbe85e4ac86cc"
related: []
---

## What happens

PreSale checks the stored signer's ECDSA signature on every purchase, and its only sale round ended in August 2024. The owner can create a new round; then purchases fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0xb4d96a0e7cd5905a441d1dbb8b92fa204a11a0e0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and createNewRound](https://etherscan.io/address/0xb4d96a0e7cd5905a441d1dbb8b92fa204a11a0e0#code) change the signer and open a round; every purchase is shut at the block.
- The signer at the block is [0x7654…5081](https://etherscan.io/address/0x7654222301a7efc63acfe67d59fb3ee89e3c5081), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/PreSale.sol, line 449) recovers a signer on line 450 and tests it on line 450 against the signer it keeps in storage (signerWallet() returns 0x7654222301a7efc63acfe67d59fb3ee89e3c5081). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 219) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: round 1, the only one, ended at 1723728960, so _verifyInRound (Rounds.sol:199) reverts for every round. The owner, an account without code that has sent transactions, can open a round with createNewRound (Rounds.sol:97); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#589) states the shut signed path and how it reopens; migration notice and rating stand.
