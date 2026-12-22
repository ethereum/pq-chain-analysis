---
id: nexttrialrunposterminter-319df18f-rotate-signer-before-migrating
format: 2
title: 'NextTrialRunPosterMinter: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: The giveaway window has ended. If the owner sets a new opening time, a signer with real code breaks giveaway mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x319df18f196b498d929f12da0e7c340ccf19c5d5'
  name: NextTrialRunPosterMinter
  code: verified
  code_url: https://etherscan.io/address/0x319df18f196b498d929f12da0e7c340ccf19c5d5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5991cfa891e0b5664bdf2cb239f9afc8cfb52fa9'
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
  source: '0x319df18f196b498d929f12da0e7c340ccf19c5d5'
  file: contracts/NextTrialRunPosterMinter.sol
  line: 106
  has: address signer = ecrecover(digest, _vSig, _rSig, _sSig);
  says: mintByGiveaway recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x319df18f196b498d929f12da0e7c340ccf19c5d5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x319df18f196b498d929f12da0e7c340ccf19c5d5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x319df18f196b498d929f12da0e7c340ccf19c5d5'
  file: contracts/NextTrialRunPosterMinter.sol
  line: 107
  has: require(signer == owner(), "The signature is not from us, please check again");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x319df18f196b498d929f12da0e7c340ccf19c5d5'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x319df18f196b498d929f12da0e7c340ccf19c5d5'
  fn: owner()(address)
  is: '0x5991cfa891e0b5664bdf2cb239f9afc8cfb52fa9'
  says: Its owner is 0x5991cfa891e0b5664bdf2cb239f9afc8cfb52fa9 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5991cfa891e0b5664bdf2cb239f9afc8cfb52fa9'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x319df18f196b498d929f12da0e7c340ccf19c5d5'
  file: 'contracts/NextTrialRunPosterMinter.sol'
  lines:
  - 70
  - 73
  has: 'block.timestamp < giveawayOpeningHours + operationSeconds,'
  says: 'mintByGiveaway, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x319df18f196b498d929f12da0e7c340ccf19c5d5'
  fn: 'giveawayOpeningHours()(uint256)'
  is: 1652270400
  says: 'At the block giveawayOpeningHours() is 1652270400, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x319df18f196b498d929f12da0e7c340ccf19c5d5'
  file: 'contracts/NextTrialRunPosterMinter.sol'
  lines:
  - 82
  - 83
  has: 'function setGiveawayOpeningHours(uint256 _giveawayOpeningHours) external onlyOwner {'
  says: 'The owner can set a new opening time with setGiveawayOpeningHours'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x319df18f196b498d929f12da0e7c340ccf19c5d5'
  fn: 'owner()(address)'
  is: '0x5991cfa891e0b5664bdf2cb239f9afc8cfb52fa9'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintByGiveaway checks ecrecover against owner() (lines 106-107) and has no 1271 path; owner 0x5991\u20262fa9 has no code; the Ownable transferOwnership changes the signer."
  claims: "2b52f8ba02a3228b020186dfb54bdd17b88b32cb686cecc7705bd8313edfe664"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('block.timestamp < giveawayOpeningHours + operationSeconds,') that fails at the block ( fn: 'giveawayOpeningHours()(uint256)'  is: 1652270400 ); the owner, an account without code, can reopen it ('function setGiveawayOpeningHours(uint256 _giveawayOpeningHours) external onlyOwner). Every claim is backed by a check that passed on the node."
  claims: "750d510f959e01423fd9247d15739021b11070bc9c0bfd28af248a8777ee5f33"
related: []
---

## What happens

NextTrialRunPosterMinter checks the signer's ECDSA signature for giveaway mints, but the four-day giveaway window ended in May 2022. The owner can set a new opening time; then a signer that takes real code breaks giveaway mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintByGiveaway](https://etherscan.io/address/0x319df18f196b498d929f12da0e7c340ccf19c5d5#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and setGiveawayOpeningHours](https://etherscan.io/address/0x319df18f196b498d929f12da0e7c340ccf19c5d5#code) change the signer and set a new giveaway opening time; the window ended in May 2022; only the owner can call them.
- The signer at the block is [0x5991…2fa9](https://etherscan.io/address/0x5991cfa891e0b5664bdf2cb239f9afc8cfb52fa9), an account without code.

## Reviewer notes

### Mechanism

mintByGiveaway (contracts/NextTrialRunPosterMinter.sol, line 88) recovers a signer on line 106 and tests it on line 107 against its owner (owner() returns 0x5991cfa891e0b5664bdf2cb239f9afc8cfb52fa9). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: giveawayOpeningHours() is 1652270400, a time in May 2022, so mintByGiveaway, the signed entry, reverts at lines 70-73. The owner, an account without code that has sent transactions, can set a new opening time with setGiveawayOpeningHours (line 82); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
