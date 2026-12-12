---
id: contract-0cd09044-signed-shortcut-lost
format: 2
title: LessSwap LP holders whose accounts take real code lose signed permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for holders with real code; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0cd09044befde117ba81933aa74a61ae4cb11ad4'
  code: bytecode
  code_url: https://etherscan.io/address/0x0cd09044befde117ba81933aa74a61ae4cb11ad4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell LP holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x0cd09044befde117ba81933aa74a61ae4cb11ad4'
  has: 5afa1580156117c1573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906117f75750886001600160a01b0316816001600160a01b031614
  says: permit calls the recovery precompile with all gas and compares the recovered address, non-zero, with the
    owner argument
  for:
  - evidence-1
  - justification
  - what
- id: revert
  bytecode: '0x0cd09044befde117ba81933aa74a61ae4cb11ad4'
  has: 4c657373537761703a20494e56414c49445f5349474e4154555245
  says: 'a mismatch reverts with LessSwap: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: permit-approve
  bytecode: '0x0cd09044befde117ba81933aa74a61ae4cb11ad4'
  has: 5b611851898989611dbe56
  says: after the check, permit jumps to the internal approve step at 0x1dbe
  for:
  - evidence-2
  - justification
  - what
- id: direct-approve
  bytecode: '0x0cd09044befde117ba81933aa74a61ae4cb11ad4'
  has: 6000610af0338484611dbe56
  says: approve calls the same internal approve step with the caller as owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x0cd09044befde117ba81933aa74a61ae4cb11ad4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x0cd09044befde117ba81933aa74a61ae4cb11ad4'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - evidence-2
  - what
- id: name
  call: '0x0cd09044befde117ba81933aa74a61ae4cb11ad4'
  fn: name()(string)
  is: LessSwap LP Token
  says: the token is a LessSwap LP token
  for:
  - what
  - whose
- id: supply
  call: '0x0cd09044befde117ba81933aa74a61ae4cb11ad4'
  fn: totalSupply()(uint256)
  is: '1493318452306807866'
  says: LP tokens are outstanding for liquidity providers
  for:
  - whose
- id: pair
  call: '0x3588087222912e7628f0b66f4b36e87b3b8865b0'
  fn: getPair(address,address)(address)
  args:
  - '0x63f88a2298a5c4aee3c216aa6d926b184a4b2437'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x0cd09044befde117ba81933aa74a61ae4cb11ad4'
  says: the LessSwap factory lists this address as its GAME/WETH pool
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0cd09044, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19), candidate (bytecode only): the LessSwap GAME/WETH LP token
    (listed by its factory''s getPair) accepts permit only when ecrecover returns the named holder, with no ERC-1271
    path; approve writes the same allowance by a direct call. whose users (LP tokens outstanding). Refuter agreed;
    no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: permit requires ecrecover to return the holder with no ERC-1271 path, and approve gives the same allowance by a direct call. PQ-19 at INFORMATIONAL, candidate on bytecode evidence."
  claims: "9a154142c59b59c9cf7cac4641019f6be5177b1e772c7c46885856a8a1b13616"
related: []
---

## What happens

This LessSwap pool's LP token lets a holder approve a spender with an ECDSA-signed permit. The recovered address must equal the holder named in the call, so a holder whose account takes real code can no longer permit; an EIP-7702 delegation keeps working. The holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x0cd09044befde117ba81933aa74a61ae4cb11ad4#code) recovers the signer with ecrecover and reverts with LessSwap: INVALID_SIGNATURE unless it equals the owner argument.
- [approve](https://etherscan.io/address/0x0cd09044befde117ba81933aa74a61ae4cb11ad4#code) sets the caller's allowance through the same internal step as permit, with no signature.

## Reviewer notes

### Mechanism

Unverified code, a Uniswap V2 pair fork (name LessSwap LP Token, factory 0x3588...65b0 returns this address for GAME/WETH). permit (0xd505accf) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x17af), and requires recovered != 0 and recovered == owner argument (0x17cf-0x17f6), else reverts 'LessSwap: INVALID_SIGNATURE'. On success it jumps to the internal _approve at 0x1dbe (0x1846-0x1850). approve (0x095ea7b3) calls the same 0x1dbe with CALLER as owner (0xae3-0xaef). So a holder whose account takes real code loses only the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code has one recovery and no call to the owner before or after it (0x17af-0x17f6).
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL), so the change in price breaks nothing by itself.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the code has no delegate-call.
- Ruled out: other signed functions: the pair's other functions (mint, burn, swap, skim, sync, transfer, transferFrom) take no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
