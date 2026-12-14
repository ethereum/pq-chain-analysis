---
id: contract-dab77da5-rotate-signer-before-migrating
format: 2
title: Swap router's route signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the route signer's account takes real code; the admin can then grant the role to a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdab77da5b1138a9fa838b33f4fda7c82be23fd19'
  code: bytecode
  code_url: https://etherscan.io/address/0xdab77da5b1138a9fa838b33f4fda7c82be23fd19#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Grant the route-signer role to a new key and revoke the old one before the signing account moves to real
  code.
evidence_level: bytecode
checks:
- id: domain
  call: '0xdab77da5b1138a9fa838b33f4fda7c82be23fd19'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - GcSwapExecutionRouter
  - '1'
  - 1
  - '0xdab77da5b1138a9fa838b33f4fda7c82be23fd19'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's EIP-712 signing domain is named GcSwapExecutionRouter, version 1, on chain 1
  for:
  - what
- id: recover
  bytecode: '0xdab77da5b1138a9fa838b33f4fda7c82be23fd19'
  has: 5260015afa15610cb057
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: rolecheck
  bytecode: '0xdab77da5b1138a9fa838b33f4fda7c82be23fd19'
  has: 7f2bf1fbd0478d3a18825ac9ec4dbc6bf5674a5c2b587a13e6738677fab8119adf602052604090205460ff1615613b2757
  says: the recovered address is looked up in the route-signer role's mapping slot; an unset flag jumps to a revert
  for:
  - evidence-1
  - justification
  - what
- id: revert
  bytecode: '0xdab77da5b1138a9fa838b33f4fda7c82be23fd19'
  has: 5b604051638baa579f60e01b8152600490fd
  says: the jump target reverts with error 0x8baa579f
  for:
  - evidence-1
- id: rolegetter
  call: '0xdab77da5b1138a9fa838b33f4fda7c82be23fd19'
  fn: ROUTE_SIGNER_ROLE()(bytes32)
  is: '0xc7f265dd0feed1f004409a1379164fcd6f461cdbe190e42d0c0e41f261e5d1ca'
  says: the route-signer role id, whose mapping slot with index 0 is the constant the signature check reads
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xdab77da5b1138a9fa838b33f4fda7c82be23fd19'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call to ask a signer that has code
  for:
  - what
- id: signer-role
  call: '0xdab77da5b1138a9fa838b33f4fda7c82be23fd19'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc7f265dd0feed1f004409a1379164fcd6f461cdbe190e42d0c0e41f261e5d1ca'
  - '0x9d7ed470d3573d1e7e9d795be447d9881b19ee64'
  is: true
  says: 0x9d7ed470… holds the route-signer role at the block
  for:
  - what
- id: signer-grant
  logs: '0xdab77da5b1138a9fa838b33f4fda7c82be23fd19'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xc7f265dd0feed1f004409a1379164fcd6f461cdbe190e42d0c0e41f261e5d1ca'
  from: 25793038
  to: 25793038
  count: 1
  has: 9d7ed470d3573d1e7e9d795be447d9881b19ee64
  says: the deployment block granted the route-signer role to 0x9d7ed470…
  for:
  - notes
- id: signer-eoa
  code: '0x9d7ed470d3573d1e7e9d795be447d9881b19ee64'
  is: empty
  says: the route signer's account has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x9d7ed470d3573d1e7e9d795be447d9881b19ee64'
  is: 0
  says: the route signer's account has never sent a transaction
  for:
  - notes
- id: grant
  selector: '0xdab77da5b1138a9fa838b33f4fda7c82be23fd19'
  fn: grantRole(bytes32,address)
  says: the contract has grantRole
  for:
  - action
  - justification
- id: revoke
  selector: '0xdab77da5b1138a9fa838b33f4fda7c82be23fd19'
  fn: revokeRole(bytes32,address)
  says: the contract has revokeRole
  for:
  - action
  - justification
- id: roleadmin
  call: '0xdab77da5b1138a9fa838b33f4fda7c82be23fd19'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xc7f265dd0feed1f004409a1379164fcd6f461cdbe190e42d0c0e41f261e5d1ca'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the route-signer role
  for:
  - action
  - justification
- id: admin
  call: '0xdab77da5b1138a9fa838b33f4fda7c82be23fd19'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x1bbe7309c1299bcb9e03c67e2c631547d8367d85'
  is: true
  says: 0x1bbe7309… holds the default admin role at the block
  for:
  - action
  - justification
- id: admin-eoa
  nonce: '0x1bbe7309c1299bcb9e03c67e2c631547d8367d85'
  is: 95
  says: the admin is a live account that has sent 95 transactions
  for:
  - action
- id: admin-tx
  tx: '0x2c47728dbc5fca914d2e9e652e5148e768baddc49baaa418ef9922c320fc2dc9'
  to: '0xdab77da5b1138a9fa838b33f4fda7c82be23fd19'
  ok: true
  says: a configuration call to the router succeeded in block 25,848,538
  for:
  - notes
- id: notpaused
  call: '0xdab77da5b1138a9fa838b33f4fda7c82be23fd19'
  fn: paused()(bool)
  is: false
  says: the router is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dab77da5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GcSwapExecutionRouter (unverified): every swap entry point recovers a route signature with ecrecover
    and requires a holder of the route-signer role; the default admin, a live account, grants and revokes it. PQ-17
    migration notice, INFORMATIONAL (was LOW), bytecode evidence, so a candidate. Reader''s answer to the author''s
    open question: XATU''s logs for the router from block 25,793,000 to 26,438,999 hold only the five RoleGranted
    events of the deployment block, one of them the route-signer role to 0x9d7e...ee64, and no RoleRevoked; a lead,
    not a card check, so the question stays. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok at the block; the recovered signer is compared with one stored key or role a live admin replaces, so a PQ-17 migration notice, INFORMATIONAL"
  claims: "f8fcf995e1cab34e58a8f9f417c418651343909beecea6eeb49f6bcb8349bc11"
related: []
---

## What happens

This swap router, GcSwapExecutionRouter in its signing domain, checks that each signed route was signed with ECDSA by a key holding its route-signer role. If that key's account moves to real code, its signatures stop counting and signed swaps fail; an EIP-7702 delegation keeps working.

## Evidence

- The [runtime code](https://etherscan.io/address/0xdab77da5b1138a9fa838b33f4fda7c82be23fd19#code) recovers the signer with ecrecover and reverts unless it holds the route-signer role.

## Reviewer notes

### Mechanism

The code is unverified; this reading is from the runtime bytecode, helped by a decompiler. The three payable signed-swap entry points (0xd49e63b9, 0x9940b94a, 0x5541341e) build an EIP-712 digest (0x1901 prefix, domain GcSwapExecutionRouter, version 1, chain 1) and recover the signer through OpenZeppelin ECDSA.tryRecover (staticcall to precompile 0x01 with all remaining gas, so no fixed gas amount). The recovered address is looked up in the AccessControl mapping at slot keccak256(ROUTE_SIGNER_ROLE . 0) = 0x2bf1fbd0...9adf, a constant in the code; if the flag is not set the call reverts with error 0x8baa579f. ROUTE_SIGNER_ROLE() returns 0xc7f265dd...d1ca; getRoleAdmin of it is DEFAULT_ADMIN_ROLE (0x00), held at the block by the EOA 0x1bbe7309c1299bcb9e03c67e2c631547d8367d85 (nonce 95), which can call grantRole and revokeRole. The deployment transaction (block 25,793,038) granted ROUTE_SIGNER_ROLE to 0x9d7ed470d3573d1e7e9d795be447d9881b19ee64, which still holds it, has no code and has never sent a transaction (nonce 0). The contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector isValidSignature(bytes32,bytes) is absent from the runtime code, and the role lookup takes the ecrecover result directly.
- Ruled out: a fixed gas amount for the recovery: the call to precompile 0x01 passes GAS (all remaining gas), so EIP-8151's higher price does not break it by itself.
- Ruled out: an unused contract: the admin sent configuration calls to it in the 90 days before the block, and it is not paused.

### Questions

- Do keys other than 0x9d7ed470d3573d1e7e9d795be447d9881b19ee64 hold the route-signer role at the block? Only the deployment block's RoleGranted logs were read; RoleGranted and RoleRevoked logs of this address from block 25,793,038 to 26,438,999 would settle it.
- Has any signed swap gone through this router before the block (whose funds pass through it)? The latest calls read were configuration calls by the admin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
