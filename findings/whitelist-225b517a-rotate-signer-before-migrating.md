---
id: whitelist-225b517a-rotate-signer-before-migrating
format: 2
title: Invite vouchers stop working once their signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code, and the team can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x225b517a68a869020d99f51fff0ab43d47ce3b48'
  name: Whitelist
  code: verified
  code_url: https://etherscan.io/address/0x225b517a68a869020d99f51fff0ab43d47ce3b48#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 58
impact: liveness
action: Add a replacement signer key and remove the old one before that signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x225b517a68a869020d99f51fff0ab43d47ce3b48'
  file: src/contracts/Whitelist.sol
  line: 135
  has: address signer = ECDSA.recover(_hashTypedDataV4(structHash), _signature);
  says: whitelist recovers the invite's signer with ECDSA
  for:
  - evidence-1
  - what
- id: signerset
  source: '0x225b517a68a869020d99f51fff0ab43d47ce3b48'
  file: src/contracts/Whitelist.sol
  line: 136
  has: if (!_isSigner[signer]) revert WhitelistInvalidSignature();
  says: the recovered signer must be in the stored signer set
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x225b517a68a869020d99f51fff0ab43d47ce3b48'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: recover-zero
  source: '0x225b517a68a869020d99f51fff0ab43d47ce3b48'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 193
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: a recovery that returns no address becomes an invalid-signature error, so the call reverts
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x225b517a68a869020d99f51fff0ab43d47ce3b48'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: add-signer
  source: '0x225b517a68a869020d99f51fff0ab43d47ce3b48'
  file: src/contracts/Whitelist.sol
  lines:
  - 175
  - 181
  has: function addSigner(address _signer) external onlyAuthRole(Auth.ADMIN_ROLE) whenNotDisabled
  says: addSigner installs a signer key for an admin-role holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-signer
  source: '0x225b517a68a869020d99f51fff0ab43d47ce3b48'
  file: src/contracts/Whitelist.sol
  lines:
  - 186
  - 195
  has: function removeSigner(address _signer) external onlyEitherAuthRole(Auth.ADMIN_ROLE, Auth.SECURITY_ROLE) whenNotDisabled
  says: removeSigner revokes a signer key for an admin or security holder
  for:
  - action
  - evidence-2
  - what
- id: admin-path
  source: '0x225b517a68a869020d99f51fff0ab43d47ce3b48'
  file: src/contracts/Whitelist.sol
  line: 149
  has: function addToWhitelist(address[] calldata _users) external onlyAuthRole(Auth.ADMIN_ROLE) whenNotDisabled
    {
  says: an admin can whitelist users directly, without an invite
  for:
  - what
- id: gate
  call: '0x225b517a68a869020d99f51fff0ab43d47ce3b48'
  fn: disabled()(bool)
  is: false
  says: 'the gate is active: disabled is false'
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x225b517a68a869020d99f51fff0ab43d47ce3b48'
  fn: isSigner(address)(bool)
  args:
  - '0x626f1e73f6d87704775629003b7a028c98bdf18a'
  is: true
  says: that key is in the signer set
  for:
  - evidence-3
  - justification
- id: signer-code
  code: '0x626f1e73f6d87704775629003b7a028c98bdf18a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - evidence-3
- id: not-proxy
  storage: '0x225b517a68a869020d99f51fff0ab43d47ce3b48'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: 'the EIP-1967 implementation slot is empty: this address is not a proxy'
  for:
  - upgradeable
- id: not-admin-slot
  storage: '0x225b517a68a869020d99f51fff0ab43d47ce3b48'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: not-beacon
  storage: '0x225b517a68a869020d99f51fff0ab43d47ce3b48'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0'
  says: the EIP-1967 beacon slot is empty
  for:
  - upgradeable
- id: registry
  call: '0x225b517a68a869020d99f51fff0ab43d47ce3b48'
  fn: registry()(address)
  is: '0x46AA1bd55c19be90d8767e0C22732A7DD31D993D'
  says: the registry this contract reads its admin and security roles from
  for:
  - evidence-2
- id: admin-member
  call: '0x46aa1bd55c19be90d8767e0c22732a7dd31d993d'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0'
  is: '0xF0911198Ef0a4b4234546fa5F50d6d1D45091774'
  says: the only admin-role member that can add a signer
  for:
  - action
  - what
- id: admin-count
  call: '0x46aa1bd55c19be90d8767e0c22732a7dd31d993d'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  is: 1
  says: one account holds the admin role in the registry
  for:
  - notes
- id: admin-live
  call: '0x46aa1bd55c19be90d8767e0c22732a7dd31d993d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xF0911198Ef0a4b4234546fa5F50d6d1D45091774'
  is: true
  says: the registry confirms that account holds the admin role
  for:
  - evidence-2
- id: security-member
  call: '0x46aa1bd55c19be90d8767e0c22732a7dd31d993d'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x4698baa05b306e3e5e3fa66d29891e203a1418ef5bee962e2c9b109f129e8920'
  - '0'
  is: '0x7c128C1CF39822B4133F8E067F4bF14999c49846'
  says: the account that holds the security role, which can also remove a signer
  for:
  - notes
- id: registry-whitelist
  call: '0x46aa1bd55c19be90d8767e0c22732a7dd31d993d'
  fn: getContractByKey(bytes32)(address)
  args:
  - '0x0af0c3ebe77999ca20698e1ff25f812bf82409a59d21ca15a41f39e0ce9f2500'
  is: '0x225B517a68A869020D99F51fFf0Ab43D47Ce3B48'
  says: the protocol registry names this address as its whitelist
  for:
  - notes
- id: selector
  selector: '0x225b517a68a869020d99f51fff0ab43d47ce3b48'
  fn: whitelist(address,bytes32,uint256,bytes)
  says: the deployed code has the whitelist entry point the source declares
  for:
  - notes
- id: typehash
  bytecode: '0x225b517a68a869020d99f51fff0ab43d47ce3b48'
  has: b5bf319b9c2a408f38312a88f66785a61cc8d8a2d119aad2efd5905574a4b307
  says: the deployed code holds the Invite type hash the source builds
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-225b517a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Whitelist: a PQ-17 migration notice, kept. whitelist() recovers the invite''s signer with ECDSA and
    requires it in the stored set (Whitelist.sol:135-136); the gate is active (disabled false) and the signer 0x626f1e73
    has no code at the block. addSigner (ADMIN_ROLE) and removeSigner (ADMIN or SECURITY) replace the key; those
    roles live in the Registry 0x46AA1bd5 and are held at the block. No ERC-1271 path and no upgrade path. The refuter
    agreed.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelist recovers the invite signer with ECDSA and requires it in the stored set (Whitelist.sol:135-136), the gate is active, and addSigner/removeSigner replace a key for the registry's ADMIN/SECURITY roles; no ERC-1271 selector is in the code."
  claims: "9d22669671697d04e4f522fe8ec35627fc6b2970a2a7008e2a365d37dcdfa3bc"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at the block: whitelist recovers the invite with ECDSA and requires the signer to be in the stored set (no 1271 selector in 4,097 bytes), addSigner/removeSigner are role-gated with live role members in the registry, the gate is active (disabled false), and the named signer has no code."
  claims: "9d22669671697d04e4f522fe8ec35627fc6b2970a2a7008e2a365d37dcdfa3bc"
related: []
---

## What happens

The whitelist admits a user by an invite that a key in its signer set signs, or by an admin call. A signer whose account takes real code is no longer recovered, so the invites it signs are refused. The gate is active; the team can add a replacement key and remove the old one first.

## Evidence

- [whitelist](https://etherscan.io/address/0x225b517a68a869020d99f51fff0ab43d47ce3b48#code) recovers the invite's signer with ECDSA and refuses it unless the key is in the signer set.
- [addSigner and removeSigner](https://etherscan.io/address/0x225b517a68a869020d99f51fff0ab43d47ce3b48#code) replace a signer key; the admins hold those roles in the registry.
- The signer [0x626f…f18a](https://etherscan.io/address/0x626f1e73f6d87704775629003b7a028c98bdf18a) is in that set and its account has no code.

## Reviewer notes

### Mechanism

whitelist(_user, _inviteId, _deadline, _signature) (Whitelist.sol:119) returns early when isWhitelisted(_user) is true, rebuilds the EIP-712 Invite hash and recovers the signer with ECDSA.recover (line 135). Line 136 reverts WhitelistInvalidSignature unless _isSigner[signer] is set. The set is written by addSigner (line 175, ADMIN_ROLE) and removeSigner (line 186, ADMIN_ROLE or SECURITY_ROLE), both whenNotDisabled; both roles live in the Registry 0x46AA1bd55c19be90d8767e0C22732A7DD31D993D, which returns one member for each (ADMIN 0xF0911198Ef0a4b4234546fa5F50d6d1D45091774, SECURITY 0x7c128C1CF39822B4133F8E067F4bF14999c49846). At the block the gate is not disabled and 0x626f1e73f6d87704775629003b7a028c98bdf18a is in the set as an account with no code. Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover throws ECDSAInvalidSignature and the voucher is refused; an EIP-7702 delegation still recovers. A holder of ADMIN_ROLE can also whitelist users directly with addToWhitelist (line 149) or open the gate for good with disable() (line 200).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code test for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, so a recovered key's account is never asked.
- Ruled out: the signer set being unset: isSigner(0x626f1e73f6d87704775629003b7a028c98bdf18a) is true and that account holds no code.
- Ruled out: the gate already open, which would make signers irrelevant: disabled() is false.
- Ruled out: a proxy or upgrade path that could change the code: the EIP-1967 implementation, admin and beacon slots are all zero.
- Ruled out: a dead admin: the Registry returns one ADMIN_ROLE member, 0xF0911198Ef0a4b4234546fa5F50d6d1D45091774, a contract that has sent a transaction, and hasRole is true for it.
- Ruled out: the study's traced entry transaction 0x2ca7a42dcd661fa433d65af603f6d066cbff8a6489fd860f479d97bd53a77134: it calls the AMM 0x42c618D9457BE7cb3b836F7FD3332E2800C48a8b, not this address, so no transaction check is cited for it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
