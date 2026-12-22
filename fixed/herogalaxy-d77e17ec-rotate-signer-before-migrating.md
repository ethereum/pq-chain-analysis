---
id: herogalaxy-d77e17ec-rotate-signer-before-migrating
format: 2
title: 'HeroGalaxy: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd77e17ecc3942b6e83f67c56999c5230c70a85a4'
  name: HeroGalaxy
  code: verified
  code_url: https://etherscan.io/address/0xd77e17ecc3942b6e83f67c56999c5230c70a85a4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x68e441d72ba9c0cc7d07117fc2f62dcbd09663e7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 86
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd77e17ecc3942b6e83f67c56999c5230c70a85a4'
  file: contracts/HeroGalaxy.sol
  line: 87
  has: return hash.toEthSignedMessageHash().recover(signature) == owner();
  says: verifyOwnerSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd77e17ecc3942b6e83f67c56999c5230c70a85a4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd77e17ecc3942b6e83f67c56999c5230c70a85a4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0xd77e17ecc3942b6e83f67c56999c5230c70a85a4'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd77e17ecc3942b6e83f67c56999c5230c70a85a4'
  fn: owner()(address)
  is: '0x68e441d72ba9c0cc7d07117fc2f62dcbd09663e7'
  says: Its owner is 0x68e441d72ba9c0cc7d07117fc2f62dcbd09663e7 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x68e441d72ba9c0cc7d07117fc2f62dcbd09663e7'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xd77e17ecc3942b6e83f67c56999c5230c70a85a4'
  file: 'HeroGalaxy.sol'
  line: 104
  has: 'require(presaleActive, "Presale is not active");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xd77e17ecc3942b6e83f67c56999c5230c70a85a4'
  fn: 'presaleActive()(bool)'
  is: false
  says: 'presaleActive at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xd77e17ecc3942b6e83f67c56999c5230c70a85a4'
  file: 'HeroGalaxy.sol'
  lines: [69, 70]
  has: 'function setPresaleActive(bool _active) external onlyOwner { presaleActive = _active;'
  says: 'the owner can turn it on with setPresaleActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xd77e17ecc3942b6e83f67c56999c5230c70a85a4'
  fn: 'owner()(address)'
  is: '0x68e441d72ba9c0cc7d07117fc2f62dcbd09663e7'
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
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (presaleActive() read; HeroGalaxy.sol:104); the owner can reopen it with setPresaleActive (line 69); recovery against the signer, no 1271 selector."
  claims: "4edf56bf6ab7b6e6294f444b0c812ce905de4649aa4b604b647dfd89830d95f0"
related: []
---

## What happens

HeroGalaxy's presaleMint checks its owner's ECDSA signature, and at the block presaleMint is shut: presaleActive is off. The owner can turn it on; then a signer that takes real code breaks presaleMint. EIP-7702 delegations still work. Ownership can move first.

## Evidence

- [verifyOwnerSignature](https://etherscan.io/address/0xd77e17ecc3942b6e83f67c56999c5230c70a85a4#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and setPresaleActive](https://etherscan.io/address/0xd77e17ecc3942b6e83f67c56999c5230c70a85a4#code) change the signer and reopen presaleMint, which is shut at the block.
- The signer at the block is [0x68e4…63e7](https://etherscan.io/address/0x68e441d72ba9c0cc7d07117fc2f62dcbd09663e7), an account without code.

## Reviewer notes

### Mechanism

verifyOwnerSignature (contracts/HeroGalaxy.sol, line 82) recovers a signer on line 87 and tests it on line 87 against its owner (owner() returns 0x68e441d72ba9c0cc7d07117fc2f62dcbd09663e7). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleActive() is false at the block, so presaleMint reverts (line 104). The owner, an account without code that has sent transactions, can turn it on with setPresaleActive (line 69); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
