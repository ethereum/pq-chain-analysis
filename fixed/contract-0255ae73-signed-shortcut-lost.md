---
id: contract-0255ae73-signed-shortcut-lost
format: 2
title: ZeroSwap DAI/WETH pool permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: the holder can still call approve directly, so nothing is locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0255ae73d3456f84edc34b961a2126d5ca4c7acd'
  code: bytecode
  code_url: https://etherscan.io/address/0x0255ae73d3456f84edc34b961a2126d5ca4c7acd#code
  copies: 2
  family: 504273157684fdcb1a61f95e4fae8a36
  upgradeable: 'no'
value:
  usd: 214
  basis: held
activity:
  txs_90d: 101
impact: liveness
action: Tell liquidity providers moving to real code to call approve instead of signing a permit; an EIP-7702 delegation
  keeps permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x0255ae73d3456f84edc34b961a2126d5ca4c7acd'
  fn: name()(string)
  is: Zero Swap
  says: the contract names itself Zero Swap
  for:
  - what
- id: token0
  call: '0x0255ae73d3456f84edc34b961a2126d5ca4c7acd'
  fn: token0()(address)
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: the pool's first token is DAI
  for:
  - what
- id: token1
  call: '0x0255ae73d3456f84edc34b961a2126d5ca4c7acd'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: reserves
  call: '0x0255ae73d3456f84edc34b961a2126d5ca4c7acd'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 107485752207047975670
  - 59126553112331372
  - 1794712607
  says: the pool holds about 107.5 DAI and 0.059 WETH, and its reserves last changed at 2026-11-15 03:16:47 UTC
  for:
  - what
- id: permit-sel
  selector: '0x0255ae73d3456f84edc34b961a2126d5ca4c7acd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - evidence-1
- id: approve-sel
  selector: '0x0255ae73d3456f84edc34b961a2126d5ca4c7acd'
  fn: approve(address,uint256)
  says: the code has an approve function
  for:
  - evidence-2
- id: recover-call
  bytecode: '0x0255ae73d3456f84edc34b961a2126d5ca4c7acd'
  has: 855afa158015611d8a57
  says: permit's call to the ecrecover precompile is a STATICCALL that passes all remaining gas
  for:
  - evidence-1
- id: cmp
  bytecode: '0x0255ae73d3456f84edc34b961a2126d5ca4c7acd'
  has: 8873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: after the recovery, permit compares the recovered address with the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: revert-msg
  bytecode: '0x0255ae73d3456f84edc34b961a2126d5ca4c7acd'
  has: 5a65726f537761703a20494e56414c49445f5349474e4154555245
  says: 'the mismatch reverts with ZeroSwap: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: good-sig
  call: '0x0255ae73d3456f84edc34b961a2126d5ca4c7acd'
  data: '0xd505accf000000000000000000000000f7c17eb2d6103e2569764bc606209b62977f3ce4000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c6e89e0339ddadc600f97404d1a7edad68bb3bcb705d70e2c6ecdfa3c8fe0670b0a952bf981f4dd140199d5fc59a8ac1682242c8a99fd406fe1becc141022620e'
  is: 0x
  says: a permit signed with ECDSA by its owner (a throwaway key, 0xf7c1...3ce4) is accepted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-sig
  call: '0x0255ae73d3456f84edc34b961a2126d5ca4c7acd'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c6e89e0339ddadc600f97404d1a7edad68bb3bcb705d70e2c6ecdfa3c8fe0670b0a952bf981f4dd140199d5fc59a8ac1682242c8a99fd406fe1becc141022620e'
  reverts_with: 'ZeroSwap: INVALID_SIGNATURE'
  says: the same signature for an owner it does not recover to is refused
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x0255ae73d3456f84edc34b961a2126d5ca4c7acd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1000
  from: '0xf7c17eb2d6103e2569764bc606209b62977f3ce4'
  is: true
  says: a holder can approve a spender by calling approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-caller
  bytecode: '0x0255ae73d3456f84edc34b961a2126d5ca4c7acd'
  has: 6000610ea033848461264a56
  says: approve passes CALLER as the owner to the internal approve at 0x264a, the one permit also ends in
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x0255ae73d3456f84edc34b961a2126d5ca4c7acd'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x0255ae73d3456f84edc34b961a2126d5ca4c7acd'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy isValidSignature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0255ae73, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ZeroSwap DAI/WETH pool, in use (reserves changed Nov 2026): permit requires recovered == owner
    with no ERC-1271 branch, and approve works from an account with code. INFORMATIONAL PQ-19 notice; candidate
    because judged from bytecode; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit lost, approve kept: cmp, revert-msg and good/bad-sig show permit needs owner's ECDSA (no 1271); approve-direct returns true from the holder; no other card for this address"
  claims: "682fc2061587745a53bb68fa40130b35c8cc78f5ba93afbc87dc9fee104cba29"
related: []
---

## What happens

This ZeroSwap DAI/WETH pool, whose reserves last changed on 15 Nov 2026, lets a holder of its pool tokens approve a spender by ECDSA signature (permit) or by calling approve. A holder whose account takes real code loses permit and keeps approve.

## Evidence

- [permit](https://etherscan.io/address/0x0255ae73d3456f84edc34b961a2126d5ca4c7acd#code) recovers the signer with ecrecover and reverts with ZeroSwap: INVALID_SIGNATURE unless it is the owner named in the call.
- [approve](https://etherscan.io/address/0x0255ae73d3456f84edc34b961a2126d5ca4c7acd#code), called by the holder itself, succeeds and takes no signature.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 style pair (name Zero Swap, symbol ZERO-PAIR, token0 DAI, token1 WETH). permit (selector 0xd505accf, code from 0x1bba) checks the deadline, increments nonces[owner], builds the EIP-712 digest with the stored DOMAIN_SEPARATOR and PERMIT_TYPEHASH, and calls the ecrecover precompile with STATICCALL forwarding all remaining gas (GAS opcode, 0x1d77). It then requires the recovered address to be non-zero and equal to the owner argument (0x1dd6-0x1e04), else reverts with 'ZeroSwap: INVALID_SIGNATURE', and finally sets the allowance through the same internal approve (0x264a) that approve() uses. An eth_call at the block with a throwaway key's valid signature succeeds; the same signature for another owner reverts with that message. approve(spender, value) called directly by the holder returns true with no signature. No ERC-1271 selector is in the code and permit's code has no EXTCODESIZE (those in the code guard the token balance calls).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile passes GAS (all remaining gas), so the higher recovery price does not break it by itself.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a signature checked later after others relied on it: permit checks the signature in the same call that uses it.
- Ruled out: a proxy or upgrade: the code has no DELEGATECALL; it runs its own state.
- Ruled out: the dossier lists one more address running this code; it is not examined here.

### Questions

- Who holds the pool's 2.47 liquidity tokens (Transfer logs of 0x0255ae73d3456f84edc34b961a2126d5ca4c7acd): outside liquidity providers, or only the pool's deployer? It decides whose money the pool holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
