---
id: presale-fa978e22-rotate-signer-before-migrating
format: 2
title: 'PreSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No sale round exists at the block. If the owner opens one, a signer with real code breaks purchases.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa978e22ae9bd456b8a1637959e615f0b0009c69'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0xfa978e22ae9bd456b8a1637959e615f0b0009c69#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc75ed5af2a7da9a2e4d6653eaf2bc311f3f2d7be'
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
  source: '0xfa978e22ae9bd456b8a1637959e615f0b0009c69'
  file: contracts/PreSale.sol
  line: 465
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfa978e22ae9bd456b8a1637959e615f0b0009c69'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfa978e22ae9bd456b8a1637959e615f0b0009c69'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xfa978e22ae9bd456b8a1637959e615f0b0009c69'
  file: contracts/PreSale.sol
  line: 213
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfa978e22ae9bd456b8a1637959e615f0b0009c69'
  fn: signerWallet()(address)
  is: '0x1059ef575920befa6bb9929374ac46df3131c7c4'
  says: The signer it keeps in storage is 0x1059ef575920befa6bb9929374ac46df3131c7c4 at the block
  for:
  - action
  - evidence-3
  - justification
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
- id: shut-condition
  source: '0xfa978e22ae9bd456b8a1637959e615f0b0009c69'
  file: 'contracts/Rounds.sol'
  line: 216
  has: 'if (block.timestamp >= dataRound.endTime) {'
  says: 'every purchase reverts unless its round is open'
  for: [what, justification, notes]
- id: shut-count
  call: '0xfa978e22ae9bd456b8a1637959e615f0b0009c69'
  fn: 'getRoundCount()(uint32)'
  is: 0
  says: 'the number of rounds created'
  for: [what, evidence-2, notes]
- id: shut-flag
  call: '0xfa978e22ae9bd456b8a1637959e615f0b0009c69'
  fn: 'rounds(uint32)(uint256,uint256,uint256)'
  args: [1]
  is: [0, 0, 0]
  says: 'no round holds a time window'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xfa978e22ae9bd456b8a1637959e615f0b0009c69'
  file: 'contracts/Rounds.sol'
  line: 97
  has: 'function createNewRound(uint256 startTime, uint256 endTime, uint256 price) external onlyOwner {'
  says: 'the owner can open a round'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xfa978e22ae9bd456b8a1637959e615f0b0009c69'
  fn: 'owner()(address)'
  is: '0xc75ed5af2a7da9a2e4d6653eaf2bc311f3f2d7be'
  says: 'the owner can open a round'
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0xc75ed5af2a7da9a2e4d6653eaf2bc311f3f2d7be'
  is: contract
  says: 'the owner is a contract (a Safe)'
  for: [notes]
- id: shut-owner-threshold
  call: '0xc75ed5af2a7da9a2e4d6653eaf2bc311f3f2d7be'
  fn: 'getThreshold()(uint256)'
  is: 2
  says: 'the Safe needs two signatures'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyMessage (PreSale.sol:465) compares an ECDSA recovery with stored signerWallet (0x1059\u2026c7c4, no code), no 1271 selector in code, and owner-only changeSigner (line 213) replaces it"
  claims: "6e3b77df04a01fafa7d80fd54271e20465dd81929fbe58c15260934e261cec3e"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getRoundCount is 0 and rounds(1) is empty, so _verifyInRound reverts (Rounds.sol:216); createNewRound is onlyOwner, the owner a 2-threshold Safe"
  claims: "16f710be2c223fb2cf2ff09e4f7d15bd8dc5ce73b1d8004bd3699571b16467ab"
related: []
---

## What happens

PreSale checks the stored signer's ECDSA signature on every purchase, and no sale round has ever been created, so every purchase reverts. The owner can create a round; then purchases fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0xfa978e22ae9bd456b8a1637959e615f0b0009c69#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and createNewRound](https://etherscan.io/address/0xfa978e22ae9bd456b8a1637959e615f0b0009c69#code) change the signer and open a round; every purchase is shut at the block.
- The signer at the block is [0x1059…c7c4](https://etherscan.io/address/0x1059ef575920befa6bb9929374ac46df3131c7c4), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/PreSale.sol, line 464) recovers a signer on line 465 and tests it on line 465 against the signer it keeps in storage (signerWallet() returns 0x1059ef575920befa6bb9929374ac46df3131c7c4). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 213) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getRoundCount() is 0 and rounds(1) is empty, so _verifyInRound (Rounds.sol:216) reverts for every round. The owner, a two-of-n Safe, can open a round with createNewRound (Rounds.sol:97); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#589) states the shut signed path and how it reopens; migration notice and rating stand.
