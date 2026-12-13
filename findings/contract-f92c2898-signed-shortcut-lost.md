---
id: contract-f92c2898-signed-shortcut-lost
format: 2
title: AIR token holders whose accounts take real code lose signed permit
status: candidate
severity: INFORMATIONAL
justification: Only holders who move their account to real code lose permit; they can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf92c2898fd81865b991db3bbc3ce0eb00ccbba83'
  code: bytecode
  code_url: https://etherscan.io/address/0xf92c2898fd81865b991db3bbc3ce0eb00ccbba83#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 33
impact: liveness
action: Tell holders to use approve from their own account, not permit, once their account takes real code.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0xf92c2898fd81865b991db3bbc3ce0eb00ccbba83'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover-call
  bytecode: '0xf92c2898fd81865b991db3bbc3ce0eb00ccbba83'
  has: 4051602081039080840390855afa1580
  says: the recovery is a STATICCALL that forwards all remaining gas
  for:
  - what
- id: invalid-sig
  bytecode: '0xf92c2898fd81865b991db3bbc3ce0eb00ccbba83'
  has: 4149523a20696e76616c6964207369676e6174757265
  says: 'permit reverts with ''AIR: invalid signature'' when the recovered address is zero or not the owner'
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf92c2898fd81865b991db3bbc3ce0eb00ccbba83'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0xf92c2898fd81865b991db3bbc3ce0eb00ccbba83'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xf92c2898fd81865b991db3bbc3ce0eb00ccbba83'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '5'
  from: '0x0000000000000000000000000000000000000001'
  is: 'true'
  says: any account can set its own allowance by a direct call, with no signature
  for:
  - action
  - justification
  - what
  - whose
- id: balance-error
  bytecode: '0xf92c2898fd81865b991db3bbc3ce0eb00ccbba83'
  has: 45524332303a20696e73756666696369656e742062616c616e6365
  says: 'balances are kept per holder (ERC20: insufficient balance)'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f92c2898, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Airdrop AIR (unverified, no owner or admin): permit sets an allowance only when the recovered ECDSA
    signer is the named, nonzero owner, with no ERC-1271 path and all gas forwarded; a holder whose account takes
    real code loses permit but can still approve directly. PQ-19, INFORMATIONAL, a candidate on bytecode evidence.
    Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode has permit, an all-gas ecrecover STATICCALL and 'AIR: invalid signature', no ERC-1271 bytes; a direct approve call returns true at the block"
  claims: "059b3ae01f95562e0735f98c7262e2c56692f4dff7a1a496175bd544809bbbaa"
related: []
---

## What happens

The AIR token sets an allowance by permit when the recovered ECDSA signer equals the named owner. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Holders can still call approve themselves.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xf92c2898fd81865b991db3bbc3ce0eb00ccbba83#code) has permit, reverts with "AIR: invalid signature" and has no ERC-1271 selector.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. permit (0xd505accf) builds the EIP-712 digest from the stored domain separator and the standard Permit typehash, then STATICCALLs precompile 0x01 forwarding all remaining gas (GAS before STATICCALL, offset 0x5cf), so no gas amount is fixed. It requires the recovered address to be nonzero and equal to the owner argument, else reverts with "AIR: invalid signature", and then writes the allowance. approve (0x095ea7b3) sets the caller's allowance with no signature. The code has no owner or upgrade function and no ERC-1271 call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor its shifted form 0b135d3f is in the code.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS then STATICCALL), so the higher recovery price breaks nothing by itself.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the code has no DELEGATECALL.
- Ruled out: a signature another party holds and acts on later: permit only sets the holder's own allowance, which the holder can set directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
