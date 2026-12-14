---
id: contract-05edff9c-signed-shortcut-lost
format: 2
title: DimensionSwap LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05edff9c8a684934708d35495080cb10e7be5cdc'
  code: bytecode
  code_url: https://etherscan.io/address/0x05edff9c8a684934708d35495080cb10e7be5cdc#code
  copies: 2
  family: 5fd7b727e3d0a3c332dd07dfc951d28f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x05edff9c8a684934708d35495080cb10e7be5cdc'
  fn: name()(string)
  is: DimensionSwap LP Token
  says: name() returns DimensionSwap LP Token
  for:
  - what
- id: permit-fn
  selector: '0x05edff9c8a684934708d35495080cb10e7be5cdc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x05edff9c8a684934708d35495080cb10e7be5cdc'
  fn: approve(address,uint256)
  says: the code has the approve selector
  for:
  - action
  - justification
  - what
- id: bad-sig
  bytecode: '0x05edff9c8a684934708d35495080cb10e7be5cdc'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text UniswapV2: INVALID_SIGNATURE'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: all-gas
  bytecode: '0x05edff9c8a684934708d35495080cb10e7be5cdc'
  has: 90855afa
  says: the code holds GAS directly before STATICCALL at its one precompile call
  for:
  - notes
- id: no-1271
  bytecode: '0x05edff9c8a684934708d35495080cb10e7be5cdc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x05edff9c8a684934708d35495080cb10e7be5cdc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x05edff9c8a684934708d35495080cb10e7be5cdc'
  fn: totalSupply()(uint256)
  is: '1000'
  says: totalSupply() returns 1,000
  for:
  - what
- id: zero-holds
  call: '0x05edff9c8a684934708d35495080cb10e7be5cdc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: balanceOf(zero address) returns 1,000
  for:
  - what
- id: permit-tx
  tx: '0xe3a16024753142c22314a9707916702c2a8d068a9b462a1c8f660714c9cdd5bb'
  to: '0xa7eb68e7e619fa7baa1ee8f2ee02411ef3e1bd35'
  ok: true
  says: the transaction to the router 0xa7eb68e7e619fa7baa1ee8f2ee02411ef3e1bd35 succeeded
  for:
  - evidence-2
- id: permit-log
  logs: '0x05edff9c8a684934708d35495080cb10e7be5cdc'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 11386739
  to: 11386739
  count: 1
  has: 6d2b3a75955ce563a87bda07775d7e6191f6b1d2
  says: in block 11,386,739 the token emitted one Approval log naming 0x6d2b3a75955ce563a87bda07775d7e6191f6b1d2
  for:
  - evidence-2
- id: mint-fn
  selector: '0x05edff9c8a684934708d35495080cb10e7be5cdc'
  fn: mint(address)
  says: the code has the mint selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05edff9c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: DimensionSwap LP token permit is ECDSA-only, approve open; dormant
    (all shares at the zero address) but anyone can mint. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "e9bf03636bec2c9af266d8b4ec612ab22473a83c1ae7389e6c581d14d37872fa"
related: []
---

## What happens

This DimensionSwap LP token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The path is dormant: all 1,000 units of its supply sit at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x05edff9c8a684934708d35495080cb10e7be5cdc#code) refuses a signature that does not recover to the holder, and the code never asks the holder's account.
- In [this transaction through a router](https://etherscan.io/tx/0xe3a16024753142c22314a9707916702c2a8d068a9b462a1c8f660714c9cdd5bb), the token logged an approval by holder 0x6d2b3a75955ce563a87bda07775d7e6191f6b1d2.

## Reviewer notes

### Mechanism

The unverified runtime code is a Uniswap V2 pair: its selectors include permit(address,address,uint256,uint256,uint8,bytes32,bytes32) and approve(address,uint256), and its strings include 'UniswapV2: INVALID_SIGNATURE'. permit builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (GAS before STATICCALL, byte sequence 90855afa), and reverts with INVALID_SIGNATURE unless the recovered address is nonzero and equals the owner argument, then sets the allowance. Neither the final nor the legacy ERC-1271 selector is in the code. Under EIP-8151 an owner whose account has real code recovers nothing, so its permits fail; it can still call approve itself. totalSupply is 1,000 and balanceOf(zero address) is 1,000: only the locked minimum liquidity exists, so no account holds LP tokens to permit today. The code keeps mint(address), so a new liquidity provider would hold LP tokens again.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile takes GAS (opcode 0x5a) as its gas, so it forwards all remaining gas.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: the path closed for good: the code keeps mint(address), so a new liquidity provider would hold LP tokens and could use permit.
- Ruled out: a signature held by another party and checked later: permit checks the signature in the same call that uses it.
- Ruled out: the other address running this code, 0x36283ec1e99f2f96d805b0ce7d9e35713c26cc8f, is its own row and is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
