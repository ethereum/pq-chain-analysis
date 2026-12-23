---
id: x402settler-c4249362-rotate-signer-before-migrating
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
  address: '0xc4249362e755d6653bd7c5f2087dba713cd71063'
  name: X402Settler
  code: verified
  code_url: https://etherscan.io/address/0xc4249362e755d6653bd7c5f2087dba713cd71063#code
  copies: 2
  family: e658c868dcaeb61ceb7f90879b2fed62
  upgradeable: 'no'
  admin: '0x52959d7929a69989672e576dcae3b9cbd508741f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setFacilitator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc4249362e755d6653bd7c5f2087dba713cd71063'
  file: cloak/X402Settler.sol
  line: 100
  has: return ecrecover(digest, v, r_, s) == facilitator;
  says: verifyGrant recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc4249362e755d6653bd7c5f2087dba713cd71063'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc4249362e755d6653bd7c5f2087dba713cd71063'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc4249362e755d6653bd7c5f2087dba713cd71063'
  file: cloak/X402Settler.sol
  line: 58
  has: function setFacilitator
  says: setFacilitator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc4249362e755d6653bd7c5f2087dba713cd71063'
  fn: facilitator()(address)
  is: '0x52959d7929a69989672e576dcae3b9cbd508741f'
  says: The signer it keeps in storage is 0x52959d7929a69989672e576dcae3b9cbd508741f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x52959d7929a69989672e576dcae3b9cbd508741f'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: settled-condition
  source: '0xc4249362e755d6653bd7c5f2087dba713cd71063'
  file: cloak/X402Settler.sol
  line: 97
  has: if (!settled[requirementHash]) return false;
  says: verifyGrant returns false before any signature check unless the requirement is settled
  for:
  - what
  - evidence-1
  - notes
- id: settle-only-pool
  source: '0xc4249362e755d6653bd7c5f2087dba713cd71063'
  file: cloak/X402Settler.sol
  line: 72
  has: function recordSettlement(bytes32 requirementHash, bytes32 nullifier) external onlyPool {
  says: only the pool can record a settlement
  for:
  - what
  - evidence-2
  - notes
- id: no-settlement
  logs: '0xc4249362e755d6653bd7c5f2087dba713cd71063'
  topic: '0x170651f316bde520e85f746dca889e6e682e61f5fb18b86705e17a10b127ad07'
  from: 25338119
  count: 0
  says: no Settled event from the deployment block to the block, so no requirement is settled
  for:
  - what
  - evidence-3
  - notes
- id: pool-now
  call: '0xc4249362e755d6653bd7c5f2087dba713cd71063'
  fn: pool()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no pool is set at the block, so nobody can record a settlement
  for:
  - what
  - evidence-3
  - notes
- id: pool-setter
  source: '0xc4249362e755d6653bd7c5f2087dba713cd71063'
  file: cloak/X402Settler.sol
  line: 57
  has: function setPool(address p) external onlyOwner { pool = p; emit PoolSet(p); }
  says: the owner can set the pool
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xc4249362e755d6653bd7c5f2087dba713cd71063'
  fn: owner()(address)
  is: '0x52959d7929a69989672e576dcae3b9cbd508741f'
  says: the owner at the block
  for:
  - what
  - evidence-3
  - notes
- id: owner-code
  code: '0x52959d7929a69989672e576dcae3b9cbd508741f'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, so an ECDSA key controls it
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x52959d7929a69989672e576dcae3b9cbd508741f'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyGrant compares ecrecover with stored facilitator (line 100), no 1271 selector; owner (a live 7702-delegated EOA) can replace it via setFacilitator (line 58)."
  claims: "df89773f65a83311d4addea8a1ad81ae4cbfa95da789cd72fef35339badc9c50"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyGrant (cloak/X402Settler.sol:97-100) needs settled then ecrecover == facilitator; setFacilitator/setPool (57-58) onlyOwner; node: pool zero, no Settled logs, owner=signer live 7702 EOA"
  claims: "3c8507585f3454963a99f4d06923dcc7480b1e404cb060e17c98ff2f6abe6610"
related: []
---

## What happens

X402Settler's verifyGrant checks the stored facilitator's ECDSA signature only for a settled payment, and none is settled: no pool is set, and only the pool records settlements. The owner can set one with setPool; then a facilitator with real code breaks grants. It can be replaced first.

## Evidence

- [verifyGrant](https://etherscan.io/address/0xc4249362e755d6653bd7c5f2087dba713cd71063#code) returns false unless the payment is settled, then recovers the signature with ECDSA and accepts only the stored facilitator.
- [setPool and setFacilitator](https://etherscan.io/address/0xc4249362e755d6653bd7c5f2087dba713cd71063#code) set the only settlement reporter and replace the signer; only the owner can call them.
- No pool is set and no payment is settled at the block; owner and signer are [0x5295…741f](https://etherscan.io/address/0x52959d7929a69989672e576dcae3b9cbd508741f), a delegated account.

## Reviewer notes

### Mechanism

verifyGrant (cloak/X402Settler.sol, line 94) recovers a signer on line 100 and tests it on line 100 against the signer it keeps in storage (facilitator() returns 0x52959d7929a69989672e576dcae3b9cbd508741f). Neither isValidSignature selector is in the code, so that account is never asked. setFacilitator (cloak/X402Settler.sol, line 58) writes it. The signer's account holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: verifyGrant returns false unless settled[requirementHash] (line 97); settled is written only by recordSettlement, which only the pool may call (line 72), pool() is the zero address at the block and no Settled event was emitted from deployment (block 25,338,119) to the block. The owner, 0x5295…741f, an account with an EIP-7702 delegation that has sent transactions, can set a pool with setPool (line 57); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#519) states that no payment is settled, so verifyGrant returns false before any signature check, and that the owner can set a pool that records settlements; migration notice and rating stand.
