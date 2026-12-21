---
id: contract-193488a1-signed-shortcut-lost
format: 2
title: RareSwap WETH-RAT pool permit stops working for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost when a holder's account takes real code; approve stays open as a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x193488a10b9c5a12fb1c2b50bb4049798e6e4b6d'
  code: bytecode
  code_url: https://etherscan.io/address/0x193488a10b9c5a12fb1c2b50bb4049798e6e4b6d#code
  copies: 4
  family: e59ceaef3178348211ae536fb13cb362
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts take real code to use approve instead of permit; EIP-7702 delegations keep
  permit working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x193488a10b9c5a12fb1c2b50bb4049798e6e4b6d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: cmp
  bytecode: '0x193488a10b9c5a12fb1c2b50bb4049798e6e4b6d'
  has: 5afa1580156115d4573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b0381161580159061160a5750886001600160a01b0316816001600160a01b0316145b61165b57
  says: permit calls the recovery with all gas and continues only if the recovered address is non-zero and equals
    the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-msg
  bytecode: '0x193488a10b9c5a12fb1c2b50bb4049798e6e4b6d'
  has: 52617265537761703a20494e56414c49445f5349474e4154555245
  says: 'the failed comparison reverts with RareSwap: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: no-1271
  selector: '0x193488a10b9c5a12fb1c2b50bb4049798e6e4b6d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: approve-direct
  bytecode: '0x193488a10b9c5a12fb1c2b50bb4049798e6e4b6d'
  has: 5b60006106ff338484611fdc
  says: approve calls the internal approve with the caller as owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-approve
  bytecode: '0x193488a10b9c5a12fb1c2b50bb4049798e6e4b6d'
  has: 5b611666898989611fdc
  says: after the signature check permit calls the same internal approve
  for:
  - evidence-2
  - justification
  - what
- id: mint-sel
  selector: '0x193488a10b9c5a12fb1c2b50bb4049798e6e4b6d'
  fn: mint(address)
  says: LP tokens are minted to the address that adds liquidity
  for:
  - whose
- id: pair
  call: '0x16789fadac0ecb8f96c579edcc53ef6fd1269359'
  fn: getPair(address,address)(address)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - '0xE87F2577290faB0e0019a8bB3CA6A3762498f835'
  is: '0x193488a10B9C5a12fb1C2B50Bb4049798e6E4B6d'
  says: the RareSwap factory names this address its WETH pair with token 0xe87f2577
  for:
  - what
  - whose
- id: token1
  call: '0xe87f2577290fab0e0019a8bb3ca6a3762498f835'
  fn: symbol()(string)
  is: RAT
  says: the pool's second token is RAT
  for:
  - what
- id: supply
  call: '0x193488a10b9c5a12fb1c2b50bb4049798e6e4b6d'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-193488a1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RareSwap WETH-RAT pair, unverified: permit requires the ecrecover signer to equal the owner,
    no ERC-1271; approve stays direct; no LP tokens exist. LOW to INFORMATIONAL signed-shortcut notice (PQ-19),
    candidate (bytecode). Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the recovered address to be the owner (cmp, sig-msg); approve shares permit's internal setter (approve-direct, permit-approve)"
  claims: "26232f42404dd3b8040a8994d2727e5ed56df734688670b2bdceabcb879fc09b"
related: []
---

## What happens

This RareSwap pool of WETH and RAT lets LP-token holders grant allowances by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit only; approve still works. No LP tokens exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x193488a10b9c5a12fb1c2b50bb4049798e6e4b6d#code) requires the recovered address to be non-zero and equal to the owner, else reverts "RareSwap: INVALID_SIGNATURE".
- [approve](https://etherscan.io/address/0x193488a10b9c5a12fb1c2b50bb4049798e6e4b6d#code) sets the caller's allowance through the same internal function permit uses.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair fork (name RareSwap-LP). permit (0xd505accf, entry 0x0575) checks deadline >= block.timestamp (0x1470, revert RareSwap: EXPIRED), increments nonces[owner], builds the EIP-712 digest with PERMIT_TYPEHASH and the stored DOMAIN_SEPARATOR, calls the ecrecover precompile with all gas (0x15c2), requires recovered != 0 and recovered == owner (0x15e2-0x160e), else reverts RareSwap: INVALID_SIGNATURE, then jumps to the internal approve at 0x1fdc (0x165b). approve (0x095ea7b3, body 0x06f2) calls the same internal function with CALLER as owner. No isValidSignature call is on the path; no pause flag is read on the permit path before the recovery. Factory 0x16789fad...9359 getPair(WETH, RAT) returns this address; totalSupply is 0 and reserves are 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: the ERC-1271 selector 0x1626ba7e does not appear in the code, and permit compares only the recovered address with the owner (0x15e2-0x160e).
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x15c2), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: implementation-only code: the address is the factory's registered pair for WETH and RAT (getPair) with token0 and token1 set; it is not a proxy target.
- Ruled out: a stored signer or a re-checked signature: the recovered address is compared with the owner named in the same call and used in that call only.
- Ruled out: verified source: Sourcify and Blockscout hold no source for this address, so the card rests on bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
