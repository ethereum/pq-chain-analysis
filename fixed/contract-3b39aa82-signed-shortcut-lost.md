---
id: contract-3b39aa82-signed-shortcut-lost
format: 2
title: INW-LP holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval breaks, for a holder who moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b39aa8206688ca05d6e3d7e22ca158634330acc'
  code: bytecode
  code_url: https://etherscan.io/address/0x3b39aa8206688ca05d6e3d7e22ca158634330acc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 6
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders with a direct approve call instead of
  a signed permit.
evidence_level: bytecode
checks:
- id: lpname
  call: '0x3b39aa8206688ca05d6e3d7e22ca158634330acc'
  fn: name()(string)
  args: []
  is: INW-LP
  says: the pool's LP token is named INW-LP
  for:
  - what
- id: permitsel
  selector: '0x3b39aa8206688ca05d6e3d7e22ca158634330acc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit entry point
  for:
  - action
  - what
- id: cmp
  bytecode: '0x3b39aa8206688ca05d6e3d7e22ca158634330acc'
  has: 5afa1580156116c1573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906116f75750886001600160a01b0316816001600160a01b031614
  says: the recovery forwards all gas, then requires the recovered address to be nonzero and equal to the owner
    argument
  for:
  - evidence-1
  - justification
  - what
- id: sigstr
  bytecode: '0x3b39aa8206688ca05d6e3d7e22ca158634330acc'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: badsig
  call: '0x3b39aa8206688ca05d6e3d7e22ca158634330acc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: a permit whose signature does not recover the named holder reverts
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x3b39aa8206688ca05d6e3d7e22ca158634330acc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: any holder can approve a spender by a direct call, without a signature
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3b39aa82, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Uniswap-V2-style INW/USDT pair whose permit accepts only an ECDSA signature from
    the named holder, with no ERC-1271 path; a direct approve still works, so a holder that moves to real code loses
    only the signed path: migration notice, INFORMATIONAL (PQ-19), down from the study''s LOW. Bytecode evidence,
    so a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit bytecode requires recovered==owner, reverting UniswapV2: INVALID_SIGNATURE (call confirms); direct approve returns true; name INW-LP read on chain"
  claims: "fd73acd32b456a304151aed78bc25c1b431383e2e52da8cd2b804aa0e5d5b7e8"
related: []
---

## What happens

This pool's INW-LP token lets a holder approve a spender with a signed permit: it recovers the signer and requires it to be the holder. A holder whose account takes real code can no longer permit; an EIP-7702 delegation keeps working, and approve by direct call stays open.

## Evidence

- [Contract bytecode](https://etherscan.io/address/0x3b39aa8206688ca05d6e3d7e22ca158634330acc#code): permit reverts with INVALID_SIGNATURE unless the recovered signer is the named holder.

## Reviewer notes

### Mechanism

Unverified code that matches the Uniswap V2 pair layout: selectors of permit (0xd505accf), approve, swap, mint, burn, skim, sync; name INW-LP; token0 Infiniteway (INW, 0x8030...232f), token1 USDT; factory 0x02d4...63ff. permit hashes the PERMIT_TYPEHASH struct with DOMAIN_SEPARATOR, calls the ecrecover precompile with all remaining gas (GAS before STATICCALL at 0x16af), then requires recovered != 0 and recovered == owner (0x16cf-0x16f6), else reverts 'UniswapV2: INVALID_SIGNATURE'; on success it sets the allowance. approve(address,uint256) sets the caller's allowance without a signature. Under EIP-8151 an owner whose account has real code recovers nothing, so permit reverts for that owner only. State at the block: reserves about 10.13 INW and 5.57 USDT, total supply 7,508,928,069,531 LP units, last reserve update at timestamp 1703734091 (2023-12-28), no calls in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS (0x16af), so the higher price breaks nothing by itself.
- Ruled out: an ERC-1271 path for holders with code: the only recovery check is the equality at 0x16cf-0x16f6, and the code has no 0x1626ba7e selector check in permit.
- Ruled out: a lost exit: permit only sets an allowance; transfer, transferFrom, approve and burn need no signature, so no funds are locked.
- Ruled out: whose money the reserves are: LP holders are known only from Transfer logs, which this review did not read, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
