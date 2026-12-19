---
id: contract-34f7328e-signed-shortcut-lost
format: 2
title: LP token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder's account takes real code; approve still works by
  a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34f7328e973cdbd782a5a55b6d5a774d4b651e3c'
  code: bytecode
  code_url: https://etherscan.io/address/0x34f7328e973cdbd782a5a55b6d5a774d4b651e3c#code
  copies: 4
  family: 8338e89fb97dca945778edd8c412a922
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Tell LP holders to use approve instead of permit before their accounts take real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x34f7328e973cdbd782a5a55b6d5a774d4b651e3c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the LP token has an EIP-2612 permit
  for:
  - action
  - evidence-1
  - what
- id: approve
  selector: '0x34f7328e973cdbd782a5a55b6d5a774d4b651e3c'
  fn: approve(address,uint256)
  says: the LP token has approve, called directly by the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transferfrom
  selector: '0x34f7328e973cdbd782a5a55b6d5a774d4b651e3c'
  fn: transferFrom(address,address,uint256)
  says: the LP token has transferFrom, which spends an allowance
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x34f7328e973cdbd782a5a55b6d5a774d4b651e3c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: compare
  bytecode: '0x34f7328e973cdbd782a5a55b6d5a774d4b651e3c'
  has: 5afa1580156116c8573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906116fe5750886001600160a01b0316816001600160a01b0316145b
  says: the precompile is called with all gas, and the recovered address must be non-zero and equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-reverts
  call: '0x34f7328e973cdbd782a5a55b6d5a774d4b651e3c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'permit with a signature the owner did not make reverts: the signer is checked'
  for:
  - evidence-1
  - what
- id: approve-call
  call: '0x34f7328e973cdbd782a5a55b6d5a774d4b651e3c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x0000000000000000000000000000000000000002'
  is: true
  says: approve by a direct call succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pair
  call: '0x6658c9ac57e9def076662ee95cef2b9389fc2b5c'
  fn: allPairs(uint256)(address)
  args:
  - 0
  is: '0x34f7328e973cdbd782a5a55b6d5a774d4b651e3c'
  says: the address is a pair of its factory
  for:
  - what
- id: token0
  call: '0x34f7328e973cdbd782a5a55b6d5a774d4b651e3c'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - what
- id: token1
  call: '0x34f7328e973cdbd782a5a55b6d5a774d4b651e3c'
  fn: token1()(address)
  is: '0xd85301d4ab345b901a0ef369f69f7e6ff06b97a3'
  says: token1 is the DCMC token
  for:
  - what
- id: token1-symbol
  call: '0xd85301d4ab345b901a0ef369f69f7e6ff06b97a3'
  fn: symbol()(string)
  is: DCMC
  says: token1's symbol is DCMC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34f7328e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Section9 WETH-DCMC pair whose LP permit accepts only an ECDSA signature from the
    owner named, beside approve and transferFrom: INFORMATIONAL under PQ-19 (was LOW). Bytecode, so a candidate.
    Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ecrecover result to equal owner (bytecode compare check, INVALID_SIGNATURE revert at the block); approve works directly and the code has no isValidSignature"
  claims: "fca8fbb9bef0681cf09b3087c278c362aea2b066324d7604d2646c25eb2730be"
related: []
---

## What happens

This WETH-DCMC exchange pair issues an LP token with a permit: it recovers the signer with ECDSA and requires it to be the owner named in the call. A holder whose account takes real code loses permit; approve and transferFrom still work, and an EIP-7702 delegation keeps permit working.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x34f7328e973cdbd782a5a55b6d5a774d4b651e3c#code) has permit, which reverts with INVALID_SIGNATURE unless the recovered address is the owner.
- The same [bytecode](https://etherscan.io/address/0x34f7328e973cdbd782a5a55b6d5a774d4b651e3c#code) has approve and transferFrom, which take no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair (LP token name 'Section9 LP', factory 0x6658...2b5c, pair 0 of 4; token0 WETH, token1 DCMC). permit (0xd505accf) builds the EIP-712 digest with the standard PERMIT_TYPEHASH and stored DOMAIN_SEPARATOR, calls the ecrecover precompile forwarding all gas (GAS STATICCALL at 0x16b6), and requires the result to be non-zero and equal to the owner argument (0x16d6-0x16fe), else reverts 'UniswapV2: INVALID_SIGNATURE'; then it sets the allowance. approve (0x095ea7b3) sets the caller's allowance directly; an eth_call of approve from an arbitrary account returns true at the block. transferFrom spends the allowance. A permit call with a made-up signature reverts with INVALID_SIGNATURE at the block. The pair holds WETH and DCMC reserves for its LP holders; the address zero holds the 1,000 minimum liquidity. No owner or upgrade path (the tool read no admin, upgradeable no).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271: the final isValidSignature selector 0x1626ba7e is absent from the code; the recovered address is compared directly with the owner.
- Ruled out: fixed gas: the precompile call forwards all gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a closed path: permit is open; the deadline is the caller's argument and a pair has no pause.
- Ruled out: copies: the factory's 3 other pairs (0xb883990b..., 0x7e42d9da..., 0xff596a5b...) run the same code family by the study's data and are their own rows.
- Ruled out: project: the LP token's name 'Section9 LP' is a lead to the team, not a slug backed by its own documentation; left out.

### Questions

- Who holds this pair's LP tokens (users or the operator)? Only Transfer logs since the pair's creation show it; the feeToSetter 0xca34f143... holds none, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
