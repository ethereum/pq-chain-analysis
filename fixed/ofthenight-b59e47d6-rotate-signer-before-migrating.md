---
id: ofthenight-b59e47d6-rotate-signer-before-migrating
format: 2
title: 'OfTheNight: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is over. If the owner reopens it, a signer with real code breaks presale mints; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb59e47d6a954c7bf4cda12b0978f2462be6d945f'
  name: OfTheNight
  code: verified
  code_url: https://etherscan.io/address/0xb59e47d6a954c7bf4cda12b0978f2462be6d945f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc4427af4ded213ee2f949180b510e98a1b4632e2'
value:
  usd: 1011
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb59e47d6a954c7bf4cda12b0978f2462be6d945f'
  file: contracts/OfTheNight.sol
  line: 180
  has: return signedHash.recover(signature) == signer;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb59e47d6a954c7bf4cda12b0978f2462be6d945f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb59e47d6a954c7bf4cda12b0978f2462be6d945f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb59e47d6a954c7bf4cda12b0978f2462be6d945f'
  file: contracts/OfTheNight.sol
  line: 251
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xc4427af4ded213ee2f949180b510e98a1b4632e2'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-condition
  source: '0xb59e47d6a954c7bf4cda12b0978f2462be6d945f'
  file: 'contracts/OfTheNight.sol'
  line: 99
  has: 'require(saleState == SaleState.PRESALE, "SALE_INACTIVE");'
  says: 'mintOnePresale, a caller of _verify, runs only in the presale state'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: presale-condition-2
  source: '0xb59e47d6a954c7bf4cda12b0978f2462be6d945f'
  file: 'contracts/OfTheNight.sol'
  line: 129
  has: 'require(saleState == SaleState.PRESALE, "SALE_INACTIVE");'
  says: 'mintPresale, the other caller of _verify, runs only in the presale state'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-names
  source: '0xb59e47d6a954c7bf4cda12b0978f2462be6d945f'
  file: 'contracts/OfTheNight.sol'
  lines:
  - 51
  - 55
  has: 'enum SaleState { CLOSED, PRESALE, OPEN }'
  says: 'State 1 is PRESALE and state 2 is OPEN'
  for:
  - what
  - evidence-3
  - notes
- id: state-open
  call: '0xb59e47d6a954c7bf4cda12b0978f2462be6d945f'
  fn: 'getSaleState()(uint8)'
  is: '2'
  says: 'The sale state is 2, OPEN, so the presale is over at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: state-setter
  source: '0xb59e47d6a954c7bf4cda12b0978f2462be6d945f'
  file: 'contracts/OfTheNight.sol'
  lines:
  - 219
  - 220
  has: 'function setSaleState(uint8 _state) public onlyOwner { saleState = SaleState(_state);'
  says: 'The owner can set the presale state again'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xb59e47d6a954c7bf4cda12b0978f2462be6d945f'
  fn: 'owner()(address)'
  is: '0xc4427af4ded213ee2f949180b510e98a1b4632e2'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xc4427af4ded213ee2f949180b510e98a1b4632e2'
  is: 'empty'
  says: 'The owner is an account without code'
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xc4427af4ded213ee2f949180b510e98a1b4632e2'
  min: 1
  says: 'The owner has sent transactions'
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verify (OfTheNight.sol:180) checks stored signer, no 1271; both presale mints need PRESALE, state is OPEN; owner EOA can setSaleState and setSigner"
  claims: "7504bc2321062465bc1f3862891fbd4d14da70947415b67b274fc7b70582162e"
related: []
---

## What happens

OfTheNight's presale mints, its only signed functions, are shut: the sale state is OPEN. The owner can set it back to PRESALE; then presale mints need the stored signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mintOnePresale and mintPresale](https://etherscan.io/address/0xb59e47d6a954c7bf4cda12b0978f2462be6d945f#code) run only in the PRESALE state and check an ECDSA signature against the stored signer.
- [setSigner and setSaleState](https://etherscan.io/address/0xb59e47d6a954c7bf4cda12b0978f2462be6d945f#code) replace the signer and reopen the presale; only the owner can call them.
- The sale state is OPEN; the owner is [0xc442…32e2](https://etherscan.io/address/0xc4427af4ded213ee2f949180b510e98a1b4632e2), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/OfTheNight.sol, line 173) recovers a signer on line 180 and tests it on line 180 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/OfTheNight.sol, line 251) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getSaleState() is 2 (OPEN) and both presale mints need PRESALE (lines 99, 129); the public mint is unsigned, on its own price and wallet limit. The owner, an account without code that has sent transactions, can set PRESALE again with setSaleState (line 219); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the presale state that has moved on to OPEN and the owner's setSaleState that reopens it; migration notice and rating stand.
