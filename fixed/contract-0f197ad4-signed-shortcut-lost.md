---
id: contract-0f197ad4-signed-shortcut-lost
format: 2
title: WSM-WETH LP holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until an LP holder moves to real code; that holder can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f197ad4e350e0c7805821d41ee5aa51acf6559e'
  code: bytecode
  code_url: https://etherscan.io/address/0x0f197ad4e350e0c7805821d41ee5aa51acf6559e#code
  copies: 4
  family: 9dbbc15ff4a52c5fa23648dba8df7eb9
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to use approve instead of permit before their accounts take real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x0f197ad4e350e0c7805821d41ee5aa51acf6559e'
  has: 5afa158015611751573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906117875750886001600160a01b0316816001600160a01b0316145b
  says: the recovery forwards all gas and the result must be non-zero and equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sel
  selector: '0x0f197ad4e350e0c7805821d41ee5aa51acf6559e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: permit-revert
  call: '0x0f197ad4e350e0c7805821d41ee5aa51acf6559e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: a signature that does not recover the owner is refused
  for:
  - evidence-1
- id: approve
  call: '0x0f197ad4e350e0c7805821d41ee5aa51acf6559e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can set an allowance by a direct call
  for:
  - action
  - justification
  - what
- id: token0
  call: '0x0f197ad4e350e0c7805821d41ee5aa51acf6559e'
  fn: token0()(address)
  is: '0xb62e45c3df611dce236a6ddc7a493d79f9dfadef'
  says: token0 is WSM
  for:
  - what
- id: token1
  call: '0x0f197ad4e350e0c7805821d41ee5aa51acf6559e'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 is WETH
  for:
  - what
- id: wsm
  call: '0xb62e45c3df611dce236a6ddc7a493d79f9dfadef'
  fn: symbol()(string)
  is: WSM
  says: token0's symbol is WSM
  for:
  - what
- id: supply
  call: '0x0f197ad4e350e0c7805821d41ee5aa51acf6559e'
  fn: totalSupply()(uint256)
  is: 1000
  says: 1,000 LP tokens exist
  for:
  - what
- id: bal0
  call: '0x0f197ad4e350e0c7805821d41ee5aa51acf6559e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all of them are held by the zero address
  for:
  - what
- id: router
  call: '0x0f197ad4e350e0c7805821d41ee5aa51acf6559e'
  fn: router()(address)
  is: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  says: the pool's router
  for:
  - what
- id: router-code
  code: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  is: contract
  says: the router has code at the block
  for:
  - what
- id: mint-router
  call: '0x0f197ad4e350e0c7805821d41ee5aa51acf6559e'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Only Router!
  says: mint is refused to any caller but the router
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0f197ad4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x0f197ad4 is the unverified LP token of a WSM-WETH Uniswap V2-style
    pool whose permit requires a non-zero recovered address equal to the owner, with no ERC-1271 or code-size branch
    and all gas forwarded; approve works directly. A holder whose account takes real code loses permit only: PQ-19,
    INFORMATIONAL, liveness. At the block only the zero address holds LP tokens (1,000), but the live router can
    still mint, so the path is not closed. Bytecode evidence only, so it stays a candidate. The refuter agreed with
    no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ECDSA-only check (cmp bytecode, INVALID_SIGNATURE revert) beside a direct approve (call true) fits PQ-19; tokens, supply, router and factory getPair re-read on node"
  claims: "c736e2de115fafcb33e1681743cee6b1fba52abc93ae8bf013702160e43dc7b2"
related: []
---

## What happens

This WSM-WETH pool's LP token accepts a permit signed with ECDSA; approve does the same by a direct call. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working. At the block only the zero address holds LP tokens; only its router can mint more.

## Evidence

- [permit](https://etherscan.io/address/0x0f197ad4e350e0c7805821d41ee5aa51acf6559e#code) (unverified code) requires the recovered address to be non-zero and equal to the owner.

## Reviewer notes

### Mechanism

The code is unverified; it is a Uniswap V2 pair variant (token0 WSM 0xb62e45c3, token1 WETH, factory 0x000603f2 whose getPair returns this address, and a router 0x47eff23a). permit (0xd505accf) builds the EIP-712 digest, calls the ecrecover precompile forwarding all gas, then requires recovered != 0 and recovered == owner, else reverts 'UniswapV2: INVALID_SIGNATURE'; the allowance is then set as approve sets it. approve (0x095ea7b3) sets the caller's allowance directly. mint reverts 'Only Router!' for any other caller. totalSupply is 1,000, all held by the zero address (the locked minimum liquidity), so no holder can use permit at the block; one could appear if the router mints.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for owners with code: after the recovery permit only compares the result with the owner and reverts otherwise (bytecode at 0x173f-0x1787).
- Ruled out: a fixed gas amount: the recovery call forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: a closed path: mint stays open to the router, which has code at the block, so a holder can appear (whether the router still offers adding liquidity was not read).
- Ruled out: replays: the family lists none; the other 3 addresses running this code are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
