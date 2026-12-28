---
id: freshfools-40abc0be-fixed-signer
format: 2
title: 'FreshFools: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40abc0be46decb904464c97ce0d804a839c70d60'
  name: FreshFools
  code: verified
  code_url: https://etherscan.io/address/0x40abc0be46decb904464c97ce0d804a839c70d60#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4c38ad66cc2dc4a9fd91bc13eb60e7fb1557e5b8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 198
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x40abc0be46decb904464c97ce0d804a839c70d60'
  file: contracts/FF.sol
  line: 96
  has: ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), signature) ==
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x40abc0be46decb904464c97ce0d804a839c70d60'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x40abc0be46decb904464c97ce0d804a839c70d60'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x40abc0be46decb904464c97ce0d804a839c70d60'
  file: contracts/FF.sol
  line: 53
  has: _defender = defender;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xcadfe631d1bc9485714dd7babfad0a1a60684acf'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x40abc0be46decb904464c97ce0d804a839c70d60'
  file: 'FF.sol'
  line: 86
  has: 'require(!publicMintPaused, "Mint is paused");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x40abc0be46decb904464c97ce0d804a839c70d60'
  fn: 'publicMintPaused()(bool)'
  is: true
  says: 'publicMintPaused at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x40abc0be46decb904464c97ce0d804a839c70d60'
  file: 'FF.sol'
  lines: [140, 141]
  has: 'function setPaused() external onlyOwner { publicMintPaused = !publicMintPaused;'
  says: 'the owner can unpause it with setPaused'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x40abc0be46decb904464c97ce0d804a839c70d60'
  fn: 'owner()(address)'
  is: '0x4c38ad66cc2dc4a9fd91bc13eb60e7fb1557e5b8'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: "who-sends"
  source: "0x40abc0be46decb904464c97ce0d804a839c70d60"
  file: "contracts/FF.sol"
  line: 113
  has: "_safeMint(msg.sender, amount);"
  says: "mint acts for its sender: minters send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (publicMintPaused() read; FF.sol:86); the owner can reopen it with setPaused (line 140); recovery against the signer, no 1271 selector."
  claims: "e16e19de9fdd663d3a8b9303866b96b2be30934f5068edbe3fbc2e2bd02dfd8d"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "e6c467f1e63ff1d43c8a4345de2bb72734f9dff5f60ab4ae86c165ddd138ef4c"
related: []
---

## What happens

FreshFools's mint checks the ECDSA signature of a signer fixed at deployment, and at the block mint is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks mint. Minters cannot make it vouch. The signer is fixed, so that needs a new contract.

## Evidence

- [mint](https://etherscan.io/address/0x40abc0be46decb904464c97ce0d804a839c70d60#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block the contract is paused; the owner can unpause it with [setPaused](https://etherscan.io/address/0x40abc0be46decb904464c97ce0d804a839c70d60#code).
- The address recovered in its latest signature check on record is [0xcadf…4acf](https://etherscan.io/address/0xcadfe631d1bc9485714dd7babfad0a1a60684acf), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/FF.sol, line 85) recovers a signer on line 96 and tests it on line 96 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _defender is written on line 53 of contracts/FF.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicMintPaused() is true at the block, so mint reverts (line 86). The owner, an account without code that has sent transactions, can unpause it with setPaused (line 140); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
