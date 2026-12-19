---
id: artisttoken-034f95d5-rotate-signer-before-migrating
format: 2
title: 'ArtistToken: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is off. If the owner turns it on, a signer with real code breaks allowlist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x034f95d5ef960567e02af0ac8c648288ad0b6691'
  name: ArtistToken
  code: verified
  code_url: https://etherscan.io/address/0x034f95d5ef960567e02af0ac8c648288ad0b6691#code
  copies: 1
  upgradeable: 'no'
  admin: '0x33cf8688b6afc84ea4f1f9464f000ba9b02be356'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x034f95d5ef960567e02af0ac8c648288ad0b6691'
  file: artisttoken.sol
  line: 193
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x034f95d5ef960567e02af0ac8c648288ad0b6691'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x034f95d5ef960567e02af0ac8c648288ad0b6691'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x034f95d5ef960567e02af0ac8c648288ad0b6691'
  file: artisttoken.sol
  line: 146
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x034f95d5ef960567e02af0ac8c648288ad0b6691'
  file: 'artisttoken.sol'
  line: 238
  has: 'require(isSaleActive, "Minting is disabled");'
  says: mintAllowlist, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x034f95d5ef960567e02af0ac8c648288ad0b6691'
  fn: 'isSaleActive()(bool)'
  is: false
  says: At the block isSaleActive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x034f95d5ef960567e02af0ac8c648288ad0b6691'
  file: 'artisttoken.sol'
  lines:
  - 139
  - 140
  has: 'function setSaleStatus(bool status) public onlyOwner {'
  says: The owner can turn it on with setSaleStatus
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x034f95d5ef960567e02af0ac8c648288ad0b6691'
  fn: 'owner()(address)'
  is: '0x33cf8688b6afc84ea4f1f9464f000ba9b02be356'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyAddressSigner (artisttoken.sol:193) accepts only the stored signerAddress via ECDSA, with no 1271 selector; owner-only setSignerAddress (line 146) rotates it and the owner is a live EOA."
  claims: "fa92ae9f2ac0cc7cd91de06f73015fa06ac6525a62ee368ca11f107bc4b129a5"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isSaleActive, \"Minting is disabled\");') that fails at the block ( fn: 'isSaleActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setSaleStatus(bool status) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "95aec159d8ed597e07e2746b8fd083b61cfb6e0c29bcc62cd959bef1df7cbfb4"
related: []
---

## What happens

ArtistToken checks the signer's ECDSA signature for allowlist mints, but the sale is off. The owner can turn it on; then a signer that takes real code breaks allowlist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x034f95d5ef960567e02af0ac8c648288ad0b6691#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setSaleStatus](https://etherscan.io/address/0x034f95d5ef960567e02af0ac8c648288ad0b6691#code) change the signer and turn the sale on, which is off; only the owner can call them.

## Reviewer notes

### Mechanism

verifyAddressSigner (artisttoken.sol, line 192) recovers a signer on line 193 and tests it on line 193 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (artisttoken.sol, line 146) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isSaleActive() is false, so mintAllowlist, the signed entry, reverts at line 238. The owner, an account without code that has sent transactions, can turn it on with setSaleStatus (line 139); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
