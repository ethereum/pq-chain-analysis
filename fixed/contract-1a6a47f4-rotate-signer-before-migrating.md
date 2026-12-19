---
id: contract-1a6a47f4-rotate-signer-before-migrating
format: 2
title: Dormant signed path trusts a stored signer the owner can replace
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer the owner sets takes real code; the owner Safe can replace it with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d'
  code: decompiled
  code_url: code/0xe249f4ca723ef797b1dc9327ef14003c5abfbbb0bed8317b02cb2ec585955ed6.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xd00e1c6db37f9ca21bd209681d193c6cea2b6ed2'
value:
  usd: 13697
  basis: held
activity:
  txs_90d: 1623
impact: liveness
action: Set a new signer with setSigner, from the owner Safe, before any signer it sets moves its account to real
  code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d'
  has: 82805260015afa15
  says: the code calls the ecrecover precompile (address 1) with all gas
  for:
  - evidence-1
  - justification
  - what
- id: malle
  bytecode: '0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the recovery rejects high-s signatures, as OpenZeppelin ECDSA does
  for:
  - evidence-1
  - what
- id: badsig
  bytecode: '0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d'
  has: 635cd5d233
  says: the code reverts with BadSignature() when the signature does not pass
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
- id: no1271b
  bytecode: '0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d'
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 selector either
  for:
  - evidence-1
- id: fill
  call: '0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d'
  data: '0xb8631e7c000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a7842153fde380a864726d0e91f14f6ffab7d46c000000000000000000000000a7842153fde380a864726d0e91f14f6ffab7d46c000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0xa7842153fde380a864726d0e91f14f6ffab7d46c'
  reverts_with: '0x5cd5d233'
  says: a call to the signed path reverts with BadSignature at the block
  for:
  - what
- id: s4
  storage: '0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer slot is zero at the block
  for:
  - evidence-2
  - what
- id: s4now
  storage: '0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 26538999
  says: and still zero at block 26,538,999
  for:
  - evidence-2
  - what
- id: signer
  call: '0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: signer() returns the zero address
  for:
  - what
- id: setsel
  selector: '0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d'
  fn: setSigner(address)
  says: the code has setSigner(address)
  for:
  - action
  - justification
  - what
- id: setok
  call: '0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xd00e1c6db37f9ca21bd209681d193c6cea2b6ed2'
  is: 0x
  says: setSigner succeeds when the owner Safe calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setno
  call: '0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000beef'
  says: setSigner is refused for any other caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d'
  fn: owner()(address)
  is: '0xd00e1c6db37f9ca21bd209681d193c6cea2b6ed2'
  says: the owner is the Safe 0xd00e1c6d...6ed2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safethr
  call: '0xd00e1c6db37f9ca21bd209681d193c6cea2b6ed2'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two signatures
  for:
  - action
  - evidence-2
- id: safeowners
  call: '0xd00e1c6db37f9ca21bd209681d193c6cea2b6ed2'
  fn: getOwners()(address[])
  is:
  - '0x5cb358dba2d06915b55243ac8c0b91e32de1f6b6'
  - '0xe5246c4df6954c9f0a4b324b85eea51691b51fbd'
  - '0x5a85ceb2f25c2739599e3503f0d101718b979d3d'
  says: the owner Safe has three owners
  for:
  - notes
- id: safever
  call: '0xd00e1c6db37f9ca21bd209681d193c6cea2b6ed2'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner Safe runs version 1.4.1
  for:
  - evidence-2
- id: predeploy
  code: '0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d'
  is: empty
  at: 26341150
  says: the contract had no code at block 26,341,150
  for:
  - notes
- id: signerset
  logs: '0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d'
  topic: '0x9eaa897564d022fb8c5efaf0acdb5d9d27b440b2aad44400b6e1c702e65b9ed3'
  from: 26341151
  to: 26343150
  count: 1
  says: one SignerSet event in the deployment's first 2,000 blocks
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d'
  is: '5473497523'
  says: the contract holds 5,473.50 USDC
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1a6a47f4, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card shows ''whose funds not established''; set value.whose = operator, backed by
    the check that sweep(USDC, Safe, 5,473,497,523) (0x62c06767) returns 0x from the owner Safe 0xd00e1c6d…6ed2
    at 26,438,999 and reverts OwnableUnauthorizedAccount for 0xbeef. Everything else holds: a zero signer with a
    live owner Safe (nonce 3 -> 10 by 26,538,999) that can call setSigner is a dormant notice, not not-affected.'
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract: signed fill 0xb8631e7c checks an OpenZeppelin ECDSA recovery against the
    signer in slot 4, which is zero (set so at deployment), so the path is dormant; the owner Safe 0xd00e...6ed2
    (2 of 3, live) can set a signer with setSigner. LOW -> INFORMATIONAL PQ-17, liveness, candidate (unverified).
    Refuter agreed the notice stands and objected only that whose could be operator because the owner can sweep
    the USDC; the reader kept whose unset, as for TASKONFUND in #140: an owner sweep shows control, not whose the
    balance is.'
related: []
---

## What happens

Its signed path (selector 0xb8631e7c) checks an ECDSA signature against a stored signer; none is set, so the path is dormant and reverts. If a signer the owner sets later takes real code, the path reverts until the owner sets another; an EIP-7702 delegation keeps working.

## Evidence

- [The bytecode](https://etherscan.io/address/0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d#code) recovers signatures with ecrecover in OpenZeppelin's ECDSA shape, reverts with BadSignature and holds no ERC-1271 selector.
- [setSigner](https://etherscan.io/address/0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d#code) passes from the owner, a Safe 1.4.1 needing 2 of 3 owners, and is refused for others; the signer slot is zero at blocks 26,438,999 and 26,538,999.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. Selector 0xb8631e7c (no public name) takes a quote with a deadline, a taker that must be msg.sender (WrongTaker), an allowlisted tx.origin (OriginNotAllowed), a nonce bitmap (NonceUsed) and a signature; it loads the signer from slot 4 (signer(), 0x238ac933) and reverts with BadSignature (0x5cd5d233) unless the signature recovers to it. The recovery is OpenZeppelin's tryRecover shape: s-malleability bound, then STATICCALL to precompile 1 with all gas. An eth_call of 0xb8631e7c from 0xa7842153fde380a864726d0e91f14f6ffab7d46c (a CoW settlement solver that called recently) passes the earlier gates and reverts with BadSignature. setSigner (0x6c19e783) is owner-only (OwnableUnauthorizedAccount for others); owner() is the Safe 0xd00e1c6db37f9ca21bd209681d193c6cea2b6ed2 (1.4.1, threshold 2 of 3, nonce 1). The contract was deployed at block 26,341,151 (no code at 26,341,150) with a SignerSet event carrying the zero address. Not re-runnable as one check: an eth_getLogs scan of SignerSet in 2,000-block steps from 26,341,151 to 26,538,999 found only that one event, so no signer has been set up to block 26,538,999. The contract is in use by other paths: its operator 0xeefc3ae6501541d549c1a61258672fa7e8fe2626 (no code, nonce 545) calls 0x56242fad directly, and CoW settlements call it; those paths recover no signature (the study's traced transactions recorded none).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: A path closed for good: the signer is unset, but the owner Safe, a live 2-of-3 Safe, can set one with setSigner (eth_call passes).
- Ruled out: A fixed gas amount: the recovery STATICCALL is given GAS.
- Ruled out: Not affected because unused: the address had 1,623 transactions in 90 days and holds 5,473.50 USDC among its tokens; only the signed path is dormant.
- Ruled out: The operator's signature-free path (0x56242fad) is a separate operator act; whether it offers the same fill to the signer's users is not settled from bytecode, so the card does not claim a direct route.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
