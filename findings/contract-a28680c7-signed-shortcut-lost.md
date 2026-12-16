---
id: contract-a28680c7-signed-shortcut-lost
format: 2
title: Liquidity pair permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost; a holder can still call approve directly, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73'
  code: bytecode
  code_url: https://etherscan.io/address/0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit once a holder's account takes real code.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit
  for:
  - what
- id: permit-ok
  call: '0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73'
  data: '0xd505accf0000000000000000000000003d9531651bb41f6cbaab1050886afd348b307e2d000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bc49778b52d9ed17627121a7b79b470da9352297bb5bdf79e067537cda28efe4676f72fbf3ad7fadef545df852a8906af524d301b3fd8a4ad03a18d1e993823a7'
  is: 0x
  says: a permit signed with ECDSA by its owner (a fresh test key) goes through at the block, so the signed path
    is open
  for:
  - evidence-1
  - what
- id: permit-bad-owner
  call: '0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bc49778b52d9ed17627121a7b79b470da9352297bb5bdf79e067537cda28efe4676f72fbf3ad7fadef545df852a8906af524d301b3fd8a4ad03a18d1e993823a7'
  reverts_with: 'Libs: INVALID_SIGNATURE'
  says: 'the same signature with another owner named reverts: the recovered address must equal the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: msg-in-code
  bytecode: '0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73'
  has: 4c6962733a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text ''Libs: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: approve-direct
  call: '0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x3d9531651bb41f6cbaab1050886afd348b307e2d'
  is: true
  says: a holder can set the same allowance by calling approve, with no signature
  for:
  - action
  - justification
  - what
- id: tx-permit
  tx: '0x9fab88021217d5025799d306706b2bb8811f6405199ded6f593896d46430fe1b'
  to: '0x8f6884be0145bf19d38d462d8a2b2d9fd1ef62db'
  ok: true
  says: a router transaction carrying a permit signature succeeded
  for:
  - evidence-2
- id: log-approval
  logs: '0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 20127046
  to: 20127046
  count: 1
  says: the pair emitted an Approval in that transaction's block, the permit's allowance
  for:
  - evidence-2
- id: no-proxy
  storage: '0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: supply
  call: '0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73'
  fn: totalSupply()(uint256)
  is: 1000
  says: the liquidity token's supply is 1,000
  for:
  - notes
- id: supply-zero
  call: '0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all 1,000 sit at the zero address
  for:
  - notes
- id: token0
  call: '0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73'
  fn: token0()(address)
  is: '0x03f86c5ea2c3aa3e3662afc77438effb727734e6'
  says: token0 of the pair
  for:
  - notes
- id: token1
  call: '0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 is WETH
  for:
  - notes
- id: factory
  call: '0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73'
  fn: factory()(address)
  is: '0x73aef54708e4a44c468d98137e1531657520ff03'
  says: the factory that created the pair
  for:
  - notes
- id: gas-all
  bytecode: '0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73'
  has: 855afa
  says: 'the precompile call at offset 0x271f is DUP6 GAS STATICCALL: it forwards all remaining gas'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a28680c7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path, direct approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok passes and permit-bad-owner reverts at the block (signed path live), approve-direct keeps the act, no 1271 selector; tx 0x9fab\u2026 is removeLiquidityETHWithPermit (0xded9382a)"
  claims: "1436c28d65c675e6502532c64feb02158865da7962ba13ab4d7285c069a98b41"
related: []
---

## What happens

This liquidity pair lets a holder of its liquidity tokens approve a spender by an ECDSA-signed permit or by calling approve. At the block a fresh permit signed by its owner goes through. A holder whose account takes real code loses the permit; approve and an EIP-7702 delegation keep working.

## Evidence

- The [bytecode](https://etherscan.io/address/0xa28680c7b34bdaa1b97cfe9c4ecbe3923ff2fe73#code) recovers the permit signer with ecrecover and reverts unless it is the owner named in the call.
- A [removal of liquidity](https://etherscan.io/tx/0x9fab88021217d5025799d306706b2bb8811f6405199ded6f593896d46430fe1b) through a router used a signed permit on this pair.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) builds the EIP-2612 digest from DOMAIN_SEPARATOR and PERMIT_TYPEHASH, recovers the signer with the ecrecover precompile, forwarding all remaining gas, and reverts with 'Libs: INVALID_SIGNATURE' unless the recovered address equals the owner argument; it then sets the allowance. A permit signed for a fresh key, deadline far ahead, succeeds by eth_call at the block, so no pause or flag closes the path; its guards are the signer's deadline and the per-owner nonce. approve (0x095ea7b3) sets the caller's allowance with no signature. The code asks no ERC-1271 interface. Token0 is 0x03f86c5e…, token1 is WETH, and the factory is 0x73aef547…; the code has no upgrade path. Total supply of the liquidity token is 1,000, all at the zero address, so no holder has a balance at the block; anyone who adds liquidity becomes one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount for the recovery: permit's call to the precompile passes GAS (bytecode offset 0x271f), so there is no rated gas finding.
- Ruled out: an upgrade: the EIP-1967 implementation slot is empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
