---
id: gemma-c7d84b7d-fixed-signer
format: 2
title: 'Gemma: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window has closed at the block. If the owner reopens it, a signer with real code breaks it for good.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7d84b7d4a04abcb9ade97b8af212423f51d2aea'
  name: Gemma
  code: verified
  code_url: https://etherscan.io/address/0xc7d84b7d4a04abcb9ade97b8af212423f51d2aea#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3b4927ea92c2f95288b07c47a9c547102b4e1a8e'
value:
  usd: 87
  basis: held
activity:
  txs_90d: 109
impact: liveness
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xc7d84b7d4a04abcb9ade97b8af212423f51d2aea'
  file: contracts/gemma.sol
  line: 127
  has: address signer = recover(hash, pass);
  says: validateTicket recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc7d84b7d4a04abcb9ade97b8af212423f51d2aea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc7d84b7d4a04abcb9ade97b8af212423f51d2aea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc7d84b7d4a04abcb9ade97b8af212423f51d2aea'
  file: contracts/gemma.sol
  line: 128
  has: if (signer != presaleSigner) {
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xc7d84b7d4a04abcb9ade97b8af212423f51d2aea'
  file: contracts/gemma.sol
  line: 71
  has: presaleSigner = _presaleSigner;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xb0166616cff74f6a78ba94e0feeab994f366fa8b'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xc7d84b7d4a04abcb9ade97b8af212423f51d2aea'
  file: 'gemma.sol'
  lines: [79, 80]
  has: 'if ( startPresaleDate <= block.timestamp && startMintDate > block.timestamp'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xc7d84b7d4a04abcb9ade97b8af212423f51d2aea'
  fn: 'startMintDate()(uint256)'
  is: 1642032000
  says: 'startMintDate at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xc7d84b7d4a04abcb9ade97b8af212423f51d2aea'
  file: 'gemma.sol'
  lines: [147, 148]
  has: 'function setStartMintDate(uint256 _startMintDate) external onlyOwner { startMintDate = _startMintDate;'
  says: 'the owner can set a later mint date with setStartMintDate'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xc7d84b7d4a04abcb9ade97b8af212423f51d2aea'
  fn: 'owner()(address)'
  is: '0x3b4927ea92c2f95288b07c47a9c547102b4e1a8e'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (startMintDate() read; gemma.sol:79); the owner can reopen it with setStartMintDate (line 147); recovery against the signer, no 1271 selector."
  claims: "6777921e322c48b29d40948d35e3b6b069ebe72fa240354dd52f04aa751aaf3e"
related: []
---

## What happens

Gemma's mint checks the ECDSA signature of a signer fixed at deployment and is shut at the block: the presale window, the only time the pass is checked, closed in January 2022. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [validateTicket](https://etherscan.io/address/0xc7d84b7d4a04abcb9ade97b8af212423f51d2aea#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block mint is shut; the owner can reopen it with [setStartMintDate](https://etherscan.io/address/0xc7d84b7d4a04abcb9ade97b8af212423f51d2aea#code).
- The address recovered in its latest signature check on record is [0xb016…fa8b](https://etherscan.io/address/0xb0166616cff74f6a78ba94e0feeab994f366fa8b), an account without code.

## Reviewer notes

### Mechanism

validateTicket (contracts/gemma.sol, line 125) recovers a signer on line 127 and tests it on line 128 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. presaleSigner is written on line 71 of contracts/gemma.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: startMintDate() is 1642032000 (January 2022), so mint skips the signed presale branch at line 79. The owner, an account without code that has sent transactions, can set a later date with setStartMintDate (line 147); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
