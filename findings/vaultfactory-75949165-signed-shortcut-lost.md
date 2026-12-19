---
id: vaultfactory-75949165-signed-shortcut-lost
format: 2
title: Asset Vault holders lose the permit shortcut if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed permit path dies for a holder whose account takes real code; a direct approve call remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7594916540e60fc8d6e9ba5c3c83632f7001cf53'
  name: VaultFactory
  code: verified
  code_url: https://etherscan.io/address/0x21b346622e607fcc936a320d3ab8224fb36b3c0c#code
  proxy_of: '0x21b346622e607fcc936a320d3ab8224fb36b3c0c'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have bundle holders approve spenders by direct call before their account takes real code; the new code may
  instead vouch for permit.
evidence_level: source
checks:
- id: mint
  source: '0x21b346622e607fcc936a320d3ab8224fb36b3c0c'
  file: VaultFactory.sol
  lines:
  - 133
  - 152
  has: _mint(to, uint256(uint160(vault)));
  says: initializeBundle clones the template and mints the clone's address as a bundle token to the caller
  for:
  - what
- id: permit
  source: '0x21b346622e607fcc936a320d3ab8224fb36b3c0c'
  file: ERC721PermitUpgradeable.sol
  lines:
  - 128
  - 131
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s); if (signer != owner) revert ERC721P_InvalidSignature(signer);
  says: permit recovers the signature and reverts unless the recovered address equals the token owner, then sets
    the spender's approval
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x21b346622e607fcc936a320d3ab8224fb36b3c0c'
  file: ERC721Upgradeable.sol
  lines:
  - 117
  - 125
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: 'approve is a direct call: the token''s owner or an approved-for-all operator sets the spender''s approval
    with no signature'
  for:
  - action
  - justification
  - what
- id: impl
  storage: '0x7594916540e60fc8d6e9ba5c3c83632f7001cf53'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000021b346622e607fcc936a320d3ab8224fb36b3c0c'
  says: this address is an ERC-1967 proxy whose implementation slot names the verified VaultFactory
  for:
  - what
- id: minted
  call: '0x7594916540e60fc8d6e9ba5c3c83632f7001cf53'
  fn: instanceCount()(uint256)
  is: '7'
  says: seven vault bundles are minted through this proxy
  for:
  - evidence-2
- id: name
  call: '0x7594916540e60fc8d6e9ba5c3c83632f7001cf53'
  fn: name()(string)
  is: Asset Vault
  says: the ERC-721 at this proxy is named Asset Vault
  for:
  - what
- id: holder1
  call: '0x7594916540e60fc8d6e9ba5c3c83632f7001cf53'
  fn: ownerOf(uint256)(address)
  args:
  - '0x001B594544F56e92E69C06EA231c34C3fFC14694'
  is: '0xb6631e52e513eee0b8c932d7c76f8ccfa607a28e'
  says: the bundle token whose ID is vault 0x001B5945...4694 is held by 0xB6631E52...a28e
  for:
  - evidence-2
  - whose
- id: holder2
  call: '0x7594916540e60fc8d6e9ba5c3c83632f7001cf53'
  fn: ownerOf(uint256)(address)
  args:
  - '0x6b4ea87b169BA275Ff87503bd1C4914e752944A0'
  is: '0xb6631e52e513eee0b8c932d7c76f8ccfa607a28e'
  says: the bundle token whose ID is vault 0x6b4ea87b...44A0 is held by 0xB6631E52...a28e
  for:
  - evidence-2
  - whose
- id: holder3
  call: '0x7594916540e60fc8d6e9ba5c3c83632f7001cf53'
  fn: ownerOf(uint256)(address)
  args:
  - '0x4C72A9F6b8aa601769fA2404ABcAa35c0cA89fFa'
  is: '0xbec69dfce4c1fa8b7843fee1ca85788d84a86b06'
  says: the bundle token whose ID is vault 0x4C72A9F6...9fFa is held by 0xBeC69dfc...8B06
  for:
  - evidence-2
  - whose
- id: holder4
  call: '0x7594916540e60fc8d6e9ba5c3c83632f7001cf53'
  fn: ownerOf(uint256)(address)
  args:
  - '0x29E6531a4F121de511ddf04214919a5F662cBCA1'
  is: '0xa9cdfc16685a90074c7ce329fea4fd36b47bb87d'
  says: the bundle token whose ID is vault 0x29E6531a...BCA1 is held by 0xa9cdfC16...b87d
  for:
  - evidence-2
  - whose
- id: holder5
  call: '0x7594916540e60fc8d6e9ba5c3c83632f7001cf53'
  fn: ownerOf(uint256)(address)
  args:
  - '0x66f8105611A8a3c07E4Fa9067CdB8CDEF8e3AE27'
  is: '0xbec69dfce4c1fa8b7843fee1ca85788d84a86b06'
  says: the bundle token whose ID is vault 0x66f81056...AE27 is held by 0xBeC69dfc...8B06
  for:
  - evidence-2
  - whose
- id: holder6
  call: '0x7594916540e60fc8d6e9ba5c3c83632f7001cf53'
  fn: ownerOf(uint256)(address)
  args:
  - '0x8574bb130e2daDEC78f31b09d430Cd77820Ac72E'
  is: '0xbec69dfce4c1fa8b7843fee1ca85788d84a86b06'
  says: the bundle token whose ID is vault 0x8574bb13...c72E is held by 0xBeC69dfc...8B06
  for:
  - evidence-2
  - whose
- id: holder7
  call: '0x7594916540e60fc8d6e9ba5c3c83632f7001cf53'
  fn: ownerOf(uint256)(address)
  args:
  - '0xD84c160209Ff9C2F71a08a0673b41ab7eab5f85B'
  is: '0xbec69dfce4c1fa8b7843fee1ca85788d84a86b06'
  says: the bundle token whose ID is vault 0xD84c1602...f85B is held by 0xBeC69dfc...8B06
  for:
  - evidence-2
  - whose
- id: nonce1
  call: '0x7594916540e60fc8d6e9ba5c3c83632f7001cf53'
  fn: nonces(address)(uint256)
  args:
  - '0xB6631E52E513eEE0b8c932d7c76F8ccfA607a28e'
  is: '0'
  says: holder 0xB6631E52...a28e has consumed no permit nonce
  for:
  - evidence-2
- id: nonce2
  call: '0x7594916540e60fc8d6e9ba5c3c83632f7001cf53'
  fn: nonces(address)(uint256)
  args:
  - '0xBeC69dfcE4c1fA8b7843FEE1Ca85788d84A86B06'
  is: '0'
  says: holder 0xBeC69dfc...8B06 has consumed no permit nonce
  for:
  - evidence-2
- id: nonce3
  call: '0x7594916540e60fc8d6e9ba5c3c83632f7001cf53'
  fn: nonces(address)(uint256)
  args:
  - '0xa9cdfC16685A90074c7cE329FEa4Fd36B47bb87d'
  is: '0'
  says: holder 0xa9cdfC16...b87d has consumed no permit nonce
  for:
  - evidence-2
- id: code1
  code: '0xb6631e52e513eee0b8c932d7c76f8ccfa607a28e'
  is: empty
  says: holder 0xB6631E52...a28e is an account with no code
  for:
  - evidence-2
  - whose
- id: code2
  code: '0xbec69dfce4c1fa8b7843fee1ca85788d84a86b06'
  is: empty
  says: holder 0xBeC69dfc...8B06 is an account with no code
  for:
  - evidence-2
  - whose
- id: code3
  code: '0xa9cdfc16685a90074c7ce329fea4fd36b47bb87d'
  is: empty
  says: holder 0xa9cdfC16...b87d is an account with no code
  for:
  - evidence-2
  - whose
- id: admin
  call: '0x7594916540e60fc8d6e9ba5c3c83632f7001cf53'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - 0
  is: '0x21adafaa34d250a4fa0f8a4d2e2424aba0cee563'
  says: the upgrade role's member is 0x21aDafAA...E563, which is none of the three holders
  for:
  - whose
- id: implunused
  call: '0x21b346622e607fcc936a320d3ab8224fb36b3c0c'
  fn: instanceCount()(uint256)
  is: '0'
  says: 'the implementation has no bundle tokens at its own address, so its row was rightly removed'
  for:
  - notes
- id: siblingimpl
  storage: '0x6e9b4c2f6bd57b7b924d29b5dcfca1273ecc94a2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000021b346622e607fcc936a320d3ab8224fb36b3c0c'
  says: the sibling proxy runs the same implementation
  for:
  - notes
- id: siblingbundles
  call: '0x6e9b4c2f6bd57b7b924d29b5dcfca1273ecc94a2'
  fn: instanceCount()(uint256)
  is: '3713'
  says: the sibling proxy holds 3,713 bundles minted of its own state
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-75949165, the row's refuter
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL: PQ-19 migration notice on the second live VaultFactory proxy (Asset
    Vault, 7 bundles held by three code-less accounts). Permit recovers the approval''s signer with ECDSAUpgradeable
    and requires the bundle token''s owner; the direct approve (owner or approved-for-all, no signature) survives
    a holder''s migration, and an EIP-7702 delegation keeps recovering. The implementation slot at the block names
    0x21b346622e607fcc936a320d3ab8224fb36b3c0c. No unfixed value: sweep-eligible. Both readers agree.'
- who: "reader-80"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers and reverts unless the signer is the token owner beside a direct approve (source read); all 24 checks re-ran ok at the block and no ERC-1271 or pause path exists."
  claims: "5d6c189be6a00b2a6bc91dd00b9c664cd6652d0c4e00aee682662a1f91533910"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers and reverts unless the signer is the token owner beside a direct approve (source read); all 24 checks re-ran ok at the block and no ERC-1271 or pause path exists."
  claims: "40c490d7fbcd06d404eb68fb8303cce2570a5d390afc577f422c741a84bb53c8"
related: []
---

## What happens

This 'Asset Vault' factory mints a bundle token per vault it spawns; holders approve spenders by a direct call or by a relayed permit signature. A holder whose account takes real code loses permit until that code vouches; a direct approve still works, and an EIP-7702 delegation still recovers.

## Evidence

- The [verified source](https://etherscan.io/address/0x21b346622e607fcc936a320d3ab8224fb36b3c0c#code) recovers each permit signature and requires it to come from the token's owner.
- Seven bundle tokens are minted through this [proxy](https://etherscan.io/address/0x7594916540e60fc8d6e9ba5c3c83632f7001cf53): three accounts hold them, no code on any, permit nonces zero.

## Reviewer notes

### Mechanism

This address is an ERC-1967 proxy whose implementation slot names the verified VaultFactory 0x21b346622e607fcc936a320d3ab8224fb36b3c0c. The factory is the ERC-721 'Asset Vault' (AV): initializeBundle clones the template and mints the clone's address as a token ID to the caller. permit (ERC721PermitUpgradeable.sol lines 110-132) checks the deadline, that owner is ownerOf(tokenId), hashes the struct over this proxy's EIP-712 domain, recovers with ECDSAUpgradeable.recover(hash, v, r, s) - OpenZeppelin 4.x, a pure precompile call, no ERC-1271 branch - and reverts ERC721P_InvalidSignature unless the recovered address equals owner; then it sets the spender's approval. The direct path needs no signature: approve (ERC721Upgradeable.sol lines 117-126) accepts the token's owner or an approved-for-all operator, and setApprovalForAll (line 141) likewise. Read at the block: 7 bundles minted, held by three accounts with empty code and permit nonce 0 (0xB6631E52...a28e twice, 0xBeC69dfc...8B06 four times, 0xa9cdfC16...b87d once); template 0x796C486A2215dA68F4f5A752923659444889f4bd and whitelist 0xf5399CFa412Ea2F817b973Ae0aE043BA82f9df5b have no setter; the upgrade role ADMIN_ROLE has one member, 0x21aDafAA34d250a4fa0f8A4d2E2424ABa0cEE563, so only an upgrade by that address could add a vouch-aware or ERC-1271 check - none is needed under the amended text, where the holder's own code can vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners whose accounts have code: none - the only recover call in the source is permit's, and the checked-in OpenZeppelin 4.x ECDSA only calls the precompile.
- Ruled out: Wrong address: this card is not about the implementation. This proxy's slot names 0x21b346622e607fcc936a320d3ab8224fb36b3c0c, holds no bundles at its own address and its template slot is empty, so that row was rightly removed; the sibling proxy 0x6e9b4c2f6bd57b7b924d29b5dcfca1273ecc94a2 runs the same implementation with its own state (3,713 bundles) and has its own row; other same-code addresses are the lead's copy-hunt item.
- Ruled out: A fixed or tight gas amount in the path: none - permit hands the caller's remaining gas to the precompile, so this is a notice, not a gas-limit card; the study's record lists no replay of this address.
- Ruled out: Path closed or key not stored: permit is public on the live proxy and all seven tokens have owners; nothing here fails with nobody migrating - today's holders' accounts have no code, so permit still works for all of them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-19: reviewed again and rewritten from checks that were re-run.
