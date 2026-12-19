---
id: nofuntoads-d0c540d0-rotate-signer-before-migrating
format: 2
title: 'NoFunToads: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale is off. If the owner turns it on, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0c540d08bf79a7b265ebb08b00c7fed45af1171'
  name: NoFunToads
  code: verified
  code_url: https://etherscan.io/address/0xd0c540d08bf79a7b265ebb08b00c7fed45af1171#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7c2661b16dc816538ecd5bcbc30d518e5aa1f68f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setPublicSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd0c540d08bf79a7b265ebb08b00c7fed45af1171'
  file: NoFunToads.sol
  line: 1146
  has: verifyHash(v, r, s, nonce) == publicSigner,
  says: preMintToad recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd0c540d08bf79a7b265ebb08b00c7fed45af1171'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd0c540d08bf79a7b265ebb08b00c7fed45af1171'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd0c540d08bf79a7b265ebb08b00c7fed45af1171'
  file: NoFunToads.sol
  line: 1121
  has: function setPublicSigner
  says: setPublicSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd0c540d08bf79a7b265ebb08b00c7fed45af1171'
  fn: publicSigner()(address)
  is: '0xcacc5a38c1358270f41ae64be39448ee5727638b'
  says: The signer it keeps in storage is 0xcacc5a38c1358270f41ae64be39448ee5727638b at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xcacc5a38c1358270f41ae64be39448ee5727638b'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xd0c540d08bf79a7b265ebb08b00c7fed45af1171'
  file: 'NoFunToads.sol'
  line: 1132
  has: 'require(hasPresaleStarted, "Presale is not active.");'
  says: 'preMintToad, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xd0c540d08bf79a7b265ebb08b00c7fed45af1171'
  fn: 'hasPresaleStarted()(bool)'
  is: false
  says: 'At the block hasPresaleStarted() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xd0c540d08bf79a7b265ebb08b00c7fed45af1171'
  file: 'NoFunToads.sol'
  lines:
  - 1125
  - 1126
  has: 'function flipPresaleState() external onlyOwner {'
  says: 'The owner can turn it on with flipPresaleState'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xd0c540d08bf79a7b265ebb08b00c7fed45af1171'
  fn: 'owner()(address)'
  is: '0x7c2661b16dc816538ecd5bcbc30d518e5aa1f68f'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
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
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(hasPresaleStarted, \"Presale is not active.\");') that fails at the block ( fn: 'hasPresaleStarted()(bool)'  is: false ); the owner, an account without code, can reopen it ('function flipPresaleState() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "9fdda149e45c5c98f3f80f243d17a1d30b5cc973f552fd52427a77501a0acc27"
related: []
---

## What happens

NoFunToads checks the signer's ECDSA signature for presale mints, but the presale is off. The owner can turn it on; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [preMintToad](https://etherscan.io/address/0xd0c540d08bf79a7b265ebb08b00c7fed45af1171#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setPublicSigner and flipPresaleState](https://etherscan.io/address/0xd0c540d08bf79a7b265ebb08b00c7fed45af1171#code) change the signer and turn the presale on, which is off; only the owner can call them.
- The signer at the block is [0xcacc…638b](https://etherscan.io/address/0xcacc5a38c1358270f41ae64be39448ee5727638b), an account without code.

## Reviewer notes

### Mechanism

preMintToad (NoFunToads.sol, line 1129) recovers a signer on line 1146 and tests it on line 1146 against the signer it keeps in storage (publicSigner() returns 0xcacc5a38c1358270f41ae64be39448ee5727638b). Neither isValidSignature selector is in the code, so that account is never asked. setPublicSigner (NoFunToads.sol, line 1121) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: hasPresaleStarted() is false, so preMintToad, the signed entry, reverts at line 1132. The owner, an account without code that has sent transactions, can turn it on with flipPresaleState (line 1125); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
