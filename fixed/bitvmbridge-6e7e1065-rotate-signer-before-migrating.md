---
id: bitvmbridge-6e7e1065-rotate-signer-before-migrating
format: 2
title: BitVMBridge unlock signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the unlocker moves its account to real code, and the admin can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45'
  name: BitVMBridge
  code: verified
  code_url: https://etherscan.io/address/0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f#code
  proxy_of: '0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f'
  copies: 2
  family: 85fdc2ff15a771f3a04ee94afc2e256c
  upgradeable: 'yes'
  admin: '0x2728df4d22253004c017675bd609962cd641d797'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the unlocker role to a new signer and revoke the old one before that signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f'
  file: contracts/BitVMBridge.sol
  line: 247
  has: address signer = signHash.recover(signature);
  says: unlock recovers the signer from the signed hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: rolecheck
  source: '0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f'
  file: contracts/BitVMBridge.sol
  line: 248
  has: require(hasRole(UnlockRole, signer), "signer not unlocker");
  says: the recovered signer must hold the unlocker role
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f'
  file: contracts/BitVMBridge.sol
  line: 250
  has: bridgeToken.safeTransfer(to, amount);
  says: an accepted signature releases the bridge token to the recipient
  for:
  - what
- id: recover-fail
  source: '0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 145
  has: if (signer == address(0)) {
  says: an ecrecover that returns no address is treated as an invalid signature
  for:
  - what
- id: recover-revert
  source: '0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 163
  - 167
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts when recovery returns no address
  for:
  - what
- id: pause
  call: '0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - notes
- id: token
  call: '0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45'
  fn: bridgeToken()(address)
  is: '0xd9e3719f53b61047d5bbbe9e3fb18ea1e07b1b02'
  says: unlock transfers the bridge token at 0xd9e3719f53b61047d5bbbe9e3fb18ea1e07b1b02
  for:
  - what
- id: symbol
  call: '0xd9e3719f53b61047d5bbbe9e3fb18ea1e07b1b02'
  fn: symbol()(string)
  is: YBTC
  says: the bridge token's symbol is YBTC
  for:
  - what
- id: unlocker
  call: '0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xb629696b320867c6d3facf7cc31a50485108c266321f3c1490a99980e931e0a3'
  - 0
  is: '0x67857aa0824e9ba181a5df4aaa5e348f14b5d886'
  says: the unlocker role's member at the block is 0x67857aa0824e9ba181a5df4aaa5e348f14b5d886
  for:
  - evidence-2
  - what
- id: unlockercount
  call: '0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xb629696b320867c6d3facf7cc31a50485108c266321f3c1490a99980e931e0a3'
  is: 1
  says: one account holds the unlocker role at the block
  for:
  - evidence-2
  - what
- id: unlockercode
  code: '0x67857aa0824e9ba181a5df4aaa5e348f14b5d886'
  is: empty
  says: the unlocker account has no code at the block
  for:
  - evidence-2
- id: unlockernonce
  nonce: '0x67857aa0824e9ba181a5df4aaa5e348f14b5d886'
  is: 0
  says: the unlocker account has sent no transaction; its key is presumed live
  for:
  - notes
- id: admin
  call: '0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x2728df4d22253004c017675bd609962cd641d797'
  says: the admin role's member at the block is 0x2728df4d22253004c017675bd609962cd641d797
  for:
  - action
  - admin
  - evidence-3
  - justification
  - what
- id: roleadmin
  call: '0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xb629696b320867c6d3facf7cc31a50485108c266321f3c1490a99980e931e0a3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the unlocker role is administered by the default admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: grant
  source: '0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 122
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant the unlocker role to a new account
  for:
  - action
  - evidence-3
  - justification
  - what
- id: revoke
  source: '0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 137
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can revoke the unlocker role from the old account
  for:
  - action
  - evidence-3
  - justification
  - what
- id: upgrade
  source: '0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f'
  file: contracts/BitVMBridge.sol
  lines:
  - 115
  - 117
  has: internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: the admin role can upgrade the implementation
  for:
  - notes
- id: caller
  call: '0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xa5a559c0e99bac90d2fb5e170ec52bc7fa28e1d86ad99c6e079d07185aa5f592'
  - 0
  is: '0x231d7f1163c2460ef8e8fa940ee958b6f278c3fb'
  says: the caller role's member at the block is 0x231d7f1163c2460ef8e8fa940ee958b6f278c3fb
  for:
  - notes
- id: callercount
  call: '0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xa5a559c0e99bac90d2fb5e170ec52bc7fa28e1d86ad99c6e079d07185aa5f592'
  is: 1
  says: one account holds the caller role at the block
  for:
  - notes
- id: safecopy
  call: '0x2728df4d22253004c017675bd609962cd641d797'
  fn: masterCopy()(address)
  is: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  says: the admin contract is a Safe proxy whose master copy is 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
  for:
  - notes
- id: safeversion
  call: '0x2728df4d22253004c017675bd609962cd641d797'
  fn: VERSION()(string)
  is: 1.3.0
  says: the admin Safe reports version 1.3.0
  for:
  - notes
- id: safethreshold
  call: '0x2728df4d22253004c017675bd609962cd641d797'
  fn: getThreshold()(uint256)
  is: 4
  says: the admin Safe requires 4 confirmations
  for:
  - notes
- id: ybtcbal
  call: '0xd9e3719f53b61047d5bbbe9e3fb18ea1e07b1b02'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45'
  is: 0
  says: the proxy's YBTC balance is 0 at the block
  for:
  - notes
- id: implroles
  call: '0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0
  says: the implementation has no role members of its own
  for:
  - notes
- id: addliquidity
  source: '0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f'
  file: contracts/BitVMBridge.sol
  lines:
  - 162
  - 169
  has: bridgeToken.safeTransferFrom(msg.sender, address(this), amount);
  says: addLiquidity deposits bridge tokens into the contract
  for:
  - notes
- id: lockdeposit
  source: '0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f'
  file: contracts/BitVMBridge.sol
  lines:
  - 195
  - 216
  has: bridgeToken.safeTransferFrom(msg.sender, address(this), amount);
  says: lock deposits bridge tokens into the contract
  for:
  - notes
- id: removeliq
  source: '0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f'
  file: contracts/BitVMBridge.sol
  lines:
  - 186
  - 194
  has: onlyRole(LiquidityRole) whenNotPaused
  says: removeLiquidityTo pays a recorded liquidity balance and needs the liquidity role
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns no address once the recovered account has real code, keeping an EIP-7702 delegation
  for:
  - justification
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
- who: r-6e7e1065, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: BitVMBridge.unlock (lines 218-255) recovers the signer with ECDSA.recover
    (247) and requires hasRole(UnlockRole, signer) (248). The sole UnlockRole member is 0x67857a0824e9ba181a5df4aaa5e348f14b5d886,
    an account with no code at the block; DEFAULT_ADMIN_ROLE is the Safe 0x2728df4d22253004c017675bd609962cd641d797
    (threshold 4 of 6), whose grantRole and revokeRole can replace the member. The signed path is active; nothing
    breaks unless the unlocker''s account takes real code, and an EIP-7702 delegation still works. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unlock recovers the signer with ECDSA and requires UnlockRole (BitVMBridge.sol:247-248); its one member is a code-less EOA and the Safe admin can grant/revoke the role, so PQ-17 holds."
  claims: "30f71a80c2f1a056ee5545899196af70dbdbc5c1a8da7224c8351d45f045b1f4"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unlock recovers the signer with ECDSA and requires UnlockRole (BitVMBridge.sol:247-248); its one member is a code-less EOA and the Safe admin can grant/revoke the role, so PQ-17 holds."
  claims: "30f71a80c2f1a056ee5545899196af70dbdbc5c1a8da7224c8351d45f045b1f4"
related: []
---

## What happens

This bridge releases YBTC on a payout signed by an account holding the unlocker role. It recovers the signer with ECDSA and requires the unlocker role. If that signer's account takes real code, recovery fails and unlocks stop until an admin replaces the signer; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f#code) recovers the signer with ECDSA and requires the unlocker role.
- The [unlocker role](https://etherscan.io/address/0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45) has one holder, 0x67857AA0824e9BA181a5Df4aaa5E348F14B5D886, an account with no code.
- The [admin contract](https://etherscan.io/address/0x2728df4D22253004C017675bd609962cD641D797) holds the role that can grant and revoke the unlocker role.

## Reviewer notes

### Mechanism

BitVMBridge.unlock (contracts/BitVMBridge.sol lines 218-255) is callable only by CallerRole while unpaused. It hashes chainSelector, _txHash, chainId, to, amount and salt, recovers the signer with ECDSA.recover (line 247), requires hasRole(UnlockRole, signer) (line 248) and transfers bridgeToken to `to` (line 250). OpenZeppelin ECDSA.tryRecover (ECDSA.sol lines 142-145) turns an empty ecrecover result into InvalidSignature, and _throwError reverts with ECDSAInvalidSignature (lines 166-167); EIP-8151 makes ecrecover return empty output once the recovered account has real code other than a 7702 delegation. UnlockRole is an AccessControl role whose admin is DEFAULT_ADMIN_ROLE; grantRole/revokeRole (AccessControl.sol lines 122-139) let that admin replace the member. At the block DEFAULT_ADMIN_ROLE is the Safe 0x2728df4d22253004c017675bd609962cd641d797 (version 1.3.0, threshold 4), UnlockRole's member is 0x67857aa0824e9ba181a5df4aaa5e348f14b5d886 (no code), CallerRole's member is 0x231d7f1163c2460ef8e8fa940ee958b6f278c3fb, and paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No ERC-1271 path: unlock recovers the signer with ECDSA (BitVMBridge.sol lines 247-248) and never calls the signer.
- Ruled out: The implementation 0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f is not used on its own; its proxy runs it: 0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45 (its own DEFAULT_ADMIN_ROLE member count is 0).
- Ruled out: Key state: the UnlockRole member at the block is 0x67857aa0824e9ba181a5df4aaa5e348f14b5d886, an account with no code and no outgoing transactions.
- Ruled out: Setter: DEFAULT_ADMIN_ROLE is held by 0x2728df4d22253004c017675bd609962cd641d797, a Safe 1.3.0 proxy (masterCopy 0xd9db270c1b5e3bd161e8c8503c55ceabee709552, threshold 4 of 6 owners); grantRole and revokeRole (admin DEFAULT_ADMIN_ROLE) replace the member, and _authorizeUpgrade is onlyRole(DEFAULT_ADMIN_ROLE).
- Ruled out: Path state: paused() is false and CallerRole has one member, 0x231d7f1163c2460ef8e8fa940ee958b6f278c3fb; the proxy's YBTC balance is 0, and lock and addLiquidity can deposit tokens while unpaused.
- Ruled out: Direct path: removeLiquidity and removeLiquidityTo pay a holder's own recorded liquidity balance (removeLiquidityTo needs the liquidity role) and are not the signed unlock.
- Ruled out: Rechecked-later: the signature is checked in the same call that transfers the tokens (a relayed call), so this is a notice, not a signature another party relies on later.
- Ruled out: Gas: no fixed gas amount is given to the precompile; ECDSA.recover uses Solidity's ecrecover with all remaining gas.
- Ruled out: Copies: 2 addresses run this code per the header; this card covers 0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45 alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
