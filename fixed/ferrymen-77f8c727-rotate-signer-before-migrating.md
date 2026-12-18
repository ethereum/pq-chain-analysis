---
id: ferrymen-77f8c727-rotate-signer-before-migrating
format: 2
title: 'Ferrymen: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'AllowListMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77f8c72769a0d75cc11cd599a4efa338c7de233c'
  name: Ferrymen
  code: verified
  code_url: https://etherscan.io/address/0x77f8c72769a0d75cc11cd599a4efa338c7de233c#code
  copies: 2
  family: 0f7b49abe91c648474f67cee3154bb43
  upgradeable: 'no'
  admin: '0x088927f87d11be6c5d0411097ad0b7eac89b9455'
value:
  usd: 45
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x77f8c72769a0d75cc11cd599a4efa338c7de233c'
  file: contracts/Ferrymen.sol
  line: 70
  has: address recoveredAddress = ethSignedMessageHash.recover(signature);
  says: allowListMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x77f8c72769a0d75cc11cd599a4efa338c7de233c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x77f8c72769a0d75cc11cd599a4efa338c7de233c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x77f8c72769a0d75cc11cd599a4efa338c7de233c'
  file: contracts/Ferrymen.sol
  line: 71
  has: require(recoveredAddress == signerAddress, "Wrong signer");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x77f8c72769a0d75cc11cd599a4efa338c7de233c'
  file: contracts/Ferrymen.sol
  line: 149
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x77f8c72769a0d75cc11cd599a4efa338c7de233c'
  fn: signerAddress()(address)
  is: '0x7d350fcf9b40fb38dfcb5def91aee01573a23619'
  says: The signer it keeps in storage is 0x7d350fcf9b40fb38dfcb5def91aee01573a23619 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x7d350fcf9b40fb38dfcb5def91aee01573a23619'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x77f8c72769a0d75cc11cd599a4efa338c7de233c'
  file: 'Ferrymen.sol'
  line: 64
  has: 'require(isAllowList, "Wait for allowlist mint");'
  says: 'allowListMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x77f8c72769a0d75cc11cd599a4efa338c7de233c'
  fn: 'isAllowList()(bool)'
  is: false
  says: 'isAllowList at the block: allowListMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x77f8c72769a0d75cc11cd599a4efa338c7de233c'
  file: 'Ferrymen.sol'
  lines: [131, 132]
  has: 'function toggleAllowList() external onlyOwner { isAllowList = !isAllowList;'
  says: 'the owner can turn it on with toggleAllowList'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x77f8c72769a0d75cc11cd599a4efa338c7de233c'
  fn: 'owner()(address)'
  is: '0x088927f87d11be6c5d0411097ad0b7eac89b9455'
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
  note: "tools/verify_card.py, another model, from --prepare: allowListMint is shut at the block (isAllowList() read; Ferrymen.sol:64); the owner can reopen it with toggleAllowList (line 131); recovery against the signer, no 1271 selector."
  claims: "d284deef0c1ce57afbf51f35fd935d102682003c11c1fb446e319212106e1da8"
related: []
---

## What happens

Ferrymen's allowListMint checks the stored signer's ECDSA signature, and at the block allowListMint is shut: isAllowList is off. The owner can turn it on; then a signer that takes real code breaks allowListMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [allowListMint](https://etherscan.io/address/0x77f8c72769a0d75cc11cd599a4efa338c7de233c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and toggleAllowList](https://etherscan.io/address/0x77f8c72769a0d75cc11cd599a4efa338c7de233c#code) change the signer and reopen allowListMint, which is shut at the block.
- The signer at the block is [0x7d35…3619](https://etherscan.io/address/0x7d350fcf9b40fb38dfcb5def91aee01573a23619), an account without code.

## Reviewer notes

### Mechanism

allowListMint (contracts/Ferrymen.sol, line 60) recovers a signer on line 70 and tests it on line 71 against the signer it keeps in storage (signerAddress() returns 0x7d350fcf9b40fb38dfcb5def91aee01573a23619). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Ferrymen.sol, line 149) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isAllowList() is false at the block, so allowListMint reverts (line 64). The owner, an account without code that has sent transactions, can turn it on with toggleAllowList (line 131); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
