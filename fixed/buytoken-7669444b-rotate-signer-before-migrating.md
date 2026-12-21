---
id: buytoken-7669444b-rotate-signer-before-migrating
format: 2
title: 'BuyToken: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7669444bd038cd6dfdcc41e817013381c59f465f'
  name: BuyToken
  code: verified
  code_url: https://etherscan.io/address/0x7669444bd038cd6dfdcc41e817013381c59f465f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xab219949c71b82d96366819e9d649ec8a5e0003e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7669444bd038cd6dfdcc41e817013381c59f465f'
  file: BuyToken.sol
  line: 1865
  has: address signer = ECDSA.recover(_hash, v, r, s);
  says: validateHash recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7669444bd038cd6dfdcc41e817013381c59f465f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7669444bd038cd6dfdcc41e817013381c59f465f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7669444bd038cd6dfdcc41e817013381c59f465f'
  file: BuyToken.sol
  line: 1867
  has: if (signer == signerAddress) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7669444bd038cd6dfdcc41e817013381c59f465f'
  file: BuyToken.sol
  line: 1909
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7669444bd038cd6dfdcc41e817013381c59f465f'
  fn: signerAddress()(address)
  is: '0xf18e274fb9edc4be25c4e82cefd423f2616dd317'
  says: The signer it keeps in storage is 0xf18e274fb9edc4be25c4e82cefd423f2616dd317 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf18e274fb9edc4be25c4e82cefd423f2616dd317'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateHash compares ECDSA.recover with stored signerAddress (BuyToken.sol:1865-1867), no 1271 path; owner-only updateSignerAddress rotates; signer 0xf18e\u2026d317 has no code."
  claims: "19e5a9109f9db6f208b9ffb9d3f3858bf8498bc884224b70f40e8e80ec92b640"
related: []
---

## What happens

BuyToken checks an ECDSA signature in validateHash and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSignerAddress changes the signer.

## Evidence

- [validateHash](https://etherscan.io/address/0x7669444bd038cd6dfdcc41e817013381c59f465f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignerAddress](https://etherscan.io/address/0x7669444bd038cd6dfdcc41e817013381c59f465f#code) changes the signer; only the owner can call it.
- The signer at the block is [0xf18e…d317](https://etherscan.io/address/0xf18e274fb9edc4be25c4e82cefd423f2616dd317), an account without code.

## Reviewer notes

### Mechanism

validateHash (BuyToken.sol, line 1857) recovers a signer on line 1865 and tests it on line 1867 against the signer it keeps in storage (signerAddress() returns 0xf18e274fb9edc4be25c4e82cefd423f2616dd317). Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (BuyToken.sol, line 1909) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
