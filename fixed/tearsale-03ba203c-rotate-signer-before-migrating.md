---
id: tearsale-03ba203c-rotate-signer-before-migrating
format: 2
title: 'TEARSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is closed. If the owner reopens the presale, a signer with real code breaks it; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03ba203c1399add5d358195d66495ebfb9617c5e'
  name: TEARSale
  code: verified
  code_url: https://etherscan.io/address/0x03ba203c1399add5d358195d66495ebfb9617c5e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbaa3c19ab7b72db4179cff3a2c9ab943c1583b8b'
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
  source: '0x03ba203c1399add5d358195d66495ebfb9617c5e'
  file: src/TEARSale.sol
  line: 66
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: presale recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x03ba203c1399add5d358195d66495ebfb9617c5e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x03ba203c1399add5d358195d66495ebfb9617c5e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x03ba203c1399add5d358195d66495ebfb9617c5e'
  file: src/TEARSale.sol
  line: 68
  has: receivedAddress != address(0) &&
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x03ba203c1399add5d358195d66495ebfb9617c5e'
  file: src/TEARSale.sol
  line: 124
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x03ba203c1399add5d358195d66495ebfb9617c5e'
  fn: signerAddress()(address)
  is: '0x1548ad2d56eaac4f485da1739f2b90090ca0cc45'
  says: The signer it keeps in storage is 0x1548ad2d56eaac4f485da1739f2b90090ca0cc45 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1548ad2d56eaac4f485da1739f2b90090ca0cc45'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0x03ba203c1399add5d358195d66495ebfb9617c5e'
  file: 'src/TEARSale.sol'
  line: 62
  has: 'require(saleFlag != SaleFlag.SALE_CLOSED, "!presale");'
  says: 'presale fails while the sale is closed'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-phase-check
  source: '0x03ba203c1399add5d358195d66495ebfb9617c5e'
  file: 'src/TEARSale.sol'
  line: 63
  has: 'if (saleFlag == SaleFlag.SALE_PRESALE) {'
  says: 'The signature is checked in the presale phase'
  for:
  - what
  - evidence-1
- id: dormant-enum
  source: '0x03ba203c1399add5d358195d66495ebfb9617c5e'
  file: 'src/ITEARSale.sol'
  line: 13
  has: 'SALE_CLOSED,'
  says: 'Flag 0 is SALE_CLOSED'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-flag
  call: '0x03ba203c1399add5d358195d66495ebfb9617c5e'
  fn: 'saleFlag()(uint8)'
  is: '0'
  says: 'The sale flag is 0 (Closed) at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-setter
  source: '0x03ba203c1399add5d358195d66495ebfb9617c5e'
  file: 'src/TEARSale.sol'
  line: 141
  has: 'function setSaleFlag(SaleFlag saleFlag_) public onlyOwner {'
  says: 'The owner can set the phase'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0x03ba203c1399add5d358195d66495ebfb9617c5e'
  fn: 'owner()(address)'
  is: '0xbaa3c19ab7b72db4179cff3a2c9ab943c1583b8b'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0xbaa3c19ab7b72db4179cff3a2c9ab943c1583b8b'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0xbaa3c19ab7b72db4179cff3a2c9ab943c1583b8b'
  min: 1
  says: 'The owner has sent transactions by the block'
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: presale (TEARSale.sol:66-69) accepts only ECDSA.recover == stored signerAddress, which is 0x1548\u2026 and has no code; owner-only setSignerAddress (:124) can replace it; no 1271 selector."
  claims: "4961edf991ef7cd268052d4f633108ad9da9ce7151295e88e2132dcf14a637e9"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: saleFlag Closed; owner setSaleFlag reopens presale; ECDSA.recover vs signerAddress (no code), setSignerAddress; checks ok"
  claims: "35f96aaac6d491ea70d709208b1db2904119f30ab9bbc81497d470a81d4e11eb"
related: []
---

## What happens

TEARSale's presale is dormant: the sale flag is Closed. The owner can set it to Presale; contributions then need the stored signer's ECDSA signature and fail if that signer takes real code. The owner can replace the signer first.

## Evidence

- [presale](https://etherscan.io/address/0x03ba203c1399add5d358195d66495ebfb9617c5e#code) refuses calls while the sale is closed and checks an ECDSA signature against the stored signer in the presale phase.
- [setSaleFlag and setSignerAddress](https://etherscan.io/address/0x03ba203c1399add5d358195d66495ebfb9617c5e#code) set the phase and replace the signer; only the owner can call them.
- The sale flag is Closed; the owner is [0xbaa3…3b8b](https://etherscan.io/address/0xbaa3c19ab7b72db4179cff3a2c9ab943c1583b8b), an account without code.

## Reviewer notes

### Mechanism

presale (src/TEARSale.sol, line 61) recovers a signer on line 66 and tests it on line 68 against the signer it keeps in storage (signerAddress() returns 0x1548ad2d56eaac4f485da1739f2b90090ca0cc45). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (src/TEARSale.sol, line 124) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleFlag is 0 (SALE_CLOSED, src/ITEARSale.sol line 13), so presale fails at line 62. The owner, an account without code that has sent transactions, can set the presale phase with setSaleFlag (line 141); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the Closed sale flag and the owner's setSaleFlag that reopens the presale; migration notice and rating stand.
