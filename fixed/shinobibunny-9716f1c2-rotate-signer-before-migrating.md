---
id: shinobibunny-9716f1c2-rotate-signer-before-migrating
format: 2
title: 'ShinobiBunny: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Both signed sales are off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9716f1c25d9192a09296982017f900e55721585e'
  name: ShinobiBunny
  code: verified
  code_url: https://etherscan.io/address/0x9716f1c25d9192a09296982017f900e55721585e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf2046406d6ccd578206e54207da9143954f75989'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9716f1c25d9192a09296982017f900e55721585e'
  file: contracts/ShinobiBunny.sol
  line: 100
  has: return msgHash.toEthSignedMessageHash().recover(signature) == _signerAddress;
  says: _validSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9716f1c25d9192a09296982017f900e55721585e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9716f1c25d9192a09296982017f900e55721585e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9716f1c25d9192a09296982017f900e55721585e'
  file: contracts/ShinobiBunny.sol
  line: 143
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xecb6ace953b7ed2784d3b4e3ca942c7e4c8faadb'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x9716f1c25d9192a09296982017f900e55721585e'
  file: 'ShinobiBunny.sol'
  line: 181
  has: 'require(diamondlistActive, ''DIAMONDLIST_NOT_ACTIVE'');'
  says: 'diamondlistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x9716f1c25d9192a09296982017f900e55721585e'
  fn: 'diamondlistActive()(bool)'
  is: false
  says: 'diamondlistActive at the block: diamondlistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x9716f1c25d9192a09296982017f900e55721585e'
  file: 'ShinobiBunny.sol'
  lines: [151, 152]
  has: 'function setDiamondlistActive(bool active) external onlyOwner { diamondlistActive = active;'
  says: 'the owner can turn one on with setDiamondlistActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x9716f1c25d9192a09296982017f900e55721585e'
  fn: 'owner()(address)'
  is: '0xf2046406d6ccd578206e54207da9143954f75989'
  says: 'the owner is an account with an EIP-7702 delegation'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0x9716f1c25d9192a09296982017f900e55721585e'
  file: 'ShinobiBunny.sol'
  line: 186
  has: 'require(whitelistActive, ''WHITELIST_NOT_ACTIVE'');'
  says: 'whitelistMint, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-1-flag
  call: '0x9716f1c25d9192a09296982017f900e55721585e'
  fn: 'whitelistActive()(bool)'
  is: false
  says: 'the switch whitelistMint needs is off at the block'
  for: [what, notes]
- id: shut-also-1-setter
  source: '0x9716f1c25d9192a09296982017f900e55721585e'
  file: 'ShinobiBunny.sol'
  lines: [147, 148]
  has: 'function setWhitelistActive(bool active) external onlyOwner { whitelistActive = active;'
  says: 'the owner can reopen whitelistMint'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: diamondlistMint is shut at the block (diamondlistActive() read; ShinobiBunny.sol:181); the owner can reopen it with setDiamondlistActive (line 151); recovery against the signer, no 1271 selector."
  claims: "1c81df552210b595ce082125d69d8b830ae3cd894fff2d43f4ebe9bc812eb4db"
related: []
---

## What happens

ShinobiBunny's diamondlistMint checks the stored signer's ECDSA signature, and at the block diamondlistMint is shut: the diamondlist and whitelist sales are off. The owner can turn one on; then a signer that takes real code breaks diamondlistMint. The signer can be replaced first.

## Evidence

- [_validSignature](https://etherscan.io/address/0x9716f1c25d9192a09296982017f900e55721585e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setDiamondlistActive](https://etherscan.io/address/0x9716f1c25d9192a09296982017f900e55721585e#code) change the signer and reopen diamondlistMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xecb6…aadb](https://etherscan.io/address/0xecb6ace953b7ed2784d3b4e3ca942c7e4c8faadb), an account without code.

## Reviewer notes

### Mechanism

_validSignature (contracts/ShinobiBunny.sol, line 98) recovers a signer on line 100 and tests it on line 100 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/ShinobiBunny.sol, line 143) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: diamondlistActive() and whitelistActive() are false, so diamondlistMint reverts at line 181 and whitelistMint at line 186. The owner, an account with an EIP-7702 delegation, can turn either on with setDiamondlistActive (line 151) or setWhitelistActive (line 147); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
