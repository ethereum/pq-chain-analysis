---
id: dinobabies-dd2d733e-rotate-signer-before-migrating
format: 2
title: 'DinoBabies: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd2d733ef76c15c78b2187de1d0c85db3d4c7dbc'
  name: DinoBabies
  code: verified
  code_url: https://etherscan.io/address/0xdd2d733ef76c15c78b2187de1d0c85db3d4c7dbc#code
  copies: 2
  family: c6ad7a173f288e6651137382d744ee93
  upgradeable: 'no'
  admin: '0xc153819a5aa83d0b560cf248a20b8ff642063554'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdd2d733ef76c15c78b2187de1d0c85db3d4c7dbc'
  file: contracts/DinoBabies.sol
  line: 56
  has: address signer = _recoverWallet(_msgSender(), _num, _signature);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdd2d733ef76c15c78b2187de1d0c85db3d4c7dbc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdd2d733ef76c15c78b2187de1d0c85db3d4c7dbc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xdd2d733ef76c15c78b2187de1d0c85db3d4c7dbc'
  file: contracts/DinoBabies.sol
  line: 58
  has: require(signer == _verifier, "Unverified transaction");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xdd2d733ef76c15c78b2187de1d0c85db3d4c7dbc'
  file: contracts/DinoBabies.sol
  line: 156
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xdd2d733ef76c15c78b2187de1d0c85db3d4c7dbc'
  file: 'DinoBabies.sol'
  line: 47
  has: 'require(!publicMintPaused, "Minting paused");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xdd2d733ef76c15c78b2187de1d0c85db3d4c7dbc'
  fn: 'publicMintPaused()(bool)'
  is: true
  says: 'publicMintPaused at the block: mint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xdd2d733ef76c15c78b2187de1d0c85db3d4c7dbc'
  file: 'DinoBabies.sol'
  lines: [144, 145]
  has: 'function publicMintPause(bool _state) public onlyOwner { publicMintPaused = _state;'
  says: 'the owner can unpause it with publicMintPause'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xdd2d733ef76c15c78b2187de1d0c85db3d4c7dbc'
  fn: 'owner()(address)'
  is: '0xc153819a5aa83d0b560cf248a20b8ff642063554'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (publicMintPaused() read; DinoBabies.sol:47); the owner can reopen it with publicMintPause (line 144); recovery against the signer, no 1271 selector."
  claims: "2fc0711c179eee1662d64d5b42a6a1ca8884a7ef9ae26fac976e9a484ced17b2"
related: []
---

## What happens

DinoBabies's mint checks the stored signer's ECDSA signature, and at the block mint is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0xdd2d733ef76c15c78b2187de1d0c85db3d4c7dbc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifier](https://etherscan.io/address/0xdd2d733ef76c15c78b2187de1d0c85db3d4c7dbc#code) changes the signer; only the owner can call it.
- At the block the contract is paused; the owner can unpause it with [publicMintPause](https://etherscan.io/address/0xdd2d733ef76c15c78b2187de1d0c85db3d4c7dbc#code).

## Reviewer notes

### Mechanism

mint (contracts/DinoBabies.sol, line 44) recovers a signer on line 56 and tests it on line 58 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/DinoBabies.sol, line 156) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicMintPaused() is true at the block, so mint reverts (line 47). The owner, an account without code that has sent transactions, can unpause it with publicMintPause (line 144); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
