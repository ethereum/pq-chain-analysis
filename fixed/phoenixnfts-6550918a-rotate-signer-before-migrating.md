---
id: phoenixnfts-6550918a-rotate-signer-before-migrating
format: 2
title: PhoenixNFTs bridge stops if its operator key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the operator account takes real code; the admin Safe can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6550918a5049ad5b9b94448d4320c75eb0664f21'
  name: PhoenixNFTs
  code: verified
  code_url: https://etherscan.io/address/0x54862e3633a46160269927ea00459bdd74ebcbb8#code
  proxy_of: '0x54862e3633a46160269927ea00459bdd74ebcbb8'
  copies: 1
  upgradeable: 'yes'
  admin: '0x96ff94c48f1bea6c9bc976bebd5d9a8e8705e781'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the operator role to a new key from the admin Safe before moving the operator key's account to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x54862e3633a46160269927ea00459bdd74ebcbb8'
  file: contracts/PaniniNfts/PaniniNFTs.sol
  line: 404
  has: address signer = ECDSA.recover(digest, signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x54862e3633a46160269927ea00459bdd74ebcbb8'
  file: contracts/PaniniNfts/PaniniNFTs.sol
  line: 405
  has: return hasRole(PANINI_NFT_OPERATOR, signer);
  says: the recovered address must hold the operator role
  for:
  - evidence-1
  - justification
  - what
- id: mintunlock
  source: '0x54862e3633a46160269927ea00459bdd74ebcbb8'
  file: contracts/PaniniNfts/PaniniNFTs.sol
  line: 331
  has: require(_verifySignature(message, signature), "Invalid signature");
  says: batchMintOrUnlock mints or releases escrowed tokens only on a valid operator signature
  for:
  - what
- id: lock
  source: '0x54862e3633a46160269927ea00459bdd74ebcbb8'
  file: contracts/PaniniNfts/PaniniNFTs.sol
  line: 383
  has: require(_verifySignature(message, signature), "Invalid signature");
  says: batchLockNFT locks tokens only on a valid operator signature
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0x54862e3633a46160269927ea00459bdd74ebcbb8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation has no ERC-1271 entry
  for:
  - what
- id: grant
  source: '0x54862e3633a46160269927ea00459bdd74ebcbb8'
  file: contracts/PaniniNfts/openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the holder of a role's admin role can grant it to a new key
  for:
  - action
  - justification
  - what
- id: roleadmin
  call: '0x6550918a5049ad5b9b94448d4320c75eb0664f21'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x5882ac34a46e8cd6364ca6d73e8172b2400f76c376ecf6be82f328d5ed3fa197'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the operator role is administered by the default admin role
  for:
  - action
  - justification
  - what
- id: safeadmin
  call: '0x6550918a5049ad5b9b94448d4320c75eb0664f21'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x66e15875d1bc349d26cc1ab45a547d03383202d7'
  is: true
  says: the owner Safe holds the default admin role
  for:
  - action
  - justification
  - what
- id: safever
  call: '0x66e15875d1bc349d26cc1ab45a547d03383202d7'
  fn: getThreshold()(uint256)
  is: 3
  says: the admin is a Safe needing 3 signatures
  for:
  - notes
- id: opkey
  call: '0x6550918a5049ad5b9b94448d4320c75eb0664f21'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5882ac34a46e8cd6364ca6d73e8172b2400f76c376ecf6be82f328d5ed3fa197'
  - '0x7fa859b1e10782ae660154f9e6b62df8e2561476'
  is: true
  says: 0x7fa8...1476 holds the operator role
  for:
  - action
  - what
- id: opeoa
  code: '0x7fa859b1e10782ae660154f9e6b62df8e2561476'
  is: empty
  says: the operator key's account has no code
  for:
  - what
- id: paused
  call: '0x6550918a5049ad5b9b94448d4320c75eb0664f21'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: escrow
  call: '0x6550918a5049ad5b9b94448d4320c75eb0664f21'
  fn: ownerOf(uint256)(address)
  args:
  - '17599068411515310560'
  is: '0x6550918a5049ad5b9b94448d4320c75eb0664f21'
  says: the contract holds the locked token in escrow
  for:
  - evidence-2
- id: locktx
  tx: '0x17485df034f6c34e24d47d80475775a5f6fabb1706b8d54fbe693848716efd95'
  to: '0x6550918a5049ad5b9b94448d4320c75eb0664f21'
  ok: true
  says: a batchLockNFT call with an operator signature succeeded
  for:
  - evidence-2
- id: valunlock
  call: '0x721c0078c2328597ca70f5451fff5a7b38d4e947'
  from: '0x6550918a5049ad5b9b94448d4320c75eb0664f21'
  data: '0xcaee23ea00000000000000000000000000000000000000000000000000000000000000000000000000000000000000006550918a5049ad5b9b94448d4320c75eb0664f210000000000000000000000009ab10b6fedf0fdf8f6c57e6e2a9fdfa035e72f32000000000000000000000000000000000000000000000000f43c7379f62b11e0'
  is: 0x
  says: the transfer validator lets an unlock of the escrowed token through
  for:
  - notes
- id: mintoff
  call: '0x6550918a5049ad5b9b94448d4320c75eb0664f21'
  fn: isMintingEnabled()(bool)
  is: false
  says: operators' direct minting is switched off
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
- who: r-6550918a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PhoenixNFTs proxy: bridged NFTs are minted, unlocked and locked only on an ECDSA signature from an
    operator-role key, no ERC-1271; if the operator''s account moves to real code, signed requests fail until the
    3-of-5 admin Safe grants the role to a new key. INFORMATIONAL PQ-17; live (not paused). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (PaniniNFTs.sol:404-405) trusts only PANINI_NFT_OPERATOR via ECDSA; path is live (not paused, key EOA holds role) and the admin Safe holds DEFAULT_ADMIN_ROLE to grant a new key"
  claims: "7ae9a533e8b94f74248843bc21f07e352c33d15533a2a83882eda3268910c25e"
related: []
---

## What happens

Signed requests mint, unlock and lock bridged NFTs on an operator key's ECDSA signature; ERC-1271 is never asked. It is open: not paused, and the key has no real code; operators' direct minting is off. If it moves to real code, requests fail until the admin Safe grants the role anew.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x54862e3633a46160269927ea00459bdd74ebcbb8#code) recovers the signer with ECDSA and accepts it only if it holds the operator role.
- A [lock request](https://etherscan.io/tx/0x17485df034f6c34e24d47d80475775a5f6fabb1706b8d54fbe693848716efd95) signed by the operator key went through; the contract still holds that NFT.

## Reviewer notes

### Mechanism

batchMintOrUnlock (lines 305-353) and batchLockNFT (363-390) check expiry and a one-time nonce, then _verifySignature (398-406): ECDSA.recover over the EIP-191 hash of the request, accepted when the recovered address holds PANINI_NFT_OPERATOR. Unlock moves an escrowed token from the contract to the caller; lock moves the caller's tokens into escrow. The operator role's admin is DEFAULT_ADMIN_ROLE, held by the owner Safe (3 of 5, version 1.4.1), which can grant and revoke it with grantRole/revokeRole. Transfers pass through whenNotPaused (paused is false; pause() is callable by PANINI_NFT_MANAGER holders, the Safe and the operator key) and the default Limit Break transfer validator 0x721c...e947, whose validateTransfer returns without revert for an unlock and for a lock of the escrowed token, called from this proxy. A direct alternative exists only for minting: an operator can call batchMint/safeMint itself, but isMintingEnabled is false (the owner can set it with updateMintStatus). Escrowed tokens leave only by a signed unlock or a proxy upgrade by the ProxyAdmin, whose owner is the same Safe.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: _verifySignature has none, and the implementation's bytecode lacks the isValidSignature selector.
- Ruled out: Unused implementation: this is the EIP-1967 proxy in use; it holds token 17599068411515310560 in escrow and the operator key holds the role here.
- Ruled out: Breaks by itself: recovery goes through OpenZeppelin ECDSA with all gas forwarded; no fixed gas amount.
- Ruled out: The operator key is also one of the Safe's five owners; that Safe's own notice is a separate matter, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
