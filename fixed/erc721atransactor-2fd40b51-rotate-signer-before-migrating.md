---
id: erc721atransactor-2fd40b51-rotate-signer-before-migrating
format: 2
title: NFT store signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Sales stop if the signer's account takes real code; the admin multisig can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2'
  name: ERC721ATransactor
  code: verified
  code_url: https://etherscan.io/address/0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2#code
  copies: 2
  family: 19f7dd4190e6d7b8ef0bb631569530c4
  upgradeable: 'no'
  admin: '0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant SIGNER_ROLE to a new key and revoke the old one before the current signer's account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2'
  file: contracts/libs/ERC721ASignatureLib.sol
  line: 32
  has: return messageHash.recover(self.signature);
  says: the purchase signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile, with no ERC-1271 fallback
  for:
  - what
- id: role
  source: '0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2'
  file: contracts/transactors/store/ERC721ATransactor.sol
  line: 72
  has: require(hasRole(SIGNER_ROLE, signer), "!signer");
  says: buyTokens requires the recovered address to hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: pausemod
  source: '0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2'
  file: contracts/transactors/store/ERC721ATransactor.sol
  line: 63
  has: whenNotPaused
  says: buyTokens runs only when the contract is not paused
  for:
  - what
- id: paused
  call: '0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: unpause
  source: '0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2'
  file: contracts/transactors/BaseTransactor.sol
  lines:
  - 83
  - 85
  has: function unpause() external onlyRole(CONFIGURATOR_ROLE) {
  says: a configurator can lift the pause
  for:
  - what
- id: cfg0
  call: '0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x3b49a237fe2d18fa4d9642b8a0e065923cceb71b797783b619a030a61d848bf0'
  - 0
  is: '0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a'
  says: the admin Safe is a configurator
  for:
  - what
- id: cfg1
  call: '0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x3b49a237fe2d18fa4d9642b8a0e065923cceb71b797783b619a030a61d848bf0'
  - 1
  is: '0x8cb17503d8e0699cc85ca36511be404a54b2ac66'
  says: a second configurator account
  for:
  - what
- id: signers
  call: '0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: SIGNER_ROLE has one member
  for:
  - evidence-2
- id: signer0
  call: '0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 0
  is: '0x26e0a0e73fd621acded59d00df082d10993079b5'
  says: the one signer
  for:
  - evidence-2
- id: signercode
  code: '0x26e0a0e73fd621acded59d00df082d10993079b5'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: roleadmin
  call: '0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: admin
  call: '0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a'
  says: DEFAULT_ADMIN_ROLE is held by the Safe
  for:
  - action
  - admin
  - evidence-2
  - justification
- id: admincount
  call: '0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the Safe is the only admin
  for:
  - admin
  - evidence-2
- id: threshold
  call: '0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin Safe needs 2 signatures
  for:
  - evidence-2
- id: grant
  source: '0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant a role to a new account (revokeRole at line 159 removes one)
  for:
  - action
  - justification
- id: owners
  call: '0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a'
  fn: getOwners()(address[])
  is:
  - '0xab29a15f2378530233146504eb57c6ebef070a1b'
  - '0xb2d5f7c0fef4221364f8b80940a082ccc724aaba'
  - '0x095d1f68291d9ed0f2952035dffbdbec07334475'
  says: the admin Safe has three owners
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2fd40b51, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: ERC721A store sells only on an ECDSA signature from its one SIGNER_ROLE key;
    the 2-of-3 admin Safe can replace it; paused but a live configurator can unpause; INFORMATIONAL notice'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyTokens recovers with ECDSA only and requires SIGNER_ROLE (ERC721ATransactor.sol:72); the one signer has no code, and the sole admin Safe can replace it via grantRole/revokeRole."
  claims: "a68a406268e2e57af21c77e7e225ecd76d9b714944e6540be817ea1b19a2436f"
related: []
---

## What happens

This store mints NFTs to a buyer only when one holder of its signer role signs the purchase with ECDSA. If that signer's account takes real code, no purchase passes; an EIP-7702 delegation keeps working. The store is paused; its configurators can resume it.

## Evidence

- [buyTokens](https://etherscan.io/address/0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2#code) recovers the purchase signature with ECDSA and requires the signer role.
- [The contract](https://etherscan.io/address/0x2fd40b5158584eb9e1bcabc3c37d1656ab8e39e2#readContract) has one signer, an account without code, and its admin role is held by a 2-of-3 Safe.

## Reviewer notes

### Mechanism

buyTokens (ERC721ATransactor.sol lines 60-100, whenNotPaused at line 63) calls ERC721ASignatureLib.getSigner, which hashes the purchase with the sender, this contract and the chain id and recovers the signer with OpenZeppelin ECDSA (line 32; ECDSA.sol line 157 calls ecrecover). Line 72 requires the recovered address to hold SIGNER_ROLE, then the per-signer nonce is spent, payment goes to the immutable multisig and the NFT is minted. At the block SIGNER_ROLE has one member, 0x26e0a0e73fd621acded59d00df082d10993079b5, which has no code. SIGNER_ROLE's admin role is DEFAULT_ADMIN_ROLE, held only by the Safe 1.3.0 at 0x0cd04045962b2d7377313fe2a5553a6e8b6afd3a (threshold 2 of 3 owners); grantRole and revokeRole (AccessControl.sol lines 144, 159) let it replace the signer. The contract is paused; CONFIGURATOR_ROLE (the Safe and the account 0x8cb17503d8e0699cc85ca36511be404a54b2ac66, nonce 48) can unpause (BaseTransactor.sol lines 83-85). The contract holds no ETH or WETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: getSigner returns ECDSA.recover only (ERC721ASignatureLib.sol line 32), and ECDSA.recover calls ecrecover (ECDSA.sol line 157).
- Ruled out: a purchase without a signature: buyTokens is the only function that mints through this contract, and it requires the signer role (line 72).
- Ruled out: the path closed for good: the pause is lifted by unpause, callable by two configurators, one of them an account with 48 transactions.
- Ruled out: unused implementation: the address is not a proxy and has its own initialized state (roles set at the block); no proxy runs its code in the copies table.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: the second address running this code is a separate row, not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
