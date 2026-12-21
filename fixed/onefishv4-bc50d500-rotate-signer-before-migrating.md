---
id: onefishv4-bc50d500-rotate-signer-before-migrating
format: 2
title: 'OneFishV4: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Minting is closed. If the owner opens it, a signer with real code breaks signed fish mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc50d500a6170a7dfd108e1b908a2c94611bc828'
  name: OneFishV4
  code: verified
  code_url: https://etherscan.io/address/0xbc50d500a6170a7dfd108e1b908a2c94611bc828#code
  copies: 1
  upgradeable: 'no'
  admin: '0x851c1eb32af2cec815e52c5b50f3afcc4cc1a177'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Replace the signer with setCatchSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbc50d500a6170a7dfd108e1b908a2c94611bc828'
  file: contracts/OneFishV4.sol
  line: 357
  has: if (ECDSA.recover(catchDigest(player, tokenId, nonce, deadline), signature) != catchSigner) revert InvalidCatc
  says: _useCatchProof recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbc50d500a6170a7dfd108e1b908a2c94611bc828'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbc50d500a6170a7dfd108e1b908a2c94611bc828'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbc50d500a6170a7dfd108e1b908a2c94611bc828'
  file: contracts/OneFishV4.sol
  line: 100
  has: function setCatchSigner
  says: setCatchSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbc50d500a6170a7dfd108e1b908a2c94611bc828'
  fn: catchSigner()(address)
  is: '0x851c1eb32af2cec815e52c5b50f3afcc4cc1a177'
  says: The signer it keeps in storage is 0x851c1eb32af2cec815e52c5b50f3afcc4cc1a177 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x851c1eb32af2cec815e52c5b50f3afcc4cc1a177'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xbc50d500a6170a7dfd108e1b908a2c94611bc828'
  file: 'contracts/OneFishV4.sol'
  line: 149
  has: 'if (!mintOpen) revert MintClosed();'
  says: 'mintFish, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xbc50d500a6170a7dfd108e1b908a2c94611bc828'
  fn: 'mintOpen()(bool)'
  is: false
  says: 'At the block mintOpen() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xbc50d500a6170a7dfd108e1b908a2c94611bc828'
  file: 'contracts/OneFishV4.sol'
  lines:
  - 125
  - 126
  has: 'function openMint() external onlyOwner {'
  says: 'The owner can open it with openMint'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xbc50d500a6170a7dfd108e1b908a2c94611bc828'
  fn: 'owner()(address)'
  is: '0x851c1eb32af2cec815e52c5b50f3afcc4cc1a177'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if (!mintOpen) revert MintClosed();') that fails at the block ( fn: 'mintOpen()(bool)'  is: false ); the owner, an account without code, can reopen it ('function openMint() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "ba5c937e43fc8010329a07e6ba7d25a011957c46ff2d9f10aab3abc74a91ce60"
related: []
---

## What happens

OneFishV4 checks the signer's ECDSA signature for signed fish mints, but minting is closed. The owner can open it; then a signer that takes real code breaks signed fish mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_useCatchProof](https://etherscan.io/address/0xbc50d500a6170a7dfd108e1b908a2c94611bc828#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setCatchSigner and openMint](https://etherscan.io/address/0xbc50d500a6170a7dfd108e1b908a2c94611bc828#code) change the signer and open minting, which is closed; only the owner can call them.
- The signer at the block is [0x851c…a177](https://etherscan.io/address/0x851c1eb32af2cec815e52c5b50f3afcc4cc1a177), an account without code.

## Reviewer notes

### Mechanism

_useCatchProof (contracts/OneFishV4.sol, line 356) recovers a signer on line 357 and tests it on line 357 against the signer it keeps in storage (catchSigner() returns 0x851c1eb32af2cec815e52c5b50f3afcc4cc1a177). Neither isValidSignature selector is in the code, so that account is never asked. setCatchSigner (contracts/OneFishV4.sol, line 100) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintOpen() is false, so mintFish, the signed entry, reverts at line 149. The owner, an account without code that has sent transactions, can open it with openMint (line 125); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
