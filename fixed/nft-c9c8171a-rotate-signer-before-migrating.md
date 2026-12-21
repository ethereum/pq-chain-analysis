---
id: nft-c9c8171a-rotate-signer-before-migrating
format: 2
title: 'NFT: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The private sale is over. If the owner ends the public sale, a signer with real code breaks private mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9c8171aa06f867f99aa28c0427cd7afc8250f57'
  name: NFT
  code: verified
  code_url: https://etherscan.io/address/0xc9c8171aa06f867f99aa28c0427cd7afc8250f57#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc1603a70e1c7ae7a19989e5c379b6cefee3c2dcd'
value:
  usd: 902
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setAuthorizedSigner so that another key can sign in its
  place.
evidence_level: source
checks:
- id: recover
  source: '0xc9c8171aa06f867f99aa28c0427cd7afc8250f57'
  file: NFT.sol
  line: 1825
  has: address signerAddress = message.recover(signature);
  says: privateMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc9c8171aa06f867f99aa28c0427cd7afc8250f57'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc9c8171aa06f867f99aa28c0427cd7afc8250f57'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc9c8171aa06f867f99aa28c0427cd7afc8250f57'
  file: NFT.sol
  line: 1828
  has: authorizedSigner[signerAddress],
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc9c8171aa06f867f99aa28c0427cd7afc8250f57'
  file: NFT.sol
  line: 197
  has: function setAuthorizedSigner
  says: setAuthorizedSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0xc9c8171aa06f867f99aa28c0427cd7afc8250f57'
  file: 'NFT.sol'
  line: 1668
  has: 'require (!isPublicSale, "Must not be in public sale");'
  says: 'privateMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xc9c8171aa06f867f99aa28c0427cd7afc8250f57'
  fn: 'isPublicSale()(bool)'
  is: true
  says: 'At the block isPublicSale() is true, so the guard fails'
  for:
  - what
  - evidence-3
  - notes
- id: guard-setter
  source: '0xc9c8171aa06f867f99aa28c0427cd7afc8250f57'
  file: 'NFT.sol'
  lines:
  - 1685
  - 1689
  has: 'function setIsPublicSale(bool value)'
  says: 'The owner can end the public sale with setIsPublicSale'
  for:
  - what
  - evidence-3
  - notes
- id: owner
  call: '0xc9c8171aa06f867f99aa28c0427cd7afc8250f57'
  fn: 'owner()(address)'
  is: '0xc1603a70e1c7ae7a19989e5c379b6cefee3c2dcd'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require (!isPublicSale, \"Must not be in public sale\");') that fails at the block ( fn: 'isPublicSale()(bool)'  is: true ); the owner, an account without code, can reopen it ('function setIsPublicSale(bool value)'). Every claim is backed by a check that passed on the node."
  claims: "5ae2448c19bb3ae5737b860522410176c2724c4e028bbecb602a897aa5e86e56"
related: []
---

## What happens

NFT checks the signer's ECDSA signature for private mints, but the public sale has replaced the private sale. The owner can end the public sale; then a signer that takes real code breaks private mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [privateMint](https://etherscan.io/address/0xc9c8171aa06f867f99aa28c0427cd7afc8250f57#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setAuthorizedSigner](https://etherscan.io/address/0xc9c8171aa06f867f99aa28c0427cd7afc8250f57#code) changes who may sign; only the owner can call it.
- [setIsPublicSale](https://etherscan.io/address/0xc9c8171aa06f867f99aa28c0427cd7afc8250f57#code) can end the public sale, which shuts the private sale; only the owner can call it.

## Reviewer notes

### Mechanism

privateMint (NFT.sol, line 1791) recovers a signer on line 1825 and tests it on line 1828 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizedSigner (NFT.sol, line 197) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPublicSale() is true, so privateMint, the signed entry, reverts at line 1668. The owner, an account without code that has sent transactions, can end the public sale with setIsPublicSale (line 1685); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
