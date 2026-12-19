---
id: leocontractsafetransfer-8b0ef8a3-rotate-signer-before-migrating
format: 2
title: 'LeoContractSafeTransfer: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b0ef8a316633681370394c88edfca0ff0474327'
  name: LeoContractSafeTransfer
  code: verified
  code_url: https://etherscan.io/address/0x8b0ef8a316633681370394c88edfca0ff0474327#code
  copies: 1
  upgradeable: 'no'
  admin: '0x272422f38181f3887da85a7c886619a83ba9feee'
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
  source: '0x8b0ef8a316633681370394c88edfca0ff0474327'
  file: contracts/LeoContractSafeTransfer.sol
  line: 106
  has: return signerAddress == _messageHash.toEthSignedMessageHash().recover(_signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8b0ef8a316633681370394c88edfca0ff0474327'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8b0ef8a316633681370394c88edfca0ff0474327'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8b0ef8a316633681370394c88edfca0ff0474327'
  file: contracts/LeoContractSafeTransfer.sol
  line: 100
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x8b0ef8a316633681370394c88edfca0ff0474327'
  file: 'LeoContractSafeTransfer.sol'
  line: 124
  has: 'require(isSaleActive, "SALE_IS_NOT_ACTIVE");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x8b0ef8a316633681370394c88edfca0ff0474327'
  fn: 'isSaleActive()(bool)'
  is: false
  says: 'isSaleActive at the block: mint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x8b0ef8a316633681370394c88edfca0ff0474327'
  file: 'LeoContractSafeTransfer.sol'
  lines: [95, 97]
  has: 'function setSaleState(bool _saleActiveState) public onlyOwner { require(isSaleActive != _saleActiveState, "NEW_STATE_IDENTICAL_TO_OLD_STATE"); isSaleActive = _saleActiveState;'
  says: 'the owner can turn it on with setSaleState'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x8b0ef8a316633681370394c88edfca0ff0474327'
  fn: 'owner()(address)'
  is: '0x272422f38181f3887da85a7c886619a83ba9feee'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyAddressSigner (line 106) compares the ECDSA result with the stored signerAddress and has no 1271 path; setSignerAddress (line 100) is onlyOwner and the owner is a live EOA (nonce 44)."
  claims: "8ae52f9797776b543ee0fc18c12fac21cfa2a409eccb819895ae32ac2d46e014"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (isSaleActive() read; LeoContractSafeTransfer.sol:124); the owner can reopen it with setSaleState (line 95); recovery against the signer, no 1271 selector."
  claims: "2d610792d57cc1fbd27f651f2ffdca71c0ece0e26586d65f511b6ed7c63fda41"
related: []
---

## What happens

LeoContractSafeTransfer's mint checks the stored signer's ECDSA signature, and at the block mint is shut: isSaleActive is off. The owner can turn it on; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x8b0ef8a316633681370394c88edfca0ff0474327#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x8b0ef8a316633681370394c88edfca0ff0474327#code) changes the signer; only the owner can call it.
- At the block isSaleActive is off; the owner can turn it on with [setSaleState](https://etherscan.io/address/0x8b0ef8a316633681370394c88edfca0ff0474327#code).

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/LeoContractSafeTransfer.sol, line 105) recovers a signer on line 106 and tests it on line 106 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/LeoContractSafeTransfer.sol, line 100) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isSaleActive() is false at the block, so mint reverts (line 124). The owner, an account without code that has sent transactions, can turn it on with setSaleState (line 95); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
