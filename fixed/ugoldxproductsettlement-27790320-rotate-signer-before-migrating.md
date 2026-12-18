---
id: ugoldxproductsettlement-27790320-rotate-signer-before-migrating
format: 2
title: 'UGOLDXProductSettlement: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x277903209957173a24c4b9b9537f369cdebe5a4c'
  name: UGOLDXProductSettlement
  code: verified
  code_url: https://etherscan.io/address/0x277903209957173a24c4b9b9537f369cdebe5a4c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe29091d4afd7f764c456bcad3c23f6773a07dcad'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setPricingSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x277903209957173a24c4b9b9537f369cdebe5a4c'
  file: src/UGOLDXProductSettlement.sol
  line: 338
  has: if (ECDSA.recover(quoteDigest(quote), signature) != pricingSigner) revert InvalidSigner();
  says: _consumeQuote recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x277903209957173a24c4b9b9537f369cdebe5a4c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x277903209957173a24c4b9b9537f369cdebe5a4c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x277903209957173a24c4b9b9537f369cdebe5a4c'
  file: src/UGOLDXProductSettlement.sol
  line: 179
  has: function setPricingSigner
  says: setPricingSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x277903209957173a24c4b9b9537f369cdebe5a4c'
  fn: pricingSigner()(address)
  is: '0x430fea985f90149b84c236810ab93fc59b8e6c47'
  says: The signer it keeps in storage is 0x430fea985f90149b84c236810ab93fc59b8e6c47 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x430fea985f90149b84c236810ab93fc59b8e6c47'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: At line 338, _consumeQuote compares ECDSA.recover with the stored pricingSigner, an account with no code. setPricingSigner (line 179) is onlyOwner and the owner is live. No 1271 path exists."
  claims: "7becc842584b29347fb103cac2b5915c323b1f06eb3fe500307f4723a91a8c95"
related: []
---

## What happens

UGOLDXProductSettlement checks an ECDSA signature in _consumeQuote and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setPricingSigner changes the signer.

## Evidence

- [_consumeQuote](https://etherscan.io/address/0x277903209957173a24c4b9b9537f369cdebe5a4c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setPricingSigner](https://etherscan.io/address/0x277903209957173a24c4b9b9537f369cdebe5a4c#code) changes the signer; only the owner can call it.
- The signer at the block is [0x430f…6c47](https://etherscan.io/address/0x430fea985f90149b84c236810ab93fc59b8e6c47), an account without code.

## Reviewer notes

### Mechanism

_consumeQuote (src/UGOLDXProductSettlement.sol, line 320) recovers a signer on line 338 and tests it on line 338 against the signer it keeps in storage (pricingSigner() returns 0x430fea985f90149b84c236810ab93fc59b8e6c47). Neither isValidSignature selector is in the code, so that account is never asked. setPricingSigner (src/UGOLDXProductSettlement.sol, line 179) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
