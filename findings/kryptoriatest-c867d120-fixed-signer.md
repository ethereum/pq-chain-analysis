---
id: kryptoriatest-c867d120-fixed-signer
format: 2
title: KryptoriaTest owners lose custom token URIs if the platform key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the platform key takes real code; then ecrecover returns nothing and owners cannot set
  token URIs.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  name: KryptoriaTest
  code: verified
  code_url: https://etherscan.io/address/0xc867d1206c65c9c412a14a414a1b9598fa280f04#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the platform key's account as an EOA or an EIP-7702 delegation; the key is fixed here, so only a new
  deployment replaces it.
evidence_level: source
checks:
- id: decl
  source: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  file: KryptoriaTest.sol
  line: 74
  has: address private _platformAddress = 0xdf619A92247492c28Aed1CC69529bbdF8B1a9BC4;
  says: the platform signing key is set at its declaration
  for:
  - action
  - evidence-1
  - justification
  - what
- id: slot2
  storage: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  slot: 2
  is: '0x000000000000000000000001df619a92247492c28aed1cc69529bbdf8b1a9bc4'
  says: slot 2 holds the platform address with the revealed flag true
  for:
  - action
  - what
- id: compare
  source: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  file: KryptoriaTest.sol
  line: 271
  has: return (recoverSigner(message, sig) == _platformAddress);
  says: the recovered address must equal the platform address
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  file: KryptoriaTest.sol
  line: 279
  has: return ecrecover(message, v, r, s);
  says: recovery uses ecrecover alone
  for:
  - action
  - justification
  - what
- id: isvalid
  source: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  file: KryptoriaTest.sol
  lines:
  - 269
  - 272
  has: function isValidURI(string memory _uri, bytes memory sig) internal view returns(bool)
  says: isValidURI checks the signature locally and calls nothing external
  for:
  - what
- id: owner-only
  source: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  file: KryptoriaTest.sol
  lines:
  - 219
  - 226
  has: require(_owners[tokenId] == msg.sender, "you are not the owner of this nft");
  says: only the token owner can call updateTokenURI
  for:
  - evidence-2
  - what
- id: revealed-guard
  source: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  file: KryptoriaTest.sol
  lines:
  - 219
  - 226
  has: require(_revealed == true, "only allowed to update after reveal");
  says: updateTokenURI requires the collection to be revealed
  for:
  - evidence-2
- id: revert
  source: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  file: KryptoriaTest.sol
  lines:
  - 219
  - 226
  has: require(isValid == true, "signature validation failed!");
  says: a failed signature check makes updateTokenURI revert
  for:
  - justification
  - what
- id: uri-write
  source: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  file: KryptoriaTest.sol
  line: 225
  has: _tokenURIs[tokenId] = uri;
  says: updateTokenURI writes the token's custom URI
  for:
  - evidence-3
  - justification
  - what
- id: revealed-call
  call: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  fn: isRevealed()(bool)
  is: true
  says: isRevealed() is true at the block
  for:
  - what
- id: supply
  call: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  fn: _totalSupply()(uint256)
  is: 4
  says: four tokens have been minted
  for:
  - what
- id: owner1
  call: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  fn: getTokenOwner(uint256)(address)
  args:
  - 1
  is: '0x474a08aBEc6eBd709a941000acD4c1EF21F9B721'
  says: token 1 belongs to the deployer address
  for:
  - notes
- id: owner2
  call: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  fn: getTokenOwner(uint256)(address)
  args:
  - 2
  is: '0x4CaCc7773dB97736737308e75D914B374fF9E795'
  says: token 2 belongs to another address
  for:
  - notes
- id: owner-slot
  storage: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  slot: 3
  is: '0x000000000000000000000000474a08abec6ebd709a941000acd4c1ef21f9b721'
  says: the contract owner is 0x474a08aBEc6eBd709a941000acD4c1EF21F9B721
  for:
  - notes
- id: owner-nonce
  nonce: '0x474a08abec6ebd709a941000acd4c1ef21f9b721'
  is: 77
  says: the owner account has sent 77 transactions and is live
  for:
  - notes
- id: owner-code
  code: '0x474a08abec6ebd709a941000acd4c1ef21f9b721'
  is: empty
  says: the owner account holds no code at the block
  for:
  - notes
- id: platform-code
  code: '0xdf619a92247492c28aed1cc69529bbdf8b1a9bc4'
  is: empty
  says: the platform key account holds no code at the block
  for:
  - notes
- id: platform-nonce
  nonce: '0xdf619a92247492c28aed1cc69529bbdf8b1a9bc4'
  is: 6
  says: the platform account has sent 6 transactions
  for:
  - notes
- id: base-uri
  call: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  fn: _baseURI()(string)
  is: ipfs://QmdEBYRo5Wz8Nt2qbSgKTPcP6p7WJv4GsgDUy3iauQNVJg/
  says: the base URI is the default prefix
  for:
  - evidence-3
- id: token3-uri
  call: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  fn: tokenURI(uint256)(string)
  args:
  - 3
  is: ipfs://QmcwJPjitpZnBgS7imQZJfD98JQtJSBgx4iNYrJWgBc8D5
  says: token 3 has a custom URI different from the base prefix
  for:
  - evidence-3
- id: reveal-owner
  source: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  file: KryptoriaTest.sol
  lines:
  - 128
  - 131
  has: require(msg.sender == _ownerAddress, "only owner can reveal"); _revealed = true;
  says: only the owner can set the revealed flag true
  for:
  - action
- id: unreveal-owner
  source: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  file: KryptoriaTest.sol
  lines:
  - 137
  - 140
  has: require(msg.sender == _ownerAddress, "only owner can make reveal false"); _revealed = false;
  says: only the owner can set the revealed flag false
  for:
  - action
- id: setbase
  source: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  file: KryptoriaTest.sol
  lines:
  - 213
  - 217
  has: _baseURI = baseURI;
  says: setBaseURI writes only the base URI, and only while unrevealed
  for:
  - notes
- id: no-1271
  bytecode: '0xc867d1206c65c9c412a14a414a1b9598fa280f04'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c867d120, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-200, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kryptoria test NFT 0xc867d120: updateTokenURI trusts the fixed _platformAddress key with no setter,
    and the path is live at the block (isRevealed true, supply 4, token 3 holds a custom URI set through it; the
    owner can toggle reveal). Migration notice (PQ-17, INFORMATIONAL, impact liveness, unfixed third-party): if
    the platform key''s account takes real code, token owners who submit its URI updates lose them while the platform
    key loses nothing and cannot be made to vouch. Fix: deploy a new contract with a replaceable platform key, or
    have the platform key keep its account free of real code, before it takes real code. Author and refuter agree;
    no correction.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: updateTokenURI compares ecrecover to the fixed platform key, revealed path live, no setter; token owners lose, third-party"
  claims: "49ae760f7b257491fda99860136b42fd18ffd59875696d08a5e8e54611625633"
related: []
---

## What happens

KryptoriaTest is a live, revealed NFT contract; a token owner can set a token URI with a signature recovering to the fixed platform address. If the platform key takes real code, ecrecover returns nothing and owners lose this; an EIP-7702 delegation still works, and owners cannot make the key vouch.

## Evidence

- [KryptoriaTest.sol](https://etherscan.io/address/0xc867d1206c65c9c412a14a414a1b9598fa280f04#code) fixes the platform address at line 74 and compares each signature with it at line 271.
- [KryptoriaTest.sol](https://etherscan.io/address/0xc867d1206c65c9c412a14a414a1b9598fa280f04#code) lets a token owner call updateTokenURI only after reveal, checking the signature against that key.
- [KryptoriaTest.sol](https://etherscan.io/address/0xc867d1206c65c9c412a14a414a1b9598fa280f04#code) already holds a custom token URI for token 3, set through this signed path.

## Reviewer notes

### Mechanism

updateTokenURI (KryptoriaTest.sol lines 219-226) requires the token to exist, msg.sender to equal _owners[tokenId] and _revealed to be true; it calls isValidURI(uri, sig), reverts with "signature validation failed!" when it returns false, and writes _tokenURIs[tokenId] = uri. isValidURI (lines 269-272) hashes uri with keccak256(abi.encodePacked(_uri)) and requires recoverSigner(message, sig) == _platformAddress; recoverSigner (lines 274-280) calls ecrecover(message, v, r, s). _platformAddress is initialized at its declaration (line 74) to 0xdf619A92247492c28Aed1CC69529bbdF8B1a9BC4 and no function assigns it; reveal and unReveal (lines 128-140) are owner-only and write only _revealed, packed with the address in slot 2. At the block isRevealed() is true, _totalSupply is 4, the owner in slot 3 is 0x474a08aBEc6eBd709a941000acD4c1EF21F9B721 (nonce 77, no code), and 0xdf619A92247492c28Aed1CC69529bbdF8B1a9BC4 holds no code (nonce 6). Under EIP-8151, when the recovered address has real code ecrecover returns nothing, isValidURI returns false and updateTokenURI reverts. The token owner sends the transaction and the contract makes no call to the platform address, so its code cannot run first to vouch; the token owner loses the update.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: isValidURI and recoverSigner (lines 269-280) call only ecrecover; the ERC-1271 selector is absent from the runtime code.
- Ruled out: key replacement: _platformAddress appears only at its declaration (line 74) and use (line 271); reveal and unReveal write only _revealed in slot 2, which still holds the address.
- Ruled out: direct path without a signature: _tokenURIs is written only in updateTokenURI (line 225); setBaseURI (lines 213-217) is owner-only, requires _revealed == false and writes only _baseURI.
- Ruled out: path closed or dormant: at the block isRevealed() is true and _totalSupply is 4; reveal and unReveal are owner-only and the owner in slot 3 has nonce 77, so the owner can toggle the flag.
- Ruled out: signer dead or already with code: 0xdf619A92247492c28Aed1CC69529bbdF8B1a9BC4 has empty code and nonce 6 at the block, so it can sign today; the source has no other signature key.
- Ruled out: other copies: the dossier lists no copies and no dependents; this address is the one in use.
- Ruled out: gas: recoverSigner calls the ecrecover builtin directly (line 279); the source fixes no gas amount, and the dossier has no failing transaction or replay.
- Ruled out: upgrade: the dossier reads the address as not a proxy (no DELEGATECALL opcode, no upgrade selector) and not upgradeable.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
