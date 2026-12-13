---
id: contract-8e45b8d5-signed-shortcut-lost
format: 2
title: FRAFF holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e45b8d508ff9a3205853f46e5982c9f2456d815'
  code: bytecode
  code_url: https://etherscan.io/address/0x8e45b8d508ff9a3205853f46e5982c9f2456d815#code
  copies: 2
  family: 1d72b3fde132aac29858ffb7038e1a46
  upgradeable: 'no'
  admin: '0x32931c1e38399de79aaf09f2ba67eca0cebd3ef6'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x8e45b8d508ff9a3205853f46e5982c9f2456d815'
  fn: name()(string)
  is: FeeRaffle
  says: the token's name is FeeRaffle
  for:
  - what
- id: symbol
  call: '0x8e45b8d508ff9a3205853f46e5982c9f2456d815'
  fn: symbol()(string)
  is: FRAFF
  says: the token's symbol is FRAFF
  for:
  - what
- id: supply
  call: '0x8e45b8d508ff9a3205853f46e5982c9f2456d815'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
  - whose
- id: permit-fn
  selector: '0x8e45b8d508ff9a3205853f46e5982c9f2456d815'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
  - whose
- id: approve-fn
  selector: '0x8e45b8d508ff9a3205853f46e5982c9f2456d815'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0x8e45b8d508ff9a3205853f46e5982c9f2456d815'
  has: 60208060808960015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8e45b8d508ff9a3205853f46e5982c9f2456d815'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x8e45b8d508ff9a3205853f46e5982c9f2456d815'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x8e45b8d508ff9a3205853f46e5982c9f2456d815'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000de0b6b3a76400008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00ee810d400802c9d4f59dd33659cc01cd3b691c477a8135e5b565dd65bc18660548be9d744bc75d89cd0d2e03d678c2ca408ae91fc3954f818337fe444db1d2'
  is: 0x
  says: 'a permit signed by a test key for its own address runs at the block: the signed path is live'
  for:
  - what
- id: permit-bad
  call: '0x8e45b8d508ff9a3205853f46e5982c9f2456d815'
  data: '0xd505accf000000000000000000000000333333333333333333333333333333333333333300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000de0b6b3a76400008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00ee810d400802c9d4f59dd33659cc01cd3b691c477a8135e5b565dd65bc18660548be9d744bc75d89cd0d2e03d678c2ca408ae91fc3954f818337fe444db1d2'
  reverts_with: '0xddafbaef'
  says: 'the same signature naming another owner reverts: the recovered address must be the owner'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8e45b8d5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FeeRaffle (FRAFF) token, unverified, read from bytecode: permit checks the Permit2 guard, deadline
    and nonce, then ecrecover with all gas, and accepts only the owner; no ERC-1271; approve works directly. In
    use: nearly the whole 1e27 supply sits in the Uniswap v4 PoolManager. A holder whose account takes real code
    loses permit only: migration notice, LOW to INFORMATIONAL, same pattern. Refuter agreed. Reader correction after
    the pre-filing check: executed calls now back the claims, a test-key permit runs at the block and the same signature
    naming another owner reverts 0xddafbaef. Candidate: bytecode evidence.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A test-key permit runs at the block and the same signature naming another owner reverts InvalidPermit 0xddafbaef (permit-ok, permit-bad); approve exists and no 1271 selector is in the code"
  claims: "81482308e2df062864dae9c9eeab272f338af8c076472b19f8cc62c4642430e0"
related: []
---

## What happens

The FeeRaffle (FRAFF) token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call; permit has no pause flag and is live. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8e45b8d508ff9a3205853f46e5982c9f2456d815#code) recovers the signer with the ecrecover precompile; the code holds no ERC-1271 selector to ask the holder's account.
- [approve](https://etherscan.io/address/0x8e45b8d508ff9a3205853f46e5982c9f2456d815#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code is unverified; judged from the bytecode and a decompilation. permit (0xd505accf) rejects an expired deadline, builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (DUP10 PUSH1 0x01 GAS STATICCALL), requires the recovered address to equal the owner argument (else InvalidPermit), bumps the nonce and sets the allowance. approve (0x095ea7b3) sets msg.sender's allowance directly; both refuse a non-infinite allowance for Permit2, which has a fixed infinite allowance. No isValidSignature selector (0x1626ba7e or 0x20c13b0b) is in the code, so a holder with real code has no signed path. Under EIP-8151 the recovery returns nothing for such an account; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, not a constant.
- Ruled out: an unused address: totalSupply() is 1e27 and the Uniswap v4 PoolManager holds almost all of it at the block.
- Ruled out: a pause on permit: the decompiled permit reads no flag; routerRestrict and midSwap guard transfers only.
- Ruled out: a proxy: no DELEGATECALL and empty proxy slots (tool facts).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
