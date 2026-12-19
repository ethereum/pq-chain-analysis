---
id: nexttrialrunorientation-d5e0cfe9-rotate-signer-before-migrating
format: 2
title: 'NextTrialRunOrientation: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The giveaway window has closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5e0cfe9aa48bd48e7004fef98268f1328ea2c42'
  name: NextTrialRunOrientation
  code: verified
  code_url: https://etherscan.io/address/0xd5e0cfe9aa48bd48e7004fef98268f1328ea2c42#code
  copies: 1
  upgradeable: 'no'
  admin: '0x38e352cdb93f823728641dca793b9b1e3bd4a779'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd5e0cfe9aa48bd48e7004fef98268f1328ea2c42'
  file: contracts/NextTrialRunOrientation.sol
  line: 236
  has: address signer = ecrecover(digest, _vSig, _rSig, _sSig);
  says: mintByGiveaway recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd5e0cfe9aa48bd48e7004fef98268f1328ea2c42'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd5e0cfe9aa48bd48e7004fef98268f1328ea2c42'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd5e0cfe9aa48bd48e7004fef98268f1328ea2c42'
  file: contracts/NextTrialRunOrientation.sol
  line: 237
  has: require(signer == owner(), "The signature is not from us, please check again");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xd5e0cfe9aa48bd48e7004fef98268f1328ea2c42'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd5e0cfe9aa48bd48e7004fef98268f1328ea2c42'
  fn: owner()(address)
  is: '0x38e352cdb93f823728641dca793b9b1e3bd4a779'
  says: Its owner is 0x38e352cdb93f823728641dca793b9b1e3bd4a779 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x38e352cdb93f823728641dca793b9b1e3bd4a779'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xd5e0cfe9aa48bd48e7004fef98268f1328ea2c42'
  file: 'NextTrialRunOrientation.sol'
  lines: [135, 138]
  has: 'require( block.timestamp < openingHours, "Store is closed for giveaway mints" );'
  says: 'mintByGiveaway reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xd5e0cfe9aa48bd48e7004fef98268f1328ea2c42'
  fn: 'openingHours()(uint256)'
  is: 1650686400
  says: 'openingHours at the block: mintByGiveaway is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xd5e0cfe9aa48bd48e7004fef98268f1328ea2c42'
  file: 'NextTrialRunOrientation.sol'
  lines: [196, 197]
  has: 'function setOpeningHours(uint256 _openingHours) external onlyOwner { openingHours = _openingHours;'
  says: 'the owner can move the opening hours with setOpeningHours'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xd5e0cfe9aa48bd48e7004fef98268f1328ea2c42'
  fn: 'owner()(address)'
  is: '0x38e352cdb93f823728641dca793b9b1e3bd4a779'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintByGiveaway accepts only ecrecover == owner() (lines 236-237); no 1271 selector; owner 0x38e3\u2026a779 has no code; transferOwnership can replace it."
  claims: "02a3f5aacb54048876a477f2d72300d8701ec721a7b6247643370e53e478e977"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintByGiveaway is shut at the block (openingHours() read; NextTrialRunOrientation.sol:135); the owner can reopen it with setOpeningHours (line 196); recovery against the signer, no 1271 selector."
  claims: "8e1337b1121def34830bc8cf6b223756910be3c35cb2f0d206edf20747d8e2f6"
related: []
---

## What happens

NextTrialRunOrientation's mintByGiveaway checks its owner's ECDSA signature and is shut at the block: the giveaway window closed in April 2022. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [mintByGiveaway](https://etherscan.io/address/0xd5e0cfe9aa48bd48e7004fef98268f1328ea2c42#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and setOpeningHours](https://etherscan.io/address/0xd5e0cfe9aa48bd48e7004fef98268f1328ea2c42#code) change the signer and reopen mintByGiveaway, which is shut at the block.
- The signer at the block is [0x38e3…a779](https://etherscan.io/address/0x38e352cdb93f823728641dca793b9b1e3bd4a779), an account without code.

## Reviewer notes

### Mechanism

mintByGiveaway (contracts/NextTrialRunOrientation.sol, line 221) recovers a signer on line 236 and tests it on line 237 against its owner (owner() returns 0x38e352cdb93f823728641dca793b9b1e3bd4a779). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: openingHours() is 1650686400 (April 2022), so the whenGiveawayOpened modifier on mintByGiveaway reverts at line 135. The owner, an account without code that has sent transactions, can move it with setOpeningHours (line 196); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
