---
id: contract-14ae363b-signed-shortcut-lost
format: 2
title: LP holders of this pair lose permit when their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only signed approvals stop, for holders who move to real code; approve still works and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14ae363b1eb3c4a4cf8c5ef0cae2c099a989825b'
  code: bytecode
  code_url: https://etherscan.io/address/0x14ae363b1eb3c4a4cf8c5ef0cae2c099a989825b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call approve directly instead of signing a permit once your account takes real code.
evidence_level: bytecode
checks:
- id: swap-sel
  selector: '0x14ae363b1eb3c4a4cf8c5ef0cae2c099a989825b'
  fn: swap(uint256,uint256,address,bytes)
  says: the code has a pair's swap function
  for:
  - what
- id: permit-sel
  selector: '0x14ae363b1eb3c4a4cf8c5ef0cae2c099a989825b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: typehash
  bytecode: '0x14ae363b1eb3c4a4cf8c5ef0cae2c099a989825b'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit(owner,spender,value,nonce,deadline) struct
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x14ae363b1eb3c4a4cf8c5ef0cae2c099a989825b'
  has: 81900390910190855afa158015611d74573d6000803e3d6000fd
  says: permit calls the ecrecover precompile (address 1, pushed earlier on the path) with all remaining gas and
    reverts if the call fails
  for:
  - evidence-1
  - what
- id: permit-compare
  bytecode: '0x14ae363b1eb3c4a4cf8c5ef0cae2c099a989825b'
  has: 73ffffffffffffffffffffffffffffffffffffffff811615801590611def57508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b611e5a57
  says: permit continues only if the recovered address is non-zero and equals the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x14ae363b1eb3c4a4cf8c5ef0cae2c099a989825b'
  has: 7f53696d706c69666965643a20494e56414c49445f5349474e4154555245000000
  says: otherwise permit reverts with the INVALID_SIGNATURE message
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x14ae363b1eb3c4a4cf8c5ef0cae2c099a989825b'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - notes
- id: approve-sel
  selector: '0x14ae363b1eb3c4a4cf8c5ef0cae2c099a989825b'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  bytecode: '0x14ae363b1eb3c4a4cf8c5ef0cae2c099a989825b'
  has: 6000610e8a33848461263456
  says: approve calls the same allowance routine as permit with the caller (CALLER) as owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token0
  call: '0x14ae363b1eb3c4a4cf8c5ef0cae2c099a989825b'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pair is initialized at this address, with WETH as token0
  for:
  - what
- id: supply
  call: '0x14ae363b1eb3c4a4cf8c5ef0cae2c099a989825b'
  fn: totalSupply()(uint256)
  is: 187617000
  says: LP shares issued at the block, above the locked minimum
  for:
  - what
- id: burned
  call: '0x14ae363b1eb3c4a4cf8c5ef0cae2c099a989825b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: LP shares locked at the zero address (the minimum liquidity)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-14ae363b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified pair code, read from its bytes: the LP token''s permit requires a non-zero recovered
    owner, beside approve for the caller; the pair is set up with LP shares above its locked minimum. Re-rated from
    LOW to INFORMATIONAL (PQ-19), a migration notice; a candidate at bytecode level. The refuter agreed; no correction
    by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LP permit requires a non-zero recovered owner (recover, permit-compare, invalid-sig); no ERC-1271 (no-1271); approve direct (approve-body); pair set up with supply (token0, supply)"
  claims: "5da392e134e81dcb8bc9dbaa7040c011e4f540ff37d014f2bd8dcccb6b728e40"
related: []
---

## What happens

This trading pair's LP token lets holders approve a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works. An EIP-7702 delegation keeps permit working. At the block the pair is set up and has LP shares above its locked minimum.

## Evidence

- permit in the [bytecode](https://etherscan.io/address/0x14ae363b1eb3c4a4cf8c5ef0cae2c099a989825b#code) recovers the signer with ecrecover and reverts unless it is the owner named in the call.
- approve in the same [bytecode](https://etherscan.io/address/0x14ae363b1eb3c4a4cf8c5ef0cae2c099a989825b#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (0xd505accf) checks the deadline against block.timestamp, increments nonces[owner] (slot 4 mapping), builds the EIP-712 digest from the Permit typehash and the domain separator in slot 3, and calls the ecrecover precompile (address 1) with all remaining gas (GAS STATICCALL). It then requires the recovered address to be non-zero and equal to the owner argument, else reverts 'Simplified: INVALID_SIGNATURE', and calls the internal approve routine (0x2634), which writes allowance[owner][spender] (slot 2 mapping) and emits Approval. approve (0x095ea7b3) calls the same routine with CALLER as owner. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner while approve keeps working; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the bytes 1626ba7e appear nowhere in the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all gas (GAS then STATICCALL), so the higher recovery cost breaks nothing.
- Ruled out: a guard that closes permit: apart from the holder's own deadline, permit has no lock, pause or phase; it is not behind the pair's reentrancy lock.
- Ruled out: an implementation used only by proxies: the code is not a proxy and runs at this address as its own pair; the dossier lists no copies and no proxies pointing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
