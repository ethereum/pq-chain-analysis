---
id: contract-d687759f-signed-shortcut-lost
format: 2
title: AUDX holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only permit by signature stops for holders with real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd687759f35bb747a29246a4b9495c8f52c49e00c'
  code: bytecode
  code_url: https://etherscan.io/address/0xd687759f35bb747a29246a4b9495c8f52c49e00c#code
  proxy_of: '0x0695bd8bef38930400141ee435615ca9a6d0607b'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell AUDX holders to approve by a direct call once their account takes real code; an EIP-7702 delegation
  keeps permit.
evidence_level: bytecode
checks:
- id: name
  call: '0xd687759f35bb747a29246a4b9495c8f52c49e00c'
  fn: name()(string)
  is: Aussie Dollar Token
  says: the proxy's token is named Aussie Dollar Token
  for:
  - what
- id: supply
  call: '0xd687759f35bb747a29246a4b9495c8f52c49e00c'
  fn: totalSupply()(uint256)
  is: '1590050000000000000000000'
  says: the token has a supply of 1,590,050 AUDX held by its holders
  for:
  - evidence-2
  - whose
- id: paused
  call: '0xd687759f35bb747a29246a4b9495c8f52c49e00c'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: permit
  selector: '0x0695bd8bef38930400141ee435615ca9a6d0607b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has an EIP-2612 permit function
  for:
  - what
- id: typehash
  bytecode: '0x0695bd8bef38930400141ee435615ca9a6d0607b'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the standard EIP-2612 Permit struct
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x0695bd8bef38930400141ee435615ca9a6d0607b'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-match
  bytecode: '0x0695bd8bef38930400141ee435615ca9a6d0607b'
  has: 6325c00723
  says: a recovered address other than the owner reverts with ERC2612InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0695bd8bef38930400141ee435615ca9a6d0607b'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: approve
  selector: '0x0695bd8bef38930400141ee435615ca9a6d0607b'
  fn: approve(address,uint256)
  says: a holder can set the same allowance by a direct approve call
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d687759f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the proxy does not hold 1,590,050 AUDX (its own balance is 0); it should say the
    token has a total supply of 1,590,050 AUDX held by its holders (the card was edited after this answer)'
- who: reader-65, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AUDX: ECDSA-only permit (bytecode), direct approve stays; candidate on bytecode evidence. PQ-19
    migration notice, INFORMATIONAL (was LOW): nothing breaks unless a holder moves its account to real code; the
    direct call stays. Correction from the refuter: 1,590,050 AUDX is total supply held by holders, not held by
    the proxy. Check accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: permit typehash, ecrecover STATICCALL with all gas, ERC2612InvalidSigner, no 0x1626ba7e; approve present; supply held by holders"
  claims: "e6e509914559b4ae308db5c1a9fe55b5cac65d21a7f5944be4e27a51a4c63277"
related: []
---

## What happens

The Aussie Dollar Token (AUDX) lets a holder approve a spender with an ECDSA-signed permit, which must recover to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and a direct approve call still works.

## Evidence

- [The token's code](https://etherscan.io/address/0x0695bd8bef38930400141ee435615ca9a6d0607b#code) recovers the permit signer with ecrecover and reverts unless it is the holder.
- [The proxy](https://etherscan.io/address/0xd687759f35bb747a29246a4b9495c8f52c49e00c#code) also offers a direct approve, and has a total supply of 1,590,050 AUDX held by its holders.

## Reviewer notes

### Mechanism

The proxy delegates to implementation 0x0695bd8b (unverified). permit (selector 0xd505accf) hashes the EIP-2612 Permit struct (typehash 0x6e71edae…), builds the EIP-712 digest, and recovers the signer with a STATICCALL to precompile 1 that forwards all remaining gas (PUSH1 1, GAS, STATICCALL). The recovered address is compared with the owner argument; on a mismatch it reverts with ERC2612InvalidSigner (0x4b800e46), otherwise it calls the internal approve. No ERC-1271 isValidSignature call exists in the code. approve (0x095ea7b3) gives the same allowance by a direct call from the holder. The token is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the implementation's code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS, so the higher EIP-8151 price breaks nothing by itself.
- Ruled out: unused implementation: the row's address is the proxy users call; it holds a live supply of 1,590,050 AUDX and is not paused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
