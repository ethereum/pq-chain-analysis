---
id: curvetwocryptooptimized-5e00e61f-signed-shortcut-lost
format: 2
title: Pool LP holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops, and only for a holder that moves to real code; approve by a direct
  call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e00e61f461e482151b858a2c3bcdf8c669caac8'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x5e00e61f461e482151b858a2c3bcdf8c669caac8#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to use approve by a direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x5e00e61f461e482151b858a2c3bcdf8c669caac8'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the address recovered from the signed digest to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x5e00e61f461e482151b858a2c3bcdf8c669caac8'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: after the recovery matches, permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-twin
  source: '0x5e00e61f461e482151b858a2c3bcdf8c669caac8'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1362
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the same allowance for the caller by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allgas
  bytecode: '0x5e00e61f461e482151b858a2c3bcdf8c669caac8'
  has: 60015afa50
  says: the ecrecover staticcall to address 1 forwards all remaining gas (GAS opcode), not a fixed amount
  for:
  - what
- id: no1271
  bytecode: '0x5e00e61f461e482151b858a2c3bcdf8c669caac8'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0x5e00e61f461e482151b858a2c3bcdf8c669caac8'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector shifted left one bit
  for:
  - evidence-1
  - what
- id: code
  code: '0x5e00e61f461e482151b858a2c3bcdf8c669caac8'
  is: contract
  says: the address holds contract code (pool runtime, not a delegation)
  for:
  - notes
- id: supply
  call: '0x5e00e61f461e482151b858a2c3bcdf8c669caac8'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no LP tokens are in circulation at the block
  for:
  - what
- id: factory
  call: '0x5e00e61f461e482151b858a2c3bcdf8c669caac8'
  fn: factory()(address)
  args: []
  is: '0x98ee851a00abee0d95d08cf4ca2bdce32aeaaf7f'
  says: the pool records this factory, its deployer
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5e00e61f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this Curve two-crypto pool''s LP permit
    accepts only an ECDSA signature from the holder; approve sets the same allowance directly. Live, though no LP
    tokens exist at the block. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (CurveTwocryptoOptimized.vy:1406) then _approve (1409); approve (1352-1362) sets the same allowance directly; no 1271 selector; totalSupply 0"
  claims: "af8f65e84e15d357a2825d0bfb7de9a51ab3003d61e73172668cf4b2b68062a8"
related: []
---

## What happens

This pool's LP token takes an ECDSA permit: permit sets an allowance when the recovered signer is the owner. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. At the block no LP tokens are in circulation.

## Evidence

- [permit](https://etherscan.io/address/0x5e00e61f461e482151b858a2c3bcdf8c669caac8#code) requires ecrecover of the signed digest to equal the owner, then sets the allowance; no ERC-1271 call.
- [approve](https://etherscan.io/address/0x5e00e61f461e482151b858a2c3bcdf8c669caac8#code) sets the same allowance for the caller by a direct call.

## Reviewer notes

### Mechanism

permit (lines 1366-1410) asserts the owner is not zero (1391) and the deadline has not passed (1392), builds the EIP-712 digest with the owner's nonce (1394-1405), requires ecrecover of it to equal the owner (1406), increments the nonce (1408) and sets the allowance (1409). The recovery forwards all gas to the precompile. approve (1352-1362) sets the same allowance for msg.sender. The guards on the signed path are the deadline (an argument) and the per-owner nonce (advanced by each permit); no flag, pause or phase is read. The contract is not a proxy and has no function that changes permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor its one-bit-shifted form is in the runtime code, and permit (lines 1366-1410) calls no other contract.
- Ruled out: a gas amount fixed in the code: the recovery is staticcall(gas, 1, ...), forwarding all gas.
- Ruled out: a pause or admin switch on permit: the factory admin's functions on this contract (ramp_A_gamma, stop_ramp_A_gamma, apply_new_parameters, lines 1769-1916) change pool parameters only.
- Ruled out: an implementation used only by others: the address runs pool runtime code (not a blueprint: it starts with the dispatcher, not 0xfe71) and records the factory 0x98ee851a00abee0d95d08cf4ca2bdce32aeaaf7f as its deployer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
