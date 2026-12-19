---
id: genesiscorporations-ba6666b1-rotate-signer-before-migrating
format: 2
title: Voucher mints stop if the minting signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signer's own migration breaks it; the owner or moderator can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba6666b118f8303f990f3519df07e160227cce87'
  name: GenesisCorporations
  project: planet-ix
  code: verified
  code_url: https://etherscan.io/address/0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11#code
  proxy_of: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa21933cade73a3cc3a698c4a571deae424c716f3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new minting signer with setMintingSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: mint-entry
  source: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  file: contracts/collections/GenesisCorporations.sol
  line: 174
  has: 'require(_verifySignature(abi.encode(msg.sender, _tokenIds, _amounts, _signatureNonce), _signature), "NFT:
    INVALID_SIGNATURE");'
  says: mintWithSignature refuses a voucher unless the signature check over the caller, ids, amounts and nonce passes
  for:
  - evidence-1
  - what
- id: recover
  source: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  file: contracts/collections/GenesisCorporations.sol
  line: 141
  has: address signer = keccak256(message).toEthSignedMessageHash().recover(signature);
  says: the voucher is hashed and recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  file: contracts/collections/GenesisCorporations.sol
  line: 142
  has: return(signer == mintingSigner);
  says: the recovered address must equal the stored mintingSigner
  for:
  - evidence-1
  - justification
  - what
- id: stored-key
  source: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  file: contracts/collections/GenesisCorporations.sol
  line: 25
  has: address public mintingSigner;
  says: the trusted key is a stored variable
  for:
  - notes
- id: setter
  source: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  file: contracts/collections/GenesisCorporations.sol
  lines:
  - 145
  - 147
  has: function setMintingSigner(address newMintingSigner) external onlyGov {
  says: a governance call replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-gov
  source: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  file: contracts/collections/GenesisCorporations.sol
  lines:
  - 33
  - 36
  has: 'require(msg.sender == owner() || msg.sender == moderator, "NFT: NOT_GOVERNANCE");'
  says: onlyGov is the owner or the moderator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused-guard
  source: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  file: contracts/collections/GenesisCorporations.sol
  line: 171
  has: 'require(!isPaused, "NFT: SALE_PAUSED");'
  says: mintWithSignature runs only while the sale is not paused
  for:
  - notes
- id: sale-cap
  source: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  file: contracts/collections/GenesisCorporations.sol
  line: 105
  has: 'require(totalSupply(id) + amount <= currentSaleSupply(id), "NFT: EXCEED_PRIVATE_SUPPLY");'
  says: a sale mint is capped by the id's sale supply
  for:
  - notes
- id: direct-mint
  source: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  file: contracts/collections/GenesisCorporations.sol
  lines:
  - 113
  - 118
  has: function mint(uint256 id, uint256 amount) external payable {
  says: the public sale mint takes no signature
  for:
  - what
- id: authorized-mint
  source: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  file: contracts/collections/GenesisCorporations.sol
  lines:
  - 149
  - 152
  has: function authorizedMint(address to, uint256 id, uint256 amount) external onlyGov {
  says: a governance mint needs no signature but is onlyGov
  for:
  - notes
- id: ecdsa-throw
  source: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 102
  - 105
  has: _throwError(error);
  says: ECDSA.recover reverts on the error of an empty recovery
  for:
  - what
- id: ecdsa-zero
  source: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 173
  - 175
  has: if (signer == address(0)) {
  says: an ecrecover that returns nothing becomes InvalidSignature
  for:
  - what
- id: signer-state
  call: '0xba6666b118f8303f990f3519df07e160227cce87'
  fn: mintingSigner()(address)
  is: '0x24183be0440409ebcd1c70260d98ab1268e36ac4'
  says: the stored signer is 0x24183be0... at the block
  for:
  - action
  - evidence-3
  - what
- id: owner-state
  call: '0xba6666b118f8303f990f3519df07e160227cce87'
  fn: owner()(address)
  is: '0xbc821c1b211fc71a2c9951e385dbbef15d6f105f'
  says: the owner is 0xbC821c1b... at the block
  for:
  - evidence-2
  - what
- id: moderator-state
  call: '0xba6666b118f8303f990f3519df07e160227cce87'
  fn: moderator()(address)
  is: '0xd94e880075afa8395fd61bf47595c878a84e8add'
  says: the moderator is 0xd94E8800... at the block
  for:
  - evidence-2
  - what
- id: not-paused
  call: '0xba6666b118f8303f990f3519df07e160227cce87'
  fn: isPaused()(bool)
  is: false
  says: the sale is not paused at the block
  for:
  - what
- id: supply-6
  call: '0xba6666b118f8303f990f3519df07e160227cce87'
  fn: totalSupply(uint256)(uint256)
  args:
  - 6
  is: 2119
  says: 2,119 tokens of id 6 are minted at the block
  for:
  - what
- id: sale-cap-6
  call: '0xba6666b118f8303f990f3519df07e160227cce87'
  fn: currentSaleSupply(uint256)(uint256)
  args:
  - 6
  is: 2500
  says: the sale supply of id 6 is 2,500
  for:
  - what
- id: public-6
  call: '0xba6666b118f8303f990f3519df07e160227cce87'
  fn: publicSaleOpen(uint256)(bool)
  args:
  - 6
  is: true
  says: id 6 is in its public sale at the block
  for:
  - what
- id: price-6
  call: '0xba6666b118f8303f990f3519df07e160227cce87'
  fn: prices(uint256)(uint256)
  args:
  - 6
  is: 190000000000000000
  says: id 6 sells for 0.19 ETH
  for:
  - notes
- id: collection-name
  call: '0xba6666b118f8303f990f3519df07e160227cce87'
  fn: name()(string)
  is: Planet IX - Genesis Corporations
  says: the collection's on-chain name is Planet IX - Genesis Corporations
  for:
  - project
- id: signer-code
  code: '0x24183be0440409ebcd1c70260d98ab1268e36ac4'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-3
- id: owner-code
  code: '0xbc821c1b211fc71a2c9951e385dbbef15d6f105f'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: moderator-code
  code: '0xd94e880075afa8395fd61bf47595c878a84e8add'
  is: empty
  says: the moderator account has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0xbc821c1b211fc71a2c9951e385dbbef15d6f105f'
  is: 10
  says: the owner is a live account that has sent transactions
  for:
  - notes
- id: moderator-nonce
  nonce: '0xd94e880075afa8395fd61bf47595c878a84e8add'
  is: 286
  says: the moderator is a live account that has sent transactions
  for:
  - notes
- id: owner-can-set
  call: '0xba6666b118f8303f990f3519df07e160227cce87'
  fn: setMintingSigner(address)()
  args:
  - '0x2557381e649b662aa610f898dfe9634747cd488b'
  from: '0xbc821c1b211fc71a2c9951e385dbbef15d6f105f'
  is: 0x
  says: a call from the owner to setMintingSigner succeeds
  for:
  - notes
- id: impl-slot
  storage: '0xba6666b118f8303f990f3519df07e160227cce87'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  says: the EIP-1967 implementation slot holds 0x8cae0fc9...
  for:
  - notes
- id: impl-name
  call: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  fn: name()(string)
  is: ''
  says: the implementation's own name is empty, so it was never initialized alone
  for:
  - notes
- id: no-1271
  bytecode: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the runtime code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the runtime code either
  for:
  - notes
- id: all-gas
  bytecode: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  has: 6020604051602081039080840390855afa
  says: ecrecover is called with all remaining gas, not a fixed amount
  for:
  - notes
- id: voucher-refused
  call: '0xba6666b118f8303f990f3519df07e160227cce87'
  fn: mintWithSignature(uint256[],uint256[],uint256,bytes)()
  args:
  - - 6
  - - 1
  - 424242
  - '0x357ce9d05d141ccb200c851fddd8e62cfad97d2f0b052cb551f27db810148e946c658e621c282b58bbbb147bc6e3779a50d8780e3e4900a8518b9d7c0078bbbb1b'
  from: '0x2557381e649b662aa610f898dfe9634747cd488b'
  reverts_with: 'NFT: INVALID_SIGNATURE'
  says: a valid voucher from a key that is not the stored signer is refused
  for:
  - evidence-1
- id: voucher-passes
  call: '0xba6666b118f8303f990f3519df07e160227cce87'
  fn: mintWithSignature(uint256[],uint256[],uint256,bytes)()
  args:
  - - 6
  - - 1
  - 424242
  - '0x357ce9d05d141ccb200c851fddd8e62cfad97d2f0b052cb551f27db810148e946c658e621c282b58bbbb147bc6e3779a50d8780e3e4900a8518b9d7c0078bbbb1b'
  from: '0x2557381e649b662aa610f898dfe9634747cd488b'
  override:
    '0xba6666b118f8303f990f3519df07e160227cce87':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000104': '0x0000000000000000000000002557381e649b662aa610f898dfe9634747cd488b'
  reverts_with: 'NFT: INCORRECT_PRICE'
  says: with the signer slot set to the signing key the same voucher passes the check and stops at the price
  for:
  - notes
- id: voucher-mints
  call: '0xba6666b118f8303f990f3519df07e160227cce87'
  fn: mintWithSignature(uint256[],uint256[],uint256,bytes)()
  args:
  - - 6
  - - 1
  - 424242
  - '0x357ce9d05d141ccb200c851fddd8e62cfad97d2f0b052cb551f27db810148e946c658e621c282b58bbbb147bc6e3779a50d8780e3e4900a8518b9d7c0078bbbb1b'
  from: '0x2557381e649b662aa610f898dfe9634747cd488b'
  override:
    '0xba6666b118f8303f990f3519df07e160227cce87':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000104': '0x0000000000000000000000002557381e649b662aa610f898dfe9634747cd488b'
        '0x4725ce3cb1c53c4c86c3ba6e64af21dce6fd9a02a66c66c0809c58fec120b5bb': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: with the signer slot set to the signing key and the price zeroed, the voucher mints id 6
  for:
  - notes
- id: direct-mint-call
  call: '0xba6666b118f8303f990f3519df07e160227cce87'
  fn: mint(uint256,uint256)()
  args:
  - 6
  - 1
  from: '0x2557381e649b662aa610f898dfe9634747cd488b'
  override:
    '0xba6666b118f8303f990f3519df07e160227cce87':
      stateDiff:
        '0x4725ce3cb1c53c4c86c3ba6e64af21dce6fd9a02a66c66c0809c58fec120b5bb': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: with the price zeroed, mint(6,1) succeeds with no signature
  for:
  - what
- id: price-choice
  source: '0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11'
  file: contracts/collections/GenesisCorporations.sol
  lines:
  - 182
  - 186
  has: if (publicSaleOpen[tokenId]) {
  says: a voucher mint charges the public price while the public sale is open, the private price otherwise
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
- who: r-ba6666b1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GenesisCorporations proxy 0xba6666b1 (verified implementation): mintWithSignature hashes the caller,
    ids, amounts and nonce, recovers with ECDSA and requires the recovered address to equal the stored mintingSigner
    (0x24183be0..., a code-less account with nonce 0), which the owner or moderator replaces with setMintingSigner
    under an onlyGov check. Kept PQ-17, INFORMATIONAL, impact liveness: the voucher is checked in the call that
    mints, the key is neither owner nor moderator so it has no direct twin, the sale is open with 381 tokens of
    id 6 left, and a recovery that returns nothing reverts in the ECDSA library. Fix: setMintingSigner with a replacement
    key before the signer''s account takes real code. The refuter agreed and proved the slot by a storage layout
    match.'
- who: "reader-70"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the proxy's implementation slot, the stored signer slot and its getter, the signer's empty code, the owner and moderator, the setter accepted for both and refused for the signer, a voucher from another key refused and the same voucher reaching the price check once the signer slot is that key, the sale supply, both ERC-1271 selectors absent and the all-gas recovery. PQ-17 INFORMATIONAL follows: a stored signer with a live governance setter whose migration stops voucher mints."
  claims: "e9e97c7ebe3532c5f8072f677b0a60c33897f25dcc2cc6dc41985f2f68cb28b8"
related: []
---

## What happens

The collection sells ERC-1155 tokens directly and by a voucher one stored key signs. That key is set and the sale is open, with 381 tokens of id 6 left to sell. If its account takes real code, voucher mints revert until the owner or moderator replaces the key; an EIP-7702 delegation still works.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11#code) recovers the voucher with ECDSA and accepts only the stored minting signer; a voucher from another key is refused.
- [setMintingSigner](https://etherscan.io/address/0x8cae0fc9dbb752c246b22fd5e5dacdb827bb9d11#code) lets the owner or moderator set a new key.
- [The signer](https://etherscan.io/address/0x24183be0440409ebcd1c70260d98ab1268e36ac4) has no code at the block, so its vouchers count today.

## Reviewer notes

### Mechanism

mintWithSignature (GenesisCorporations.sol 165-194) builds abi.encode(msg.sender, ids, amounts, nonce) at 174, hashes it with toEthSignedMessageHash and recovers it with OpenZeppelin ECDSA.recover (141), then requires the recovered address to equal the stored mintingSigner (142). setMintingSigner (145-147) writes that variable and is onlyGov (33-36): the owner or the moderator. The sale is not paused (171), and _saleMintTo (104-111) caps a mint by the id's sale supply (105) and the caller's mint limit (106). The proxy holds the state: mintingSigner() is 0x24183be0..., owner() 0xbC821c1b... and moderator() 0xd94E8800..., all without code at the block; the implementation 0x8cae0fc9... is uninitialized on its own (name empty, owner and mintingSigner zero). Id 6 is in its public sale with 2,119 of the 2,500 sale supply minted, so a direct mint needs no signature either.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer whose account has real code: neither isValidSignature selector is in the runtime code, and the only recovery is ECDSA.recover at line 141.
- Ruled out: the signer unset or already an account with real code: mintingSigner() is 0x24183be0... at the block and that account has no code.
- Ruled out: the path closed for good: the owner and the moderator are accounts without code (nonces 10 and 286) and a call from the owner to setMintingSigner succeeds, so a live key can set a new signer.
- Ruled out: users locked out of minting: the public sale of id 6 is open and mint(6,1) passes with the price slot zeroed, so a buyer can mint without a voucher.
- Ruled out: a fixed gas amount on the recovery: the runtime code gives ecrecover all remaining gas (6020604051602081039080840390855afa), so the higher recovery price cannot make it fail.
- Ruled out: another party's signature re-checked later: the voucher is checked in the same call that mints it (line 174), so this is not a voided-by-migration finding.
- Ruled out: a direct mint by the signer key itself: authorizedMint is onlyGov, so 0x24183be0... (neither owner nor moderator) cannot call it; the owner and moderator can mint without a voucher, which is a different path.
- Ruled out: an unused implementation as the card's subject: 0x8cae0fc9... was never initialized on its own (name empty, owner and mintingSigner zero); the proxy 0xba6666b1... holds the state and is this card.
- Ruled out: a voucher that buys something a direct mint does not for id 6: the public sale of id 6 is open, so both paths charge prices[6].
- Ruled out: an upgrade path as the fix: the proxy's EIP-1967 implementation slot is 0x8cae0fc9... behind admin 0xa21933ca..., so an upgrade could also change the code, but the card does not rest on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
