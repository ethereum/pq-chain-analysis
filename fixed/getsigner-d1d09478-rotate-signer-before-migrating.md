---
id: getsigner-d1d09478-rotate-signer-before-migrating
format: 2
title: Signature checker rejects its server key once that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the server key's account takes real code; the admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1d09478b9c336dad1c624e3f8ab7316af9f5fa1'
  name: GetSigner
  code: verified
  code_url: https://etherscan.io/address/0xd1d09478b9c336dad1c624e3f8ab7316af9f5fa1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the server role to a new key and revoke the old one before moving the server key's account to real
  code.
evidence_level: source
checks:
- id: verify
  source: '0xd1d09478b9c336dad1c624e3f8ab7316af9f5fa1'
  file: contracts/GetSigner.sol
  lines:
  - 37
  - 50
  has: return hasRole(SERVER_ROLE, signer);
  says: verify recovers the signer of the request and returns whether it holds SERVER_ROLE
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xd1d09478b9c336dad1c624e3f8ab7316af9f5fa1'
  file: contracts/GetSigner.sol
  line: 166
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: hasrole
  source: '0xd1d09478b9c336dad1c624e3f8ab7316af9f5fa1'
  file: contracts/GetSigner.sol
  line: 71
  has: return hasRole(SERVER_ROLE, signer);
  says: verifyNft also accepts only a signer holding SERVER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: server
  call: '0xd1d09478b9c336dad1c624e3f8ab7316af9f5fa1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa8a7bc421f721cb936ea99efdad79237e6ee0b871a2a08cf648691f9584cdc77'
  - '0xb677f0cc6bbd684e80c464f663a2d04010269f3c'
  is: true
  says: 0xb677f0cc holds SERVER_ROLE at the block
  for:
  - what
- id: servercode
  code: '0xb677f0cc6bbd684e80c464f663a2d04010269f3c'
  is: empty
  says: the server key's account has no code at the block
  for:
  - justification
- id: zero
  call: '0xd1d09478b9c336dad1c624e3f8ab7316af9f5fa1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa8a7bc421f721cb936ea99efdad79237e6ee0b871a2a08cf648691f9584cdc77'
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: address zero, what a failed recovery returns, does not hold SERVER_ROLE
  for:
  - what
- id: grant
  source: '0xd1d09478b9c336dad1c624e3f8ab7316af9f5fa1'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the holder of a role's admin role can grant it
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0xd1d09478b9c336dad1c624e3f8ab7316af9f5fa1'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 159
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the holder of a role's admin role can revoke it
  for:
  - action
  - evidence-2
- id: roleadmin
  call: '0xd1d09478b9c336dad1c624e3f8ab7316af9f5fa1'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xa8a7bc421f721cb936ea99efdad79237e6ee0b871a2a08cf648691f9584cdc77'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SERVER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
- id: admin
  call: '0xd1d09478b9c336dad1c624e3f8ab7316af9f5fa1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xed6203bab5b90c126a09eefb683d1261a6779f06'
  is: true
  says: 0xed6203ba holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
- id: adminlive
  nonce: '0xed6203bab5b90c126a09eefb683d1261a6779f06'
  is: 24
  says: the admin account has sent 24 transactions, so its key is live
  for:
  - action
  - evidence-2
  - justification
- id: neutname
  call: '0x53f8cf6ab5e26369ee4a97f02326771423f12333'
  fn: name()(string)
  is: Neutronium
  says: the contract at 0x53f8cf6a is the Neutronium token
  for:
  - what
- id: neutslot
  storage: '0x53f8cf6ab5e26369ee4a97f02326771423f12333'
  slot: 8
  is: '0x000000000000000000000000d1d09478b9c336dad1c624e3f8ab7316af9f5fa1'
  says: the Neutronium token stores this contract's address
  for:
  - what
- id: neutsel
  selector: '0x53f8cf6ab5e26369ee4a97f02326771423f12333'
  fn: verify(address,uint256,uint256,uint256,bytes)
  says: the Neutronium token's code holds the selector of this contract's verify function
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
- who: r-d1d09478, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: GetSigner accepts signatures from a SERVER_ROLE key; the live admin can grant the
    role to a new key. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "f7715fd650540dfd1cec407ec6bd781af4e4171e11628dcd4490ddb0c0feed84"
related: []
---

## What happens

This contract tells other contracts whether a request was signed with ECDSA by a key holding its server role. If that key's account takes real code, its signatures stop passing; an EIP-7702 delegation keeps working. The Neutronium token stores this contract's address and the selector of its check.

## Evidence

- [verify](https://etherscan.io/address/0xd1d09478b9c336dad1c624e3f8ab7316af9f5fa1#code) recovers the signer with ecrecover and returns whether it holds the server role.
- The [admin](https://etherscan.io/address/0xed6203bab5b90c126a09eefb683d1261a6779f06) holds the role that grants and revokes the server role, and has sent transactions.

## Reviewer notes

### Mechanism

verify, verifyNft and verifyOperation (GetSigner.sol lines 37-95) are view functions: each checks the deadline modifier (block.timestamp <= deadline), builds an eth_sign digest, recovers the signer with ecrecover (line 166, after a 65-byte length check) and returns hasRole(SERVER_ROLE, signer). Under EIP-8151 a server key whose account has real code recovers to zero, and address zero does not hold SERVER_ROLE at the block, so the check returns false. SERVER_ROLE's admin role is DEFAULT_ADMIN_ROLE (getRoleAdmin returns zero); grantRole and revokeRole (AccessControl.sol lines 144, 159) let its holder replace the server key by a direct call, which no signature gates. At the block 0xb677f0cc6bbd684e80c464f663a2d04010269f3c holds SERVER_ROLE and 0xed6203bab5b90c126a09eefb683d1261a6779f06, the deployer, holds DEFAULT_ADMIN_ROLE; both are accounts without code, and the admin has sent 24 transactions. The Neutronium token at 0x53f8cf6ab5e26369ee4a97f02326771423f12333, created by the same deployer, holds this address in storage slot 8 and its code contains the verify selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a server key with code: recoverSigner (lines 160-167) uses ecrecover only.
- Ruled out: a fixed gas amount: the source calls ecrecover directly, which forwards all gas.
- Ruled out: an unset key: 0xb677f0cc6bbd684e80c464f663a2d04010269f3c holds SERVER_ROLE at the block, and address zero does not.
- Ruled out: the role holders were read from the two RoleGranted events in the creation transaction 0x4cc6872e29820c180fe67df3bcfdd1f77abb0a330e803e0a11e73fcbc18f34c3 and hasRole at the block; later grants were not enumerated, so the card says holds, not only holder.
- Ruled out: value: the contract holds no ETH or priced tokens and is a view-only checker; whose money depends on the token that calls it, so whose is left empty.
- Ruled out: 0x2c3697df0a060e3aa86fdc6e393c1f3b077a42cf, also created by the deployer, contains the verifyNft and verifyOperation selectors but does not hold this address in storage slots 0-60; it may use another checker and was not settled.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
