---
id: contract-883e3c18-rotate-signer-before-migrating
format: 2
title: Claims stop if the admin key that signs them moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signing admin key moves to real code; an admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x883e3c18d43c8414cc22e49512b9785fb571f0c4'
  code: bytecode
  code_url: https://etherscan.io/address/0x883e3c18d43c8414cc22e49512b9785fb571f0c4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 7788
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the admin role to a separate key and sign claims with it before moving the current admin account to
  real code.
evidence_level: bytecode
checks:
- id: claim-sel
  selector: '0x883e3c18d43c8414cc22e49512b9785fb571f0c4'
  fn: claim(address,address,address,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has the signed claim function
  for:
  - what
- id: claimall-sel
  selector: '0x883e3c18d43c8414cc22e49512b9785fb571f0c4'
  fn: claimAll(address,address[],address,uint256[],uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has the signed batch claim function
  for:
  - what
- id: recover
  bytecode: '0x883e3c18d43c8414cc22e49512b9785fb571f0c4'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: signer-admin
  bytecode: '0x883e3c18d43c8414cc22e49512b9785fb571f0c4'
  has: 5f61093e82868686610bd9565b905061094a5f8261078f565b610967576040516320578759
  says: after recovery the code checks hasRole(0, signer) and reverts if the signer lacks the admin role
  for:
  - action
  - evidence-1
  - justification
  - what
- id: grant
  bytecode: '0x883e3c18d43c8414cc22e49512b9785fb571f0c4'
  has: 5b5f828152602081905260409020600101546102b7816107db56
  says: grantRole reads the role's admin role and checks the caller holds it, by msg.sender
  for:
  - action
  - justification
  - what
- id: role-admin
  call: '0x883e3c18d43c8414cc22e49512b9785fb571f0c4'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role is its own admin, so an admin can grant it to another key
  for:
  - action
  - justification
  - what
- id: admin-role
  call: '0x883e3c18d43c8414cc22e49512b9785fb571f0c4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x16f0c3c01399a3ac05b1e4b7ab38be9fc73c72ab'
  is: true
  says: the key recovered in past claims holds the admin role
  for:
  - action
  - evidence-2
- id: admin-code
  code: '0x16f0c3c01399a3ac05b1e4b7ab38be9fc73c72ab'
  is: empty
  says: the admin key's account has no code, so its signatures count today
  for:
  - evidence-2
- id: claimed-tx
  tx: '0xc1311fb93c2435cb1949cbb8e9e4e5d843da3b42d94095e11938884a0c184845'
  to: '0x883e3c18d43c8414cc22e49512b9785fb571f0c4'
  ok: true
  says: a user's claimAll of ETH and USDT succeeded
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-883e3c18, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), candidate on bytecode. Claims need an ECDSA signature
    from a key holding the admin role, with no ERC-1271 path; the admin role administers itself, so an admin can
    grant it to a new key by a direct call first. The signing key has no code. Not a rated issue: the admin can
    already withdraw everything with emergencyWithdraw without migrating. Open: which other addresses hold the admin
    role. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show claim/claimAll recover a signer that must hold DEFAULT_ADMIN_ROLE (0x941-0x966); getRoleAdmin(0)=0 lets an admin grant the role; signing key has no code."
  claims: "ac1b64ece079c3a68dbc0764213c87d3db88fcbabd6314c290a8de5b6bce77fa"
related: []
---

## What happens

Users claim ETH and tokens here with a signature from an address that holds the admin role. If that key's account takes real code, its signatures stop counting and claims stop; an EIP-7702 delegation keeps working. An admin can grant the role to another key by a direct call.

## Evidence

- [The claim code](https://etherscan.io/address/0x883e3c18d43c8414cc22e49512b9785fb571f0c4#code) recovers the signer with ecrecover and reverts unless it holds the admin role.
- [The signing key](https://etherscan.io/address/0x16f0c3c01399a3ac05b1e4b7ab38be9fc73c72ab) holds the admin role and has no code.

## Reviewer notes

### Mechanism

Unverified bytecode, read from its disassembly. claim (0x8151ca5e) and claimAll (0x3314a255) require the caller to be the user named in the call (0xac7) and the user's nonce to match, hash the request with the contract address and chain id, and call ecrecover (precompile 1) with all remaining gas (0xccb-0xce1). The recovered address must hold role 0x00, DEFAULT_ADMIN_ROLE (hasRole(0, signer) at 0x941-0x946), else the call reverts with 0x815e1d64. The contract then pays the user ETH or tokens from its own balance. grantRole and revokeRole are OpenZeppelin AccessControl, gated on the role's admin (0x29d-0x2b6); getRoleAdmin(0) is 0, so any admin can add or remove admins by a direct call, which does not recover anything. emergencyWithdraw (0x6ff1c9bc) is gated on role 0 by msg.sender (0x549) and sends the whole balance of a token or ETH to the caller. The key recovered in all twelve claims up to block 23,093,580 is 0x16f0c3c01399a3ac05b1e4b7ab38be9fc73c72ab, an account without code that holds the admin role.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the only calls in the claim path are ecrecover, balanceOf and the payout; nothing asks the signer.
- Ruled out: a fixed gas amount: the ecrecover call forwards all gas (GAS before STATICCALL at 0xce0).
- Ruled out: a voucher checked later (PQ-15): the claim is checked in the same call that pays it, and the admin can already take back the funds without migrating through emergencyWithdraw.
- Ruled out: a direct path for users: claim and claimAll both need the admin signature; emergencyWithdraw pays only the calling admin.
- Ruled out: the deadline-like value in the signed request: the code reads no TIMESTAMP, so it is not an expiry.

### Questions

- Which other addresses hold the admin role (role 0x00)? Only RoleGranted and RoleRevoked logs of this address show the full set; the action assumes the team knows its admin keys.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
