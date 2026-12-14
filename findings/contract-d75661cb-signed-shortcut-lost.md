---
id: contract-d75661cb-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; that holder still approves and delegates by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd75661cb3dd299ac4e0a91c72f8d0bfe03876c81'
  code: bytecode
  code_url: https://etherscan.io/address/0xd75661cb3dd299ac4e0a91c72f8d0bfe03876c81#code
  copies: 3
  family: bc95e17910329e62ff0020de9f5931c2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve and delegate by direct call once their accounts take real code; EIP-7702 delegations
  keep signing.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xd75661cb3dd299ac4e0a91c72f8d0bfe03876c81'
  has: 60019060a0016020604051602081039080840390855afa1580
  says: the signature is recovered by a STATICCALL to the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-cmp
  bytecode: '0xd75661cb3dd299ac4e0a91c72f8d0bfe03876c81'
  has: 896001600160a01b0316816001600160a01b031614610991576040516325c0072360e11b
  says: permit reverts with ERC2612InvalidSigner unless the recovered address equals the owner argument
  for:
  - evidence-1
  - what
- id: bysig-acts
  bytecode: '0xd75661cb3dd299ac4e0a91c72f8d0bfe03876c81'
  has: 61085f8187610fdd565b6108698188610e4556
  says: delegateBySig uses the recovered signer's nonce and delegates the signer's votes
  for:
  - what
- id: approve-direct
  bytecode: '0xd75661cb3dd299ac4e0a91c72f8d0bfe03876c81'
  has: 336104ea8185856109cc56
  says: approve passes the caller to the same internal approve that permit uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  bytecode: '0xd75661cb3dd299ac4e0a91c72f8d0bfe03876c81'
  has: 336106f38183610e4556
  says: delegate passes the caller to the same internal delegate that delegateBySig uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-deadline
  bytecode: '0xd75661cb3dd299ac4e0a91c72f8d0bfe03876c81'
  has: 834211156108965760405163313c898160e11b
  says: permit's only time guard is the deadline in the call (ERC2612ExpiredSignature)
  for:
  - what
- id: bysig-expiry
  bytecode: '0xd75661cb3dd299ac4e0a91c72f8d0bfe03876c81'
  has: 5b834211156107da57604051632341d78760e11b
  says: delegateBySig's only time guard is the expiry in the call (VotesExpiredSignature)
  for:
  - what
- id: no-1271
  bytecode: '0xd75661cb3dd299ac4e0a91c72f8d0bfe03876c81'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0xd75661cb3dd299ac4e0a91c72f8d0bfe03876c81'
  has: 0b135d3f
  absent: true
  says: nor through the shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: no-owner
  selector: '0xd75661cb3dd299ac4e0a91c72f8d0bfe03876c81'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: no-paused
  selector: '0xd75661cb3dd299ac4e0a91c72f8d0bfe03876c81'
  fn: paused()
  absent: true
  says: the code has no paused flag getter
  for:
  - what
- id: no-pause
  selector: '0xd75661cb3dd299ac4e0a91c72f8d0bfe03876c81'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: underlying
  call: '0xd75661cb3dd299ac4e0a91c72f8d0bfe03876c81'
  fn: underlying()(address)
  is: '0x22c185ffe42750c476d45bb2f7e25a66cc87528f'
  says: the token wraps this underlying token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d75661cb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Holders whose accounts take real code lose
    permit and signed delegation. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks pass: ecrecover-only permit and delegateBySig (no 1271), approve/delegate pass CALLER to the same internals, only deadline/expiry guards, no owner or pause"
  claims: "298745fef2228570ad6edc75fa7cabd3d8ba370d48aed65c67c2da6487cea82d"
related: []
---

## What happens

This token wraps another token and lets holders approve spenders and delegate votes by signature or by direct call. Signatures are checked only by ECDSA recovery, so a holder whose account takes real code loses the signed path. The code has no owner or pause: the path is live.

## Evidence

- [Bytecode](https://etherscan.io/address/0xd75661cb3dd299ac4e0a91c72f8d0bfe03876c81#code): permit requires the recovered address to equal the owner; no ERC-1271 call exists.
- [Bytecode](https://etherscan.io/address/0xd75661cb3dd299ac4e0a91c72f8d0bfe03876c81#code): approve and delegate act for the caller directly, with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. permit (0xd505accf) checks block.timestamp <= deadline (0x0873), hashes the EIP-2612 typehash with the owner's nonce (mapping at slot 7, incremented), recovers through the precompile at 0x16cd with all gas, requires the result to equal owner (0x094d) and calls the internal approve 0x09cc. delegateBySig (0xc3cda520) checks expiry (0x07b6), hashes the delegation typehash, recovers, uses the signer's nonce (0x0fdd) and calls the internal delegate 0x0e45 for the signer (delegates mapping at slot 8). approve passes CALLER to 0x09cc (0x04df); delegate passes CALLER to 0x0e45 (0x06e9). There is one recovery site; the other STATICCALL reads decimals() of the immutable underlying.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor its shifted form 0b135d3f appears in the code.
- Ruled out: a fixed gas amount: the recovery STATICCALL passes GAS (0x16cc).
- Ruled out: a pause or owner: no owner(), paused() or pause() selector in the code; the only guards on the signed paths are the deadline or expiry the signer picks, its nonce and the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
