---
id: contract-806228fe-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: 'Nothing locks: a holder with real code still sets allowances with approve; only signed permits stop.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x806228fe1baa66e585b520d8e7159b810a8a91dd'
  code: bytecode
  code_url: https://etherscan.io/address/0x806228fe1baa66e585b520d8e7159b810a8a91dd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 50
impact: liveness
action: 'Holders: set allowances with approve from your own account, not permit, once that account takes real code.'
evidence_level: bytecode
checks:
- id: name
  call: '0x806228fe1baa66e585b520d8e7159b810a8a91dd'
  fn: name()(string)
  is: ESMA EUR Compensation
  says: the token's name on chain
  for:
  - what
- id: symbol
  call: '0x806228fe1baa66e585b520d8e7159b810a8a91dd'
  fn: symbol()(string)
  is: EUR
  says: the token's symbol on chain
  for:
  - what
- id: permit-ok
  call: '0x806228fe1baa66e585b520d8e7159b810a8a91dd'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cf4866b5d14b59de2c5107d310438e2f9bb7b35e9bad5f46d6afe335577eb40bf54419d8148708a26ecd985595585e712ec5e26067af7d4f03e27db581b462e3e'
  is: 0x
  says: a permit signed with ECDSA by the owner's own key succeeds at the block
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permit-bad
  call: '0x806228fe1baa66e585b520d8e7159b810a8a91dd'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000001111000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cf4866b5d14b59de2c5107d310438e2f9bb7b35e9bad5f46d6afe335577eb40bf54419d8148708a26ecd985595585e712ec5e26067af7d4f03e27db581b462e3e'
  reverts_with: '0x8baa579f'
  says: 'the same signature for another owner reverts InvalidSignature: the recovered address must be the owner'
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x806228fe1baa66e585b520d8e7159b810a8a91dd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x0000000000000000000000000000000000001111'
  is: 'true'
  says: a holder sets an allowance by calling approve itself, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: no1271
  bytecode: '0x806228fe1baa66e585b520d8e7159b810a8a91dd'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - justification
  - what
- id: no-owner
  selector: '0x806228fe1baa66e585b520d8e7159b810a8a91dd'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - justification
- id: no-pause
  selector: '0x806228fe1baa66e585b520d8e7159b810a8a91dd'
  fn: paused()
  absent: true
  says: the code has no pause flag
  for:
  - justification
- id: no-proxy
  storage: '0x806228fe1baa66e585b520d8e7159b810a8a91dd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-806228fe, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ESMA EUR Compensation token (unverified): permit ECDSA only, approve direct; no admin, live.
    PQ-19 INFORMATIONAL candidate. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode and simulated permits show ECDSA-only permit recovering the owner, no 1271; approve direct; no admin, live. Candidate on bytecode; PQ-19 INFORMATIONAL."
  claims: "962439f409d8fcacd91bc2f150a6db174c6063e3370a4a6f988e50a1ea682bf8"
related: []
---

## What happens

This token (ESMA EUR Compensation, EUR) lets a holder set an allowance by ECDSA-signed permit or by calling approve itself. Permit works at the block and has no ERC-1271 path. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps both.

## Evidence

- In the [token's bytecode](https://etherscan.io/address/0x806228fe1baa66e585b520d8e7159b810a8a91dd#code), a permit signed by its owner succeeds at the block, one signed by another key reverts, and approve needs no signature.

## Reviewer notes

### Mechanism

Unverified ERC-20 with EIP-2612 permit (selector 0xd505accf, version 1.0.0, 6 decimals, supply 1e14 units). permit builds the EIP-712 digest with the standard Permit typehash and the owner's nonce, calls the ecrecover precompile with all remaining gas, and reverts InvalidSignature (0x8baa579f) when the recovered address is zero or differs from the owner argument; otherwise it writes the allowance. A simulated permit signed by a throwaway key for its own address returns without error at the block; the same signature with another owner reverts InvalidSignature. Under EIP-8151 an owner with real code recovers to nothing, so its permit reverts. approve(address,uint256) sets msg.sender's allowance with no signature and returns true. The code has no owner, pause or upgrade function; the only other custom error is InsufficientBalance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a closed or paused signed path: a correctly signed permit succeeds at the block, and the bytecode has no owner() or pause selector.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and no upgradeTo selector exists.
- Ruled out: a rated issue: the recovery forwards all gas (GAS opcode before STATICCALL), so no fixed gas amount breaks under EIP-8151; no replay is recorded for this code.
- Ruled out: other copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
