---
id: arttoken-683cc970-rotate-signer-before-migrating
format: 2
title: ArtToken implementation's signer can be set; rotate before real code
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: the live MAIN Safe can set a signer, whose signatures stop recovering once its account
  takes real code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  name: ArtToken
  code: verified
  code_url: https://etherscan.io/address/0x683cc9708a58160425a3d5264c34e38aa7b65137#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before setting a signer with transferUniqueRole, choose a key that can be rotated before its account takes
  real code.
evidence_level: source
checks:
- id: code
  code: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  is: contract
  bytes: 19241
  says: this address holds 19,241 bytes of contract code at the block
  for:
  - notes
- id: ctor
  source: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  file: contracts/art-token/ArtToken.sol
  lines:
  - 50
  - 54
  has: constructor( address proxy, address main, address auctionHouse ) EIP712Domain(proxy, "ArtToken", "1") RoleSystem(main)
    {
  says: the constructor takes a separate proxy address and builds the EIP-712 domain for it
  for:
  - notes
- id: init-slot
  storage: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 0
  says: 'the OpenZeppelin initializer slot is zero: this address was never initialized'
  for:
  - evidence-3
  - what
- id: name
  call: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  fn: name()(string)
  is: ''
  says: the token name at this address is empty at the block
  for:
  - notes
- id: symbol
  call: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  fn: symbol()(string)
  is: ''
  says: the token symbol at this address is empty at the block
  for:
  - notes
- id: supply
  call: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at this address at the block
  for:
  - notes
- id: not-proxy
  storage: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'this address''s EIP-1967 implementation slot is empty: it is not a proxy'
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  is: 0
  says: this address holds no ETH at the block
  for:
  - notes
- id: signer
  call: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  fn: uniqueRoleOwner(bytes32)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  reverts_with: '0x9e66d53d'
  says: 'the SIGNER_ROLE holder is unset at the block: uniqueRoleOwner reverts RoleSystemZeroAddress'
  for:
  - what
- id: mint
  source: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  file: contracts/art-token/ArtToken.sol
  line: 80
  has: _requireAuthorizedAction(permit.hash(), permit.deadline, permitSignature);
  says: mint is the function that calls the permit signature check
  for:
  - evidence-1
  - what
- id: auth
  source: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  file: contracts/utils/Authorization.sol
  lines:
  - 34
  - 43
  has: address signer = EIP712Signature.recover(DOMAIN_SEPARATOR, messageHash, signature); if (uniqueRoleOwner(Roles.SIGNER_ROLE)
    != signer) { revert AuthorizationUnauthorizedAction(); }
  says: the permit check recovers an ECDSA signer and compares it with the stored SIGNER_ROLE holder
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  file: contracts/utils/EIP712Signature.sol
  line: 34
  has: signer = ECDSA.recover(digest, signature);
  says: the signature is recovered with ECDSA only, with no ERC-1271 check
  for:
  - evidence-1
  - justification
  - what
- id: proxy-was
  storage: '0x653cdb21a83b59374c194002da332d683f5678aa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000683cc9708a58160425a3d5264c34e38aa7b65137'
  at: 24300000
  says: the ArtToken proxy 0x653c… named this address as its implementation at block 24,300,000
  for:
  - notes
- id: proxy-now
  storage: '0x653cdb21a83b59374c194002da332d683f5678aa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000012d97fd76aa23df603306e0a469bb30e36a2e9a4'
  says: at the pinned block the same proxy's implementation slot names 0x12d97fd7… instead
  for:
  - evidence-3
- id: main
  call: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  fn: MAIN()(address)
  is: '0x445458607007b26db4f80dcf0f26bd6e1a4af8a5'
  says: the immutable MAIN that can replace a unique role holder at this address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: main-version
  call: '0x445458607007b26db4f80dcf0f26bd6e1a4af8a5'
  fn: VERSION()(string)
  is: 1.3.0
  says: MAIN is a Gnosis Safe 1.3.0
  for:
  - evidence-2
  - what
- id: main-threshold
  call: '0x445458607007b26db4f80dcf0f26bd6e1a4af8a5'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 of its owners to execute a transaction
  for:
  - evidence-2
  - what
- id: main-owners
  call: '0x445458607007b26db4f80dcf0f26bd6e1a4af8a5'
  fn: getOwners()(address[])
  is:
  - '0x11aeb2f71da312fc538df8edd26834500747d17e'
  - '0x1faffb49be6edbaeb5a83e7ee783e14241f4544d'
  - '0xd0d79b245de9130a46d3f6a20af5d8b3fac9d848'
  says: the Safe has three owners at the block
  for:
  - notes
- id: main-nonce
  call: '0x445458607007b26db4f80dcf0f26bd6e1a4af8a5'
  fn: nonce()(uint256)
  is: 16
  says: the Safe's transaction nonce is 16, so it has executed transactions and is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner1-code
  code: '0x11aeb2f71da312fc538df8edd26834500747d17e'
  is: empty
  says: 'this Safe owner has no code: an ECDSA key controls it'
  for:
  - what
- id: owner2-code
  code: '0x1faffb49be6edbaeb5a83e7ee783e14241f4544d'
  is: empty
  says: 'this Safe owner has no code: an ECDSA key controls it'
  for:
  - what
- id: owner3-code
  code: '0xd0d79b245de9130a46d3f6a20af5d8b3fac9d848'
  is: empty
  says: 'this Safe owner has no code: an ECDSA key controls it'
  for:
  - what
- id: init-open
  source: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  file: contracts/art-token/ArtTokenBase.sol
  lines:
  - 25
  - 27
  has: function initialize(string memory _name, string memory _symbol) external initializer { __ERC721_init(_name,
    _symbol); }
  says: initialize is open to any caller while the slot is zero and only sets name and symbol
  for:
  - evidence-3
  - justification
  - what
- id: rotate
  source: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  file: contracts/utils/role-system/RoleSystem.sol
  lines:
  - 89
  - 92
  has: function transferUniqueRole(bytes32 uniqueRole, address newOwner) external onlyMain { RoleSystemStorage.Layout
    storage $ = RoleSystemStorage.layout(); $.uniqueRoleOwner[uniqueRole] = newOwner;
  says: transferUniqueRole replaces a unique role holder and only MAIN can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlymain
  source: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  file: contracts/utils/role-system/RoleSystem.sol
  lines:
  - 25
  - 31
  has: modifier onlyMain() { if (msg.sender != MAIN) { revert RoleSystemNotMain(); } _; }
  says: only the immutable MAIN can call onlyMain functions
  for:
  - action
  - evidence-2
  - what
- id: tur-main
  call: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  fn: transferUniqueRole(bytes32,address)()
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x0000000000000000000000000000000000000002'
  from: '0x445458607007b26db4f80dcf0f26bd6e1a4af8a5'
  is: 0x
  says: MAIN can call transferUniqueRole to set SIGNER_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tur-notmain
  call: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  fn: transferUniqueRole(bytes32,address)()
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x25f4f555'
  says: 'a sender other than MAIN cannot call transferUniqueRole: it reverts RoleSystemNotMain'
  for:
  - notes
- id: auction-mint
  source: '0x683cc9708a58160425a3d5264c34e38aa7b65137'
  file: contracts/art-token/ArtToken.sol
  lines:
  - 63
  - 69
  has: if (msg.sender != address(AUCTION_HOUSE)) {
  says: mintFromAuctionHouse is callable only by the immutable AUCTION_HOUSE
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
- who: r-683cc970-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the removal treats the unset signer as closing the path, but the initializer slot is
    0 with initialize open to any caller and MAIN (a live 2-of-3 Safe, nonce 16) can set SIGNER_ROLE again with
    transferUniqueRole; the contract is dormant and restartable, so it should stay a notice that states the dormancy,
    not be removed.; disproof: that a signer set here would only create a new empty token in this address''s own
    storage does not clear it; the notice is about this address''s own stored EC (the card was edited after this
    answer)'
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ArtToken 0x683cc970: the second refuter objected that the removal treated the unset signer as closing
    the path; the initializer slot is 0 with initialize open and the live MAIN Safe 0x44545860... (2-of-3, nonce
    16) can call transferUniqueRole to set SIGNER_ROLE, so the contract is dormant, not closed. Accepted the objection,
    rewrote the draft as a dormant PQ-17 notice framed on this implementation''s own signer check, and added checks
    for the open initializer and MAIN''s transferUniqueRole call. The live proxy 0x653cdb21 now runs 0x12d97fd7
    and has its own card. INFORMATIONAL PQ-17.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint compares an ECDSA-recovered signer with the stored SIGNER_ROLE holder (Authorization.sol:34-43); MAIN, a live 2-of-3 Safe (nonce 16), can set it via transferUniqueRole; path dormant, initializer open."
  claims: "24cb712d60bb00834702ce1e5f53851ee4ad86fdb52ae91e8f6b0420fafc7db5"
related: []
---

## What happens

mint checks an EIP-712 signature against the SIGNER_ROLE holder. This implementation is dormant: anyone can initialize it and the live MAIN Safe can set a signer with transferUniqueRole. If that signer's account takes real code its signatures fail; an EIP-7702 delegation still works.

## Evidence

- [mint](https://etherscan.io/address/0x683cc9708a58160425a3d5264c34e38aa7b65137#code) checks an EIP-712 signature against the SIGNER_ROLE holder; there is no ERC-1271 path.
- [transferUniqueRole](https://etherscan.io/address/0x683cc9708a58160425a3d5264c34e38aa7b65137#code) is onlyMain, and MAIN is a live 2-of-3 Safe (nonce 16), so it can set a SIGNER_ROLE holder.
- [initialize](https://etherscan.io/address/0x683cc9708a58160425a3d5264c34e38aa7b65137#code) is open at the block (initializer slot 0); the ArtToken proxy now runs 0x12d97fd7.

## Reviewer notes

### Mechanism

mint (ArtToken.sol line 79) calls _requireAuthorizedAction (Authorization.sol lines 37-44), which recovers the EIP-712 signature with EIP712Signature.recover (ECDSA.recover on the ecrecover builtin) and requires uniqueRoleOwner(SIGNER_ROLE) == signer. RoleSystem.transferUniqueRole (RoleSystem.sol line 89) sets uniqueRoleOwner[uniqueRole] and is onlyMain; MAIN is the immutable 0x44545860... (a Gnosis Safe 1.3.0, 2-of-3 EOA owners, nonce 16), and an eth_call of transferUniqueRole(SIGNER_ROLE, ...) from MAIN succeeds at the block. The implementation's initializer slot is 0 and initialize succeeds from any caller; its proxy 0x653cdb21 named it at block 24,300,000 and now names 0x12d97fd7. Neither path asks ERC-1271 (no 0x1626ba7e or 0x20c13b0b in the runtime code), so under EIP-8151 a signer account with real code stops recovering while an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: the only recovery is ECDSA.recover and the runtime code holds neither ERC-1271 selector.
- Ruled out: A fixed gas amount: ECDSA.recover calls the precompile with all remaining gas; the code sets no gas limit.
- Ruled out: A signature rechecked after another party acted on it: mint checks the signature in the call that mints.
- Ruled out: A path closed for good: the initializer slot is 0 with initialize open, and the live MAIN Safe can set SIGNER_ROLE with transferUniqueRole at the block.
- Ruled out: A key set at the block: SIGNER_ROLE is unset (uniqueRoleOwner reverts), but the role can be set again.
- Ruled out: The live proxy's token: 0x653cdb21 now runs 0x12d97fd7 and has its own card; this card is about this implementation's own stored signer check.
- Ruled out: A direct path for the same act: mintFromAuctionHouse is callable only by the immutable AUCTION_HOUSE, not by users.
- Ruled out: Funds at stake: this address holds 0 ETH and no priced tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
