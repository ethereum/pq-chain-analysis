---
id: sale-dd13ad24-rotate-signer-before-migrating
format: 2
title: 'Sale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'ClaimMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd13ad241e04022fa9a343aed701de365a1f8326'
  name: Sale
  code: verified
  code_url: https://etherscan.io/address/0xdd13ad241e04022fa9a343aed701de365a1f8326#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc81e9467807c052094a51a34987bdb3a9d0f8359'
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
  source: '0xdd13ad241e04022fa9a343aed701de365a1f8326'
  file: contracts/Sale.sol
  line: 95
  has: require(messageHash.toEthSignedMessageHash().recover(signature) == signer, "Invalid signature");
  says: claimMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdd13ad241e04022fa9a343aed701de365a1f8326'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdd13ad241e04022fa9a343aed701de365a1f8326'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xdd13ad241e04022fa9a343aed701de365a1f8326'
  file: contracts/Sale.sol
  line: 172
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xdd13ad241e04022fa9a343aed701de365a1f8326'
  fn: signer()(address)
  is: '0x096608dc54fe6ec16494b2f2b1379bb49aec84d3'
  says: The signer it keeps in storage is 0x096608dc54fe6ec16494b2f2b1379bb49aec84d3 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x096608dc54fe6ec16494b2f2b1379bb49aec84d3'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xdd13ad241e04022fa9a343aed701de365a1f8326'
  file: 'Sale.sol'
  line: 88
  has: 'require(claimsEnabled, "Claims are currently paused");'
  says: 'claimMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xdd13ad241e04022fa9a343aed701de365a1f8326'
  fn: 'claimsEnabled()(bool)'
  is: false
  says: 'claimsEnabled at the block: claimMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xdd13ad241e04022fa9a343aed701de365a1f8326'
  file: 'Sale.sol'
  lines: [203, 204]
  has: 'function setClaimsEnabled(bool _enabled) external onlyOwner { claimsEnabled = _enabled;'
  says: 'the owner can turn it on with setClaimsEnabled'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xdd13ad241e04022fa9a343aed701de365a1f8326'
  fn: 'owner()(address)'
  is: '0xc81e9467807c052094a51a34987bdb3a9d0f8359'
  says: 'the owner is a Safe with a threshold of 1'
  for: [what, evidence-2, notes]
- id: shut-owner-threshold
  call: '0xc81e9467807c052094a51a34987bdb3a9d0f8359'
  fn: 'getThreshold()(uint256)'
  is: 1
  says: 'the owner is a Safe with a threshold of 1'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimMint (Sale.sol:95) accepts only an ECDSA signature from the stored signer, with no 1271 path; owner-only setSigner (line 172) replaces it; signer() is a codeless account at the block"
  claims: "4f138368f037541bc0d03cf89a0bbd8fd7076d9702e344fb25858fd67f520aa3"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimMint is shut at the block (claimsEnabled() read; Sale.sol:88); the owner can reopen it with setClaimsEnabled (line 203); recovery against the signer, no 1271 selector."
  claims: "a1840f0afdd7646599bf39ce9252e21d857463b48219e8c573019419693b20b3"
related: []
---

## What happens

Sale's claimMint checks the stored signer's ECDSA signature, and at the block claimMint is shut: claimsEnabled is off. The owner can turn it on; then a signer that takes real code breaks claimMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [claimMint](https://etherscan.io/address/0xdd13ad241e04022fa9a343aed701de365a1f8326#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setClaimsEnabled](https://etherscan.io/address/0xdd13ad241e04022fa9a343aed701de365a1f8326#code) change the signer and reopen claimMint, which is shut at the block.
- The signer at the block is [0x0966…84d3](https://etherscan.io/address/0x096608dc54fe6ec16494b2f2b1379bb49aec84d3), an account without code.

## Reviewer notes

### Mechanism

claimMint (contracts/Sale.sol, line 86) recovers a signer on line 95 and tests it on line 95 against the signer it keeps in storage (signer() returns 0x096608dc54fe6ec16494b2f2b1379bb49aec84d3). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Sale.sol, line 172) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: claimsEnabled() is false at the block, so claimMint reverts (line 88). The owner, a Safe with a threshold of 1, can turn it on with setClaimsEnabled (line 203); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
