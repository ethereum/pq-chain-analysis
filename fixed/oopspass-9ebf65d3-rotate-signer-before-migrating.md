---
id: oopspass-9ebf65d3-rotate-signer-before-migrating
format: 2
title: 'OOPSPass: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Claims have not started. If the owner starts them, a signer with real code breaks signed claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ebf65d3d7fe78ca19f97cbeed6c45ecd28907ca'
  name: OOPSPass
  code: verified
  code_url: https://etherscan.io/address/0x9ebf65d3d7fe78ca19f97cbeed6c45ecd28907ca#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa33c4879877fddc8b7eec3496928e1c4d974b070'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9ebf65d3d7fe78ca19f97cbeed6c45ecd28907ca'
  file: contracts/OOPSPass.sol
  line: 67
  has: address recoveredAddr = ECDSA.recover(_hashTypedDataV4(keccak256(abi.encode(keccak256("NFT(address addressForC
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9ebf65d3d7fe78ca19f97cbeed6c45ecd28907ca'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9ebf65d3d7fe78ca19f97cbeed6c45ecd28907ca'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9ebf65d3d7fe78ca19f97cbeed6c45ecd28907ca'
  file: contracts/OOPSPass.sol
  line: 69
  has: return signer == recoveredAddr;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9ebf65d3d7fe78ca19f97cbeed6c45ecd28907ca'
  file: contracts/OOPSPass.sol
  line: 123
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9ebf65d3d7fe78ca19f97cbeed6c45ecd28907ca'
  fn: signer()(address)
  is: '0xa33c4879877fddc8b7eec3496928e1c4d974b070'
  says: The signer it keeps in storage is 0xa33c4879877fddc8b7eec3496928e1c4d974b070 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa33c4879877fddc8b7eec3496928e1c4d974b070'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x9ebf65d3d7fe78ca19f97cbeed6c45ecd28907ca'
  file: 'contracts/OOPSPass.sol'
  line: 75
  has: 'require(hasClaimStarted == true, "CLAIM_NOT_ACTIVE");'
  says: 'claim, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x9ebf65d3d7fe78ca19f97cbeed6c45ecd28907ca'
  fn: 'hasClaimStarted()(bool)'
  is: false
  says: 'At the block hasClaimStarted() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x9ebf65d3d7fe78ca19f97cbeed6c45ecd28907ca'
  file: 'contracts/OOPSPass.sol'
  lines:
  - 115
  - 119
  has: 'function setSwitch('
  says: 'The owner can start them with setSwitch'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x9ebf65d3d7fe78ca19f97cbeed6c45ecd28907ca'
  fn: 'owner()(address)'
  is: '0xa33c4879877fddc8b7eec3496928e1c4d974b070'
  says: 'The owner is an account without code that can reopen it'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify recovers with ECDSA and compares to stored signer (OOPSPass.sol:67-69), with no 1271 selector; owner-only setSigner (line 123) replaces it; signer 0xa33c\u2026b070 has no code."
  claims: "222b7060afbdf3c7adcb7b689d010f52db000e61cfc85ec17eadcea59bfa1a90"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(hasClaimStarted == true, \"CLAIM_NOT_ACTIVE\");') that fails at the block ( fn: 'hasClaimStarted()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setSwitch('). Every claim is backed by a check that passed on the node."
  claims: "d827c1ea6fa55e39522867a15271a7cb8b383e94ae83808ee41724c797fe3afe"
related: []
---

## What happens

OOPSPass checks the signer's ECDSA signature for signed claims, but claims have not started. The owner can start them; then a signer that takes real code breaks signed claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verify](https://etherscan.io/address/0x9ebf65d3d7fe78ca19f97cbeed6c45ecd28907ca#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setSwitch](https://etherscan.io/address/0x9ebf65d3d7fe78ca19f97cbeed6c45ecd28907ca#code) change the signer and start claims, which are off; only the owner can call them.
- The signer at the block is [0xa33c…b070](https://etherscan.io/address/0xa33c4879877fddc8b7eec3496928e1c4d974b070), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/OOPSPass.sol, line 66) recovers a signer on line 67 and tests it on line 69 against the signer it keeps in storage (signer() returns 0xa33c4879877fddc8b7eec3496928e1c4d974b070). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/OOPSPass.sol, line 123) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: hasClaimStarted() is false, so claim, the signed entry, reverts at line 75. The owner, an account without code that has sent transactions, can start them with setSwitch (line 115); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
