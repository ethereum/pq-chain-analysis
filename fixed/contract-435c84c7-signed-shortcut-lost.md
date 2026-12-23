---
id: contract-435c84c7-signed-shortcut-lost
format: 2
title: OJEE vVault holders whose accounts take real code lose permit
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
  address: '0x435c84c702bb24e5bdd3b1d9df736cf80d856243'
  code: bytecode
  code_url: https://etherscan.io/address/0x435c84c702bb24e5bdd3b1d9df736cf80d856243#code
  proxy_of: '0x92d153a0aabf40ed82bffec0a8d81bc3b6ced6c6'
  copies: 4
  family: 775e61d5fcfa7ac8de7ec5b9078533a4
  upgradeable: 'yes'
  admin: '0xaec51a9a5ef162805aa928e13f32794a160ab4d6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: no-1271
  bytecode: '0x92d153a0aabf40ed82bffec0a8d81bc3b6ced6c6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x92d153a0aabf40ed82bffec0a8d81bc3b6ced6c6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: permit-fn
  selector: '0x92d153a0aabf40ed82bffec0a8d81bc3b6ced6c6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x92d153a0aabf40ed82bffec0a8d81bc3b6ced6c6'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: domain
  call: '0x435c84c702bb24e5bdd3b1d9df736cf80d856243'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xe370f527e348f7d83bb9aa7c8329a27b8b8e9df579c9fcf093974f7243762cfc'
  says: the token has an EIP-712 domain for signed permits
  for:
  - what
- id: name
  call: '0x435c84c702bb24e5bdd3b1d9df736cf80d856243'
  fn: name()(string)
  is: OJEE vVault
  says: the token's name on chain
  for:
  - what
- id: supply
  call: '0x435c84c702bb24e5bdd3b1d9df736cf80d856243'
  fn: totalSupply()(uint256)
  is: 932251498313317378455745854
  says: the token has shares outstanding
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-435c84c7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The OJEE vVault share token, an EIP-1967 proxy to unverified 0x92d1...c6c6: permit recovers one
    ECDSA signature (all gas) compared with the owner (OpenZeppelin''s ''invalid signature'' on a mismatch), no
    ERC-1271 selector, and approve is the direct path. A holder whose account takes real code loses only permit:
    a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL, a candidate on bytecode evidence and
    its open question (whether the bytes-signature permit form compares with the holder too). Holds no priced value;
    nothing called it in 90 days. The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: impl 0x92d153a0 has permit and approve; no 1626ba7e or 20c13b0b; its only signature check is one staticcall to precompile 1, and its other external calls are token or vault getters"
  claims: "0aa68c165d18096bf331f23d72fbea574b570da601d79cbb285d88bc9e60a4b8"
related: []
---

## What happens

The OJEE vVault share token lets a holder approve a spender with a signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x92d153a0aabf40ed82bffec0a8d81bc3b6ced6c6#code) behind this proxy has permit and approve, and no ERC-1271 call to ask a holder's account.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code. That code exposes permit(address,address,uint256,uint256,uint8,bytes32,bytes32), a second permit taking the signature as bytes (selector 0x9fd5a6cf), an EIP-712 DOMAIN_SEPARATOR and nonces(address), and approve(address,uint256). The scanner finds one ecrecover in it. Neither the final nor the legacy ERC-1271 selector is in the code, so a signed permit can only be checked by recovering the holder's address; under EIP-8151 that returns nothing for an account with real code. approve sets the caller's own allowance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code.
- Ruled out: an unused token: totalSupply() at this address is about 932 million shares at the block, though no transaction called it in the 90 days before it.
- Ruled out: how permit compares the recovered address could not be read from source: the code is unverified and no decompilation was used, so the card stays a candidate.

### Questions

- The code is unverified: does permit (both selectors) require the ECDSA-recovered address to equal the holder, with no other way to accept a holder with real code?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
