---
id: contract-014410b9-signed-shortcut-lost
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
  address: '0x014410b916d47f71ea01c1f57cb95e69ab1b15ea'
  code: bytecode
  code_url: https://etherscan.io/address/0x014410b916d47f71ea01c1f57cb95e69ab1b15ea#code
  copies: 8
  family: b1f969b5f47a22e0aa11a415508e6a84
  upgradeable: 'no'
value:
  usd: 86
  whose: operator
  basis: held
activity:
  txs_90d: 98
impact: liveness
action: Tell LP holders to use approve instead of permit before their accounts take real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x014410b916d47f71ea01c1f57cb95e69ab1b15ea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the LP token has an EIP-2612 permit
  for:
  - action
  - evidence-1
  - what
- id: approve
  selector: '0x014410b916d47f71ea01c1f57cb95e69ab1b15ea'
  fn: approve(address,uint256)
  says: the LP token has approve, called directly by the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transferfrom
  selector: '0x014410b916d47f71ea01c1f57cb95e69ab1b15ea'
  fn: transferFrom(address,address,uint256)
  says: the LP token has transferFrom, which spends an allowance
  for:
  - evidence-2
  - justification
  - what
- id: compare
  bytecode: '0x014410b916d47f71ea01c1f57cb95e69ab1b15ea'
  has: ffffffffffffffffffffffffffffffffffffffff811615801590611def57508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b
  says: the recovered address must be non-zero and equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-reverts
  call: '0x014410b916d47f71ea01c1f57cb95e69ab1b15ea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xe3e7d97867e2e020a16ff001f661f8b16bdb013d'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'SimplifiedSwap: INVALID_SIGNATURE'
  says: 'permit with a signature the owner did not make reverts: the signer is checked'
  for:
  - evidence-1
  - what
- id: pair
  call: '0x9b924161f8006d359d50f292509ef730a5ae9bb6'
  fn: allPairs(uint256)(address)
  args:
  - 1
  is: '0x014410b916d47f71ea01c1f57cb95e69ab1b15ea'
  says: the address is a pair of its factory
  for:
  - what
- id: token0
  call: '0x014410b916d47f71ea01c1f57cb95e69ab1b15ea'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - what
- id: token1
  call: '0x014410b916d47f71ea01c1f57cb95e69ab1b15ea'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is USDT
  for:
  - what
- id: supply
  call: '0x014410b916d47f71ea01c1f57cb95e69ab1b15ea'
  fn: totalSupply()(uint256)
  is: 1003857880130
  says: the LP token's supply
  for:
  - whose
- id: holder-balance
  call: '0x014410b916d47f71ea01c1f57cb95e69ab1b15ea'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe3e7d97867e2e020a16ff001f661f8b16bdb013d'
  is: 1003857879130
  says: 'one account holds every LP token but the 1,000 minimum liquidity: the reserves are its'
  for:
  - notes
- id: holder-code
  code: '0xe3e7d97867e2e020a16ff001f661f8b16bdb013d'
  is: empty
  says: the LP holder's account has no code
  for:
  - notes
- id: holder-nonce
  call: '0x014410b916d47f71ea01c1f57cb95e69ab1b15ea'
  fn: nonces(address)(uint256)
  args:
  - '0xe3e7d97867e2e020a16ff001f661f8b16bdb013d'
  is: 0
  says: the LP holder has never used permit here
  for:
  - notes
- id: holder-lp
  call: '0x014410b916d47f71ea01c1f57cb95e69ab1b15ea'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe3e7d97867e2e020a16ff001f661f8b16bdb013d'
  is: 1003857879130
  says: one account holds this pair's LP supply but 1,000
  for:
  - whose
- id: pair-of-factory
  call: '0x9b924161f8006d359d50f292509ef730a5ae9bb6'
  fn: allPairs(uint256)(address)
  args:
  - 1
  is: '0x014410b916d47f71ea01c1f57cb95e69ab1b15ea'
  says: the factory created this pair
  for:
  - whose
- id: factory-created
  tx: '0x68a1cd99c0ab0415b3f85a85f7284c15c188badfff839af0b15842fb0586fba8'
  ok: true
  says: the factory's creation transaction, sent by the LP holder 0xe3e7d978 (the factory is CREATE of that account
    at nonce 2)
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-014410b9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the money is the operator''s (value.whose operator), not users'': the only LP holder deployed
    the factory that created this pair and is the sole LP of all its pairs; the card should say operator''s funds
    (the card was edited after this answer)'
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Simplified Swap WETH-USDT pair (unverified code): permit recovers with ECDSA and requires the
    owner, no ERC-1271 path; approve does the same act by a direct call, so PQ-19, re-rated from the old LOW to
    INFORMATIONAL. The refuter objected that the only LP holder is the account that deployed the pair''s factory
    (and holds the factory''s other pairs too): the reader changed whose from users to operator, with the refuter''s
    checks. The factory''s 7 other pairs are copies listed on the task, no rows. A candidate: unverified code.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover (GAS STATICCALL at 0x1d6x) to equal owner, reverts INVALID_SIGNATURE at block; approve and transferFrom selectors present for the direct path"
  claims: "4912102bede1613f008da783bda207c29b37298a553c719525cf1474621f34c2"
related: []
---

## What happens

This WETH-USDT exchange pair issues an LP token with a permit: it recovers the signer with ECDSA and requires it to be the owner named in the call. A holder whose account takes real code loses permit; approve and transferFrom still work, and an EIP-7702 delegation keeps permit working.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x014410b916d47f71ea01c1f57cb95e69ab1b15ea#code) has permit, which reverts with INVALID_SIGNATURE unless the recovered address is the owner.
- The same [bytecode](https://etherscan.io/address/0x014410b916d47f71ea01c1f57cb95e69ab1b15ea#code) has approve and transferFrom, which take no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair (token name 'Simplified Swap', factory 0x9b92...9BB6, pair 1 of 8; token0 WETH, token1 USDT). permit (0xd505accf) checks the deadline, builds the EIP-712 digest with the standard PERMIT_TYPEHASH and the stored DOMAIN_SEPARATOR, increments nonces[owner], calls the ecrecover precompile with all gas, and requires the result to be non-zero and equal to the owner argument (bytecode 0x1da1-0x1def), else reverts 'SimplifiedSwap: INVALID_SIGNATURE'; it then sets the allowance. approve (0x095ea7b3) sets the caller's allowance directly; transferFrom spends it. A permit call with a made-up signature reverts with INVALID_SIGNATURE at the block. At the block one EOA holds all LP tokens but the 1,000 minimum liquidity; it has no code and its permit nonce is 0. No owner or upgrade path in the code (no admin read by the tool).

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: ERC-1271: the pair has no isValidSignature call on the permit path; the recovered address is compared directly with the owner.
- Ruled out: fixed gas: the precompile call forwards all gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a closed path: permit is open; the deadline is the caller's argument and the pair has no pause.
- Ruled out: copies: the factory's 7 other pairs run the same code (0x35ce9f98..., 0x8154b566..., 0x7a0865a8..., 0xd314bf96..., 0x9548f5c6..., 0x66bd7dca..., 0xba6ee5e4...); each has its own LP holders and is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
