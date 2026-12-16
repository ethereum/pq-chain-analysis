---
id: contract-00480b0a-signed-shortcut-lost
format: 2
title: Pool share holders whose accounts take real code lose permit here
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00480b0abbd14f2d61aa2e801d483132e917c18b'
  code: bytecode
  code_url: https://etherscan.io/address/0x00480b0abbd14f2d61aa2e801d483132e917c18b#code
  copies: 13
  family: ff34a903ed5187f4fe8b21d86610889e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of permit for these pool shares before moving a holder account to real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x00480b0abbd14f2d61aa2e801d483132e917c18b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x00480b0abbd14f2d61aa2e801d483132e917c18b'
  fn: approve(address,uint256)
  says: the runtime code has the approve selector
  for:
  - action
  - justification
  - what
- id: ecdsa
  bytecode: '0x00480b0abbd14f2d61aa2e801d483132e917c18b'
  has: 6101e280820193601f1981019281900390910190855afa
  says: the runtime code has a staticcall that forwards all gas, laid out as a call to the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: sigerr
  bytecode: '0x00480b0abbd14f2d61aa2e801d483132e917c18b'
  has: 53616974616d61736b56313a20494e56414c49445f5349474e4154555245
  says: 'the runtime code holds the revert text ''SaitamaskV1: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x00480b0abbd14f2d61aa2e801d483132e917c18b'
  has: 1626ba7e
  absent: true
  says: the runtime code does not hold the ERC-1271 selector 0x1626ba7e
  for:
  - evidence-1
  - justification
  - what
- id: no1271old
  bytecode: '0x00480b0abbd14f2d61aa2e801d483132e917c18b'
  has: 20c13b0b
  absent: true
  says: the runtime code does not hold the legacy ERC-1271 selector 0x20c13b0b
  for:
  - evidence-1
  - what
- id: supply
  call: '0x00480b0abbd14f2d61aa2e801d483132e917c18b'
  fn: totalSupply()(uint256)
  is: 1000
  says: the total supply of pool shares is 1,000
  for:
  - evidence-2
  - what
- id: zero
  call: '0x00480b0abbd14f2d61aa2e801d483132e917c18b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds 1,000 pool shares
  for:
  - evidence-2
  - what
- id: reserves
  call: '0x00480b0abbd14f2d61aa2e801d483132e917c18b'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 980000634
  - 1
  - 1648608051
  says: the reserves are 980,000,634 and 1, last updated at timestamp 1648608051 (2022-03-30)
  for:
  - evidence-2
- id: mintgate
  call: '0x00480b0abbd14f2d61aa2e801d483132e917c18b'
  fn: mintSaitamask(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'SaitamaskV1: FORBIDDEN'
  says: 'mintSaitamask called from 0x1111111111111111111111111111111111111111 reverts with ''SaitamaskV1: FORBIDDEN'''
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00480b0a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: unverified UniswapV2-style pool token permit is ECDSA-only, approve
    open; dormant, minting gated by a whitelist the factory''s feeToSetter can set. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d9da6651715d20faae45a7ce7c9626423e0ae9d286e063fbfb239f38e2cdcd5d"
related: []
---

## What happens

This pool share token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps it. The path is dormant: the zero address holds all 1,000 shares.

## Evidence

- [permit](https://etherscan.io/address/0x00480b0abbd14f2d61aa2e801d483132e917c18b#code) recovers the signer with ecrecover and makes no ERC-1271 call.
- [Pool state](https://etherscan.io/address/0x00480b0abbd14f2d61aa2e801d483132e917c18b#readContract): 1,000 shares in all, held by the zero address; reserves last synced on 2022-03-30.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 style pair (token0 0x8b3192f5eebd8579568a2ed41e6feb402f93f73f, token1 WETH 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2, factory 0xddbb50bbe65a5af62de2c2f42ab7823eba103c08). permit (0xd505accf) checks the deadline, builds the EIP-712 digest with the stored nonce, calls the ecrecover precompile with all gas (offset 0x16a8), and requires the recovered address to be non-zero and equal to the owner argument, else it reverts with 'SaitamaskV1: INVALID_SIGNATURE'; it then sets the allowance. approve (0x095ea7b3) sets the same allowance for msg.sender directly. No ERC-1271 selector is in the code. Under EIP-8151 a holder whose account has real code gets no address back from ecrecover, so its permit reverts; approve still works for it. Judged from a decompiler reading and the disassembly; the source is not verified.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount: the ecrecover staticcall passes GAS (all gas), so nothing breaks with nobody migrating.
- Ruled out: a signature checked later: permit uses the signature in the same call, so it is not a voucher another party holds.
- Ruled out: closed for good: not shown; minting new shares from an arbitrary account (0x1111111111111111111111111111111111111111) reverts with 'SaitamaskV1: FORBIDDEN' while the reentrancy lock (slot 14) is 1 and sync() succeeds, so minting is gated on the caller, and who can be let in was not established.
- Ruled out: 12 other addresses run this code; they are not read here.

### Questions

- Who can let an account mint new pool shares (the caller gate of mintSaitamask, apparently a list set by the factory 0xddbb50bbe65a5af62de2c2f42ab7823eba103c08 through selector 0xc2145e74), and is that key live? If nobody can, the permit path is closed for good and the row is not affected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
