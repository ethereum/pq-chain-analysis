---
id: contract-edeb7129-signed-shortcut-lost
format: 2
title: Beadswap LP holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only for a holder that moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedeb7129791db2fe9a51574ca42c4ac3155bd090'
  code: bytecode
  code_url: https://etherscan.io/address/0xedeb7129791db2fe9a51574ca42c4ac3155bd090#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 305
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, once a holder's account takes real
  code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xedeb7129791db2fe9a51574ca42c4ac3155bd090'
  has: 60018286868660405160008152602001604052604051808581526020018460ff1660ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa1580156126da573d6000803e3d6000fd5b505050602060405103519050600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415801561274e57508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b
  says: permit calls the ecrecover precompile (0x01) with all gas and requires the recovered address to be non-zero
    and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0xedeb7129791db2fe9a51574ca42c4ac3155bd090'
  has: 426561647377617056313a20494e56414c49445f5349474e4154555245
  says: 'a failed comparison reverts with BeadswapV1: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: permit-sel
  selector: '0xedeb7129791db2fe9a51574ca42c4ac3155bd090'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: typehash
  call: '0xedeb7129791db2fe9a51574ca42c4ac3155bd090'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the permit type is the standard EIP-2612 Permit(owner,spender,value,nonce,deadline)
  for:
  - what
- id: approve-sel
  selector: '0xedeb7129791db2fe9a51574ca42c4ac3155bd090'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - justification
  - what
- id: approve-call
  call: '0xedeb7129791db2fe9a51574ca42c4ac3155bd090'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any account sets an allowance by a direct approve call, without a signature
  for:
  - action
  - justification
  - what
- id: token0
  call: '0xedeb7129791db2fe9a51574ca42c4ac3155bd090'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: one side of the pool is WETH
  for:
  - what
- id: token1
  call: '0xde0adb17b5e9abee88da8657c80c1104e70c2641'
  fn: symbol()(string)
  is: BEAD
  says: the other side is the BEAD token (token1 of the pool is 0xde0adb17...)
  for:
  - what
- id: token1-addr
  call: '0xedeb7129791db2fe9a51574ca42c4ac3155bd090'
  fn: token1()(address)
  is: '0xde0adb17b5e9abee88da8657c80c1104e70c2641'
  says: token1 of the pool is 0xde0adb17...
  for:
  - what
- id: reserves
  call: '0xedeb7129791db2fe9a51574ca42c4ac3155bd090'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 169097237462688175
  - 834216110336685111911031
  - 1720306271
  says: the reserves were last updated at timestamp 1720306271 (2024-07-06)
  for:
  - what
- id: supply
  call: '0xedeb7129791db2fe9a51574ca42c4ac3155bd090'
  fn: totalSupply()(uint256)
  is: 374236978012043630329
  says: 374.24 liquidity tokens are outstanding
  for:
  - notes
- id: no-1271
  bytecode: '0xedeb7129791db2fe9a51574ca42c4ac3155bd090'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-edeb7129, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Beadswap WETH/BEAD pair whose LP permit accepts only an ECDSA signature from the
    owner, beside a direct approve: INFORMATIONAL under PQ-19 (was LOW). Bytecode, so a candidate. Refuter agreed;
    no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via precompile 0x01 and requires signer == owner (recover, invalid-sig bytecode present), no 1626ba7e; approve call from any address returns true, so direct path remains"
  claims: "ef6a3510f4ea4fafbd3e19c977da44cfe40dbb9b53429a5de96c3d6d2153384c"
related: []
---

## What happens

This WETH/BEAD pool's liquidity token has a permit that sets an allowance when the holder signs with ECDSA. A holder whose account takes real code can no longer permit; an EIP-7702 delegation keeps working, and approve still works. The pool was last synced in July 2024.

## Evidence

- The [contract's code](https://etherscan.io/address/0xedeb7129791db2fe9a51574ca42c4ac3155bd090#code) requires the recovered signer to be non-zero and equal to the permit's owner.

## Reviewer notes

### Mechanism

The code is unverified; it is a Uniswap V2 pair renamed BeadswapV1 (revert strings BeadswapV1: LOCKED, K, EXPIRED, INVALID_SIGNATURE). permit (0xd505accf) checks the deadline, builds the EIP-712 digest with PERMIT_TYPEHASH 0x6e71edae... and the domain separator, calls precompile 0x01 with all remaining gas (GAS STATICCALL at 0x26c8), then requires recovered != 0 and recovered == the owner argument, else reverts BeadswapV1: INVALID_SIGNATURE (0x2716-0x274e). On success it sets the allowance. approve (0x095ea7b3) sets the caller's allowance with no signature; an eth_call from an arbitrary address returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL), so nothing fails with nobody migrating.
- Ruled out: an ERC-1271 path for holders with code: the final ERC-1271 selector 0x1626ba7e is not in the code.
- Ruled out: replays or recent use: the dossier lists no replays and no call in the 90 days to the block.

### Questions

- Who holds the pool's 374.24 liquidity tokens besides the 1,000 wei locked at address zero, and so whose is the 0.169 WETH it holds? That needs Transfer logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
