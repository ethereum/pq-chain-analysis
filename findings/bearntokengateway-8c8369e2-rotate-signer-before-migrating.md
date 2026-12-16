---
id: bearntokengateway-8c8369e2-rotate-signer-before-migrating
format: 2
title: 'BearnTokenGateway: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05'
  name: BearnTokenGateway
  code: verified
  code_url: https://etherscan.io/address/0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4c4871e1c48bc7c1e86d9cf3d41846e9a2c24c36'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateMintAuthority before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05'
  file: BearnTokenGateway.sol
  line: 1521
  has: address signer = ECDSA.recover(ethSignedMessageHash, _sig);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05'
  file: BearnTokenGateway.sol
  line: 1522
  has: return mintAuthority == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05'
  file: BearnTokenGateway.sol
  line: 1357
  has: function updateMintAuthority
  says: updateMintAuthority changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05'
  fn: mintAuthority()(address)
  is: '0x00000aabf79411b2cc5821deb2aed763e0321c71'
  says: The signer it keeps in storage is 0x00000aabf79411b2cc5821deb2aed763e0321c71 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x00000aabf79411b2cc5821deb2aed763e0321c71'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: entry
  selector: '0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05'
  fn: mint(string,address,uint256,bytes32,bytes)
  says: the code has mint, the function the signed path enters through
  for:
  - notes
- id: guard-none
  source: '0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05'
  file: BearnTokenGateway.sol
  lines:
  - 1408
  - 1468
  has: function mint
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: setter-guard
  source: '0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05'
  file: BearnTokenGateway.sol
  lines:
  - 1303
  - 1306
  has: msg.sender == mintAuthority || msg.sender == owner()
  says: onlyOwnerOrMintAuthority lets the owner or the current signer call updateMintAuthority
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8c8369e2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BearnTokenGateway 0x8c8369e2: verifySignature (l.1515-1523) recovers an ECDSA signature and compares
    it with the stored mintAuthority; no ERC-1271 path. updateMintAuthority (l.1357-1368) writes it and is onlyOwnerOrMintAuthority:
    the owner or the current signer can call it (corrected from the recipe card''s false ''only the owner can call
    it'', which verify_card rejected as false; added the modifier check). INFORMATIONAL PQ-17 migration notice;
    the signer 0x00000aab...1c71 has no code at the block. Refuter agreed with no objection.'
- who: "reader-129"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature recovers ECDSA directly against the stored mintAuthority with no ERC-1271 path; updateMintAuthority (onlyOwnerOrMintAuthority) replaces it and the signer has no code."
  claims: "3774d79eed7edb2835dd90f6a1de81af2e31dbe0807952f7069a6828499b0096"
related: []
---

## What happens

BearnTokenGateway checks an ECDSA signature in verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateMintAuthority changes the signer.

## Evidence

- [verifySignature](https://etherscan.io/address/0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateMintAuthority](https://etherscan.io/address/0x8c8369e267e8594bbdd9f2da200cda5e2f8bae05#code) changes the signer; the owner or the current signer can call it.
- The signer at the block is [0x0000…1c71](https://etherscan.io/address/0x00000aabf79411b2cc5821deb2aed763e0321c71), an account without code.

## Reviewer notes

### Mechanism

verifySignature (BearnTokenGateway.sol, line 1515) recovers a signer on line 1521 and tests it on line 1522 against the signer it keeps in storage (mintAuthority() returns 0x00000aabf79411b2cc5821deb2aed763e0321c71). Neither isValidSignature selector is in the code, so that account is never asked. updateMintAuthority (BearnTokenGateway.sol, lines 1357-1368, onlyOwnerOrMintAuthority) writes it and can be called by the owner or the current mintAuthority. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: The signed path through mint is open at the block: no guard on stored state stands between it and the recovery. No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
