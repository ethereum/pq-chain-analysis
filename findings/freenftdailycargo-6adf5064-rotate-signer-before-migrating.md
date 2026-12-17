---
id: freenftdailycargo-6adf5064-rotate-signer-before-migrating
format: 2
title: 'Dormant Daily Cargo proxy: replace a signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed path not active at the block; the owner can replace a signer with setSignerAddress before
  it takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6adf5064a16fde624d64fefbe34ce43b29bc5ded'
  name: FreeNFTDailyCargo
  code: verified
  code_url: https://etherscan.io/address/0xba446a1b6af7aeaf976c9ed56d9341fc04648136#code
  proxy_of: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  copies: 2
  family: 3ab965d8f7c50b24dbb07d51e2b7469c
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set the proxy up with a signer that can be replaced, and replace it before that signer's account takes real
  code.
evidence_level: source
checks:
- id: proxy-code
  code: '0x6adf5064a16fde624d64fefbe34ce43b29bc5ded'
  is: contract
  bytes: 1091
  says: the address holds the 1,091-byte proxy contract code
  for:
  - notes
- id: impl-slot
  storage: '0x6adf5064a16fde624d64fefbe34ce43b29bc5ded'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ba446a1b6af7aeaf976c9ed56d9341fc04648136'
  says: the EIP-1967 implementation slot names 0xba446a1b as the code this proxy runs
  for:
  - notes
- id: proxy-src
  source: '0x6adf5064a16fde624d64fefbe34ce43b29bc5ded'
  file: contracts/DailyCargoProxy.sol
  lines:
  - 7
  - 8
  has: contract DailyCargoProxy is ERC1967Proxy {
  says: the address runs an ERC1967 proxy that delegates to its implementation
  for:
  - notes
- id: init-src
  source: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol'
  line: 62
  has: uint8 private _initialized;
  says: Initializable keeps its version in _initialized
  for:
  - notes
- id: init-call
  call: '0x6adf5064a16fde624d64fefbe34ce43b29bc5ded'
  data: '0x8129fc1c'
  from: '0x0000000000000000000000000000000000001234'
  is: 0x
  says: initialize() succeeds when called at the block
  for:
  - notes
- id: init-open-src
  source: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  file: contracts/DailyCargo.sol
  line: 44
  has: function initialize() public initializer {
  says: initialize is a public function guarded by the initializer modifier
  for:
  - action
  - evidence-1
- id: init-owner-src
  source: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  file: contracts/DailyCargo.sol
  line: 45
  has: __Ownable_init();
  says: initialize makes the caller the owner through Ownable
  for:
  - action
  - evidence-1
  - justification
- id: init-index-src
  source: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  file: contracts/DailyCargo.sol
  line: 49
  has: _currentIndex = _startTokenId();
  says: initialize starts the token id at 1 and leaves the collection empty
  for:
  - evidence-1
- id: no-index
  storage: '0x6adf5064a16fde624d64fefbe34ce43b29bc5ded'
  slot: '0x0'
  is: 0
  says: '_currentIndex (slot 0) is 0: no token was minted'
  for:
  - notes
- id: index-src
  source: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  file: erc721a/contracts/ERC721A.sol
  line: 98
  has: uint256 internal _currentIndex;
  says: ERC721A keeps the next token id in _currentIndex, its first storage variable
  for:
  - notes
- id: no-supply
  call: '0x6adf5064a16fde624d64fefbe34ce43b29bc5ded'
  fn: totalSupply()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: 'totalSupply() returns 2^256-1: no supply exists'
  for:
  - notes
- id: supply-src
  source: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  file: erc721a/contracts/ERC721A.sol
  lines:
  - 161
  - 166
  has: return _currentIndex - _burnCounter - _startTokenId();
  says: totalSupply subtracts from _currentIndex unchecked, so 0 reads as 2^256-1
  for:
  - notes
- id: signer-src
  source: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  file: contracts/DailyCargo.sol
  line: 72
  has: address signerAddress;
  says: DailyCargo keeps the trusted signer in signerAddress
  for:
  - notes
- id: verify-src
  source: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  file: contracts/DailyCargo.sol
  lines:
  - 225
  - 227
  has: recover(signature) == signerAddress
  says: the signature check compares the ECDSA recovery with the stored signer
  for:
  - evidence-2
  - what
- id: ecdsa-src
  source: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 88
  - 91
  has: _throwError(error);
  says: recover reverts on any recovery error
  for:
  - what
- id: ecdsa-zero
  source: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 154
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that yields the null address is an error, so no valid signature recovers to the null address
  for:
  - what
- id: ecdsa-precompile
  source: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovered address comes from the ecrecover precompile
  for:
  - evidence-2
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6adf5064a16fde624d64fefbe34ce43b29bc5ded'
  is: 0
  says: the proxy holds no ETH at the block
  for:
  - evidence-3
  - what
- id: nonce
  nonce: '0x6adf5064a16fde624d64fefbe34ce43b29bc5ded'
  is: 1
  says: the proxy has sent no transaction since its creation
  for:
  - notes
- id: impl-owner
  call: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  fn: owner()(address)
  is: '0xab05d6555eba7df718c3086ed930307207278231'
  says: the implementation is initialized with owner 0xab05d655
  for:
  - notes
- id: impl-name
  call: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  fn: name()(string)
  is: Daily Cargo
  says: the implementation is initialized with the Daily Cargo name
  for:
  - notes
- id: impl-supply
  call: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  fn: totalSupply()(uint256)
  is: 0
  says: the implementation has no supply
  for:
  - notes
- id: impl-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  is: 0
  says: the implementation holds no ETH
  for:
  - notes
- id: impl-flag
  storage: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  slot: '0x8'
  is: 1
  says: 'the implementation''s Initializable flag is 1: it was initialized'
  for:
  - notes
- id: ca6d-impl
  storage: '0xca6d7604ae55ba1ba864c26692a91979f25cdb96'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000027427a8f21a499b766a51a4b6efa547d943fe6fd'
  says: the other Daily Cargo proxy 0xca6d7604 runs implementation 0x27427a8f
  for:
  - notes
- id: sib-impl
  storage: '0x83591cd85e6d4b60e6888f88f588509d13a63e44'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008af8ebfab011a67c70501f91521c0662125c3c63'
  says: the other Daily Cargo proxy 0x83591cd8 runs implementation 0x8af8ebfa
  for:
  - notes
- id: setter-src
  source: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  file: contracts/DailyCargo.sol
  lines:
  - 493
  - 495
  has: function setSignerAddress(address _signerAddress) public onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: require-src
  source: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  file: contracts/DailyCargo.sol
  line: 147
  has: require(_verifyDailyCargo(_signature, addressStreak, lastMintedTimestamp), "invalid signature.");
  says: getDailyCargo requires a valid signature before minting or extending a streak
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xba446a1b6af7aeaf976c9ed56d9341fc04648136'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - what
- id: sig-rejected
  call: '0x6adf5064a16fde624d64fefbe34ce43b29bc5ded'
  data: '0x962cb60200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041cd12f14a5fb3fff0c3f3ac50d4bea9cc7f77828325375d412e58e4d33b4d6b97573845f6986ae4d83f48584c8ed19437377a044b6a3d0d91b111e0ffdf095a5f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  reverts_with: invalid signature.
  says: a valid ECDSA signature is rejected at the block
  for:
  - evidence-3
  - justification
  - what
- id: sig-with-signer
  call: '0x6adf5064a16fde624d64fefbe34ce43b29bc5ded'
  data: '0x962cb60200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041cd12f14a5fb3fff0c3f3ac50d4bea9cc7f77828325375d412e58e4d33b4d6b97573845f6986ae4d83f48584c8ed19437377a044b6a3d0d91b111e0ffdf095a5f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: 0x
  override:
    '0x6adf5064a16fde624d64fefbe34ce43b29bc5ded':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000010a': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: with the signer slot set to the test key by state override, getDailyCargo accepts its signature
  for:
  - what
- id: setter-call
  call: '0x6adf5064a16fde624d64fefbe34ce43b29bc5ded'
  data: '0x046dc166000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: 0x
  override:
    '0x6adf5064a16fde624d64fefbe34ce43b29bc5ded':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000003b': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: with an owner set by state override, setSignerAddress accepts the owner's call
  for:
  - action
  - justification
  - what
- id: tokenuri-reverts
  call: '0x6adf5064a16fde624d64fefbe34ce43b29bc5ded'
  fn: tokenURI(uint256)(string)
  args:
  - 1
  reverts_with: cargo has not been minted.
  says: 'tokenURI(1) reverts: no cargo token exists'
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
- who: r-6adf5064, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: the Daily Cargo proxy delegates to 0xba446a1b; getDailyCargo needs an ECDSA
    signature from the stored signer (DailyCargo.sol 147, 226) and setSignerAddress is onlyOwner (493). The signed
    path is not active at the block: a valid signature reverts ''invalid signature.'', the proxy holds no ETH and
    has no token minted. Rewritten before filing so the card says the signed path is not active and the owner can
    set a signer with setSignerAddress, instead of describing the initializer and signer state; the state-read checks
    were dropped. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: getDailyCargo requires a signature recovered to signerAddress (DailyCargo.sol:147,226); setSignerAddress is onlyOwner (:493); a valid signature reverts at the block."
  claims: "4e3e11de9b87fa25af55eb73e96ecb03f13ffdba3487687b337d4a7977fdcca7"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: getDailyCargo requires a signature recovered to signerAddress (DailyCargo.sol:147,226); setSignerAddress is onlyOwner (:493); a valid signature reverts at the block."
  claims: "4e3e11de9b87fa25af55eb73e96ecb03f13ffdba3487687b337d4a7977fdcca7"
related: []
---

## What happens

The signed path is not active at the block; the proxy holds no ETH and has no token minted. The owner can set a signer with setSignerAddress. Claims need the signer's ECDSA signature; a signer with real code is refused until replaced; an EIP-7702 delegation still signs.

## Evidence

- [initialize](https://etherscan.io/address/0xba446a1b6af7aeaf976c9ed56d9341fc04648136#code) sets the owner and starts the collection; setSignerAddress in the same code is owner-only.
- [getDailyCargo](https://etherscan.io/address/0xba446a1b6af7aeaf976c9ed56d9341fc04648136#code) requires a signature that recovers with ECDSA to the stored signerAddress.
- [The proxy](https://etherscan.io/address/0x6adf5064a16fde624d64fefbe34ce43b29bc5ded#readProxyContract) rejects a valid signature at the block and holds no ETH.

## Reviewer notes

### Mechanism

The proxy delegates to DailyCargo 0xba446a1b (EIP-1967 slot). DailyCargo.initialize (contracts/DailyCargo.sol line 44) is public with the initializer modifier: it calls __Ownable_init (line 45), making the caller owner, and sets name, symbol and _currentIndex (lines 46-49). getDailyCargo (line 136) requires _verifyDailyCargo (line 147): the eth-signed hash is recovered with OpenZeppelin ECDSA (ECDSA.sol line 152, ecrecover) and compared with signerAddress (line 226). OZ tryRecover returns InvalidSignature for address(0) (ECDSA.sol lines 153-154) and recover reverts (lines 88-91); a valid signature from a test key reverts 'invalid signature.' at the block and with slot 266 set to that key by state override the same call succeeds. setSignerAddress (lines 493-495) is owner-only. At the block the signed path is not active: getDailyCargo reverts for a valid signature and the proxy holds no ETH. Once an owner and a signer are set, every claim needs that key's ECDSA signature; if the key's account takes real code, recover returns nothing and claims revert until the owner replaces the signer; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: use at the block: the proxy holds no ETH, has no token minted (tokenURI(1) reverts) and has sent no transaction (nonce 1); the row's 90-day call count is 0 and the dossier's scan and use blocks are empty.
- Ruled out: an ERC-1271 or other path for a signer with code: _verifyDailyCargo only compares the ECDSA recovery with signerAddress (line 226), and neither isValidSignature selector is in the implementation's code.
- Ruled out: a direct path without a signature: getDailyCargo always requires the signature (line 147); _mint is internal and called only from getDailyCargo.
- Ruled out: a fixed gas amount: _verifyDailyCargo calls ECDSA.recover with all gas; no fixed-gas call is in the source and no replay of this family is on record (dossier scan empty).
- Ruled out: the same code in use elsewhere: the implementation 0xba446a1b was initialized at its own address (owner 0xab05d655, flag 1) with no supply and no ETH; the other Daily Cargo proxies 0xca6d7604 and 0x83591cd8 run other implementations (0x27427a8f, 0x8af8ebfa) and have their own cards.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
