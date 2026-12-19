---
id: puffpuffpandas-54e38528-rotate-signer-before-migrating
format: 2
title: 'PuffPuffPandas: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54e38528ae9b072c9b95e6655ec4305f1038ad20'
  name: PuffPuffPandas
  code: verified
  code_url: https://etherscan.io/address/0x54e38528ae9b072c9b95e6655ec4305f1038ad20#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe9dce9808e65f0821d22eda8d0b449cf7cc187b7'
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
  source: '0x54e38528ae9b072c9b95e6655ec4305f1038ad20'
  file: contracts/PuffPuffPandas.sol
  line: 70
  has: if(hash.toEthSignedMessageHash().recover(signature)!=signer) revert NotWhitelisted();
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x54e38528ae9b072c9b95e6655ec4305f1038ad20'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x54e38528ae9b072c9b95e6655ec4305f1038ad20'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x54e38528ae9b072c9b95e6655ec4305f1038ad20'
  file: contracts/PuffPuffPandas.sol
  line: 126
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x54e38528ae9b072c9b95e6655ec4305f1038ad20'
  file: 'PuffPuffPandas.sol'
  line: 67
  has: 'if(saleStatus != SaleStatus.PRESALE) revert SaleNotStarted();'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x54e38528ae9b072c9b95e6655ec4305f1038ad20'
  fn: 'saleStatus()(uint8)'
  is: 0
  says: 'saleStatus at the block: presaleMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x54e38528ae9b072c9b95e6655ec4305f1038ad20'
  file: 'PuffPuffPandas.sol'
  lines: [103, 104]
  has: 'function setPresaleOn() external onlyOwner { saleStatus = SaleStatus.PRESALE;'
  says: 'the owner can set the state it needs with setPresaleOn'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x54e38528ae9b072c9b95e6655ec4305f1038ad20'
  fn: 'owner()(address)'
  is: '0xe9dce9808e65f0821d22eda8d0b449cf7cc187b7'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: presaleMint (PuffPuffPandas.sol:70) recovers with ECDSA against the stored signer and the code has no 1271 selector; onlyOwner setSigner (:126) rotates it, and the owner is a live EOA (nonce 1284)."
  claims: "ed030a5524eda7027a99303d7070ec7fb7c60adc77c62b9a31259d89fd955af0"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (saleStatus() read; PuffPuffPandas.sol:67); the owner can reopen it with setPresaleOn (line 103); recovery against the signer, no 1271 selector."
  claims: "a5397f166fe55e5cc6f60d9dfffd9452d687e2365f204d60b9d011019f580623"
related: []
---

## What happens

PuffPuffPandas's presaleMint checks the stored signer's ECDSA signature and is shut at the block: saleStatus is not in the state presaleMint needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [presaleMint](https://etherscan.io/address/0x54e38528ae9b072c9b95e6655ec4305f1038ad20#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x54e38528ae9b072c9b95e6655ec4305f1038ad20#code) changes the signer; only the owner can call it.
- At the block saleStatus is not in the state presaleMint needs; the owner can set the state it needs with [setPresaleOn](https://etherscan.io/address/0x54e38528ae9b072c9b95e6655ec4305f1038ad20#code).

## Reviewer notes

### Mechanism

presaleMint (contracts/PuffPuffPandas.sol, line 66) recovers a signer on line 70 and tests it on line 70 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/PuffPuffPandas.sol, line 126) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleStatus() is 0 at the block, so presaleMint reverts (line 67). The owner, an account without code that has sent transactions, can set the state it needs with setPresaleOn (line 103); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
