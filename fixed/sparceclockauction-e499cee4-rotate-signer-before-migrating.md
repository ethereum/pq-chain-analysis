---
id: sparceclockauction-e499cee4-rotate-signer-before-migrating
format: 2
title: 'SPARCEClockAuction: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe499cee42868a0b4f8ac2152a77b012530b361e4'
  name: SPARCEClockAuction
  code: verified
  code_url: https://etherscan.io/address/0xe499cee42868a0b4f8ac2152a77b012530b361e4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3a91ece2a4dabd5f9f8086c2161d7d3edd3c8eb7'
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
  source: '0xe499cee42868a0b4f8ac2152a77b012530b361e4'
  file: SPARCEClockAuction.sol
  line: 552
  has: require(validateSig( msg.sender, _nftAddress, msg.value, nonce[msg.sender],signature) == signer,"Signature
    inv
  says: bid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe499cee42868a0b4f8ac2152a77b012530b361e4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe499cee42868a0b4f8ac2152a77b012530b361e4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe499cee42868a0b4f8ac2152a77b012530b361e4'
  file: SPARCEClockAuction.sol
  line: 605
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe499cee42868a0b4f8ac2152a77b012530b361e4'
  fn: signer()(address)
  is: '0x4692d0a3c639634cfc2ab87518c0d1c422b8bf92'
  says: The signer it keeps in storage is 0x4692d0a3c639634cfc2ab87518c0d1c422b8bf92 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4692d0a3c639634cfc2ab87518c0d1c422b8bf92'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: bid (line 552) accepts only a signature that ecrecovers to the stored signer, with no ERC-1271 path; owner-only setSigner (line 605) rotates it; the signer 0x4692\u2026bf92 has no code."
  claims: "6f7de4cf12394e47511a1362d672980f246493114841d8dd0a4e3886c86ab76f"
related: []
---

## What happens

SPARCEClockAuction accepts a call to bid only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [bid](https://etherscan.io/address/0xe499cee42868a0b4f8ac2152a77b012530b361e4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xe499cee42868a0b4f8ac2152a77b012530b361e4#code) changes the signer; only the owner can call it.
- The signer at the block is [0x4692…bf92](https://etherscan.io/address/0x4692d0a3c639634cfc2ab87518c0d1c422b8bf92), an account without code.

## Reviewer notes

### Mechanism

bid (SPARCEClockAuction.sol, line 541) recovers a signer on line 552 and tests it on line 552 against the signer it keeps in storage (signer() returns 0x4692d0a3c639634cfc2ab87518c0d1c422b8bf92). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (SPARCEClockAuction.sol, line 605) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
