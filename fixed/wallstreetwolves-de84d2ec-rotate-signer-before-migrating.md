---
id: wallstreetwolves-de84d2ec-rotate-signer-before-migrating
format: 2
title: 'WallStreetWolves: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is over. If a delegate reopens it, a signer with real code stops presale mints; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde84d2ecacff65a6789cd4480a0ce8230006fad4'
  name: WallStreetWolves
  code: verified
  code_url: https://etherscan.io/address/0xde84d2ecacff65a6789cd4480a0ce8230006fad4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf319e535e7d1c26fca6079ec0dce61cf6f135e6d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xde84d2ecacff65a6789cd4480a0ce8230006fad4'
  file: contracts/Verify.sol
  line: 15
  has: address signerCheck = getAddressSigner( _quantity.toString(), _signature );
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xde84d2ecacff65a6789cd4480a0ce8230006fad4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xde84d2ecacff65a6789cd4480a0ce8230006fad4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xde84d2ecacff65a6789cd4480a0ce8230006fad4'
  file: contracts/Verify.sol
  line: 16
  has: return signerCheck == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xde84d2ecacff65a6789cd4480a0ce8230006fad4'
  file: contracts/Verify.sol
  line: 28
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0xde84d2ecacff65a6789cd4480a0ce8230006fad4'
  file: 'contracts/WallStreetWolves.sol'
  line: 99
  has: '} else if (saleState == SaleState.presale) {'
  says: 'mint checks the signature only in the presale state'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-1
  call: '0xde84d2ecacff65a6789cd4480a0ce8230006fad4'
  fn: 'saleState()(uint8)'
  is: '3'
  says: 'saleState is 3, publicsale, at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reopen-setter
  source: '0xde84d2ecacff65a6789cd4480a0ce8230006fad4'
  file: 'contracts/WallStreetWolves.sol'
  line: 163
  has: 'function setSaleState(SaleState _newSaleState) external onlyDelegates {'
  says: 'A delegate can set the sale state'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: party
  call: '0xde84d2ecacff65a6789cd4480a0ce8230006fad4'
  fn: 'owner()(address)'
  is: '0xf319e535e7d1c26fca6079ec0dce61cf6f135e6d'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: party-code
  code: '0xf319e535e7d1c26fca6079ec0dce61cf6f135e6d'
  is: empty
  says: 'The account has no code'
  for:
  - evidence-3
  - notes
- id: party-nonce
  nonce: '0xf319e535e7d1c26fca6079ec0dce61cf6f135e6d'
  min: 31
  says: 'The account''s transaction count at the block'
  for:
  - notes
- id: delegate
  call: '0xde84d2ecacff65a6789cd4480a0ce8230006fad4'
  fn: 'isDelegate(address)(bool)'
  from: '0xf319e535e7d1c26fca6079ec0dce61cf6f135e6d'
  is: 'true'
  args:
  - '0xf319e535e7d1c26fca6079ec0dce61cf6f135e6d'
  says: 'The owner is a delegate'
  for:
  - what
  - evidence-2
  - notes
- id: enum
  source: '0xde84d2ecacff65a6789cd4480a0ce8230006fad4'
  file: 'contracts/WallStreetWolves.sol'
  line: 53
  has: 'publicsale'
  says: 'SaleState 3 is publicsale (paused, founders, presale, publicsale)'
  for:
  - evidence-3
  - notes
- id: verify-line
  source: '0xde84d2ecacff65a6789cd4480a0ce8230006fad4'
  file: 'contracts/WallStreetWolves.sol'
  line: 110
  has: 'require(verify(_quantity, _signature), "mint: Not on presale list.");'
  says: 'The presale branch checks the signature'
  for:
  - what
  - evidence-1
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
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: presale branch (WallStreetWolves.sol:99,110) inactive at publicsale; owner, a delegate without code, can setSaleState and setSigner"
  claims: "c927495e83cc79f3208be6274e805776f5aeb77061e0ea6b37542d0032208f49"
related: []
---

## What happens

WallStreetWolves' presale is dormant: the sale is in its public phase. A delegate can set the presale again; then presale mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0xde84d2ecacff65a6789cd4480a0ce8230006fad4#code) checks an ECDSA signature against the stored signer only in the presale state.
- [setSaleState and setSigner](https://etherscan.io/address/0xde84d2ecacff65a6789cd4480a0ce8230006fad4#code) reopen the presale and replace the signer; a delegate and the owner can call them.
- The sale is in its public phase; the owner, a delegate, is [0xf319…5e6d](https://etherscan.io/address/0xf319e535e7d1c26fca6079ec0dce61cf6f135e6d), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/Verify.sol, line 14) recovers a signer on line 15 and tests it on line 16 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Verify.sol, line 28) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleState is 3 (publicsale) and the signed branch (lines 99, 110) runs only in presale; the public branch has other allocation terms. The owner, a delegate and an account without code that has sent transactions, can set presale with setSaleState (line 163).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the public sale phase that shuts the presale and the delegates' setSaleState that reopens it; migration notice and rating stand.
