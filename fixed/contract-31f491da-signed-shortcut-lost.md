---
id: contract-31f491da-signed-shortcut-lost
format: 2
title: TanosiaSwap LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31f491da0bda7e38e51c8ede5499ca5648887d9a'
  code: bytecode
  code_url: https://etherscan.io/address/0x31f491da0bda7e38e51c8ede5499ca5648887d9a#code
  copies: 4
  family: b1c28cda565c1436c29ff8c997d11eae
  upgradeable: 'no'
value:
  usd: 196
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: match
  bytecode: '0x31f491da0bda7e38e51c8ede5499ca5648887d9a'
  has: 5afa158015611805573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b0381161580159061183b5750886001600160a01b0316816001600160a01b0316145b61188c
  says: permit calls the ecrecover precompile with all gas and requires the recovered address to be nonzero and
    equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x31f491da0bda7e38e51c8ede5499ca5648887d9a'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c58d03851f8f9d863bdff1289fc89ea6635c84f9ab61ff806b955e1f15403fcd173ed24d4ffd38afa1c567f85b281ac465c3dc83899455f98e6da466b9f7873e7'
  is: ''
  says: a permit signed by the key of the owner named in the call is accepted
  for:
  - evidence-1
  - what
- id: permit-other
  call: '0x31f491da0bda7e38e51c8ede5499ca5648887d9a'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c58d03851f8f9d863bdff1289fc89ea6635c84f9ab61ff806b955e1f15403fcd173ed24d4ffd38afa1c567f85b281ac465c3dc83899455f98e6da466b9f7873e7'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same signature with another owner named is refused
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x31f491da0bda7e38e51c8ede5499ca5648887d9a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x31f491da0bda7e38e51c8ede5499ca5648887d9a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve
  call: '0x31f491da0bda7e38e51c8ede5499ca5648887d9a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000003'
  is: true
  says: a holder sets its own allowance by a direct call, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x31f491da0bda7e38e51c8ede5499ca5648887d9a'
  fn: name()(string)
  is: TanosiaSwap LP Token
  says: the token's name
  for:
  - what
- id: token0
  call: '0x31f491da0bda7e38e51c8ede5499ca5648887d9a'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: one side of the pair is WETH
  for:
  - what
- id: supply
  call: '0x31f491da0bda7e38e51c8ede5499ca5648887d9a'
  fn: totalSupply()(uint256)
  is: '226450044049454757442'
  says: 'the LP token has a supply at this address: it is in use here'
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x31f491da0bda7e38e51c8ede5499ca5648887d9a'
  is: '108863781344146085'
  says: the pair holds about 0.1089 WETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-31f491da, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A TanosiaSwap LP pair with WETH (unverified code, a Uniswap V2 copy, read from the bytecode):
    permit reverts unless ECDSA recovers the owner named in the call, with no ERC-1271 path, and a direct approve
    needs no signature. A holder whose account takes real code loses only the signed way: a migration notice (PQ-19),
    re-rated from the old LOW to INFORMATIONAL. In use (20 transactions in 90 days). A candidate: unverified code,
    and whose stays empty (no check reads who holds the LP tokens). The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and must equal the owner (bytecode match, permit-ok/permit-other calls); approve stays open (call true); no 1271 selector; no other card"
  claims: "3bf0e68ee2338a41491e24426abb2f48626bc0d0af268185746760173f17c91d"
related: []
---

## What happens

This TanosiaSwap LP token for a WETH pair lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x31f491da0bda7e38e51c8ede5499ca5648887d9a#code) accepts a signature only if it recovers the owner named in the call; it never asks that account.
- [approve](https://etherscan.io/address/0x31f491da0bda7e38e51c8ede5499ca5648887d9a#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code, a Uniswap V2 pair fork (its revert strings say UniswapV2). permit (0xd505accf) builds the EIP-712 digest from the stored domain separator and permit typehash, calls the ecrecover precompile with all remaining gas, and requires the recovered address to be nonzero and equal to the owner argument, else reverts with 'UniswapV2: INVALID_SIGNATURE'; on a match it sets the allowance. A simulated permit at the block signed by a throwaway key succeeds for that key's address and reverts for another owner. approve (0x095ea7b3) sets msg.sender's allowance directly; a simulated call returns true. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for it; approve stays open. No ERC-1271 selector is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (5a before STATICCALL), so the new price breaks nothing by itself.
- Ruled out: an address not in use: the token has a supply of about 226.45 LP and the pair holds about 0.1089 WETH at the block; the dossier lists 20 transactions in the 90 days to the block.
- Ruled out: funds locked: approve, transfer and burn take no signature, so nothing depends on permit.
- Ruled out: the family's 3 other addresses run the same code with their own state; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
