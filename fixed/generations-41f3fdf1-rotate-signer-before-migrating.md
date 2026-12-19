---
id: generations-41f3fdf1-rotate-signer-before-migrating
format: 2
title: 'Generations: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The private sale is off; the owner can reopen it with flipPrivateSaleStatus before a signer takes code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41f3fdf1e752d9554f572b8ddc388d9be6a1cd0c'
  name: Generations
  code: verified
  code_url: https://etherscan.io/address/0x41f3fdf1e752d9554f572b8ddc388d9be6a1cd0c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x510e7a2a607dbb41264aac3175bded4b32a7ef38'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x41f3fdf1e752d9554f572b8ddc388d9be6a1cd0c'
  file: contracts/Generations.sol
  line: 350
  has: return _recoverSigner(message, signature) == owner();
  says: _checkSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x41f3fdf1e752d9554f572b8ddc388d9be6a1cd0c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x41f3fdf1e752d9554f572b8ddc388d9be6a1cd0c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x41f3fdf1e752d9554f572b8ddc388d9be6a1cd0c'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x41f3fdf1e752d9554f572b8ddc388d9be6a1cd0c'
  fn: owner()(address)
  is: '0x510e7a2a607dbb41264aac3175bded4b32a7ef38'
  says: Its owner is 0x510e7a2a607dbb41264aac3175bded4b32a7ef38 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x510e7a2a607dbb41264aac3175bded4b32a7ef38'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-condition
  source: '0x41f3fdf1e752d9554f572b8ddc388d9be6a1cd0c'
  file: 'contracts/Generations.sol'
  line: 279
  has: 'require(_isPrivateSaleActive, "Generations: private sale is not active");'
  says: 'mintPresale, the signed entry, requires the private sale active'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: presale-closed
  call: '0x41f3fdf1e752d9554f572b8ddc388d9be6a1cd0c'
  fn: 'getPrivateSaleStatus()(bool)'
  is: 'False'
  says: 'The private sale is off at the block'
  for:
  - what
  - evidence-3
  - notes
- id: presale-setter
  source: '0x41f3fdf1e752d9554f572b8ddc388d9be6a1cd0c'
  file: 'contracts/Generations.sol'
  lines:
  - 190
  - 192
  has: 'function flipPrivateSaleStatus() external onlyOwner {'
  says: 'The owner can reopen the private sale'
  for:
  - what
  - action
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief checks hold: mintPresale needs private sale, off; owner signs and is live (no code, nonce 92 on node), can flipPrivateSaleStatus and transferOwnership"
  claims: "fb96d1a76aab5990df0281582d0a2119f44bbc671a136cd61769041e843ada40"
related: []
---

## What happens

Generations checks an ECDSA signature in _checkSignature and accepts only its owner. mintPresale, the only signed entry, needs the private sale active; it is off, and so is the public sale. The owner can turn it back on and replace the owner first.

## Evidence

- [_checkSignature](https://etherscan.io/address/0x41f3fdf1e752d9554f572b8ddc388d9be6a1cd0c#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [flipPrivateSaleStatus and transferOwnership](https://etherscan.io/address/0x41f3fdf1e752d9554f572b8ddc388d9be6a1cd0c#code) reopen the private sale and replace the owner; only the owner can call them.
- The private sale is off; the owner is [0x510e…ef38](https://etherscan.io/address/0x510e7a2a607dbb41264aac3175bded4b32a7ef38), an account without code.

## Reviewer notes

### Mechanism

_checkSignature (contracts/Generations.sol, line 349) recovers a signer on line 350 and tests it on line 350 against its owner (owner() returns 0x510e7a2a607dbb41264aac3175bded4b32a7ef38). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getPrivateSaleStatus() is false and mintPresale (line 279) needs it true. The owner, an account without code that has sent transactions, can reopen it with flipPrivateSaleStatus (line 190); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states private sale off and owner can reopen and how it reopens; migration notice and rating stand.
