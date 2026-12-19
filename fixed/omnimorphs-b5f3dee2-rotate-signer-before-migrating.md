---
id: omnimorphs-b5f3dee2-rotate-signer-before-migrating
format: 2
title: 'Omnimorphs: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is off. If the owner turns it on, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5f3dee204ca76e913bb3129ba0312b9f0f31d82'
  name: Omnimorphs
  code: verified
  code_url: https://etherscan.io/address/0xb5f3dee204ca76e913bb3129ba0312b9f0f31d82#code
  copies: 1
  upgradeable: 'no'
  admin: '0x71d6c3823bbbce39af789d2b063ad33b2ecda7d3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 147
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb5f3dee204ca76e913bb3129ba0312b9f0f31d82'
  file: contracts/Omnimorphs.sol
  line: 104
  has: return signer == hash.recover(signature);
  says: matchAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb5f3dee204ca76e913bb3129ba0312b9f0f31d82'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb5f3dee204ca76e913bb3129ba0312b9f0f31d82'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb5f3dee204ca76e913bb3129ba0312b9f0f31d82'
  file: contracts/Omnimorphs.sol
  line: 173
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb5f3dee204ca76e913bb3129ba0312b9f0f31d82'
  fn: signer()(address)
  is: '0xab7dc2e201c62de37ccb57301fcf42eb8506001a'
  says: The signer it keeps in storage is 0xab7dc2e201c62de37ccb57301fcf42eb8506001a at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xab7dc2e201c62de37ccb57301fcf42eb8506001a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xb5f3dee204ca76e913bb3129ba0312b9f0f31d82'
  file: 'contracts/Omnimorphs.sol'
  line: 206
  has: 'require(saleIsActive, "Sale is not currently active");'
  says: 'mintTokens, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xb5f3dee204ca76e913bb3129ba0312b9f0f31d82'
  fn: 'saleIsActive()(bool)'
  is: false
  says: 'At the block saleIsActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xb5f3dee204ca76e913bb3129ba0312b9f0f31d82'
  file: 'contracts/Omnimorphs.sol'
  lines:
  - 115
  - 116
  has: 'function flipSaleState() external onlyOwner {'
  says: 'The owner can turn it on with flipSaleState'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xb5f3dee204ca76e913bb3129ba0312b9f0f31d82'
  fn: 'owner()(address)'
  is: '0x71d6c3823bbbce39af789d2b063ad33b2ecda7d3'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(saleIsActive, \"Sale is not currently active\");') that fails at the block ( fn: 'saleIsActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function flipSaleState() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "8df1095d747876e5f386a3edb686c66d25971094c0bf1af995b375cc9fc99b98"
related: []
---

## What happens

Omnimorphs checks the signer's ECDSA signature for signed mints, but the sale is off. The owner can turn it on; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddressSigner](https://etherscan.io/address/0xb5f3dee204ca76e913bb3129ba0312b9f0f31d82#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and flipSaleState](https://etherscan.io/address/0xb5f3dee204ca76e913bb3129ba0312b9f0f31d82#code) change the signer and turn the sale on, which is off; only the owner can call them.
- The signer at the block is [0xab7d…001a](https://etherscan.io/address/0xab7dc2e201c62de37ccb57301fcf42eb8506001a), an account without code.

## Reviewer notes

### Mechanism

matchAddressSigner (contracts/Omnimorphs.sol, line 103) recovers a signer on line 104 and tests it on line 104 against the signer it keeps in storage (signer() returns 0xab7dc2e201c62de37ccb57301fcf42eb8506001a). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Omnimorphs.sol, line 173) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleIsActive() is false, so mintTokens, the signed entry, reverts at line 206. The owner, an account without code that has sent transactions, can turn it on with flipSaleState (line 115); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
