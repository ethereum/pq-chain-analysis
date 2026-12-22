---
id: wrappedasset-b8d692e4-signed-shortcut-lost
format: 2
title: wmGLO holders whose accounts take real code lose permit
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
  address: '0xb8d692e46d624b3c650282ed3011bf6d7b1db5e8'
  name: WrappedAsset
  code: verified
  code_url: https://etherscan.io/address/0x271ee4bf2b3d527267957ac753a7b76291d123b7#code
  proxy_of: '0x271ee4bf2b3d527267957ac753a7b76291d123b7'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x271ee4bf2b3d527267957ac753a7b76291d123b7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve
  source: '0x271ee4bf2b3d527267957ac753a7b76291d123b7'
  file: lib/grunt-v1.0.0/lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount)
  says: approve is a direct call that sets the caller's allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x271ee4bf2b3d527267957ac753a7b76291d123b7'
  file: lib/grunt-v1.0.0/lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer through the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xb8d692e46d624b3c650282ed3011bf6d7b1db5e8'
  fn: totalSupply()(uint256)
  is: 154460437093964913470377
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0xb8d692e46d624b3c650282ed3011bf6d7b1db5e8'
  fn: symbol()(string)
  is: wmGLO
  says: the token's symbol is wmGLO
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b8d692e4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; the live proxy of a removed bare implementation.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20.sol:389-460) requires the ecrecover result (staticcall line 448) to equal owner, no ERC-1271; approve (line 186) stays; supply non-zero, no pause"
  claims: "62ceb1e206dc4a464782715a1879e052e4055bc4ff6734396dd53e0ec69ab596"
related: []
---

## What happens

The wmGLO token wraps an underlying asset and lets a holder set an allowance with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x271ee4bf2b3d527267957ac753a7b76291d123b7#code) recovers the signer with the ecrecover precompile and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x271ee4bf2b3d527267957ac753a7b76291d123b7#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy (EIP-1967 slot names 0x271e...23b7, WrappedAsset) runs Solady's ERC20. permit (ERC20.sol line 389) builds the digest and calls ecrecover with staticcall (line 448); the recovered address must equal the holder. Nothing calls the holder's account. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits are refused; a delegated account still recovers. approve (line 186) sets the caller's own allowance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit (lines 389-460) only calls the ecrecover precompile.
- Ruled out: an unused proxy: totalSupply() is non-zero at the block and the proxy's implementation slot names this implementation.
- Ruled out: a second signed function: only permit recovers in this contract's source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
