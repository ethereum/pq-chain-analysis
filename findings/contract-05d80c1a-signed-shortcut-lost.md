---
id: contract-05d80c1a-signed-shortcut-lost
format: 2
title: PEPEG token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05d80c1a207978463887f86c3701b44907de42d4'
  name: "UpegEngine"
  code: verified
  code_url: https://etherscan.io/address/0x05d80c1a207978463887f86c3701b44907de42d4#code
  copies: 10
  family: b07889624ed98e78f22f562e4705e7f9
  admin: '0x779feaad85ee20575650a7e9c5459bb5de25943c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: clone
  bytecode: '0x05d80c1a207978463887f86c3701b44907de42d4'
  has: 70858649241b9ca53d7364d5c96e4cc60db5e217
  says: the runtime code is a clone that delegates every call to the verified UpegEngine code
  for:
  - what
- id: permit-body
  source: '0x70858649241b9ca53d7364d5c96e4cc60db5e217'
  file: lib/solady/src/tokens/ERC20.sol
  line: 389
  has: permit
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x70858649241b9ca53d7364d5c96e4cc60db5e217'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - what
- id: match
  source: '0x70858649241b9ca53d7364d5c96e4cc60db5e217'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x70858649241b9ca53d7364d5c96e4cc60db5e217'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x70858649241b9ca53d7364d5c96e4cc60db5e217'
  has: 1626ba7e
  absent: true
  says: the delegate's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x05d80c1a207978463887f86c3701b44907de42d4'
  fn: symbol()(string)
  is: PEPEG
  says: the clone is a token with symbol PEPEG
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05d80c1a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree (no objection); the card checked with the node and accepted by a separate
    reviewer model (verify_card).'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner (ERC20.sol:448,454) with no ERC-1271; approve (line 186) stays direct; permit has no pause guard, so PQ-19 fits."
  claims: "f3121c63d99120820fb6df448af34a762a753aaa918ddeb503a1cd925afad13b"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the clone delegates to verified UpegEngine whose permit recovery (lines 448, 454) and direct approve (line 186) are read, with no ERC-1271 selector in the code"
  claims: "e62b6eaaf01107ec508cfecc612c2ec0af44423be6ce728060e65ea1ea101106"
related: []
---

## What happens

PEPEG is a token clone that lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x70858649241b9ca53d7364d5c96e4cc60db5e217#code) recovers the signer with the ecrecover precompile and reverts unless it is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x70858649241b9ca53d7364d5c96e4cc60db5e217#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal clone whose constant delegate is verified UpegEngine (Solady ERC20). permit (ERC20.sol line 389) recovers the signer on line 448 and requires it to equal the holder (line 454). approve (line 186) sets the caller's own allowance. Neither isValidSignature selector is in the delegate's code. Under EIP-8151 the recovery returns nothing for a holder with real code, so permit is refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: the clone is initialised (name PEPEG, supply and owner read at the block), so it is not a bare implementation.
- Ruled out: no ERC-1271 path for holders with code: neither selector is in the delegate's code.
- Ruled out: the dossier lists no call in the last 90 days, the study's row counts 41 transactions; the card does not claim the token idle.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
