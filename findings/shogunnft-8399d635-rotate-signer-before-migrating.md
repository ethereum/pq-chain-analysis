---
id: shogunnft-8399d635-rotate-signer-before-migrating
format: 2
title: ShogunNFT sale signer keys must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A signer that moves its account to real code stops being recovered; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  name: ShogunNFT
  code: verified
  code_url: https://etherscan.io/address/0x8399d6351fd0ddb33f77bfc627e3264d74500d22#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdaa33425fd1dec99a48b8842cec31b09e99b3e24'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 60
impact: liveness
action: Replace each sale signer key with setSignerAddressPublic and setSignerAddressPresale before its account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: contracts/ShogunNFT.sol
  lines:
  - 248
  - 249
  has: return signerAddress == hash.recover(signature);
  says: the stored key must equal the ECDSA recovery of the caller and nonce
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 171
  - 173
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is returned as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 24
  has: 'revert("ECDSA: invalid signature");'
  says: the invalid signature then reverts the call
  for:
  - justification
  - what
- id: public-key
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: contracts/ShogunNFT.sol
  line: 116
  has: isSignedBySigner(msg.sender, nonce, signature, signerAddressPublic)
  says: the public mint checks the buyer's signature against the public-sale key
  for:
  - evidence-1
  - justification
  - what
- id: presale-key
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: contracts/ShogunNFT.sol
  line: 166
  has: isSignedBySigner(msg.sender, nonce, signature, signerAddressPresale)
  says: the presale mint checks it against a second stored key
  for:
  - evidence-1
  - justification
  - what
- id: public-slot
  storage: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  slot: 14
  is: '0x000000000000000000000000dae4f7005e2f81ed54ab4578f8c558a55b565e59'
  says: the stored public-sale key is 0xdae4f7005e2f81ed54ab4578f8c558a55b565e59
  for:
  - what
- id: presale-slot
  storage: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  slot: 15
  is: '0x0000000000000000000000002348681242641a26fdee99633848ea3bf995986a'
  says: the stored presale key is 0x2348681242641a26fdee99633848ea3bf995986a
  for:
  - what
- id: public-key-eoa
  code: '0xdae4f7005e2f81ed54ab4578f8c558a55b565e59'
  is: empty
  says: the public-sale key's account has no code at the block
  for:
  - notes
- id: presale-key-eoa
  code: '0x2348681242641a26fdee99633848ea3bf995986a'
  is: empty
  says: the presale key's account has no code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: set-public
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: contracts/ShogunNFT.sol
  lines:
  - 314
  - 319
  has: function setSignerAddressPublic(address publicSignerAddress) public onlyOwner
  says: the owner can replace the public-sale key
  for:
  - action
  - evidence-3
  - justification
- id: set-presale
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: contracts/ShogunNFT.sol
  lines:
  - 307
  - 312
  has: function setSignerAddressPresale(address presaleSignerAddresss) public onlyOwner
  says: the owner can replace the presale key
  for:
  - action
  - evidence-3
  - justification
- id: owner
  call: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  fn: owner()(address)
  is: '0xdaa33425fd1dec99a48b8842cec31b09e99b3e24'
  says: the owner that can call the two setters
  for:
  - action
  - evidence-3
  - justification
- id: owner-code
  code: '0xdaa33425fd1dec99a48b8842cec31b09e99b3e24'
  is: contract
  bytes: 171
  says: the owner is a contract, not an empty or dead address
  for:
  - action
  - justification
- id: owner-threshold
  call: '0xdaa33425fd1dec99a48b8842cec31b09e99b3e24'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner needs three signatures to act
  for:
  - action
  - evidence-3
  - justification
- id: owner-nonce
  call: '0xdaa33425fd1dec99a48b8842cec31b09e99b3e24'
  fn: nonce()(uint256)
  is: 42
  says: the owner has executed 42 transactions, so it can act
  for:
  - justification
- id: supply
  call: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  fn: totalSupply()(uint256)
  is: 7470
  says: 7,470 tokens exist at the block
  for:
  - evidence-2
  - what
- id: next-id
  call: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  fn: ownerOf(uint256)(address)
  args:
  - 7471
  is: '0xdae4f7005e2f81ed54ab4578f8c558a55b565e59'
  says: token 7,471, the next id a mint would use, exists
  for:
  - evidence-2
  - what
- id: token-7470
  call: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  fn: ownerOf(uint256)(address)
  args:
  - 7470
  is: '0xdae4f7005e2f81ed54ab4578f8c558a55b565e59'
  says: token 7,470, the id equal to the count, is held by the public-sale key
  for:
  - what
- id: supply-read
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: contracts/ShogunNFT.sol
  line: 119
  has: uint256 supply = totalSupply();
  says: the public mint starts from the token count
  for:
  - notes
- id: mint-id
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: contracts/ShogunNFT.sol
  line: 144
  has: _safeMint(msg.sender, supply + i);
  says: the first id it mints is the count plus one
  for:
  - notes
- id: presale-supply
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: contracts/ShogunNFT.sol
  line: 169
  has: uint256 supply = totalSupply();
  says: the presale mint starts from the token count too
  for:
  - notes
- id: presale-id
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: contracts/ShogunNFT.sol
  line: 185
  has: _safeMint(msg.sender, supply + i);
  says: and mints the count plus one as well
  for:
  - notes
- id: exists-require
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 284
  has: 'require(!_exists(tokenId), "ERC721: token already minted");'
  says: minting an id that already exists reverts
  for:
  - notes
- id: mint-dead
  call: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  fn: publicMint(bytes,bytes,uint256)
  args:
  - '0x3333333333333333333333333333333333333333333333333333333333333333'
  - '0x45c9d319c0e3b7402e1977c9d2f167f567a9e5e70bee1339c64345488ced0e3f3738a4199fc5d0203924836907249f552e49c78d0de1d63cd3638d1aeb31edd31c'
  - 1
  from: '0x76a298df0b4949b5abc485b3993ae97ad5a2582a'
  override:
    '0x8399d6351fd0ddb33f77bfc627e3264d74500d22':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x00000000000000000000000076a298df0b4949b5abc485b3993ae97ad5a2582a'
        '0x0000000000000000000000000000000000000000000000000000000000000012': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ERC721: token already minted'
  says: with a passing signature and price the public mint reverts on the existing id
  for:
  - evidence-2
- id: presale-dead
  call: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  fn: presaleMint(bytes,bytes,uint256)
  args:
  - '0x3333333333333333333333333333333333333333333333333333333333333333'
  - '0x45c9d319c0e3b7402e1977c9d2f167f567a9e5e70bee1339c64345488ced0e3f3738a4199fc5d0203924836907249f552e49c78d0de1d63cd3638d1aeb31edd31c'
  - 1
  from: '0x76a298df0b4949b5abc485b3993ae97ad5a2582a'
  override:
    '0x8399d6351fd0ddb33f77bfc627e3264d74500d22':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000001d': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x65bd798e2a9e36ad8ff7f79bccb348e1e5fae381284bafbb944aeca73dc4f89a': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x00000000000000000000000076a298df0b4949b5abc485b3993ae97ad5a2582a'
        '0x0000000000000000000000000000000000000000000000000000000000000012': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ERC721: token already minted'
  says: with the presale open and the caller whitelisted it reverts on the same id
  for:
  - notes
- id: seppuku
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: contracts/ShogunNFT.sol
  lines:
  - 337
  - 343
  has: _burn(_tokenId);
  says: a token's holder or approved operator can burn it
  for:
  - notes
- id: burn-clears
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 304
  - 316
  has: delete _owners[tokenId];
  says: a burn deletes the token's owner, so the id stops existing
  for:
  - notes
- id: burn-pops
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: '@openzeppelin/contracts/token/ERC721/extensions/ERC721Enumerable.sol'
  lines:
  - 143
  - 161
  has: _allTokens.pop();
  says: a burn pops the token from _allTokens, so the count falls by one
  for:
  - notes
- id: burn-count
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: '@openzeppelin/contracts/token/ERC721/extensions/ERC721Enumerable.sol'
  lines:
  - 44
  - 46
  has: return _allTokens.length;
  says: totalSupply() is the length of _allTokens
  for:
  - what
- id: not-locked
  storage: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  slot: '0x5d7876b5f651e550ee20db88eb72958b65a26e0c576d9fbfea3b3b1cf51af884'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: token 7,470 is not locked, so its holder can burn it
  for:
  - notes
- id: mint-after-burn
  call: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  fn: publicMint(bytes,bytes,uint256)()
  args:
  - '0x3333333333333333333333333333333333333333333333333333333333333333'
  - '0x45c9d319c0e3b7402e1977c9d2f167f567a9e5e70bee1339c64345488ced0e3f3738a4199fc5d0203924836907249f552e49c78d0de1d63cd3638d1aeb31edd31c'
  - 1
  from: '0x76a298df0b4949b5abc485b3993ae97ad5a2582a'
  override:
    '0x8399d6351fd0ddb33f77bfc627e3264d74500d22':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000000001d2d'
        '0x97a9306e33c25f2949b8ccd2b7c5ac55de45fa68617b5012f96ba17cd9d6a0e7': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x58a853ad64a99ec6f5c33e1cbcb02dfc2d3cd1ed8e09700ced38a952096fafb8': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x2afaf6db18d6d82fa644baedfe2d9cb0e0ebfda5feefa21e01a28820fb6ce485': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x00000000000000000000000076a298df0b4949b5abc485b3993ae97ad5a2582a'
        '0x0000000000000000000000000000000000000000000000000000000000000012': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: with token 7,470 burned the same public mint succeeds
  for:
  - what
- id: set-presale-open
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: contracts/ShogunNFT.sol
  lines:
  - 299
  - 301
  has: function setPresaleOpen(bool _presaleOpen) public onlyOwner
  says: the owner can reopen the presale with a toggle
  for:
  - evidence-3
- id: presale-open
  call: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  fn: presaleOpen()(bool)
  is: false
  says: the presale toggle is off at the block
  for:
  - evidence-2
  - what
- id: presale-window
  call: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  fn: isPresaleOpen()(bool)
  is: false
  says: the presale's 24-hour window has passed
  for:
  - evidence-2
  - what
- id: paused
  call: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: public-open
  call: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  fn: isPublicSaleOpen()(bool)
  is: true
  says: the public sale's start time has passed
  for:
  - notes
- id: devmint
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: contracts/ShogunNFT.sol
  lines:
  - 91
  - 101
  has: function devMint(uint256 _mintAmount) public onlyEOA onlyOwner
  says: the owner can mint to itself without a signature
  for:
  - notes
- id: whitelist
  source: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  file: contracts/ShogunNFT.sol
  line: 288
  has: function whitelistUsers(address[] calldata _users) external onlyOwner {
  says: whitelistUsers is onlyOwner, so only the owner reopens the presale list
  for:
  - evidence-3
- id: burn-owner
  call: '0x8399d6351fd0ddb33f77bfc627e3264d74500d22'
  fn: ownerOf(uint256)(address)
  args:
  - 7470
  is: '0xdae4f7005e2f81ed54ab4578f8c558a55b565e59'
  says: token 7,470 is held by the public-sale signer key, which can burn it
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8399d635-4, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Verified source: both sale mints recover the buyer''s signature and compare it with one of two
    stored keys, which the owner (a 3-of-5 Safe) replaces through setSignerAddressPublic and setSignerAddressPresale,
    and neither has an ERC-1271 path, so a signer whose account takes real code stops its sale mint. Both sale mints
    are dormant at the block: each mints the id after the count, 7,471, which exists; the presale''s toggle is off
    and its window has passed with no setter for the window, and burning token 7,470 (held by the public-sale signer
    key, unlocked) frees exactly one public mint. PQ-17 migration notice, INFORMATIONAL. Four refuters ran: the
    first two overturned a removal and fixed the presale half and the named setters, the third fixed the burn''s
    effect and the devMint exception, and a fresh refuter agreed with no objection. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source compares each sale mint with one of two stored keys the owner replaces, with no ERC-1271; both mints are dormant on the existing id 7,471 and the burn and presale window are described."
  claims: "72b27b4d38f3fc3df51eff1144ee31e206287bd39d366fbbd63e7ee9f060349b"
related: []
---

## What happens

Each sale mint checks a buyer's signature against one of two stored keys. A signer with real code is not recovered, so its mint fails; a 7702 delegation works. Both sale mints are dormant: the id they mint exists, and the presale's window has no setter; burning 7,470 frees one public mint.

## Evidence

- The [verified source](https://etherscan.io/address/0x8399d6351fd0ddb33f77bfc627e3264d74500d22#code) recovers each buyer's signature with ECDSA and accepts it only if the recovered address is the stored key.
- [Both sale mints](https://etherscan.io/address/0x8399d6351fd0ddb33f77bfc627e3264d74500d22#code) mint the id after the count, 7,471, which exists; the presale's window has passed and no setter reopens it.
- The owner, a multisig that needs three signatures, can replace either key with [setSignerAddressPublic](https://etherscan.io/address/0x8399d6351fd0ddb33f77bfc627e3264d74500d22#code) or setSignerAddressPresale, and reopen the presale with setPresaleOpen.

## Reviewer notes

### Mechanism

publicMint (ShogunNFT.sol 104-147) requires the public sale open (111), an unused nonce (114) and the signature check (116), reads supply = totalSupply() (119), takes the price (134-138) and mints supply + i (142-145). presaleMint (150-188) does the same against signerAddressPresale (166), after its toggle (157) and whitelist (161). isSignedBySigner (242-250) hashes keccak256(abi.encodePacked(sender, nonce)) and requires the stored key to equal hash.recover(signature); ECDSA.recover (ECDSA.sol 99-103) calls ecrecover (170), turns a zero result into InvalidSignature (171-173) and _throwError reverts (24). Under EIP-8151 ecrecover returns nothing for an account with real code, so that signer's mints revert; a 7702 delegation still recovers. The keys (slots 14 and 15) are written by setSignerAddressPublic (314-319) and setSignerAddressPresale (307-312), both onlyOwner; owner() is 0xdaa3..., a Safe with threshold 3 and nonce 42. totalSupply() is _allTokens.length (ERC721Enumerable 44-46), 7,470, and token 7,471 exists, so _mint's require(!_exists(tokenId)) (ERC721.sol 284) reverts both mints. seppuku (337-343) burns a token its holder names; _burn deletes _owners[tokenId] (ERC721.sol 304-316) and pops _allTokens (ERC721Enumerable 143-161), so burning token 7,470 lowers the count to 7,469 and id 7,470 is free: the same publicMint then succeeds. The presale toggle is off; setPresaleOpen (299-301) is onlyOwner, and with it on and the caller whitelisted it still reverts on the id.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: neither isValidSignature selector is in the runtime code, and isSignedBySigner compares only the ECDSA recovery (242-250).
- Ruled out: A key unset or dead: both slots hold non-zero keys and neither account has code at the block.
- Ruled out: A setter nobody can call: both setters are onlyOwner and the owner is a contract with a threshold of 3 and 42 executed transactions.
- Ruled out: A path closed for good: token 7,470 is not locked and its holder can burn it; with that burn the same publicMint succeeds, and setPresaleOpen reopens the presale, though the id still blocks it.
- Ruled out: A direct path for the same act: devMint (91-101) needs no signature but mints only to the owner and uses the same id after the count, so it reverts today too; buyers cannot mint without a signature.
- Ruled out: A break under EIP-8151 with nobody migrating: both mints are dormant and the study records no replay here; the change bites only once a mint works again and a signer's account has real code.
- Ruled out: Recoveries at this address: the public table holds 3,918, all ending in 2021 at block 13,835,403.
- Ruled out: Copies: this address alone runs this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
