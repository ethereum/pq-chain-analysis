---
id: contract-08c3aa30-signed-shortcut-lost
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
  address: '0x08c3aa300dd1ae74c161354c3f200df0efb8e8ac'
  code: bytecode
  code_url: https://etherscan.io/address/0x08c3aa300dd1ae74c161354c3f200df0efb8e8ac#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 5
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Tell LP holders to use approve instead of permit before their accounts take real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x08c3aa300dd1ae74c161354c3f200df0efb8e8ac'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the LP token has an EIP-2612 permit
  for:
  - action
  - evidence-1
  - what
- id: approve
  selector: '0x08c3aa300dd1ae74c161354c3f200df0efb8e8ac'
  fn: approve(address,uint256)
  says: the LP token has approve, called directly by the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transferfrom
  selector: '0x08c3aa300dd1ae74c161354c3f200df0efb8e8ac'
  fn: transferFrom(address,address,uint256)
  says: the LP token has transferFrom, which spends an allowance
  for:
  - evidence-2
  - justification
  - what
- id: compare
  bytecode: '0x08c3aa300dd1ae74c161354c3f200df0efb8e8ac'
  has: 5afa1580156116c6573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906116fc5750886001600160a01b0316816001600160a01b0316145b
  says: the precompile call forwards all gas, and the recovered address must be non-zero and equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-reverts
  call: '0x08c3aa300dd1ae74c161354c3f200df0efb8e8ac'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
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
- id: pair
  call: '0x61f5064955c632ed502e62ee1b73e578f478ed6f'
  fn: getPair(address,address)(address)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: '0x08c3aa300dd1ae74c161354c3f200df0efb8e8ac'
  says: the factory names this address its WETH-USDT pair
  for:
  - what
- id: token0
  call: '0x08c3aa300dd1ae74c161354c3f200df0efb8e8ac'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - what
- id: token1
  call: '0x08c3aa300dd1ae74c161354c3f200df0efb8e8ac'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-08c3aa30, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Uniswap V2-style WETH/USDT pair (the only pair of its factory): permit requires
    a non-zero ecrecover result equal to the owner, no ERC-1271 path; direct approve returns true: migration notice,
    INFORMATIONAL (PQ-19), down from the study''s LOW. Bytecode evidence, a candidate; the refuter agreed. Reader:
    no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's owner comparison (compare) and INVALID_SIGNATURE revert (permit-reverts) hold, and a direct approve from 0xdEaD returns true at the block, so the direct path stays open."
  claims: "3410ae0bde4505fb418706d4cca5ab99f821dcf36cb8cce6b20cb8dfab984e92"
related: []
---

## What happens

This WETH-USDT exchange pair issues an LP token with a permit: it recovers the signer with ECDSA and requires it to be the owner named in the call. A holder whose account takes real code loses permit; approve and transferFrom still work, and an EIP-7702 delegation keeps permit working.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x08c3aa300dd1ae74c161354c3f200df0efb8e8ac#code) has permit, which reverts with INVALID_SIGNATURE unless the recovered address is the owner.
- The same [bytecode](https://etherscan.io/address/0x08c3aa300dd1ae74c161354c3f200df0efb8e8ac#code) has approve and transferFrom, which take no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair (token name 'Uniswap V2', symbol UNI-V2), the only pair of factory 0x61f5...Ed6F (allPairsLength 1, getPair(WETH, USDT) returns this address); token0 WETH, token1 USDT. permit (0xd505accf) builds the EIP-712 digest, calls the ecrecover precompile forwarding all gas (GAS STATICCALL at 0x16b4), and requires the result to be non-zero and equal to the owner argument (bytecode 0x16d4-0x16fc), else reverts 'UniswapV2: INVALID_SIGNATURE'; it then sets the allowance. approve (0x095ea7b3) sets the caller's allowance directly and transferFrom spends it. A permit call with a made-up signature reverts with INVALID_SIGNATURE at the block. The pair code has no owner, pause or upgrade path; the factory's feeTo is zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the permit path has no isValidSignature call; the recovered address is compared directly with the owner argument (bytecode 0x16d4-0x16fc).
- Ruled out: fixed gas: the precompile call forwards all gas (GAS before STATICCALL at 0x16b4), so nothing breaks with nobody migrating.
- Ruled out: a closed path: permit is open; the deadline is the caller's argument and the pair has no pause.
- Ruled out: copies: the dossier lists no other address running this code.

### Questions

- Who holds this pair's LP tokens at block 26,438,999? The supply is 63,245,553,203, of which 1,000 sit at the zero address; the factory and its feeToSetter hold none. Whether the reserves belong to users or to the pair's operator needs the Transfer logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
