---
id: kangaroocountryclub-d0bafd85-rotate-signer-before-migrating
format: 2
title: 'KangarooCountryClub: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0bafd85da25724263943cf0204d5281f4fdb1e7'
  name: KangarooCountryClub
  code: verified
  code_url: https://etherscan.io/address/0xd0bafd85da25724263943cf0204d5281f4fdb1e7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8a20cbb5b958edbb0fe670f9c3039668bc018a3c'
value:
  usd: 938
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd0bafd85da25724263943cf0204d5281f4fdb1e7'
  file: KangarooCountryClub.sol
  line: 1449
  has: address sig = ecrecover(message, _v, _r, _s);
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd0bafd85da25724263943cf0204d5281f4fdb1e7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd0bafd85da25724263943cf0204d5281f4fdb1e7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd0bafd85da25724263943cf0204d5281f4fdb1e7'
  file: KangarooCountryClub.sol
  line: 1451
  has: require(signerAddress == sig, "Signature does not match");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd0bafd85da25724263943cf0204d5281f4fdb1e7'
  file: KangarooCountryClub.sol
  line: 1426
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd0bafd85da25724263943cf0204d5281f4fdb1e7'
  fn: signerAddress()(address)
  is: '0x8f51a63ceac3027934b59814789725b99ebac0ec'
  says: The signer it keeps in storage is 0x8f51a63ceac3027934b59814789725b99ebac0ec at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x8f51a63ceac3027934b59814789725b99ebac0ec'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xd0bafd85da25724263943cf0204d5281f4fdb1e7'
  file: 'KangarooCountryClub.sol'
  line: 1532
  has: 'require(presaleActive, "Presale is not live.");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xd0bafd85da25724263943cf0204d5281f4fdb1e7'
  fn: 'presaleActive()(bool)'
  is: false
  says: 'presaleActive at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xd0bafd85da25724263943cf0204d5281f4fdb1e7'
  file: 'KangarooCountryClub.sol'
  lines: [1658, 1659]
  has: 'function setPresaleActive(bool _active) public onlyOwner { presaleActive = _active;'
  says: 'the owner can turn it on with setPresaleActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xd0bafd85da25724263943cf0204d5281f4fdb1e7'
  fn: 'owner()(address)'
  is: '0x8a20cbb5b958edbb0fe670f9c3039668bc018a3c'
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
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (presaleActive() read; KangarooCountryClub.sol:1532); the owner can reopen it with setPresaleActive (line 1658); recovery against the signer, no 1271 selector."
  claims: "b50c128a136385b5b6691107715ae96a3f3b92be37376d7ffb869228debfde0c"
related: []
---

## What happens

KangarooCountryClub's presaleMint checks the stored signer's ECDSA signature, and at the block presaleMint is shut: presaleActive is off. The owner can turn it on; then a signer that takes real code breaks presaleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0xd0bafd85da25724263943cf0204d5281f4fdb1e7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setPresaleActive](https://etherscan.io/address/0xd0bafd85da25724263943cf0204d5281f4fdb1e7#code) change the signer and reopen presaleMint, which is shut at the block.
- The signer at the block is [0x8f51…c0ec](https://etherscan.io/address/0x8f51a63ceac3027934b59814789725b99ebac0ec), an account without code.

## Reviewer notes

### Mechanism

isValidAccessMessage (KangarooCountryClub.sol, line 1439) recovers a signer on line 1449 and tests it on line 1451 against the signer it keeps in storage (signerAddress() returns 0x8f51a63ceac3027934b59814789725b99ebac0ec). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (KangarooCountryClub.sol, line 1426) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleActive() is false at the block, so presaleMint reverts (line 1532). The owner, an account without code that has sent transactions, can turn it on with setPresaleActive (line 1658); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
