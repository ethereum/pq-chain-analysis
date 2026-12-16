---
id: curvetwocryptooptimized-5b21cc99-signed-shortcut-lost
format: 2
title: LP holders whose accounts take real code lose this pool's permit
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder moves to real code; that holder can still set the same allowance with approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b21cc99a747623c4da5b6ec71b7b939077da545'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x5b21cc99a747623c4da5b6ec71b7b939077da545#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to use approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x5b21cc99a747623c4da5b6ec71b7b939077da545'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature that ECDSA-recovers the owner named in the call
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: permit-approve
  source: '0x5b21cc99a747623c4da5b6ec71b7b939077da545'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0x5b21cc99a747623c4da5b6ec71b7b939077da545'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-owner
  source: '0x5b21cc99a747623c4da5b6ec71b7b939077da545'
  file: CurveTwocryptoOptimized.vy
  line: 1391
  has: assert _owner != empty(address)
  says: permit refuses the zero owner
  for:
  - evidence-3
  - what
- id: guard-deadline
  source: '0x5b21cc99a747623c4da5b6ec71b7b939077da545'
  file: CurveTwocryptoOptimized.vy
  line: 1392
  has: assert block.timestamp <= _deadline
  says: permit's only time check is the deadline the signer chose
  for:
  - evidence-3
  - what
- id: guard-nonce
  source: '0x5b21cc99a747623c4da5b6ec71b7b939077da545'
  file: CurveTwocryptoOptimized.vy
  line: 1408
  has: self.nonces[_owner] = unsafe_add(nonce, 1)
  says: each permit uses the owner's next nonce
  for:
  - evidence-3
  - what
- id: factory-src
  source: '0x5b21cc99a747623c4da5b6ec71b7b939077da545'
  file: CurveTwocryptoOptimized.vy
  line: 227
  has: factory = Factory(msg.sender)
  says: the constructor records its deployer as the pool's factory
  for:
  - notes
- id: code
  code: '0x5b21cc99a747623c4da5b6ec71b7b939077da545'
  is: contract
  bytes: 18355
  says: the address holds the deployed pool's runtime code, not a blueprint or a delegation
  for:
  - notes
- id: sel-permit
  selector: '0x5b21cc99a747623c4da5b6ec71b7b939077da545'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - evidence-3
- id: sel-approve
  selector: '0x5b21cc99a747623c4da5b6ec71b7b939077da545'
  fn: approve(address,uint256)
  says: the deployed code has approve
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x5b21cc99a747623c4da5b6ec71b7b939077da545'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x5b21cc99a747623c4da5b6ec71b7b939077da545'
  has: 0b135d3f
  absent: true
  says: the ERC-1271 selector is not present in shifted form either
  for:
  - evidence-1
  - what
- id: allgas
  bytecode: '0x5b21cc99a747623c4da5b6ec71b7b939077da545'
  has: 6101c060015afa
  says: the call to the ecrecover precompile forwards all remaining gas (PUSH1 1, GAS, STATICCALL)
  for:
  - notes
- id: factory
  call: '0x5b21cc99a747623c4da5b6ec71b7b939077da545'
  fn: factory()(address)
  args: []
  is: '0x98ee851a00abee0d95d08cf4ca2bdce32aeaaf7f'
  says: the pool was set up at its own address by its factory
  for:
  - notes
- id: supply
  call: '0x5b21cc99a747623c4da5b6ec71b7b939077da545'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no LP tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5b21cc99, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner with no ERC-1271 (lines 1391-1409, 1626ba7e absent); approve (1361) sets the same allowance directly; brief's checks all ok, no other card"
  claims: "35221e6c4d5dd61a8b0776b114f46dd5d9e25ad505f665fdf6545f593914fef6"
related: []
---

## What happens

This pool is its own LP token; permit sets an allowance when an ECDSA signature recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. Permit is open at the block; no LP tokens exist then.

## Evidence

- [permit](https://etherscan.io/address/0x5b21cc99a747623c4da5b6ec71b7b939077da545#code) requires `ecrecover(digest, _v, _r, _s) == _owner`, then sets the allowance; it asks no ERC-1271.
- [approve](https://etherscan.io/address/0x5b21cc99a747623c4da5b6ec71b7b939077da545#code) sets the caller's allowance by a direct call, with no signature.
- [permit](https://etherscan.io/address/0x5b21cc99a747623c4da5b6ec71b7b939077da545#code) checks a nonzero owner, the deadline, the owner's nonce and the signature, and no flag.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy, lines 1365-1410) asserts _owner is nonzero (1391) and block.timestamp <= _deadline (1392), reads nonces[_owner] (1394), builds the EIP-712 digest, asserts ecrecover(digest, v, r, s) == _owner (1406), increments the nonce (1408) and calls _approve(_owner, _spender, _value) (1409). approve (1351-1362) calls _approve(msg.sender, _spender, _value): the same allowance by a direct call. The recovered address is compared with the _owner argument, not a stored key. The compiled code calls the precompile once, forwarding all gas (GAS before STATICCALL to 0x01). The pool was deployed by a factory (constructor line 227 sets factory = msg.sender) with its own coins and state, so this address is the pool users call, not a blueprint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 1391-1409), and neither 0x1626ba7e nor 0x0b135d3f is in the runtime code.
- Ruled out: a gas amount fixed in the code: the only STATICCALL to 0x01 forwards all gas (bytes 6101c060015afa: PUSH1 1, GAS, STATICCALL).
- Ruled out: a pause or kill switch on permit: the function has no decorator besides @external and checks only owner, deadline, nonce and signature; the admin functions (ramp_A_gamma, stop_ramp_A_gamma, apply_new_parameters) change pool parameters, not permit.
- Ruled out: an address not in use: the code here is the deployed pool with constructor state (factory, coins), not a blueprint (EIP-5202 code would start with 0xfe71).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
