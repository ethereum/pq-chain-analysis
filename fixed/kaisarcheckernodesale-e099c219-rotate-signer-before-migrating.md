---
id: kaisarcheckernodesale-e099c219-rotate-signer-before-migrating
format: 2
title: 'KaisarCheckerNodeSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale windows have ended at the block. If the governance reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe099c219ab02a5e9e6c3b49e4dbada6b574c8153'
  name: KaisarCheckerNodeSale
  code: verified
  code_url: https://etherscan.io/address/0xe099c219ab02a5e9e6c3b49e4dbada6b574c8153#code
  copies: 1
  upgradeable: 'no'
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
  source: '0xe099c219ab02a5e9e6c3b49e4dbada6b574c8153'
  file: contracts/checker-license/KaisarCheckerNodeSale.sol
  line: 436
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: isValidRefBySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe099c219ab02a5e9e6c3b49e4dbada6b574c8153'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe099c219ab02a5e9e6c3b49e4dbada6b574c8153'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe099c219ab02a5e9e6c3b49e4dbada6b574c8153'
  file: contracts/checker-license/KaisarCheckerNodeSale.sol
  line: 437
  has: return recoveredAddress != address(0) && recoveredAddress == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe099c219ab02a5e9e6c3b49e4dbada6b574c8153'
  file: contracts/checker-license/KaisarCheckerNodeSale.sol
  line: 332
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe099c219ab02a5e9e6c3b49e4dbada6b574c8153'
  fn: signer()(address)
  is: '0xa367a4cf6717a201e4d12940727bd2f141136b41'
  says: The signer it keeps in storage is 0xa367a4cf6717a201e4d12940727bd2f141136b41 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa367a4cf6717a201e4d12940727bd2f141136b41'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xe099c219ab02a5e9e6c3b49e4dbada6b574c8153'
  file: 'KaisarCheckerNodeSale.sol'
  lines: [69, 72]
  has: 'require( block.timestamp < commitBatch.end, "KaisarCheckerNodeSale: commitment period has ended" );'
  says: 'commitWithRef reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe099c219ab02a5e9e6c3b49e4dbada6b574c8153'
  fn: 'commitBatch()(uint256,uint256)'
  is: [1736812800, 1740794400]
  says: 'commitBatch at the block: commitWithRef is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xe099c219ab02a5e9e6c3b49e4dbada6b574c8153'
  file: 'KaisarCheckerNodeSale.sol'
  lines: [303, 307]
  has: 'function setCommitBatch('
  says: 'the governance can set new batches with setCommitBatch'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xe099c219ab02a5e9e6c3b49e4dbada6b574c8153'
  fn: 'governance()(address)'
  is: '0x970a0ad5b9eca515595c22e3a881aac6417acf82'
  says: 'the governance is an account without code'
  for: [what, evidence-2, notes]
- id: shut-sale-batch
  call: '0xe099c219ab02a5e9e6c3b49e4dbada6b574c8153'
  fn: 'saleBatch()(uint256,uint256)'
  is: [1743811200, 1743811200]
  says: 'the sale batch opens and ends at the same moment'
  for: [what, notes]
- id: shut-also-1
  source: '0xe099c219ab02a5e9e6c3b49e4dbada6b574c8153'
  file: 'KaisarCheckerNodeSale.sol'
  lines: [90, 93]
  has: 'require( block.timestamp < saleBatch.end, "KaisarCheckerNodeSale: sale period has ended" );'
  says: 'buyWithRef, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-1-setter
  source: '0xe099c219ab02a5e9e6c3b49e4dbada6b574c8153'
  file: 'KaisarCheckerNodeSale.sol'
  lines: [310, 314]
  has: 'function setSaleBatch( uint256 start, uint256 end ) external onlyGovernanceOrOperator { _setSaleBatch(start, end);'
  says: 'the owner can reopen buyWithRef'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isValidRefBySignature (line 436-437) checks ecrecover against the stored signer (code-less 0xa367\u2026), with no 1271 path; setSigner is callable by a live governance EOA."
  claims: "a5a35b3c9ce9696e98bd16451b3e6bc490d74ffe6d6ee14f1b38ff8bee5ec39d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: commitWithRef is shut at the block (commitBatch() read; KaisarCheckerNodeSale.sol:69); the governance can reopen it with setCommitBatch (line 303); recovery against the signer, no 1271 selector."
  claims: "87b52307c9a5bbf3dba61e103e49ce1e27792267c738f9ec1e42f79c8b9d76dd"
related: []
---

## What happens

KaisarCheckerNodeSale's commitWithRef and buyWithRef check the stored signer's ECDSA signature, and both are shut at the block: their sale windows have ended. Governance can set new ones; then a signer that takes real code breaks them. The signer can be replaced first.

## Evidence

- [isValidRefBySignature](https://etherscan.io/address/0xe099c219ab02a5e9e6c3b49e4dbada6b574c8153#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setCommitBatch](https://etherscan.io/address/0xe099c219ab02a5e9e6c3b49e4dbada6b574c8153#code) change the signer and reopen commitWithRef, which is shut at the block.
- The signer at the block is [0xa367…6b41](https://etherscan.io/address/0xa367a4cf6717a201e4d12940727bd2f141136b41), an account without code.

## Reviewer notes

### Mechanism

isValidRefBySignature (contracts/checker-license/KaisarCheckerNodeSale.sol, line 418) recovers a signer on line 436 and tests it on line 437 against the signer it keeps in storage (signer() returns 0xa367a4cf6717a201e4d12940727bd2f141136b41). Neither isValidSignature selector is in the code, so that account is never asked. _setSigner (contracts/checker-license/KaisarCheckerNodeSale.sol, line 462) writes it, called by setSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: commitBatch() ended 1740794400 (March 2025) and saleBatch() opens and ends at 1743811200, so commitWithRef and buyWithRef revert in their window modifiers (lines 70 and 91). Governance, an account without code that has sent transactions, can set new batches with setCommitBatch (line 303) and setSaleBatch (line 310); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
