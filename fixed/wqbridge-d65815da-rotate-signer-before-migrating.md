---
id: wqbridge-d65815da-rotate-signer-before-migrating
format: 2
title: Paused WorkQuest bridge stops redeeming if validators move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a validator moves to real code; the admin account can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd65815da812c6eaec0186215e43a12d76f5decbc'
  name: WQBridge
  code: verified
  code_url: https://etherscan.io/address/0xd31627c740ff8cdf5388925de4dea45bca34dff6#code
  proxy_of: '0xd31627c740ff8cdf5388925de4dea45bca34dff6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4d9f307f1fa63abc943b5db2cba1c71d02d86aaa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the validator role to a new key and revoke the old one before a validator's account moves to real
  code.
evidence_level: source
checks:
- id: name
  source: '0xd31627c740ff8cdf5388925de4dea45bca34dff6'
  file: contracts/WQBridge.sol
  line: 144
  has: '''WorkQuest Bridge: Invalid chainTo id'''
  says: the contract names itself the WorkQuest Bridge
  for:
  - what
- id: recover
  source: '0xd31627c740ff8cdf5388925de4dea45bca34dff6'
  file: contracts/WQBridge.sol
  lines:
  - 234
  - 240
  has: message.toEthSignedMessageHash().recover(v, r, s)
  says: redeem recovers one signer with ECDSA and requires it to hold VALIDATOR_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: roleadmin
  call: '0xd65815da812c6eaec0186215e43a12d76f5decbc'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  says: ADMIN_ROLE administers VALIDATOR_ROLE
  for:
  - evidence-2
  - justification
- id: admin-holds
  call: '0xd65815da812c6eaec0186215e43a12d76f5decbc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xca11087b19ff7319d942b1e5ec8f8667db63401f'
  is: true
  says: 0xca11...401f holds ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-eoa
  code: '0xca11087b19ff7319d942b1e5ec8f8667db63401f'
  is: empty
  says: the ADMIN_ROLE holder is an account without code
  for:
  - notes
- id: admin-nonce
  nonce: '0xca11087b19ff7319d942b1e5ec8f8667db63401f'
  is: 29
  says: the ADMIN_ROLE holder has sent 29 transactions
  for:
  - notes
- id: validator-1
  call: '0xd65815da812c6eaec0186215e43a12d76f5decbc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0x50ebfe5a6bb921c1ef7080ba5798ac75f1988c0d'
  is: true
  says: 0x50eb...8c0d holds VALIDATOR_ROLE at the block
  for:
  - notes
- id: validator-2
  call: '0xd65815da812c6eaec0186215e43a12d76f5decbc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0xb2e4bdbf8ecec7486c9cad1510d9529e03d1dc45'
  is: true
  says: 0xb2e4...dc45 holds VALIDATOR_ROLE at the block
  for:
  - notes
- id: grant
  call: '0xd65815da812c6eaec0186215e43a12d76f5decbc'
  fn: grantRole(bytes32,address)()
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xca11087b19ff7319d942b1e5ec8f8667db63401f'
  is: 0x
  says: the ADMIN_ROLE holder can grant the validator role to a new key at the block
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  call: '0xd65815da812c6eaec0186215e43a12d76f5decbc'
  fn: revokeRole(bytes32,address)()
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0x50ebfe5a6bb921c1ef7080ba5798ac75f1988c0d'
  from: '0xca11087b19ff7319d942b1e5ec8f8667db63401f'
  is: 0x
  says: the ADMIN_ROLE holder can revoke a validator at the block
  for:
  - action
  - evidence-2
  - justification
- id: grant-denied
  call: '0xd65815da812c6eaec0186215e43a12d76f5decbc'
  fn: grantRole(bytes32,address)()
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: is missing role
  says: an account without ADMIN_ROLE cannot grant the validator role
  for:
  - notes
- id: paused
  call: '0xd65815da812c6eaec0186215e43a12d76f5decbc'
  fn: paused()(bool)
  is: true
  says: the bridge is paused at the block
  for:
  - what
- id: unpause
  call: '0xd65815da812c6eaec0186215e43a12d76f5decbc'
  fn: unpause()()
  from: '0xca11087b19ff7319d942b1e5ec8f8667db63401f'
  is: 0x
  says: the ADMIN_ROLE holder can unpause the bridge at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d65815da, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (proxy running 0xd31627c7, ran 0x7df084c8 earlier). PQ-17 INFORMATIONAL: WorkQuest bridge
    redeem accepts one ECDSA signature from a validator-role holder (WQBridge.sol 234-240); the admin 0xca11 (keyless,
    nonce 29) can grant/revoke validators and unpause. Paused, so dormant not closed. The refuter notes redeems
    pay users'' bridged tokens from a separate pool (about 25.1M WQT); this address holds /bin/bash and the card
    claims nothing more. No correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; severity INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "9160b3307f29d07497c9941a959f50d4bd2f6d959d9aa3d5713767411470b1c1"
related: []
---

## What happens

This WorkQuest bridge pays out a redeem only when one holder of its validator role signs it with ECDSA. A validator whose account moves to real code stops counting; an EIP-7702 delegation keeps working. The bridge is paused at this block, and its admin account can unpause it.

## Evidence

- [redeem](https://etherscan.io/address/0xd31627c740ff8cdf5388925de4dea45bca34dff6#code) recovers the signer with ECDSA and requires it to hold the validator role.
- The [admin account](https://etherscan.io/address/0xca11087b19ff7319d942b1e5ec8f8667db63401f) holds the role that grants and revokes the validator role.

## Reviewer notes

### Mechanism

The proxy runs WQBridge. redeem (WQBridge.sol, lines 199-268) hashes the swap fields, wraps the hash as an eth-signed message, recovers one address with ECDSA and requires hasRole(VALIDATOR_ROLE, signer) (lines 234-240), then marks the swap redeemed and has the pool transfer or the token mint. initialize sets ADMIN_ROLE as the admin of VALIDATOR_ROLE (line 123), so an ADMIN_ROLE holder replaces validators with grantRole and revokeRole. At block 26,438,999: paused() is true; 0x50eb...8c0d (nonce 0) and 0xb2e4...dc45 (nonce 100) hold VALIDATOR_ROLE; 0xca11...401f, an account without code at nonce 29, holds ADMIN_ROLE and DEFAULT_ADMIN_ROLE, and calls of grantRole, revokeRole and unpause from it succeed. 0xb2e4 renounced ADMIN_ROLE and DEFAULT_ADMIN_ROLE at block 15,520,049 after granting them to 0xca11 (blocks 15,520,045-6); it still owns the ProxyAdmin 0x4d9f...6aaa, which can upgrade the proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: redeem calls only ECDSA recover (lines 234-240) and the source has no isValidSignature.
- Ruled out: a path closed for good: the bridge is paused, but the ADMIN_ROLE holder can unpause it (call from it succeeds at the block).
- Ruled out: a setter nobody can call: grantRole and revokeRole of the validator role succeed when called from the ADMIN_ROLE holder at the block, and fail from an account without the role.
- Ruled out: a signature others already hold and act on later: a validator signs a redeem for the recipient to submit, but the swap is credited only when redeem runs, and the role admin can replace the validator; this is a notice, not a rated finding.
- Ruled out: other validators: role grants were read only in the deployment window (blocks 13,315,900-13,317,899); the two holders named were re-read at the block. Other holders, if any, change nothing in the verdict.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
