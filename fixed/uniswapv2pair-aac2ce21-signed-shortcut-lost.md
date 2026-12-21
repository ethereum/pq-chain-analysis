---
id: uniswapv2pair-aac2ce21-signed-shortcut-lost
format: 2
title: LP holders of this pool whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals stop for a holder that moves to real code; a direct approve keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaac2ce218261175e1c672eb39e1423845a6b92ae'
  name: UniswapV2Pair
  code: verified
  code_url: https://etherscan.io/address/0xaac2ce218261175e1c672eb39e1423845a6b92ae#code
  copies: 2
  family: 61ff5a0e79c96051a556621045c5176c
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to approve spenders with a direct approve call before moving their accounts to real code.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xaac2ce218261175e1c672eb39e1423845a6b92ae'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xaac2ce218261175e1c672eb39e1423845a6b92ae'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: permit-body
  source: '0xaac2ce218261175e1c672eb39e1423845a6b92ae'
  file: UniswapV2Pair.sol
  line: 349
  has: function permit(address owner, address spender, uint value, uint deadline, uint8 v, bytes32 r, bytes32 s)
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xaac2ce218261175e1c672eb39e1423845a6b92ae'
  file: UniswapV2Pair.sol
  line: 358
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xaac2ce218261175e1c672eb39e1423845a6b92ae'
  file: UniswapV2Pair.sol
  line: 359
  has: recoveredAddress != address(0) && recoveredAddress == owner
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xaac2ce218261175e1c672eb39e1423845a6b92ae'
  file: UniswapV2Pair.sol
  lines:
  - 331
  - 332
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0xaac2ce218261175e1c672eb39e1423845a6b92ae'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
- id: mint-to
  source: '0xaac2ce218261175e1c672eb39e1423845a6b92ae'
  file: UniswapV2Pair.sol
  line: 574
  has: _mint(to, liquidity);
  says: LP tokens are minted to the liquidity provider
  for:
  - whose
- id: supply
  call: '0xaac2ce218261175e1c672eb39e1423845a6b92ae'
  fn: totalSupply()(uint256)
  is: 0
  says: no LP tokens exist at the block
  for:
  - what
- id: token1
  call: '0xaac2ce218261175e1c672eb39e1423845a6b92ae'
  fn: token1()(address)
  is: '0xca0206764ff50cd601124bca848bf07642608c1b'
  says: the pool's second token is this address
  for:
  - what
- id: token1-empty
  code: '0xca0206764ff50cd601124bca848bf07642608c1b'
  is: empty
  says: the second token's address has no code
  for:
  - what
- id: mint-balance1
  source: '0xaac2ce218261175e1c672eb39e1423845a6b92ae'
  file: UniswapV2Pair.sol
  line: 554
  has: uint balance1 = IERC20(token1).balanceOf(address(this));
  says: mint reads the second token's balance
  for:
  - what
- id: mint-reverts
  call: '0xaac2ce218261175e1c672eb39e1423845a6b92ae'
  fn: mint(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: adding liquidity reverts at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-aac2ce21-b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Uniswap V2 pair (idle): permit is ECDSA-only, a holder that takes real code keeps direct approve.
    PQ-19, INFORMATIONAL from LOW; project left empty (#797). Refuter agrees after revision. Copy 0xac5846f1 runs
    the same code; Uniswap V2 pairs get no copy card.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares ecrecover with owner, no 1271 selectors; approve direct; totalSupply 0 and token1 has no code, so mint reverts"
  claims: "f3c4fda2ed165f5ad5d72441da0e117f30786cc7e9ad49a64acfb75235f843eb"
related: []
---

## What happens

This pool lets an LP token holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No LP tokens exist; adding liquidity reverts, as the pool's second token address has no code.

## Evidence

- [permit](https://etherscan.io/address/0xaac2ce218261175e1c672eb39e1423845a6b92ae#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xaac2ce218261175e1c672eb39e1423845a6b92ae#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (UniswapV2Pair.sol, line 349) builds an EIP-712 digest, recovers the signer on line 358 and requires it to be non-zero and equal to owner on line 359 before setting the allowance. approve (line 331) sets msg.sender's allowance directly. Under EIP-8151 an owner whose account has real code recovers nothing, so permit reverts for it; approve still works. At the block totalSupply is 0 and the reserves are 0: the pool never held liquidity. token1 is 0xca0206764ff50cd601124bca848bf07642608c1b, an account with no code and nonce 9; mint reads IERC20(token1).balanceOf (line 554), which reverts on an address without code, so mint reverts. The pool can only start if that account gains code (for example an EIP-7702 delegation by its key holder), so the path is not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: An upgrade or admin path: the factory sets token0 and token1 once in initialize; the code has no owner function over permit.
- Ruled out: Another copy of this code, 0xac5846f156c3c64648c50a9eca35d6cdcd2094f8, has LP tokens in supply; it is its own row, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
