---
id: contract-17d668c3-signed-shortcut-lost
format: 2
title: LP holders whose accounts take real code lose permit on this USDC/WETH pair
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only for a holder whose account takes real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17d668c38bf59aac5cb29219cfb22d48357489a3'
  code: bytecode
  code_url: https://etherscan.io/address/0x17d668c38bf59aac5cb29219cfb22d48357489a3#code
  copies: 6
  family: 9005ea183181962aafc1e54b5f9c5b2e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x17d668c38bf59aac5cb29219cfb22d48357489a3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - justification
  - what
- id: approve-sel
  selector: '0x17d668c38bf59aac5cb29219cfb22d48357489a3'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - action
- id: typehash
  call: '0x17d668c38bf59aac5cb29219cfb22d48357489a3'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the permit message is the EIP-2612 Permit struct
  for:
  - what
- id: permit-cmp
  bytecode: '0x17d668c38bf59aac5cb29219cfb22d48357489a3'
  has: 612ccf57508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16
  says: after a nonzero check, the recovered address is compared with the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-msg
  bytecode: '0x17d668c38bf59aac5cb29219cfb22d48357489a3'
  has: 50616e63616b653a20494e56414c49445f5349474e4154555245
  says: 'a mismatch reverts with ''Pancake: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - what
- id: approve-body
  bytecode: '0x17d668c38bf59aac5cb29219cfb22d48357489a3'
  has: 61183a3384846137e6
  says: approve passes CALLER as the owner to the internal approve, with no signature
  for:
  - action
  - justification
  - what
- id: token0
  call: '0x17d668c38bf59aac5cb29219cfb22d48357489a3'
  fn: token0()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: token0 is USDC
  for:
  - evidence-2
- id: token1
  call: '0x17d668c38bf59aac5cb29219cfb22d48357489a3'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token1 is WETH
  for:
  - evidence-2
- id: supply
  call: '0x17d668c38bf59aac5cb29219cfb22d48357489a3'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the LP supply is 1,000
  for:
  - evidence-2
  - what
- id: zero-bal
  call: '0x17d668c38bf59aac5cb29219cfb22d48357489a3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds all 1,000 LP tokens
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-17d668c3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An unverified Uniswap V2 style LP pair (USDC/WETH) whose permit accepts only an ECDSA signature equal
    to the owner, with no ERC-1271 path; approve still works. Kept as an INFORMATIONAL PQ-19 migration notice on
    bytecode evidence, a candidate: the pool is empty at the block (all 1,000 LP tokens at the zero address) but
    anyone can add liquidity, so the address stays in use as a pair. No project named: nothing ties the factory
    to a team. The refuter agreed; no correction.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit compares recovered to the named owner with approve as the direct twin; all 10 checks ok at block 26438999 and no other finding covers it"
  claims: "a627c23d4e1a29a91cf53fe8b7564e5d87c9c82107cab9f1a7d6cfeacf194fb8"
related: []
---

## What happens

This pair's LP token takes a signed permit, checked by ECDSA recovery against the named holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open. All 1,000 LP tokens sit at the zero address.

## Evidence

- The [pair's code](https://etherscan.io/address/0x17d668c38bf59aac5cb29219cfb22d48357489a3#code) recovers the permit signer and reverts with "INVALID_SIGNATURE" unless it equals the owner.
- The [pair](https://etherscan.io/address/0x17d668c38bf59aac5cb29219cfb22d48357489a3#readContract) pools USDC and WETH; its LP supply is 1,000, all held by the zero address.

## Reviewer notes

### Mechanism

Unverified PancakeSwap-style V2 pair (LP name "Pancake LPs"). permit (0xd505accf) checks the deadline, hashes the EIP-2612 struct with PERMIT_TYPEHASH, the stored nonce and the DOMAIN_SEPARATOR, calls the ecrecover precompile with all gas, and requires recovered != 0 and recovered == owner, else reverts 'Pancake: INVALID_SIGNATURE'; then it sets the allowance. approve (0x095ea7b3) sets the allowance for msg.sender directly (bytes PUSH2 0x183a CALLER DUP5 DUP5 PUSH2 0x37e6 jump into the same internal approve). No ERC-1271 path. Under EIP-8151 a holder whose account has real code recovers nothing, so its permit fails; it can still call approve itself. At the block totalSupply is 1000 and balanceOf(0x0) is 1000, so no holder can be affected today, but anyone can mint by adding liquidity.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the permit path compares the recovered address with the owner and has no other branch.
- Ruled out: a fixed gas amount: the precompile is called with GAS (all remaining gas), so the price change alone breaks nothing.
- Ruled out: no other address in the dossier runs this code with known state differences; the row's 5 other copies are separate addresses and not covered by this card.
- Ruled out: project: the revert strings say Pancake, but the factory 0x1193f7cea65e009b4bb941fed22d51720aaef897 was not tied to the PancakeSwap team by any check, so no project is named.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
