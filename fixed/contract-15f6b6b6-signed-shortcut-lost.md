---
id: contract-15f6b6b6-signed-shortcut-lost
format: 2
title: MARCO LP holders whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves to real code, and that holder can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15f6b6b609cc2e3d8e4a355c76c99b3956954664'
  code: bytecode
  code_url: https://etherscan.io/address/0x15f6b6b609cc2e3d8e4a355c76c99b3956954664#code
  copies: 6
  family: 6983930c3c1e7f73991cbcbb2b5cf0c6
  upgradeable: 'no'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell LP holders to approve by a direct call, not a signed permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x15f6b6b609cc2e3d8e4a355c76c99b3956954664'
  fn: name()(string)
  is: MARCO LPs
  says: the LP token names itself MARCO LPs
  for:
  - what
- id: token0
  call: '0x15f6b6b609cc2e3d8e4a355c76c99b3956954664'
  fn: token0()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the pair's token0 is USDC
  for:
  - what
- id: token1
  call: '0x15f6b6b609cc2e3d8e4a355c76c99b3956954664'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pair's token1 is WETH
  for:
  - what
- id: permit-ok
  call: '0x15f6b6b609cc2e3d8e4a355c76c99b3956954664'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0xa4c30022e4f557495cf07e7000cdf8463e2cc9269a575b6748af80d937b15b55'
  - '0x499ca5b9336fd8e59eda64e53d6e0b4b4094581f0069ac9b6e828d363402f0ee'
  is: []
  says: a permit signed with ECDSA by the named owner (test key 1) is accepted
  for:
  - evidence-1
  - what
  - whose
- id: permit-other
  call: '0x15f6b6b609cc2e3d8e4a355c76c99b3956954664'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0xa4c30022e4f557495cf07e7000cdf8463e2cc9269a575b6748af80d937b15b55'
  - '0x499ca5b9336fd8e59eda64e53d6e0b4b4094581f0069ac9b6e828d363402f0ee'
  reverts_with: 'DEX: INVALID_SIGNATURE'
  says: 'the same signature with another owner named is refused: the recovered address must equal the owner'
  for:
  - evidence-1
  - justification
  - what
- id: reason
  bytecode: '0x15f6b6b609cc2e3d8e4a355c76c99b3956954664'
  has: 4445583a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert reason DEX: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: approve
  call: '0x15f6b6b609cc2e3d8e4a355c76c99b3956954664'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x000000000000000000000000000000000000beef'
  is: true
  says: a holder can approve a spender by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x15f6b6b609cc2e3d8e4a355c76c99b3956954664'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: supply
  call: '0x15f6b6b609cc2e3d8e4a355c76c99b3956954664'
  fn: totalSupply()(uint256)
  is: 20020000000
  says: 'LP tokens are outstanding: the pair''s reserves belong to their holders'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-15f6b6b6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2 pair fork (MARCO LP, USDC/WETH): permit by ECDSA only, reverting on a zero
    or wrong signer; approve works directly. INFORMATIONAL PQ-19 notice, not LOW. Bytecode evidence, so a candidate.
    Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: simulated permit succeeds for the signing owner and reverts DEX: INVALID_SIGNATURE for another; approve succeeds by direct call; 1626ba7e absent from the bytecode"
  claims: "946f3dd8f5ae45f38f1f76578501c945a2b37b44c8d1d9ee7491c5dfeff6fa8b"
related: []
---

## What happens

This USDC/WETH pair's LP token lets a holder approve a spender by an ECDSA-signed permit or a direct approve call. Permit accepts only a signature that recovers the named owner, so a holder whose account takes real code loses it; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x15f6b6b609cc2e3d8e4a355c76c99b3956954664#code) accepts a signature by the named owner and reverts with "DEX: INVALID_SIGNATURE" when another owner is named.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 pair fork: name() 'MARCO LPs', symbol 'MARCO-LP', token0 USDC, token1 WETH, factory 0x149e...3680. Its selectors match UniswapV2Pair, including permit (0xd505accf), DOMAIN_SEPARATOR, PERMIT_TYPEHASH and nonces. A simulated permit at the block, signed with the public test key 1 for owner 0x7e5f...5bdf, spender 0x...dead, value 1, nonce 0, deadline 4102444800, over this pair's DOMAIN_SEPARATOR, succeeds; the same signature with 0x...dead named as owner reverts with 'DEX: INVALID_SIGNATURE'. So permit recovers the signer with ECDSA and requires it to equal the named owner. approve(address,uint256) is a direct call any holder makes without a signature. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner while approve keeps working. The pair holds about 0.90 USDC and 0.00048 WETH in reserves; 20,020,000,000 LP units are outstanding, 1,000 of them locked at the zero address.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: an upgrade path or proxy: the scaffold reads the code as not upgradeable and no proxy; the selectors are those of a plain Uniswap V2 pair.
- Ruled out: a rated issue: nothing fails under the change unless a holder moves to real code; the study's scan found no fixed gas amount for the recovery and the dossier lists no replays.
- Ruled out: copies: five other addresses run this code (the study's data) and the copies table lists no proxy for this address; this card covers this address only.
- Ruled out: who holds the LP tokens and whether any holder has used permit: that needs Transfer logs, which I did not read; the card does not say.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
