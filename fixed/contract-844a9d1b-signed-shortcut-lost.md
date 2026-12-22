---
id: contract-844a9d1b-signed-shortcut-lost
format: 2
title: CCUSD holders whose accounts take real code can no longer use permit
status: candidate
severity: INFORMATIONAL
justification: Permit stops working only for a holder that moves its account to real code; approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x844a9d1b20a3016610b5270f32eddcc1e27787cc'
  code: bytecode
  code_url: https://etherscan.io/address/0x844a9d1b20a3016610b5270f32eddcc1e27787cc#code
  copies: 3
  family: e07cb564b47eda3a7a7d0afe187e3af4
  upgradeable: 'no'
value:
  usd: 14
  basis: held
activity:
  txs_90d: 180
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: bytecode
checks:
- id: name
  call: '0x844a9d1b20a3016610b5270f32eddcc1e27787cc'
  fn: symbol()(string)
  is: CCUSD
  says: the token's symbol is CCUSD
  for:
  - what
- id: permit-ok
  call: '0x844a9d1b20a3016610b5270f32eddcc1e27787cc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xd949ccfb2afaf660a3e89d26a8b54f257f0feacc'
  - '0x000000000000000000000000000000000000dead'
  - 1000
  - 9999999999
  - 28
  - '0xc563cdce9f45c2caf079a7b1a335755b399cf3cc0373619b16a166bb92745a39'
  - '0x78335f5d8fd28cf453c0982882f5c2a0d89bb3dd565abb0abe78ffe2bca9e1d4'
  is: ''
  says: a permit signed with ECDSA by a fresh key (an account without code) is accepted at the block, so the signed
    path is live
  for:
  - justification
  - what
- id: permit-code-owner
  call: '0x844a9d1b20a3016610b5270f32eddcc1e27787cc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x27d9d963592ffc1300afff75dcc3b006594f8a54'
  - '0x000000000000000000000000000000000000dead'
  - 1000
  - 9999999999
  - 28
  - '0xc563cdce9f45c2caf079a7b1a335755b399cf3cc0373619b16a166bb92745a39'
  - '0x78335f5d8fd28cf453c0982882f5c2a0d89bb3dd565abb0abe78ffe2bca9e1d4'
  reverts_with: INVALID_SIGNER
  says: for an owner with real code the contract does not ask the owner (no ERC-1271); only an ECDSA signature by
    the owner's key counts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: code-owner
  code: '0x27d9d963592ffc1300afff75dcc3b006594f8a54'
  is: contract
  says: the owner used in the test above has real code
  for:
  - notes
- id: no-1271
  selector: '0x844a9d1b20a3016610b5270f32eddcc1e27787cc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the bytecode holds no ERC-1271 selector
  for:
  - what
- id: invalid-signer
  bytecode: '0x844a9d1b20a3016610b5270f32eddcc1e27787cc'
  has: 6d24a72b20a624a22fa9a4a3a722a9
  says: the bytecode pushes the INVALID_SIGNER revert text (shifted) after the recovery's comparison
  for:
  - evidence-1
- id: deadline
  call: '0x844a9d1b20a3016610b5270f32eddcc1e27787cc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xd949ccfb2afaf660a3e89d26a8b54f257f0feacc'
  - '0x000000000000000000000000000000000000dead'
  - 1000
  - 1
  - 28
  - '0xc563cdce9f45c2caf079a7b1a335755b399cf3cc0373619b16a166bb92745a39'
  - '0x78335f5d8fd28cf453c0982882f5c2a0d89bb3dd565abb0abe78ffe2bca9e1d4'
  reverts_with: PERMIT_DEADLINE_EXPIRED
  says: the permit's guard is its deadline
  for:
  - what
- id: approve
  call: '0x844a9d1b20a3016610b5270f32eddcc1e27787cc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1000
  from: '0x27d9d963592ffc1300afff75dcc3b006594f8a54'
  is: true
  says: an account with real code can call approve directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0x844a9d1b20a3016610b5270f32eddcc1e27787cc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-844a9d1b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Yield Prime (CCUSD), unverified: a solmate-style permit recovers with ecrecover and has no ERC-1271
    path; a live permit passes at the block, and approve stays open by direct call. LOW to INFORMATIONAL signed-shortcut
    notice (PQ-19), candidate (bytecode). Refuter agrees; verify_card accepted. Two other copies of this code were
    not examined.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and reverts INVALID_SIGNER, no ERC-1271 (permit-code-owner, no-1271); a live permit passes and approve stays direct (permit-ok, approve)"
  claims: "e361e4a7170891cf51d65cc2f3ca0abdc04283dd02c2d7bda7053ce9a5eb106b"
related: []
---

## What happens

The Yield Prime (CCUSD) token lets a holder approve a spender with an ECDSA-signed permit, which it accepts today. A holder whose account takes real code stops passing permit, since no other signature check exists; it can still call approve itself. An EIP-7702 delegation keeps working.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x844a9d1b20a3016610b5270f32eddcc1e27787cc#code) recovers the permit signer with ecrecover and reverts with INVALID_SIGNER unless it is the owner.
- The [same contract](https://etherscan.io/address/0x844a9d1b20a3016610b5270f32eddcc1e27787cc#code) has approve, which a holder calls directly without any signature.

## Reviewer notes

### Mechanism

Unverified bytecode. permit (0xd505accf) first requires deadline >= block.timestamp (PERMIT_DEADLINE_EXPIRED), builds the EIP-712 digest from DOMAIN_SEPARATOR and the owner's nonce, calls the ecrecover precompile with all gas (GAS STATICCALL at 0xc9d), then requires recovered != 0 and recovered == owner, else reverts INVALID_SIGNER, and sets the allowance. The revert strings and layout match solmate's ERC20 permit: inline ecrecover, ECDSA only, no ERC-1271 branch. An eth_call of permit at the block with a fresh key's valid signature succeeds, so the signed path is live; its only guards are the deadline, the nonce and the signature. Under EIP-8151 a holder with real code recovers nothing and is refused. approve (0x095ea7b3) sets the caller's allowance with no signature. The address is not a proxy (EIP-1967 slot empty).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: permit with a contract as owner (the authority contract, which has real code) and another key's signature reverts INVALID_SIGNER, and the isValidSignature selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a dormant or closed signed path: a valid permit by a fresh key succeeds in an eth_call at the block; no pause flag guards it.
- Ruled out: a rated issue: ecrecover gets all remaining gas, not a fixed amount, and a permit is used in the same call that checks it, so nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
