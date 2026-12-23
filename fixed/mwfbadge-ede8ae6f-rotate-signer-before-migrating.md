---
id: mwfbadge-ede8ae6f-rotate-signer-before-migrating
format: 2
title: 'MWFBadge: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xede8ae6f4ce564de7953cb756d3725ff032bc873'
  name: MWFBadge
  code: verified
  code_url: https://etherscan.io/address/0xede8ae6f4ce564de7953cb756d3725ff032bc873#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf0f6cd35fb0d0c1e642664a7ce63f2e0a30f4955'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAdminSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xede8ae6f4ce564de7953cb756d3725ff032bc873'
  file: contracts/MWFBadge.sol
  line: 175
  has: address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);
  says: isVerifiedCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xede8ae6f4ce564de7953cb756d3725ff032bc873'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xede8ae6f4ce564de7953cb756d3725ff032bc873'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xede8ae6f4ce564de7953cb756d3725ff032bc873'
  file: contracts/MWFBadge.sol
  line: 176
  has: require(signer != address(0), "invalid address");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xede8ae6f4ce564de7953cb756d3725ff032bc873'
  file: contracts/MWFBadge.sol
  line: 159
  has: function setAdminSigner
  says: setAdminSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xede8ae6f4ce564de7953cb756d3725ff032bc873'
  fn: getAdminSigner()(address)
  is: '0x0c5bf296aad5e1bc631469a4fd5d16a26bc75430'
  says: The signer it keeps in storage is 0x0c5bf296aad5e1bc631469a4fd5d16a26bc75430 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x0c5bf296aad5e1bc631469a4fd5d16a26bc75430'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isVerifiedCoupon recovers with ecrecover and accepts only _adminSigner (MWFBadge.sol:178), with no 1271 selector; the owner's setAdminSigner (line 159) rotates it; the signer has no code."
  claims: "5266e2f87c974cb352f252528285510ae30af53d869e6fb06becb08305fa7452"
related: []
---

## What happens

MWFBadge checks an ECDSA signature in isVerifiedCoupon and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAdminSigner changes the signer.

## Evidence

- [isVerifiedCoupon](https://etherscan.io/address/0xede8ae6f4ce564de7953cb756d3725ff032bc873#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAdminSigner](https://etherscan.io/address/0xede8ae6f4ce564de7953cb756d3725ff032bc873#code) changes the signer; only the owner can call it.
- The signer at the block is [0x0c5b…5430](https://etherscan.io/address/0x0c5bf296aad5e1bc631469a4fd5d16a26bc75430), an account without code.

## Reviewer notes

### Mechanism

isVerifiedCoupon (contracts/MWFBadge.sol, line 171) recovers a signer on line 175 and tests it on line 176 against the signer it keeps in storage (getAdminSigner() returns 0x0c5bf296aad5e1bc631469a4fd5d16a26bc75430). Neither isValidSignature selector is in the code, so that account is never asked. setAdminSigner (contracts/MWFBadge.sol, line 159) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
