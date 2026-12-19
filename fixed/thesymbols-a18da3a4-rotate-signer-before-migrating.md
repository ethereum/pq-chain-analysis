---
id: thesymbols-a18da3a4-rotate-signer-before-migrating
format: 2
title: 'TheSymbols: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'allowlistSaleOpen is off; once the owner turns it on, a signer with real code breaks mintAllowlist.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa18da3a45f15d48d9f4fa173fe603a2f20e0aa93'
  name: TheSymbols
  code: verified
  code_url: https://etherscan.io/address/0xa18da3a45f15d48d9f4fa173fe603a2f20e0aa93#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe38b85d465f70b2aa513bf95c4f72dc004ff6897'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the signer with setSignerPublicAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa18da3a45f15d48d9f4fa173fe603a2f20e0aa93'
  file: contracts/TheSymbols.sol
  line: 346
  has: return keccak256(abi.encodePacked(_msgSender())).toEthSignedMessageHash().recover(v, r, s) == signerPublicAddr
  says: _isAllowlisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa18da3a45f15d48d9f4fa173fe603a2f20e0aa93'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa18da3a45f15d48d9f4fa173fe603a2f20e0aa93'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa18da3a45f15d48d9f4fa173fe603a2f20e0aa93'
  file: contracts/TheSymbols.sol
  line: 259
  has: function setSignerPublicAddress
  says: setSignerPublicAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa18da3a45f15d48d9f4fa173fe603a2f20e0aa93'
  fn: signerPublicAddress()(address)
  is: '0x22383c69e2d913a0d76d3db3cc372822cec08721'
  says: The signer it keeps in storage is 0x22383c69e2d913a0d76d3db3cc372822cec08721 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x22383c69e2d913a0d76d3db3cc372822cec08721'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0xa18da3a45f15d48d9f4fa173fe603a2f20e0aa93'
  file: contracts/TheSymbols.sol
  line: 112
  has: 'require(allowlistSaleOpen, "allowlist mint not open");'
  says: 'mintAllowlist requires allowlistSaleOpen before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-state
  call: '0xa18da3a45f15d48d9f4fa173fe603a2f20e0aa93'
  fn: 'allowlistSaleOpen()(bool)'
  is: false
  says: 'allowlistSaleOpen is off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-setter
  source: '0xa18da3a45f15d48d9f4fa173fe603a2f20e0aa93'
  file: contracts/TheSymbols.sol
  line: 187
  has: 'function setAllowlistSaleOpen(bool _allowlistSaleOpen) external onlyOwner {'
  says: 'Only the owner can turn allowlistSaleOpen back on with setAllowlistSaleOpen'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0xa18da3a45f15d48d9f4fa173fe603a2f20e0aa93'
  fn: 'owner()(address)'
  is: '0xe38b85d465f70b2aa513bf95c4f72dc004ff6897'
  says: 'The owner can turn the switch on and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0xe38b85d465f70b2aa513bf95c4f72dc004ff6897'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0xe38b85d465f70b2aa513bf95c4f72dc004ff6897'
  min: 1
  says: 'The owner has sent transactions, so its key can still call setAllowlistSaleOpen'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAllowlist needs allowlistSaleOpen (false); owner's setAllowlistSaleOpen reopens, setSignerPublicAddress rotates; signer has no code; no 1271"
  claims: "31a449c7fd195dd40d9fe549dfa0be8e1e1b316f46f86fb8f60a29e475a6e959"
related: []
---

## What happens

TheSymbols's mintAllowlist is dormant: allowlistSaleOpen is off. The owner can turn it on with setAllowlistSaleOpen; then calls need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mintAllowlist](https://etherscan.io/address/0xa18da3a45f15d48d9f4fa173fe603a2f20e0aa93#code) requires allowlistSaleOpen, then checks an ECDSA signature against the stored signer.
- [setAllowlistSaleOpen](https://etherscan.io/address/0xa18da3a45f15d48d9f4fa173fe603a2f20e0aa93#code) turns allowlistSaleOpen back on; only the owner can call it.
- allowlistSaleOpen is off at the block; the owner is [0xe38b…6897](https://etherscan.io/address/0xe38b85d465f70b2aa513bf95c4f72dc004ff6897), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

_isAllowlisted (contracts/TheSymbols.sol, line 345) recovers a signer on line 346 and tests it on line 346 against the signer it keeps in storage (signerPublicAddress() returns 0x22383c69e2d913a0d76d3db3cc372822cec08721). Neither isValidSignature selector is in the code, so that account is never asked. setSignerPublicAddress (contracts/TheSymbols.sol, line 259) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowlistSaleOpen is off at the block and mintAllowlist (line 112) requires it. The owner, an account without code that has sent transactions, can turn it on with setAllowlistSaleOpen (line 187); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states allowlistSaleOpen off at the block and how it reopens; migration notice and rating stand.
