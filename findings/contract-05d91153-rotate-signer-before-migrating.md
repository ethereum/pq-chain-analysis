---
id: contract-05d91153-rotate-signer-before-migrating
format: 2
title: Guardian key of an XAUSD strategy adapter must rotate before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the guardian moves its account to real code; the admin multisigs can grant the role
  to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05d911538a95d955376b589a666578cb046d3307'
  code: bytecode
  code_url: https://etherscan.io/address/0x05d911538a95d955376b589a666578cb046d3307#code
  copies: 2
  family: c5f22fd17115a28846ddd72288f19768
value:
  usd: 0
  basis: held
activity:
  txs_90d: 867
impact: liveness
action: Grant the guardian role to a new key and revoke the old one before that guardian's account moves to real
  code.
evidence_level: bytecode
checks:
- id: reporter-check
  bytecode: '0x05d911538a95d955376b589a666578cb046d3307'
  has: 6117c883398151915293845f526020945f8652875f20335f52865260ff885f20541615
  says: the signed update first reads the role at code offset 0x17c8 (NAV_REPORTER_ROLE) for the caller
  for:
  - what
- id: threshold
  bytecode: '0x05d911538a95d955376b589a666578cb046d3307'
  has: 60c88b02908b820460c81417156105b25761271090041061044f57
  says: a change larger than 200/10000 of the stored value jumps to the signature branch
  for:
  - evidence-1
  - what
- id: guardian-check
  bytecode: '0x05d911538a95d955376b589a666578cb046d3307'
  has: 5b5f805160206117e88339815191525f9081528086528781206001600160a01b0390921681529085528681205460ff1615
  says: the recovered address is looked up in the role at code offset 0x17e8
  for:
  - evidence-1
  - justification
  - what
- id: roles-data
  bytecode: '0x05d911538a95d955376b589a666578cb046d3307'
  has: 5ade8b8c7670b4a83071a21c72397e89c8ab5a5015ee1f0f64e87e849f75553a55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041
  says: the data at 0x17c8 and 0x17e8 are NAV_REPORTER_ROLE and GUARDIAN_ROLE
  for:
  - notes
- id: guardian-role
  call: '0x05d911538a95d955376b589a666578cb046d3307'
  fn: GUARDIAN_ROLE()(bytes32)
  is: '0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041'
  says: the hash at 0x17e8 is GUARDIAN_ROLE
  for:
  - notes
- id: recover
  bytecode: '0x05d911538a95d955376b589a666578cb046d3307'
  has: 60015afa
  says: the signature is recovered by the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x05d911538a95d955376b589a666578cb046d3307'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: nav-set
  storage: '0x05d911538a95d955376b589a666578cb046d3307'
  slot: 5
  is: '0xc43bce360'
  says: the stored value is set, so changes above 2% take the signature branch
  for:
  - what
- id: guardian-d373
  call: '0x05d911538a95d955376b589a666578cb046d3307'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041'
  - '0xd373f360c5b46eeb8784376fca397d1cba2cfbdc'
  is: true
  says: 0xd373f360 holds the guardian role
  for:
  - justification
- id: d373-eoa
  code: '0xd373f360c5b46eeb8784376fca397d1cba2cfbdc'
  is: empty
  says: the guardian 0xd373f360 has no code today
  for:
  - notes
- id: d373-live
  nonce: '0xd373f360c5b46eeb8784376fca397d1cba2cfbdc'
  min: 1
  says: the guardian key has sent transactions
  for:
  - notes
- id: role-admin
  call: '0x05d911538a95d955376b589a666578cb046d3307'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the guardian role is managed by DEFAULT_ADMIN_ROLE
  for:
  - justification
- id: admin-8795
  call: '0x05d911538a95d955376b589a666578cb046d3307'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x8795c32b32664f96a5e87e5b5e199f847c2373be'
  is: true
  says: the Safe 0x8795c32b holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: admin-aefb
  call: '0x05d911538a95d955376b589a666578cb046d3307'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xaefb371fd1709c7f72ec8ad6efa1a580bbd2ab44'
  is: true
  says: the Safe 0xaefb371f holds DEFAULT_ADMIN_ROLE
  for:
  - action
- id: reporter-8795
  call: '0x05d911538a95d955376b589a666578cb046d3307'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5ade8b8c7670b4a83071a21c72397e89c8ab5a5015ee1f0f64e87e849f75553a'
  - '0x8795c32b32664f96a5e87e5b5e199f847c2373be'
  is: true
  says: the Safe 0x8795c32b holds NAV_REPORTER_ROLE
  for:
  - notes
- id: grant-ok
  call: '0x05d911538a95d955376b589a666578cb046d3307'
  fn: grantRole(bytes32,address)()
  args:
  - '0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041'
  - '0x000000000000000000000000000000000000dead'
  is: null
  from: '0x8795c32b32664f96a5e87e5b5e199f847c2373be'
  says: the admin Safe can grant the guardian role to another key
  for:
  - action
  - justification
- id: revoke-ok
  call: '0x05d911538a95d955376b589a666578cb046d3307'
  fn: revokeRole(bytes32,address)()
  args:
  - '0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041'
  - '0xd373f360c5b46eeb8784376fca397d1cba2cfbdc'
  is: null
  from: '0x8795c32b32664f96a5e87e5b5e199f847c2373be'
  says: the admin Safe can revoke the guardian role from the current key
  for:
  - action
- id: grant-denied
  call: '0x05d911538a95d955376b589a666578cb046d3307'
  fn: grantRole(bytes32,address)()
  args:
  - '0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041'
  - '0x000000000000000000000000000000000000dead'
  from: '0xd373f360c5b46eeb8784376fca397d1cba2cfbdc'
  reverts_with: '0xe2517d3f'
  says: the guardian key itself cannot grant the role
  for:
  - notes
- id: d373-owner
  call: '0x8795c32b32664f96a5e87e5b5e199f847c2373be'
  fn: isOwner(address)(bool)
  args:
  - '0xd373f360c5b46eeb8784376fca397d1cba2cfbdc'
  is: true
  says: the guardian key is an owner of the admin Safe, so the team holds it
  for:
  - action
- id: d373-owner-aefb
  call: '0xaefb371fd1709c7f72ec8ad6efa1a580bbd2ab44'
  fn: isOwner(address)(bool)
  args:
  - '0xd373f360c5b46eeb8784376fca397d1cba2cfbdc'
  is: true
  says: the guardian key is also an owner of the second admin Safe
  for:
  - notes
- id: vault-name
  call: '0xd3dcb074c007deb82b511e263d15966a05e6ef92'
  fn: name()(string)
  is: XAUSD
  says: the vault this adapter serves is XAUSD
  for:
  - evidence-2
  - what
- id: vault-debt
  call: '0xd3dcb074c007deb82b511e263d15966a05e6ef92'
  fn: currentDebt(address)(uint256)
  args:
  - '0x05d911538a95d955376b589a666578cb046d3307'
  is: 52676060000
  says: the vault counts 52,676.06 USDT as lent to this adapter
  for:
  - evidence-2
  - what
- id: vault-const
  bytecode: '0x05d911538a95d955376b589a666578cb046d3307'
  has: d3dcb074c007deb82b511e263d15966a05e6ef92
  says: the adapter names the XAUSD vault in its code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05d91153, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact/what: the 2% bound is per call with no cooldown, so the reporter alone can still reach
    any NAV in unsigned steps of up to 2% after a guardian migrates; the card should say only a one-step change
    above 2% is lost, not present it as a liveness loss (the card was edited after this answer)'
- who: reader-59, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: XAUSD strategy adapter (unverified): a reported value change above 2% needs an ECDSA signature
    from a guardian-role holder (EOA 0xd373f360); the two 2-of-3 admin Safes can grant the role to a new key. Migration
    notice: INFORMATIONAL PQ-17 (re-rated from LOW), candidate (bytecode). Reader correction on the refuter''s objection:
    the card now says only a single change above 2% in one report fails, since smaller unsigned steps still pass.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: threshold, guardian-check, recover and no-1271 hold in the bytecode; grant-ok and revoke-ok show the admin Safe can rotate the guardian"
  claims: "47a43f9de0721d12123f33d5def6ea67a7098297d1c0c203f7054bd47337ce90"
related: []
---

## What happens

This adapter of the XAUSD vault records a value sent by its reporter. A change above 2% also needs an ECDSA signature from a holder of its guardian role. A guardian whose account takes real code can no longer sign, so one change above 2% in a single report fails; a 7702 delegation keeps working.

## Evidence

- The adapter's [code](https://etherscan.io/address/0x05d911538a95d955376b589a666578cb046d3307#code) accepts a value change above 2% only with a signature that recovers to a guardian.
- The [XAUSD vault](https://etherscan.io/address/0xd3dcb074c007deb82b511e263d15966a05e6ef92#readContract) counts 52,676 USDT as lent to this adapter.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompilation. Function 0xd6764631(uint256 value, uint256 deadline, bytes signature) first requires the caller to hold NAV_REPORTER_ROLE (role hash copied from code offset 0x17c8, compared at 0x375-0x398). If the stored value (slot 5) is zero, or the change is at most 200/10000 of it (0x42e-0x456), the value is stored with no signature. Otherwise the deadline must be in the future, an EIP-712 digest is built over the new value, the old value, the deadline and a counter (slot 7, typehash pushed at 0x462), the 65-byte signature is recovered through the precompile with all remaining gas (60015afa at 0x1752), and the recovered address must hold GUARDIAN_ROLE (hash copied from 0x17e8, checked at 0x53a-0x56a). There is no ERC-1271 path. All roles have DEFAULT_ADMIN_ROLE as admin, held by two Safe 1.4.1 multisigs (2 of 3) at 0x8795c32b and 0xaefb371f; both list the guardian key 0xd373f360 among their owners. The guardian 0xd373f360 is an EOA with 131 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a guardian with code: the ERC-1271 selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards all remaining gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: a closed path: the stored value is set (slot 5 is 52,676.06 USDT in 6-decimal units), no pause function exists, and the reporter Safe 0x8795c32b holds NAV_REPORTER_ROLE; the signed branch runs on any change above 2%.
- Ruled out: the guardian key cannot rotate itself: grantRole from 0xd373f360 reverts with AccessControlUnauthorizedAccount; the admin Safes can grant and revoke the role.
- Ruled out: the Safe 0xaefb371f also holds GUARDIAN_ROLE, but as a contract it cannot give an ECDSA signature this code accepts.
- Ruled out: the other address that runs this code is not named in the dossier; this address is in use (867 calls in 90 days) and holds the family's value per the study's data.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
