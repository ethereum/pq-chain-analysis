---
id: voidairouter-b0fc82fd-rotate-signer-before-migrating
format: 2
title: VoidAI router stops signed mints if its signer keys move to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer key moves to real code; the admin key can give the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0fc82fd2d53957824a5c53661dde92d6fd71c53'
  name: VoidAIRouter
  project: voidai
  code: verified
  code_url: https://etherscan.io/address/0x92013ecc563786b29667d88bb528b7df2eb8c37f#code
  proxy_of: '0x92013ecc563786b29667d88bb528b7df2eb8c37f'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key and revoke the old one before moving a signer account to real code.
evidence_level: source
checks:
- id: team
  source: '0x92013ecc563786b29667d88bb528b7df2eb8c37f'
  file: project/contracts/VoidAIRouter.sol
  line: 63
  has: /// @author VoidAI
  says: the verified router names VoidAI as its author
  for:
  - project
  - what
- id: mint-entry
  source: '0x92013ecc563786b29667d88bb528b7df2eb8c37f'
  file: project/contracts/VoidAIRouter.sol
  lines:
  - 171
  - 195
  has: _verifyMintSignature(
  says: mint checks the signature, then mints through the bridge, only when not paused
  for:
  - what
- id: recover-mint
  source: '0x92013ecc563786b29667d88bb528b7df2eb8c37f'
  file: project/contracts/VoidAIRouter.sol
  line: 1118
  has: address signer = hash.toEthSignedMessageHash().recover(signature);
  says: the mint-side check recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role-mint
  source: '0x92013ecc563786b29667d88bb528b7df2eb8c37f'
  file: project/contracts/VoidAIRouter.sol
  line: 1119
  has: if (!hasRole(SIGNER_ROLE, signer)) revert InvalidSigner();
  says: the recovered address must hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: recover-burn
  source: '0x92013ecc563786b29667d88bb528b7df2eb8c37f'
  file: project/contracts/VoidAIRouter.sol
  lines:
  - 1150
  - 1151
  has: if (!hasRole(SIGNER_ROLE, signer)) revert InvalidSigner();
  says: the burn-side check recovers with ECDSA and requires the signer role
  for:
  - what
- id: len65
  source: '0x92013ecc563786b29667d88bb528b7df2eb8c37f'
  file: project/contracts/ECDSALib.sol
  line: 22
  has: require(signature.length == 65, "Invalid signature length");
  says: only 65-byte signatures are accepted
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x92013ecc563786b29667d88bb528b7df2eb8c37f'
  file: project/contracts/ECDSALib.sol
  line: 41
  has: address recovered = ecrecover(hash, v, r, s);
  says: the signer comes from the ecrecover precompile
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x92013ecc563786b29667d88bb528b7df2eb8c37f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x92013ecc563786b29667d88bb528b7df2eb8c37f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: notpaused
  call: '0xb0fc82fd2d53957824a5c53661dde92d6fd71c53'
  fn: paused()(bool)
  is: false
  says: the router is not paused
  for:
  - what
- id: router-role
  call: '0x604e8ef901c0e69e79463d997ba7d0724a909b84'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7a05a596cb0ce7fdea8a1e1ec73be300bdb35097c944ce1897202f7a13122eb2'
  - '0xb0fc82fd2d53957824a5c53661dde92d6fd71c53'
  is: true
  says: the Bridge gives this proxy its router role
  for:
  - what
- id: signer-df47
  call: '0xb0fc82fd2d53957824a5c53661dde92d6fd71c53'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xdf4704da83c6d8832039748c98972ee692434e71'
  is: true
  says: 0xdf47…4e71 holds the signer role
  for:
  - notes
- id: signer-d46e
  call: '0xb0fc82fd2d53957824a5c53661dde92d6fd71c53'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xd46e1d6278343c70b383deb70e7a4c6636b07ed8'
  is: true
  says: 0xd46e…7ed8 holds the signer role
  for:
  - notes
- id: signer-f3af
  call: '0xb0fc82fd2d53957824a5c53661dde92d6fd71c53'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xf3af3dfb9b32a62f0852c32687a067b72c130e66'
  is: true
  says: 0xf3af…0e66 holds the signer role
  for:
  - notes
- id: code-df47
  code: '0xdf4704da83c6d8832039748c98972ee692434e71'
  is: empty
  says: the admin key has no code
  for:
  - notes
- id: code-d46e
  code: '0xd46e1d6278343c70b383deb70e7a4c6636b07ed8'
  is: empty
  says: signer 0xd46e…7ed8 has no code
  for:
  - notes
- id: code-f3af
  code: '0xf3af3dfb9b32a62f0852c32687a067b72c130e66'
  is: empty
  says: signer 0xf3af…0e66 has no code
  for:
  - notes
- id: roleadmin
  call: '0xb0fc82fd2d53957824a5c53661dde92d6fd71c53'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: defadmin-df47
  call: '0xb0fc82fd2d53957824a5c53661dde92d6fd71c53'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xdf4704da83c6d8832039748c98972ee692434e71'
  is: true
  says: 0xdf47…4e71 holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant-src
  source: '0x92013ecc563786b29667d88bb528b7df2eb8c37f'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/access/AccessControlUpgradeable.sol
  line: 142
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin grants it
  for:
  - action
  - evidence-2
- id: grant-sim
  call: '0xb0fc82fd2d53957824a5c53661dde92d6fd71c53'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xdf4704da83c6d8832039748c98972ee692434e71'
  is: 0x
  says: a simulated grant of the signer role to a new address from 0xdf47…4e71 succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke-sim
  call: '0xb0fc82fd2d53957824a5c53661dde92d6fd71c53'
  data: '0xd547741fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000d46e1d6278343c70b383deb70e7a4c6636b07ed8'
  from: '0xdf4704da83c6d8832039748c98972ee692434e71'
  is: 0x
  says: a simulated revoke of a signer from 0xdf47…4e71 succeeds
  for:
  - action
  - evidence-2
- id: admin-df47
  call: '0xb0fc82fd2d53957824a5c53661dde92d6fd71c53'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xdf4704da83c6d8832039748c98972ee692434e71'
  is: true
  says: 0xdf47…4e71 holds ADMIN_ROLE
  for:
  - notes
- id: admin-896b
  call: '0xb0fc82fd2d53957824a5c53661dde92d6fd71c53'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x896bd29edf069a30210c7010a7e632fd9eee8252'
  is: true
  says: 0x896b…8252 holds ADMIN_ROLE
  for:
  - notes
- id: code-896b
  code: '0x896bd29edf069a30210c7010a7e632fd9eee8252'
  is: empty
  says: 0x896b…8252 has no code
  for:
  - notes
- id: upgrade-auth
  source: '0x92013ecc563786b29667d88bb528b7df2eb8c37f'
  file: project/contracts/VoidAIRouter.sol
  lines:
  - 1160
  - 1162
  has: internal override onlyRole(ADMIN_ROLE) {}
  says: upgrades need ADMIN_ROLE
  for:
  - notes
- id: pause-src
  source: '0x92013ecc563786b29667d88bb528b7df2eb8c37f'
  file: project/contracts/VoidAIRouter.sol
  lines:
  - 715
  - 726
  has: function unpause() external onlyRole(ADMIN_ROLE) {
  says: ADMIN_ROLE pauses and unpauses
  for:
  - notes
- id: upgrade-sim-df47
  call: '0xb0fc82fd2d53957824a5c53661dde92d6fd71c53'
  data: '0x4f1ef28600000000000000000000000092013ecc563786b29667d88bb528b7df2eb8c37f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xdf4704da83c6d8832039748c98972ee692434e71'
  is: 0x
  says: a simulated upgrade from 0xdf47…4e71 succeeds
  for:
  - notes
- id: upgrade-sim-896b
  call: '0xb0fc82fd2d53957824a5c53661dde92d6fd71c53'
  data: '0x4f1ef28600000000000000000000000092013ecc563786b29667d88bb528b7df2eb8c37f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x896bd29edf069a30210c7010a7e632fd9eee8252'
  is: 0x
  says: a simulated upgrade from 0x896b…8252 succeeds
  for:
  - notes
- id: upgrade-sim-signer
  call: '0xb0fc82fd2d53957824a5c53661dde92d6fd71c53'
  data: '0x4f1ef28600000000000000000000000092013ecc563786b29667d88bb528b7df2eb8c37f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd46e1d6278343c70b383deb70e7a4c6636b07ed8'
  reverts_with: '0xe2517d3f'
  says: a simulated upgrade from a signer-only key reverts with AccessControlUnauthorizedAccount
  for:
  - notes
- id: old-impl
  storage: '0xb0fc82fd2d53957824a5c53661dde92d6fd71c53'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa4f0ace9c891acc85562566343180800d433361c'
  at: 24389608
  says: at block 24,389,608 the proxy ran 0xa4f0ace9
  for:
  - notes
- id: bridge-mint
  source: '0xd3954845d1a71b26e4fe4dc0fe7fead72badcf7f'
  file: project/contracts/BridgeV3.sol
  line: 675
  has: address signer = hash.toEthSignedMessageHash().recover(signature);
  says: the Bridge's own signed path recovers its own signer with ECDSA
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b0fc82fd, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; nine signed functions open; admin can grant SIGNER_ROLE, simulated; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed paths recover via ecrecover and require SIGNER_ROLE (VoidAIRouter.sol:1118-1119, 1150-1151); live: paused() false, three codeless signers; grant/revoke sims from 0xdf47 succeed"
  claims: "9e869eb864cc223827978a6ee9a62324785bccf11d344518813dd2c84b764351"
related: []
---

## What happens

This router mints, burns, swaps and stakes VoidAI bridge tokens on an ECDSA signature from a key with its signer role, and is not paused. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Admin key 0xdf47…4e71 can grant the role to a new key.

## Evidence

- The [verified source](https://etherscan.io/address/0x92013ecc563786b29667d88bb528b7df2eb8c37f#code) recovers a 65-byte signature with ecrecover and requires the signer role.
- The [admin key](https://etherscan.io/address/0xdf4704da83c6d8832039748c98972ee692434e71) holds the role that grants and revokes the signer role.

## Reviewer notes

### Mechanism

The proxy delegates to VoidAIRouter 0x92013ecc. mint, refund, stake, unstake and mintAndStake call _verifyMintSignature; burn, swap, ccipBridge and unstakeAndSwap call _verifyBurnSignature. Both hash the encoded request, add the Ethereum signed-message prefix, recover it with ECDSALib (exactly 65 bytes, ecrecover) and require hasRole(SIGNER_ROLE, signer). All entry points are whenNotPaused; paused() is false at the block. The router mints and burns through the Bridge 0x604e8ef9, which grants this proxy its ROUTER_ROLE. Keys 0xdf47…4e71, 0xd46e…7ed8 and 0xf3af…0e66 hold SIGNER_ROLE at the block; all three have no code. The admin of SIGNER_ROLE is DEFAULT_ADMIN_ROLE, held by 0xdf47…4e71 (no code); a simulated grantRole and revokeRole from it succeed. ADMIN_ROLE, held by 0xdf47…4e71 and 0x896b…8252, can pause and authorizes upgrades; a simulated upgradeToAndCall from either succeeds, and from a signer-only key it reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation holds neither isValidSignature selector, and ECDSALib accepts only 65-byte signatures.
- Ruled out: the earlier implementation: at block 24,389,608 the proxy ran 0xa4f0ace9; the card speaks only of the code it runs at the block.
- Ruled out: the Bridge's own mint is a separate contract that checks its own ECDSA signature; it is not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
