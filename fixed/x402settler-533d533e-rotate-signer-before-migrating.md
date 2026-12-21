---
id: x402settler-533d533e-rotate-signer-before-migrating
format: 2
title: 'X402Settler: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x533d533e13a97c9299c60c3c32519f5c52748af1'
  name: X402Settler
  code: verified
  code_url: https://etherscan.io/address/0x533d533e13a97c9299c60c3c32519f5c52748af1#code
  copies: 1
  admin: '0xfa67c9403bf818c3c1237e326119b0e0ca3242e8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setFacilitator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x533d533e13a97c9299c60c3c32519f5c52748af1'
  file: cloakv2/X402Settler.sol
  line: 102
  has: return ecrecover(digest, v, r_, s) == facilitator;
  says: verifyGrant recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x533d533e13a97c9299c60c3c32519f5c52748af1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x533d533e13a97c9299c60c3c32519f5c52748af1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x533d533e13a97c9299c60c3c32519f5c52748af1'
  file: cloakv2/X402Settler.sol
  line: 60
  has: function setFacilitator
  says: setFacilitator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x533d533e13a97c9299c60c3c32519f5c52748af1'
  fn: facilitator()(address)
  is: '0xfa67c9403bf818c3c1237e326119b0e0ca3242e8'
  says: The signer it keeps in storage is 0xfa67c9403bf818c3c1237e326119b0e0ca3242e8 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xfa67c9403bf818c3c1237e326119b0e0ca3242e8'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: settled-condition
  source: '0x533d533e13a97c9299c60c3c32519f5c52748af1'
  file: cloakv2/X402Settler.sol
  line: 99
  has: if (!settled[requirementHash]) return false;
  says: verifyGrant returns false before any signature check unless the requirement is settled
  for:
  - what
  - evidence-1
  - notes
- id: settle-only-pool
  source: '0x533d533e13a97c9299c60c3c32519f5c52748af1'
  file: cloakv2/X402Settler.sol
  line: 74
  has: function recordSettlement(bytes32 requirementHash, bytes32 nullifier) external onlyPool {
  says: only the pool can record a settlement
  for:
  - what
  - evidence-2
  - notes
- id: no-settlement
  logs: '0x533d533e13a97c9299c60c3c32519f5c52748af1'
  topic: '0x170651f316bde520e85f746dca889e6e682e61f5fb18b86705e17a10b127ad07'
  from: 25347059
  count: 0
  says: no Settled event from the deployment block to the block, so no requirement is settled
  for:
  - what
  - evidence-3
  - notes
- id: pool-now
  call: '0x533d533e13a97c9299c60c3c32519f5c52748af1'
  fn: pool()(address)
  is: '0x63df5b15c0608505b1b3293ccd9b55741545a493'
  says: the pool at the block is 0x63df5b15c0608505b1b3293ccd9b55741545a493, the only address that can record a settlement
  for:
  - what
  - evidence-3
  - notes
- id: pool-calls-record
  selector: '0x63df5b15c0608505b1b3293ccd9b55741545a493'
  fn: recordSettlement(bytes32,bytes32)
  says: the pool's code holds the recordSettlement selector
  for:
  - notes
- id: pool-setter
  source: '0x533d533e13a97c9299c60c3c32519f5c52748af1'
  file: cloakv2/X402Settler.sol
  line: 59
  has: function setPool(address p) external onlyOwner { pool = p; emit PoolSet(p); }
  says: the owner can set the pool
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x533d533e13a97c9299c60c3c32519f5c52748af1'
  fn: owner()(address)
  is: '0xfa67c9403bf818c3c1237e326119b0e0ca3242e8'
  says: the owner at the block
  for:
  - what
  - evidence-3
  - notes
- id: owner-code
  code: '0xfa67c9403bf818c3c1237e326119b0e0ca3242e8'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, so an ECDSA key controls it
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0xfa67c9403bf818c3c1237e326119b0e0ca3242e8'
  min: 1
  says: the owner's account has sent transactions, so it can set a pool
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyGrant (X402Settler.sol:102) compares ecrecover with the stored facilitator; there is no 1271 path; owner-only setFacilitator (line 60) replaces it; the signer 0xfa67\u2026 has a 7702 delegation."
  claims: "2bfd0cc14e694a6f3191365977c25b222d9fd7e8d773b68dbd5fe44aceab915c"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyGrant (X402Settler.sol:99,102) needs settled then ecrecover == facilitator; owner-only setFacilitator (l.60) and setPool (l.59); node: signer/owner 0xfa67 delegated, nonce 17, 0 Settled logs"
  claims: "61683cbf68b2a4e7b01cc349a13382f2ad90ab49b0c657cf89a9d02c5bacca78"
related: []
---

## What happens

X402Settler's verifyGrant checks the stored facilitator's ECDSA signature only for a settled payment, and none is settled at the block. Only its pool records settlements, and the owner can set the pool; then a facilitator with real code breaks grants. It can be replaced first.

## Evidence

- [verifyGrant](https://etherscan.io/address/0x533d533e13a97c9299c60c3c32519f5c52748af1#code) returns false unless the payment is settled, then recovers the signature with ECDSA and accepts only the stored facilitator.
- [recordSettlement and setPool](https://etherscan.io/address/0x533d533e13a97c9299c60c3c32519f5c52748af1#code) settle a payment (the pool only) and set the pool (the owner only); setFacilitator replaces the signer.
- No payment is settled at the block; owner and signer are [0xfa67…42e8](https://etherscan.io/address/0xfa67c9403bf818c3c1237e326119b0e0ca3242e8), a delegated account.

## Reviewer notes

### Mechanism

verifyGrant (cloakv2/X402Settler.sol, line 96) recovers a signer on line 102 and tests it on line 102 against the signer it keeps in storage (facilitator() returns 0xfa67c9403bf818c3c1237e326119b0e0ca3242e8). Neither isValidSignature selector is in the code, so that account is never asked. setFacilitator (cloakv2/X402Settler.sol, line 60) writes it. The signer's account holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: verifyGrant returns false unless settled[requirementHash] (line 99); settled is written only by recordSettlement, which only the pool may call (line 74), and no Settled event was emitted from deployment (block 25,347,059) to the block. The pool is 0x63df…a493, a contract whose code holds the recordSettlement selector, and the owner, 0xfa67…42e8, an account with an EIP-7702 delegation that has sent transactions, can set another pool with setPool (line 59); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#519) states that no payment is settled, so verifyGrant returns false before any signature check, and that the pool records settlements and the owner can set the pool; migration notice and rating stand.
