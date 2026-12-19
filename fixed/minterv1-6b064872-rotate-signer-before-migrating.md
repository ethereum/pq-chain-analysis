---
id: minterv1-6b064872-rotate-signer-before-migrating
format: 2
title: 'MinterV1: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Purchases are shut: the only collection is full and inactive. The owner can add one, then a coded signer breaks them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b0648729571c881eb6d36cc12dca04767ee6706'
  name: MinterV1
  code: verified
  code_url: https://etherscan.io/address/0x6b0648729571c881eb6d36cc12dca04767ee6706#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe84b1be8848a390830d591331f67e4d56c98a19a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6b0648729571c881eb6d36cc12dca04767ee6706'
  file: contracts/v1/MinterV1.sol
  line: 334
  has: return block.number < _expirationBlock && whitelistSigner == messageHash.toEthSignedMessageHash().recover(_sig
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6b0648729571c881eb6d36cc12dca04767ee6706'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6b0648729571c881eb6d36cc12dca04767ee6706'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6b0648729571c881eb6d36cc12dca04767ee6706'
  file: contracts/v1/MinterV1.sol
  line: 323
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6b0648729571c881eb6d36cc12dca04767ee6706'
  fn: whitelistSigner()(address)
  is: '0x2ddd8dbc81c0384af673cb46c849154253eb29aa'
  says: The signer it keeps in storage is 0x2ddd8dbc81c0384af673cb46c849154253eb29aa at the block
  for:
  - action
  - notes
  - justification
  - what
- id: signer-code
  code: '0x2ddd8dbc81c0384af673cb46c849154253eb29aa'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: collection-condition
  source: '0x6b0648729571c881eb6d36cc12dca04767ee6706'
  file: contracts/v1/MinterV1.sol
  line: 573
  has: onlyValidCollectionId(_collectionId)
  says: purchase runs only for a collection that exists on the core
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: core-cap-condition
  source: '0xd9df2211b576d430fab3bd93f915a1345974d797'
  file: contracts/v1/PRTCLCollections721V1.sol
  lines:
  - 644
  - 651
  has: require( newNParticles <= maxParticles, "Cannot exceed max number of Particles" ); require( collection.active || hasRole(DEFAULT_ADMIN_ROLE, msg.sender),
  says: the core's mint, which purchase calls, requires room in the collection and an active collection
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: collection-0
  call: '0xd9df2211b576d430fab3bd93f915a1345974d797'
  fn: collectionData(uint256)(uint256,uint256,bool,string,bool,uint24[],uint256)
  args:
  - 0
  is:
  - 500
  - 500
  - false
  - Necronom (Alien III)
  - false
  - - 1001977
    - 1001491
  - 18339022
  says: collection 0 has 500 of 500 particles and is inactive at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: no-collection-1
  call: '0xd9df2211b576d430fab3bd93f915a1345974d797'
  fn: collectionExists(uint256)(bool)
  args:
  - 1
  is: false
  says: no collection after 0 exists, since IDs are sequential
  for:
  - what
  - evidence-3
  - notes
- id: minter-role
  call: '0xd9df2211b576d430fab3bd93f915a1345974d797'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x6b0648729571c881eb6d36cc12dca04767ee6706'
  is: true
  says: the core lets this minter mint (MINTER_ROLE)
  for:
  - what
  - notes
- id: add-collection
  source: '0xd9df2211b576d430fab3bd93f915a1345974d797'
  file: contracts/v1/PRTCLCollections721V1.sol
  lines:
  - 404
  - 410
  has: function addCollection( string memory _collectionName, uint24 _numberOfParticles, address payable _artistAddress ) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the core's admin can add a collection
  for:
  - what
  - action
  - evidence-2
  - notes
- id: new-collections
  call: '0xd9df2211b576d430fab3bd93f915a1345974d797'
  fn: newCollectionsAllowed()(bool)
  is: true
  says: the core still accepts new collections
  for:
  - what
  - evidence-2
  - notes
- id: price-setter
  source: '0x6b0648729571c881eb6d36cc12dca04767ee6706'
  file: contracts/v1/MinterV1.sol
  lines:
  - 252
  - 255
  has: function updatePricePerToken( uint256 _collectionId, uint256 _pricePerToken ) external onlyValidCollectionId(_collectionId) onlyOwner {
  says: the owner prices a collection on this minter
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x6b0648729571c881eb6d36cc12dca04767ee6706'
  fn: owner()(address)
  is: '0xe84b1be8848a390830d591331f67e4d56c98a19a'
  says: the minter's owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-core-admin
  call: '0xd9df2211b576d430fab3bd93f915a1345974d797'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe84b1be8848a390830d591331f67e4d56c98a19a'
  is: true
  says: the same account holds the core's DEFAULT_ADMIN_ROLE
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xe84b1be8848a390830d591331f67e4d56c98a19a'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0xe84b1be8848a390830d591331f67e4d56c98a19a'
  min: 1
  says: the owner's account has sent transactions, so it can add a collection
  for:
  - what
  - action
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyAddressSigner (MinterV1.sol:334) compares ECDSA recover with stored whitelistSigner, a code-less key; no 1271 selector; owner-only setSigner (line 323) rotates it, owner a live EOA"
  claims: "361be34f834d673d568c1653d2af53d00da1784e7a4ff8df5ecc7a93ff9f1d85"
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: all claims settled: verifyAddressSigner recovers ECDSA against stored whitelistSigner (MinterV1.sol:334), no 1271 selector, owner-only setSigner, live owner is core admin; PQ-17 fits"
  claims: "7c5a8ea8aab2b1e7f705dba9300660e05ad3896a49519e434e87baa434ab5bd9"
related: []
---

## What happens

MinterV1 checks the stored signer's ECDSA signature for purchases, but the core's only collection is full and inactive. The owner, also the core's admin, can add and price a new one; then a signer with real code breaks purchases. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [purchase](https://etherscan.io/address/0x6b0648729571c881eb6d36cc12dca04767ee6706#code) recovers the signature with ECDSA against the stored signer, and needs a collection of the core that is active and not full.
- [addCollection](https://etherscan.io/address/0xd9df2211b576d430fab3bd93f915a1345974d797#code) on the core and [updatePricePerToken](https://etherscan.io/address/0x6b0648729571c881eb6d36cc12dca04767ee6706#code) here open a new one; the owner holds both rights.
- Collection 0 is 500 of 500 and inactive; no other exists. The owner is [0xe84b…a19a](https://etherscan.io/address/0xe84b1be8848a390830d591331f67e4d56c98a19a), an account without code.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/v1/MinterV1.sol, line 331) recovers a signer on line 334 and tests it on line 334 against the signer it keeps in storage (whitelistSigner() returns 0x2ddd8dbc81c0384af673cb46c849154253eb29aa). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/v1/MinterV1.sol, line 323) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: purchase needs an existing collection of the core 0xd9df…d797 (onlyValidCollectionId, line 573) and the core's mint requires nParticles + amount <= maxParticles and an active collection (core lines 645 and 650). The only collection, 0, is 500 of 500 and inactive (collectionData(0)); collectionExists(1) is false. The owner, an account without code that has sent transactions, holds the core's DEFAULT_ADMIN_ROLE, which can add a collection (addCollection, core line 404; newCollectionsAllowed() is true), and can price it here with updatePricePerToken (line 252); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#508) states the full, inactive only collection and the owner's way to add one; migration notice and rating stand.
