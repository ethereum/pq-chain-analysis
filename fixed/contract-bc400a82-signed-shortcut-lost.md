---
id: contract-bc400a82-signed-shortcut-lost
format: 2
title: Zeus Swap LP holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed approval is lost: a holder can still call approve itself, so nothing is locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc400a82de87e82d2dafa9315543a5d6d3dacbc9'
  code: bytecode
  code_url: https://etherscan.io/address/0xbc400a82de87e82d2dafa9315543a5d6d3dacbc9#code
  copies: 49
  family: 407c1aaa5645fb5525b440149476f514
  upgradeable: 'no'
value:
  usd: 48
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit once your account runs real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: bytecode
checks:
- id: name
  call: '0xbc400a82de87e82d2dafa9315543a5d6d3dacbc9'
  fn: name()(string)
  args: []
  is: Zeus Swap LP Token
  says: the LP token names itself Zeus Swap LP Token on chain
  for:
  - what
- id: permit-sel
  selector: '0xbc400a82de87e82d2dafa9315543a5d6d3dacbc9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0xbc400a82de87e82d2dafa9315543a5d6d3dacbc9'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - what
- id: typehash
  bytecode: '0xbc400a82de87e82d2dafa9315543a5d6d3dacbc9'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit type for its signature
  for:
  - what
- id: recover-cmp
  bytecode: '0xbc400a82de87e82d2dafa9315543a5d6d3dacbc9'
  has: 5afa1580156118c2573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906118f85750886001600160a01b0316816001600160a01b0316145b
  says: after the recovery call with all remaining gas, the code requires the recovered address to be nonzero and
    equal to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0xbc400a82de87e82d2dafa9315543a5d6d3dacbc9'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'a failed comparison reverts with ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0xbc400a82de87e82d2dafa9315543a5d6d3dacbc9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code offers no ERC-1271 interface
  for:
  - notes
- id: approve-direct
  call: '0xbc400a82de87e82d2dafa9315543a5d6d3dacbc9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x7034394de2c3b3c0b7954347892028ea3bbdbf69'
  is: 'true'
  says: a holder can approve a spender by calling approve itself, with no signature
  for:
  - action
  - justification
- id: burn-sel
  selector: '0xbc400a82de87e82d2dafa9315543a5d6d3dacbc9'
  fn: burn(address)
  says: the pool pays its reserves out to LP holders who burn their tokens
  for:
  - whose
- id: supply
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbc400a82de87e82d2dafa9315543a5d6d3dacbc9'
  is: '47981382'
  says: the pool holds 47.98 USDT of its liquidity providers
  for:
  - whose
- id: permit-tx
  tx: '0x88e995aa292b01fa7945322ddde6bbd759d5377802ddd3ef8bfb9922d31331f3'
  to: '0x5389c0467010e318b581990d4a8222979fc001d2'
  ok: true
  says: a router call that removed liquidity with a permit succeeded in October 2020
  for:
  - evidence-2
- id: permit-used
  logs: '0xbc400a82de87e82d2dafa9315543a5d6d3dacbc9'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 11057036
  to: 11057036
  count: 1
  says: this pool emitted the Approval of that permit in the transaction's block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bc400a82, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19), candidate on bytecode. The Zeus Swap LP pair (LCS/USDT,
    Uniswap V2 fork) permit forwards all gas to the recovery and reverts INVALID_SIGNATURE unless it equals the
    owner, with no ERC-1271 path; approve works directly. It holds about $48 of USDT reserves. The refuter agreed,
    with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ecrecover result nonzero and equal to owner (recover-cmp bytecode) else INVALID_SIGNATURE; direct approve returns true; the 2020 removeLiquidityWithPermit emitted this pool's Approval"
  claims: "7380ba9136567b6da5cc5dfb122d53ec5c816caaaca3f9fa65c0619dfa5c195f"
related: []
---

## What happens

This Zeus Swap pool's LP token lets a holder approve a spender directly or by a permit signed with ECDSA. Permit requires the recovered address to be the holder, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0xbc400a82de87e82d2dafa9315543a5d6d3dacbc9#code) reverts a permit with INVALID_SIGNATURE unless the recovered address is nonzero and equals the owner.
- [A 2020 transaction](https://etherscan.io/tx/0x88e995aa292b01fa7945322ddde6bbd759d5377802ddd3ef8bfb9922d31331f3) removed liquidity from this pool with a signed permit.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 pair fork (name() is Zeus Swap LP Token, token0 LCS, token1 USDT). permit (selector 0xd505accf) increments nonces[owner], hashes the PERMIT_TYPEHASH struct under the 0x1901 domain prefix, calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x18b0), and requires the result to be nonzero and equal to owner, else reverts with 'UniswapV2: INVALID_SIGNATURE'; then it calls the internal approve. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it. approve (0x095ea7b3) sets the allowance of msg.sender with no signature, so the holder keeps the same right by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 49 addresses run this code.
- Ruled out: an ERC-1271 path: the selector isValidSignature(bytes32,bytes) is absent from the code.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL given all remaining gas (GAS before STATICCALL), so the higher price breaks nothing by itself.
- Ruled out: a not-in-use address: the pool holds 47.98 USDT and its LP supply is 1,769,610,416 at the block.
- Ruled out: a lost right: approve from a holder's own address returns true in a call at the block.
- Ruled out: 48 other addresses run this code; they were not reviewed here and each has its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
