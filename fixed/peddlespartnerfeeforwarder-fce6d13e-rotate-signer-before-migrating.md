---
id: peddlespartnerfeeforwarder-fce6d13e-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfce6d13e525e1e6034d72967d1c3bfe934ce953f'
  name: PeddlesPartnerFeeForwarder
  code: verified
  code_url: https://etherscan.io/address/0xfce6d13e525e1e6034d72967d1c3bfe934ce953f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ed8db5e9778eec833ef70d9330820c413d0cd26'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setPartnerSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfce6d13e525e1e6034d72967d1c3bfe934ce953f'
  file: src/PeddlesPartnerFeeForwarder.sol
  line: 735
  has: address signer = ecrecover(voucherDigest(partner, expiry), v, r, s);
  says: _signed recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfce6d13e525e1e6034d72967d1c3bfe934ce953f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfce6d13e525e1e6034d72967d1c3bfe934ce953f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfce6d13e525e1e6034d72967d1c3bfe934ce953f'
  file: src/PeddlesPartnerFeeForwarder.sol
  line: 736
  has: return signer != address(0) && signer == partnerSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfce6d13e525e1e6034d72967d1c3bfe934ce953f'
  file: src/PeddlesPartnerFeeForwarder.sol
  line: 662
  has: function setPartnerSigner
  says: setPartnerSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfce6d13e525e1e6034d72967d1c3bfe934ce953f'
  fn: partnerSigner()(address)
  is: '0xf0ea13e9f0d6c2766211e04a4e24cdeb3c1e5f64'
  says: The signer it keeps in storage is 0xf0ea13e9f0d6c2766211e04a4e24cdeb3c1e5f64 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf0ea13e9f0d6c2766211e04a4e24cdeb3c1e5f64'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _signed (line 735-736) needs ecrecover to return the stored partnerSigner, with no 1271 selector; onlyOwner setPartnerSigner (line 662) rotates it; the signer 0xf0ea\u20265f64 has no code."
  claims: "d2eb697071e0b7a10ea36444927fcde2b7edd52a8d806c86d0cf3451a07409ec"
related: []
---

## What happens

This contract checks an ECDSA signature in _signed and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setPartnerSigner changes the signer.

## Evidence

- [_signed](https://etherscan.io/address/0xfce6d13e525e1e6034d72967d1c3bfe934ce953f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setPartnerSigner](https://etherscan.io/address/0xfce6d13e525e1e6034d72967d1c3bfe934ce953f#code) changes the signer; only the owner can call it.
- The signer at the block is [0xf0ea…5f64](https://etherscan.io/address/0xf0ea13e9f0d6c2766211e04a4e24cdeb3c1e5f64), an account without code.

## Reviewer notes

### Mechanism

_signed (src/PeddlesPartnerFeeForwarder.sol, line 729) recovers a signer on line 735 and tests it on line 736 against the signer it keeps in storage (partnerSigner() returns 0xf0ea13e9f0d6c2766211e04a4e24cdeb3c1e5f64). Neither isValidSignature selector is in the code, so that account is never asked. setPartnerSigner (src/PeddlesPartnerFeeForwarder.sol, line 662) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
