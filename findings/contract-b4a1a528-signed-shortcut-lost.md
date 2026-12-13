---
id: contract-b4a1a528-signed-shortcut-lost
format: 2
title: Holders of this unverified token lose permit once their accounts take real code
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
  address: '0xb4a1a5281ce6dbcfa4d9e32476422fbba73db219'
  code: bytecode
  code_url: https://etherscan.io/address/0xb4a1a5281ce6dbcfa4d9e32476422fbba73db219#code
  copies: 1
  admin: '0x48f78953c86597af7bc490a2a3914cca0d95325a'
value:
  usd: 9
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0xb4a1a5281ce6dbcfa4d9e32476422fbba73db219'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - evidence-1
  - what
- id: approve-fn
  selector: '0xb4a1a5281ce6dbcfa4d9e32476422fbba73db219'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: recover
  bytecode: '0xb4a1a5281ce6dbcfa4d9e32476422fbba73db219'
  has: 5f6001888888886040515f8152602001604052604051612043949392919061337c565b6020604051602081039080840390855afa158015
  says: the code recovers a signer by a staticcall to the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: signer-eq
  bytecode: '0xb4a1a5281ce6dbcfa4d9e32476422fbba73db219'
  has: 73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461106957808a6040517f4b800e46
  says: permit compares the recovered address with the holder and reverts with ERC2612InvalidSigner when they differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb4a1a5281ce6dbcfa4d9e32476422fbba73db219'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb4a1a5281ce6dbcfa4d9e32476422fbba73db219'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-call
  call: '0xb4a1a5281ce6dbcfa4d9e32476422fbba73db219'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '5'
  from: '0x2222222222222222222222222222222222222222'
  is: true
  says: any account can set its own allowance by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xb4a1a5281ce6dbcfa4d9e32476422fbba73db219'
  fn: name()(string)
  is: Tether USD
  says: the token's name is Tether USD
  for:
  - what
- id: symbol
  call: '0xb4a1a5281ce6dbcfa4d9e32476422fbba73db219'
  fn: symbol()(string)
  is: USDT
  says: the token's symbol is USDT
  for:
  - what
- id: decimals
  call: '0xb4a1a5281ce6dbcfa4d9e32476422fbba73db219'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - what
- id: supply
  call: '0xb4a1a5281ce6dbcfa4d9e32476422fbba73db219'
  fn: totalSupply()(uint256)
  is: 10454024887536092265000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: paused
  call: '0xb4a1a5281ce6dbcfa4d9e32476422fbba73db219'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b4a1a528, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ERC20 named Tether USD (OpenZeppelin v5 ERC20Permit layout): permit by ECDSA only;
    approve works directly. INFORMATIONAL PQ-19 notice, not LOW. The name is not taken as proof it is Tether''s.
    Bytecode evidence, so a candidate. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode has permit and approve selectors, a staticcall to ecrecover, the recovered-vs-holder compare reverting with ERC2612InvalidSigner, no ERC-1271 selector; approve from any address returns true"
  claims: "d16f6a34451eb68ebae08adcc0ff0a41ff52966482c70cb610d97bd1b37c9ed4"
related: []
---

## What happens

This unverified token, named Tether USD (symbol USDT, 18 decimals), lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb4a1a5281ce6dbcfa4d9e32476422fbba73db219#code) recovers the signer with ECDSA and reverts unless it equals the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb4a1a5281ce6dbcfa4d9e32476422fbba73db219#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code is unverified; read from the bytecode. permit (selector 0xd505accf) checks the deadline (reverts with ERC2612ExpiredSignature), hashes the EIP-2612 Permit typehash with the holder's nonce, builds the EIP-712 digest and recovers the signer through a staticcall to the ecrecover precompile (address 1) that forwards all remaining gas. It then compares the recovered address with the holder argument and reverts with ERC2612InvalidSigner(signer, owner) when they differ; otherwise it sets the allowance. This is the OpenZeppelin v5 ERC20Permit shape. approve (0x095ea7b3) sets the caller's allowance directly: a call from an arbitrary address returns true at the block. Neither ERC-1271 selector is in the code, so a holder with real code has no signed path under EIP-8151; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: the staticcall to address 1 passes GAS, so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: a paused token: paused() is false at the block, so approve and permit are open.
- Ruled out: an unused address: totalSupply() is 10,454,024.887536092265 tokens at the block; the dossier lists no transaction calling it in the 90 days to the block and no copies.
- Ruled out: a project name: the code is unverified and nothing read names a team; the name Tether USD alone is not taken as Tether's.
- Ruled out: other owner-only functions: mint(address,uint256) and 0xdd85bf92 revert with OwnableUnauthorizedAccount for a stranger; the owner is an account with no code and nonce 40.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
