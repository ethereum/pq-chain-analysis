---
id: contract-1feb0d05-signed-shortcut-lost
format: 2
title: LP holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and it can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1feb0d05439e59f356a2a41bcf7999c639d4867d'
  code: bytecode
  code_url: https://etherscan.io/address/0x1feb0d05439e59f356a2a41bcf7999c639d4867d#code
  copies: 2
  family: a51884d5b155c922bbae76cf1d3dc38d
  upgradeable: 'no'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not permit, once a holder's account takes real code.
evidence_level: bytecode
checks:
- id: token0
  call: '0x1feb0d05439e59f356a2a41bcf7999c639d4867d'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pair's first token is WETH
  for:
  - what
- id: token1
  call: '0x1feb0d05439e59f356a2a41bcf7999c639d4867d'
  fn: token1()(address)
  is: '0x514910771af9ca656af840dff83e8264ecf986ca'
  says: the pair's second token is LINK
  for:
  - what
  - whose
- id: linkbal
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1feb0d05439e59f356a2a41bcf7999c639d4867d'
  is: '206266816845655618'
  says: the pair holds 0.206 LINK
  for:
  - whose
- id: reserves
  bytecode: '0x1feb0d05439e59f356a2a41bcf7999c639d4867d'
  has: 50616e63616b653a20494e53554646494349454e545f4c4951554944495459
  says: the code is a liquidity pool whose reserves back its LP tokens (INSUFFICIENT_LIQUIDITY revert)
  for:
  - whose
- id: permit
  selector: '0x1feb0d05439e59f356a2a41bcf7999c639d4867d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ERC-2612 permit function
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0x1feb0d05439e59f356a2a41bcf7999c639d4867d'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the ERC-2612 Permit typehash
  for:
  - what
- id: recover
  bytecode: '0x1feb0d05439e59f356a2a41bcf7999c639d4867d'
  has: 60015afa15610b72576116959261198873ffffffffffffffffffffffffffffffffffffffff60005116801515908161198d575b5061203956
  says: the code calls the ecrecover precompile with all gas and checks the recovered address is non-zero before
    comparing it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalidsig
  bytecode: '0x1feb0d05439e59f356a2a41bcf7999c639d4867d'
  has: 73ffffffffffffffffffffffffffffffffffffffff831614
  says: 'the recovered address is compared with the owner argument; the failing branch reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: approve
  call: '0x1feb0d05439e59f356a2a41bcf7999c639d4867d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x00000000000000000000000000000000000000aa'
  is: true
  says: a holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1feb0d05, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2-style WETH/LINK pair. Its LP token''s permit recovers the holder with ecrecover,
    forwarding all gas, with no ERC-1271 path; approve by a direct call stays open. A migration notice (PQ-19, INFORMATIONAL,
    was LOW); a candidate on bytecode evidence; no team named, since no check shows one. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers and requires signer==owner with no ERC-1271 branch (recover, invalidsig ok) while direct approve succeeds (approve ok): exactly PQ-19's permit beside approve"
  claims: "f36d18bc3f092f7bbbf04f6bc48fb802bc67235f1fbdee0138c5c81cfeca7b40"
related: []
---

## What happens

This WETH/LINK pair lets an LP token holder approve a spender with a signed permit. The signer recovered from a permit must equal the holder, so a holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. A direct approve call from the holder still works.

## Evidence

- The pair's [bytecode](https://etherscan.io/address/0x1feb0d05439e59f356a2a41bcf7999c639d4867d#code) recovers the permit signer and reverts with INVALID_SIGNATURE unless it equals the holder.
- The same [bytecode](https://etherscan.io/address/0x1feb0d05439e59f356a2a41bcf7999c639d4867d#code) has approve, which a holder calls directly with no signature.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 style pair (revert strings 'Pancake: ...' and 'UniswapV2: ...'; token0 WETH, token1 LINK; factory 0x1097053fd2ea711dad45caccc45eff7548fcb362). permit (0xd505accf) builds the EIP-712 digest with the ERC-2612 Permit typehash and the owner's nonce, calls the ecrecover precompile with all remaining gas (PUSH1 0x01 GAS STATICCALL at 0x1953), then requires the result to be non-zero and equal to the owner argument (0x1975-0x19a8, then the require at 0x2039 that reverts 'UniswapV2: INVALID_SIGNATURE'). There is no code-size branch and no isValidSignature call. approve (0x095ea7b3) sets the caller's allowance with no signature; an eth_call from an arbitrary address returns true at the block. The pair's LINK balance equals its LINK reserve, so what it holds is the pool's liquidity.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the permit path goes from the recovery straight to the equality check and the INVALID_SIGNATURE revert; the selector 0x1626ba7e is not in the code.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS opcode), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a missing direct path: approve exists and an eth_call from an arbitrary address returns true at the block.
- Ruled out: the other address in this code family is not reviewed here; its state is its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
