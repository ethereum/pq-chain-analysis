---
id: mpcstrategyadapter-05d91153-signer-key
format: 2
title: "XAUSD adapter accepts large changes on a guardian's ECDSA key"
status: confirmed
severity: LOW
justification: "A forged guardian key only helps the reporter pass a large change; it needs the reporter's account as well."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x05d911538a95d955376b589a666578cb046d3307"
  name: "MpcStrategyAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x05d911538a95d955376b589a666578cb046d3307#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Check a post-quantum signature for large changes in the next adapter."
evidence_level: source
checks:
- id: "threshold"
  bytecode: "0x05d911538a95d955376b589a666578cb046d3307"
  has: "60c88b02908b820460c81417156105b25761271090041061044f57"
  says: "a change larger than 200/10000 of the stored value jumps to the signature branch"
  for:
  - evidence-1
  - what
- id: "guardian-check"
  bytecode: "0x05d911538a95d955376b589a666578cb046d3307"
  has: "5b5f805160206117e88339815191525f9081528086528781206001600160a01b0390921681529085528681205460ff1615"
  says: "the recovered address is looked up in the role at code offset 0x17e8"
  for:
  - evidence-1
  - what
- id: "recover"
  bytecode: "0x05d911538a95d955376b589a666578cb046d3307"
  has: "60015afa"
  says: "the signature is recovered by the ecrecover precompile with all remaining gas"
  for:
  - evidence-1
  - what
- id: "vault-name"
  call: "0xd3dcb074c007deb82b511e263d15966a05e6ef92"
  fn: "name()(string)"
  is: "XAUSD"
  says: "the vault this adapter serves is XAUSD"
  for:
  - evidence-2
- id: "vault-debt"
  call: "0xd3dcb074c007deb82b511e263d15966a05e6ef92"
  fn: "currentDebt(address)(uint256)"
  args: ["0x05d911538a95d955376b589a666578cb046d3307"]
  is: 72877260000
  says: "the vault counts 72,877.26 USDT as lent to this adapter"
  for:
  - evidence-2
- id: "reporter-check"
  bytecode: "0x05d911538a95d955376b589a666578cb046d3307"
  has: "6117c883398151915293845f526020945f8652875f20335f52865260ff885f20541615"
  says: "the signed update first reads the role at code offset 0x17c8 (NAV_REPORTER_ROLE) for the caller"
  for:
  - justification
  - action
- id: "role-admin"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the guardian role is managed by DEFAULT_ADMIN_ROLE"
  for:
  - justification
  - action
- id: "nav-set"
  storage: "0x05d911538a95d955376b589a666578cb046d3307"
  slot: "5"
  is: "0x00000000000000000000000000000000000000000000000000000010f7d2bce0"
  says: "the stored value is set, so changes above 2% take the signature branch"
  for:
  - notes
  - justification
- id: "guardian-d373"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041", "0xd373f360c5b46eeb8784376fca397d1cba2cfbdc"]
  is: true
  says: "0xd373f360 holds the guardian role"
  for:
  - notes
  - justification
- id: "d373-eoa"
  code: "0xd373f360c5b46eeb8784376fca397d1cba2cfbdc"
  is: "empty"
  says: "the guardian 0xd373f360 has no code today"
  for:
  - notes
  - justification
- id: "d373-live"
  nonce: "0xd373f360c5b46eeb8784376fca397d1cba2cfbdc"
  min: 1
  says: "the guardian key has sent transactions"
  for:
  - notes
  - justification
- id: "admin-8795"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x8795c32b32664f96a5e87e5b5e199f847c2373be"]
  is: true
  says: "the Safe 0x8795c32b holds DEFAULT_ADMIN_ROLE"
  for:
  - notes
  - justification
- id: "admin-aefb"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xaefb371fd1709c7f72ec8ad6efa1a580bbd2ab44"]
  is: true
  says: "the Safe 0xaefb371f holds DEFAULT_ADMIN_ROLE"
  for:
  - notes
  - justification
- id: "reporter-8795"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x5ade8b8c7670b4a83071a21c72397e89c8ab5a5015ee1f0f64e87e849f75553a", "0x8795c32b32664f96a5e87e5b5e199f847c2373be"]
  is: true
  says: "the Safe 0x8795c32b holds NAV_REPORTER_ROLE"
  for:
  - notes
  - justification
- id: "d373-owner"
  call: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  fn: "isOwner(address)(bool)"
  args: ["0xd373f360c5b46eeb8784376fca397d1cba2cfbdc"]
  is: true
  says: "the guardian key is an owner of the admin Safe, so the team holds it"
  for:
  - notes
  - justification
- id: "src-setnav"
  source: "0x05d911538a95d955376b589a666578cb046d3307"
  file: "src/adapters/MpcStrategyAdapter.sol"
  lines: [156, 168]
  has: "_verifyGuardianSig(prev, newNav, navWriteNonce, guardianDeadline, guardianSig);"
  says: "setNav needs the reporter role, and a change above the bound a guardian's signature"
  for:
  - what
  - evidence-1
  - justification
- id: "src-guardian"
  source: "0x05d911538a95d955376b589a666578cb046d3307"
  file: "src/adapters/MpcStrategyAdapter.sol"
  lines: [183, 186]
  has: "if (err != ECDSA.RecoverError.NoError || !hasRole(GUARDIAN_ROLE, signer)) {"
  says: "the recovered signer must hold GUARDIAN_ROLE"
  for:
  - what
  - evidence-1
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setNav (MpcStrategyAdapter.sol 156-186) needs the reporter role and, above 2%, a GUARDIAN_ROLE signer; value set, codeless guardian, admin Safes"
  claims: "88d61f997d43472de29763838364351efb44060e8458d596581c9a771ad61963"
related:
- contract-05d91153-rotate-signer-before-migrating
---

## What happens

This adapter of the XAUSD vault records a value its reporter sends. A change above 2% also needs a guardian's ECDSA signature. A quantum attacker who derives a guardian's key passes that second check, but still needs the reporter's account.

## Evidence

- The adapter's [code](https://etherscan.io/address/0x05d911538a95d955376b589a666578cb046d3307#code) accepts a value change above 2% only with a signature that recovers to a guardian.
- The [XAUSD vault](https://etherscan.io/address/0xd3dcb074c007deb82b511e263d15966a05e6ef92) counts 72,877 USDT as lent to this adapter.

## Reviewer notes

### Mechanism

setNav (MpcStrategyAdapter.sol 156-175, selector 0xd6764631) first requires the caller to hold NAV_REPORTER_ROLE (role hash copied from code offset 0x17c8, compared at 0x375-0x398). If the stored value (slot 5) is zero, or the change is at most 200/10000 of it (0x42e-0x456), the value is stored with no signature. Otherwise the deadline must be in the future, an EIP-712 digest is built over the new value, the old value, the deadline and a counter (slot 7, typehash pushed at 0x462), the 65-byte signature is recovered through the precompile with all remaining gas (60015afa at 0x1752), and the recovered address must hold GUARDIAN_ROLE (hash copied from 0x17e8, checked at 0x53a-0x56a). All roles have DEFAULT_ADMIN_ROLE as admin, held by two Safe 1.4.1 multisigs (2 of 3) at 0x8795c32b and 0xaefb371f; both list the guardian key 0xd373f360 among their owners. The guardian 0xd373f360 is an EOA with 131 transactions. Rated LOW (exposure rubric): the signature is a second check on a report that only the reporter can send. The path is live at the block: a value is stored, so a change above 2% takes the signature branch, and the guardian key holds its role and has no code. The admin Safes can grant or revoke the role.

### Checks

- eth_getCode at block 26,700,000: 6,152 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x05d911538a95d955376b589a666578cb046d3307: verified, name MpcStrategyAdapter
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: its source is now verified and matches the bytecode reading; the stored value, the guardian and the admin Safes read at the block; LOW kept (exposure rubric, step 3: the signature is a second check on a report only the reporter sends).