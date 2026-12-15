---
id: closmnft-c9210d64-rotate-signer-before-migrating
format: 2
title: CLOSM Mandelbrot mint signers must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints fail once a signer key's account takes real code; the admin Safe can grant the role
  to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  name: ClosmNFT
  code: verified
  code_url: https://etherscan.io/address/0x8e4247bbefba0e302a1808ae15873539c1b095cf#code
  proxy_of: '0x8e4247bbefba0e302a1808ae15873539c1b095cf'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key from the admin Safe and revoke the old one before moving a signer's account
  to real code.
evidence_level: source
checks:
- id: name
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: name()(string)
  is: CLOSM Mandelbrot
  says: the proxy's token is named CLOSM Mandelbrot
  for:
  - what
- id: impl
  storage: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x8e4247bbefba0e302a1808ae15873539c1b095cf'
  says: the proxy runs the ClosmNFT code at 0x8e42…95cf
  for:
  - notes
- id: ecdsa
  source: '0x8e4247bbefba0e302a1808ae15873539c1b095cf'
  file: src/ClosmNFT.sol
  line: 202
  has: address signer = hash.recover(signature);
  says: mintWithSignature recovers the signer of the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x8e4247bbefba0e302a1808ae15873539c1b095cf'
  file: src/ClosmNFT.sol
  line: 204
  has: if (!hasRole(SIGNER_ROLE, signer)) revert InvalidSignature();
  says: the recovered address must hold SIGNER_ROLE or the mint reverts
  for:
  - evidence-1
  - justification
  - what
- id: len65
  source: '0x8e4247bbefba0e302a1808ae15873539c1b095cf'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 60
  - 74
  has: return (address(0), RecoverError.InvalidSignatureLength, bytes32(signature.length));
  says: ECDSA.recover accepts only a 65-byte signature and refuses any other length
  for:
  - evidence-1
  - what
- id: paused
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: paused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - what
- id: sig1
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xfa6cffab16423390323c8c15e0befbdaad343dcd'
  is: true
  says: the deployer 0xfa6c…3dcd holds SIGNER_ROLE
  for:
  - what
- id: sig2
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x362f63ed3029854d2f3d5eac17177f7d8de7af9f'
  is: true
  says: 0x362f…af9f holds SIGNER_ROLE
  for:
  - what
- id: c1
  code: '0xfa6cffab16423390323c8c15e0befbdaad343dcd'
  is: empty
  says: signer 0xfa6c…3dcd has no code
  for:
  - what
- id: c2
  code: '0x362f63ed3029854d2f3d5eac17177f7d8de7af9f'
  is: empty
  says: signer 0x362f…af9f has no code
  for:
  - what
- id: sigroles
  logs: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  from: 24574871
  to: 24576870
  count: 2
  says: SIGNER_ROLE was granted twice in the proxy's first 2,000 blocks
  for:
  - notes
- id: admins
  logs: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 24574871
  to: 24576870
  count: 2
  says: DEFAULT_ADMIN_ROLE was granted twice in the proxy's first 2,000 blocks
  for:
  - notes
- id: admin
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x8fa2737bcd11ccb42618b77953a0df15066c6885'
  is: true
  says: the Safe 0x8fa2…6885 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: fadmin
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xfa6cffab16423390323c8c15e0befbdaad343dcd'
  is: false
  says: the deployer no longer holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: fupgr
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0xfa6cffab16423390323c8c15e0befbdaad343dcd'
  is: false
  says: the deployer no longer holds UPGRADER_ROLE
  for:
  - notes
- id: upg
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x8fa2737bcd11ccb42618b77953a0df15066c6885'
  is: true
  says: the Safe 0x8fa2…6885 holds UPGRADER_ROLE
  for:
  - evidence-2
- id: roleadmin
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: grantfn
  source: '0x8e4247bbefba0e302a1808ae15873539c1b095cf'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  lines:
  - 142
  - 159
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: grantRole and revokeRole need the role's admin role
  for:
  - action
- id: safegrant
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: grantRole(bytes32,address)()
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x000000000000000000000000000000000000dead'
  from: '0x8fa2737bcd11ccb42618b77953a0df15066c6885'
  is: []
  says: a grant of SIGNER_ROLE to a new address from the Safe succeeds in a simulated call
  for:
  - action
  - justification
- id: saferevoke
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: revokeRole(bytes32,address)()
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xfa6cffab16423390323c8c15e0befbdaad343dcd'
  from: '0x8fa2737bcd11ccb42618b77953a0df15066c6885'
  is: []
  says: a revoke of a signer's SIGNER_ROLE from the Safe succeeds in a simulated call
  for:
  - action
- id: fgrant
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: grantRole(bytes32,address)()
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x000000000000000000000000000000000000dead'
  from: '0xfa6cffab16423390323c8c15e0befbdaad343dcd'
  reverts_with: '0xe2517d3f'
  says: the same grant from the deployer reverts with AccessControlUnauthorizedAccount
  for:
  - notes
- id: safeupgrade
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x8e4247bbefba0e302a1808ae15873539c1b095cf'
  - 0x
  from: '0x8fa2737bcd11ccb42618b77953a0df15066c6885'
  is: []
  says: an upgrade from the Safe succeeds in a simulated call
  for:
  - notes
- id: fupgrade
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x8e4247bbefba0e302a1808ae15873539c1b095cf'
  - 0x
  from: '0xfa6cffab16423390323c8c15e0befbdaad343dcd'
  reverts_with: '0xe2517d3f'
  says: the same upgrade from the deployer reverts with AccessControlUnauthorizedAccount
  for:
  - notes
- id: authupgrade
  source: '0x8e4247bbefba0e302a1808ae15873539c1b095cf'
  file: src/ClosmNFT.sol
  line: 350
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(UPGRADER_ROLE) {}
  says: an upgrade needs UPGRADER_ROLE
  for:
  - notes
- id: owners
  call: '0x8fa2737bcd11ccb42618b77953a0df15066c6885'
  fn: getOwners()(address[])
  is:
  - '0xfa6cffab16423390323c8c15e0befbdaad343dcd'
  - '0x59f614da3506f0175fde5606ed6c675a9ba2edcf'
  says: the Safe has two owners, 0xfa6c…3dcd and 0x59f6…edcf
  for:
  - evidence-2
- id: threshold
  call: '0x8fa2737bcd11ccb42618b77953a0df15066c6885'
  fn: getThreshold()(uint256)
  is: '2'
  says: the Safe needs both owners to act
  for:
  - evidence-2
- id: safever
  call: '0x8fa2737bcd11ccb42618b77953a0df15066c6885'
  fn: VERSION()(string)
  is: 1.4.1
  says: the admin is a Safe 1.4.1
  for:
  - notes
- id: mintto
  source: '0x8e4247bbefba0e302a1808ae15873539c1b095cf'
  file: src/ClosmNFT.sol
  lines:
  - 163
  - 171
  has: onlyRole(MINTER_ROLE)
  says: mintTo lets a MINTER_ROLE holder mint without a signature
  for:
  - what
- id: minter
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xfa6cffab16423390323c8c15e0befbdaad343dcd'
  is: true
  says: the deployer holds MINTER_ROLE
  for:
  - what
- id: pauser
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0xfa6cffab16423390323c8c15e0befbdaad343dcd'
  is: true
  says: the deployer holds PAUSER_ROLE and can pause minting
  for:
  - notes
- id: pausefn
  source: '0x8e4247bbefba0e302a1808ae15873539c1b095cf'
  file: src/ClosmNFT.sol
  line: 308
  has: function pause() external onlyRole(PAUSER_ROLE) {
  says: pause needs PAUSER_ROLE
  for:
  - notes
- id: guards
  source: '0x8e4247bbefba0e302a1808ae15873539c1b095cf'
  file: src/ClosmNFT.sol
  lines:
  - 191
  - 196
  has: if (nonce != mintNonces[recipient]) revert InvalidNonce();
  says: the signed mint checks the caller, the URI, the deadline and the recipient's nonce
  for:
  - notes
- id: next
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: nextTokenId()(uint256)
  is: '2'
  says: the next token id is 2
  for:
  - notes
- id: factory
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: splitterFactory()(address)
  is: '0xef0dbbdf5a3a45daf6cea4f4748d154a4f27eaa1'
  says: the proxy uses the splitter factory 0xef0d…eaa1
  for:
  - notes
- id: split2
  call: '0xef0dbbdf5a3a45daf6cea4f4748d154a4f27eaa1'
  fn: getSplitter(uint256)(address)
  args:
  - '2'
  is: '0x0000000000000000000000000000000000000000'
  says: the factory has no splitter yet for token id 2
  for:
  - notes
- id: minted
  call: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  fn: totalMinted()(uint256)
  is: '1'
  says: one token has been minted
  for:
  - evidence-3
- id: minttx
  tx: '0x6b41019e80482d8b041f51c1184fa16c3b15fbf80ba5d4f385e6a86005ef891b'
  to: '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  ok: true
  says: a mintWithSignature call to the proxy succeeded
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  is: '0'
  says: the proxy holds 0 ETH
  for:
  - notes
- id: hex
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc9210d6437f5da0bcbe252138c001979fc8719d2'
  is: '100000000'
  says: the proxy holds 1 HEX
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
- who: r-c9210d64, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: live ECDSA-only mintWithSignature against SIGNER_ROLE (at least two signers), the
    2-of-2 Safe can grant, revoke and upgrade; PQ-17 not PQ-19 (the signer cannot mint directly). INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignature needs ECDSA.recover by a SIGNER_ROLE key (ClosmNFT.sol:202-204); live: unpaused, 2 codeless signers, no splitter for id 2; Safe grant/revoke simulated ok"
  claims: "28b3549259ef39e39f6d7f03ca6faee62b472f97c8ecb2ab8e39c5d477db5949"
related: []
---

## What happens

CLOSM Mandelbrot mints to a caller holding an ECDSA signature by a signer-role key; it is not paused and at least two keys hold the role. A signer whose account takes real code is refused (an EIP-7702 delegation still works); the minter role can still mint directly.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x8e4247bbefba0e302a1808ae15873539c1b095cf#code) recovers a 65-byte signature with ECDSA and requires the recovered address to hold the signer role.
- At the block the [admin Safe](https://etherscan.io/address/0x8fa2737bcd11ccb42618b77953a0df15066c6885) holds the admin and upgrader roles and needs 2 of its 2 owners.
- The one [signed mint](https://etherscan.io/tx/0x6b41019e80482d8b041f51c1184fa16c3b15fbf80ba5d4f385e6a86005ef891b) so far succeeded.

## Reviewer notes

### Mechanism

The proxy runs ClosmNFT (UUPS). mintWithSignature (lines 185-210) requires recipient == msg.sender, a nonempty URI, a deadline not passed and the recipient's next nonce, then recovers an EIP-712 digest with OpenZeppelin ECDSA.recover, which accepts only a 65-byte signature, and requires hasRole(SIGNER_ROLE, signer). _mintInternal then asks the splitter factory for a new splitter; at the block it has none for the next token id, 2. paused() is false; pause() needs PAUSER_ROLE, which the deployer 0xfa6c…3dcd holds. SIGNER_ROLE is held by 0xfa6c…3dcd and 0x362f…af9f, both without code. Its role admin is DEFAULT_ADMIN_ROLE, held by the Safe 1.4.1 0x8fa2…6885 (owners 0xfa6c…3dcd and 0x59f6…edcf, threshold 2); the deployer gave up its admin and upgrader roles. A grantRole or revokeRole of SIGNER_ROLE from the Safe succeeds in a simulated call; the same grantRole from the deployer reverts. The Safe also holds UPGRADER_ROLE, so it can replace the signature check by upgradeToAndCall; from the deployer that call reverts. mintTo lets a MINTER_ROLE holder (the deployer) mint without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mintWithSignature calls only ECDSA.recover (line 202) and requires a 65-byte signature.
- Ruled out: a fixed signer: the Safe can grant SIGNER_ROLE to a new key and revoke the old one in a simulated call.
- Ruled out: a 2,300-gas ETH exit: the signed path mints a token and moves no ETH; the proxy holds 0 ETH and 1 HEX at the block.
- Ruled out: an unused implementation: this proxy is initialized, points at 0x8e42…95cf and has minted one token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
