---
id: freenftdailycargo-83591cd8-rotate-signer-before-migrating
format: 2
title: Daily Cargo proxy never set up; its signer must rotate before moving to code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account takes real code after setup; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x83591cd85e6d4b60e6888f88f588509d13a63e44'
  name: FreeNFTDailyCargo
  code: verified
  code_url: https://etherscan.io/address/0x8af8ebfab011a67c70501f91521c0662125c3c63#code
  proxy_of: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  copies: 2
  family: 5a0fe956c98fdbbab3e2c7d391dd483d
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set up the proxy with a signer that can be replaced, and replace it before the signer account moves to real
  code.
evidence_level: source
checks:
- id: proxy-code
  code: '0x83591cd85e6d4b60e6888f88f588509d13a63e44'
  is: contract
  bytes: 1091
  says: the address holds the 1,091-byte proxy contract code
  for:
  - notes
- id: impl-slot
  storage: '0x83591cd85e6d4b60e6888f88f588509d13a63e44'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008af8ebfab011a67c70501f91521c0662125c3c63'
  says: the EIP-1967 implementation slot names 0x8af8ebfa as the code this proxy runs
  for:
  - notes
- id: proxy-src
  source: '0x83591cd85e6d4b60e6888f88f588509d13a63e44'
  file: contracts/DailyCargoProxy.sol
  lines:
  - 7
  - 8
  has: contract DailyCargoProxy is ERC1967Proxy {
  says: the address runs an ERC1967 proxy that delegates to its implementation
  for:
  - notes
- id: init-flag
  storage: '0x83591cd85e6d4b60e6888f88f588509d13a63e44'
  slot: '0x8'
  is: 0
  says: 'the Initializable version flag (slot 8) is 0: the proxy was never initialized'
  for:
  - justification
  - what
- id: init-src
  source: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol'
  line: 62
  has: uint8 private _initialized;
  says: Initializable keeps its version in _initialized
  for:
  - notes
- id: init-call
  call: '0x83591cd85e6d4b60e6888f88f588509d13a63e44'
  data: '0x8129fc1c'
  from: '0x0000000000000000000000000000000000001234'
  is: 0x
  says: 'initialize() succeeds from an arbitrary caller at the block: the proxy is uninitialized'
  for:
  - what
- id: init-open-src
  source: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  file: contracts/DailyCargo.sol
  line: 44
  has: function initialize() public initializer {
  says: initialize is public with no access control
  for:
  - action
  - evidence-1
  - what
- id: init-owner-src
  source: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  file: contracts/DailyCargo.sol
  line: 45
  has: __Ownable_init();
  says: initialize makes the caller the owner through Ownable
  for:
  - evidence-1
  - what
- id: init-index-src
  source: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  file: contracts/DailyCargo.sol
  line: 49
  has: _currentIndex = _startTokenId();
  says: initialize starts the token id at 1 and leaves the collection empty
  for:
  - notes
- id: no-owner
  call: '0x83591cd85e6d4b60e6888f88f588509d13a63e44'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'owner() returns zero: no owner is set'
  for:
  - evidence-3
  - what
- id: no-name
  call: '0x83591cd85e6d4b60e6888f88f588509d13a63e44'
  fn: name()(string)
  is: ''
  says: 'name() is empty: initialize never set it'
  for:
  - evidence-3
  - what
- id: no-symbol
  call: '0x83591cd85e6d4b60e6888f88f588509d13a63e44'
  fn: symbol()(string)
  is: ''
  says: 'symbol() is empty: initialize never set it'
  for:
  - evidence-3
  - what
- id: no-index
  storage: '0x83591cd85e6d4b60e6888f88f588509d13a63e44'
  slot: '0x0'
  is: 0
  says: '_currentIndex (slot 0) is 0: no token was ever minted'
  for:
  - what
- id: index-src
  source: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  file: erc721a/contracts/ERC721A.sol
  line: 98
  has: uint256 internal _currentIndex;
  says: ERC721A keeps the next token id in _currentIndex, its first storage variable
  for:
  - notes
- id: no-supply
  call: '0x83591cd85e6d4b60e6888f88f588509d13a63e44'
  fn: totalSupply()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: 'totalSupply() returns 2^256-1: the token counter is 0 and no supply exists'
  for:
  - notes
- id: supply-src
  source: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  file: erc721a/contracts/ERC721A.sol
  lines:
  - 161
  - 166
  has: return _currentIndex - _burnCounter - _startTokenId();
  says: totalSupply subtracts from _currentIndex unchecked, so 0 reads as 2^256-1
  for:
  - notes
- id: signer-slot
  storage: '0x83591cd85e6d4b60e6888f88f588509d13a63e44'
  slot: '0x10a'
  is: 0
  says: 'the stored signer slot (slot 266) is 0: no signer is set'
  for:
  - evidence-3
  - what
- id: signer-src
  source: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  file: contracts/DailyCargo.sol
  line: 72
  has: address signerAddress;
  says: DailyCargo keeps the trusted signer in signerAddress
  for:
  - notes
- id: verify-src
  source: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  file: contracts/DailyCargo.sol
  lines:
  - 225
  - 227
  has: recover(signature) == signerAddress
  says: the signature check compares the ECDSA recovery with the stored signer
  for:
  - evidence-2
  - justification
  - what
- id: ecdsa-src
  source: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 88
  - 91
  has: _throwError(error);
  says: recover reverts on any recovery error
  for:
  - evidence-2
  - what
- id: ecdsa-zero
  source: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 154
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that yields zero is an error, so no valid signature recovers to the zero signer
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x83591cd85e6d4b60e6888f88f588509d13a63e44'
  is: 0
  says: the proxy holds no ETH at the block
  for:
  - what
- id: nonce
  nonce: '0x83591cd85e6d4b60e6888f88f588509d13a63e44'
  is: 1
  says: the proxy has sent no transaction since its creation
  for:
  - notes
- id: impl-owner
  call: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  fn: owner()(address)
  is: '0xdda089b7a30b3f2aa819acbef6e96cc4627e1a4a'
  says: the implementation is initialized with owner 0xdda089b7
  for:
  - notes
- id: impl-name
  call: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  fn: name()(string)
  is: Daily Cargo
  says: the implementation is initialized with the Daily Cargo name
  for:
  - notes
- id: impl-supply
  call: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  fn: totalSupply()(uint256)
  is: 0
  says: the implementation has no supply
  for:
  - notes
- id: impl-signer
  storage: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  slot: '0x10a'
  is: 0
  says: the implementation's signer slot is also 0
  for:
  - notes
- id: impl-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  is: 0
  says: the implementation holds no ETH
  for:
  - notes
- id: impl-flag
  storage: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  slot: '0x8'
  is: 1
  says: 'the implementation''s Initializable flag is 1: it was initialized'
  for:
  - notes
- id: ca6d-name
  call: '0xca6d7604ae55ba1ba864c26692a91979f25cdb96'
  fn: name()(string)
  is: Daily Cargo
  says: the other Daily Cargo proxy is named Daily Cargo
  for:
  - notes
- id: ca6d-supply
  call: '0xca6d7604ae55ba1ba864c26692a91979f25cdb96'
  fn: totalSupply()(uint256)
  is: 15805
  says: the other Daily Cargo proxy has 15,805 tokens minted
  for:
  - notes
- id: ca6d-impl
  storage: '0xca6d7604ae55ba1ba864c26692a91979f25cdb96'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000027427a8f21a499b766a51a4b6efa547d943fe6fd'
  says: the other Daily Cargo proxy runs implementation 0x27427a8f
  for:
  - notes
- id: setter-src
  source: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  file: contracts/DailyCargo.sol
  lines:
  - 502
  - 503
  has: function setSignerAddress(address _signerAddress) public onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: require-src
  source: '0x8af8ebfab011a67c70501f91521c0662125c3c63'
  file: contracts/DailyCargo.sol
  line: 147
  has: require(_verifyDailyCargo(_signature, addressStreak, lastMintedTimestamp), "invalid signature.");
  says: getDailyCargo requires a valid signature before minting or extending a streak
  for:
  - evidence-2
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
- who: r-83591cd8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-129, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Daily Cargo proxy 0x83591cd8 (implementation 0x8af8ebfa): author and refuter read it as not affected
    because it was never initialized (owner, name, symbol and signer zero, no tokens, no ETH), but under the lead''s
    2026-12-15 ruling an uninitialized proxy anyone can set up is a dormant notice, not a removal: it is the address
    users call and its path is not closed for good. Reader rewrote the draft as PQ-17 INFORMATIONAL (candidate,
    source): initialize() is public (DailyCargo.sol line 44) and sets the caller as owner, setSignerAddress (line
    502) is owner-only, and getDailyCargo (line 147) requires an ECDSA recovery equal to signerAddress (line 226)
    with OpenZeppelin recover reverting on zero, so once set up a signer account taking real code stops claims until
    the owner sets a new signer. Refuter answer kept as refute-before-edit.json; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the proxy is uninitialized (slot 8 zero, initialize() succeeds from any caller), owner/name/symbol/signer slot are zero, it holds no ETH and has no minted tokens; getDailyCargo requires an ECDSA recovery equal to signerAddress with OpenZeppelin recover reverting on zero, and setSignerAddress is owner-only, so after setup a signer taking real code stops claims until the owner replaces it; the card states the dormancy and the path is not closed for good because anyone can initialize it."
  claims: "71089e3fe7382025d1ad813d274fa40c83c35224992bc7d75beaed18f8ae28a7"
related: []
---

## What happens

This Daily Cargo proxy is uninitialized: owner, name, symbol and signer are unset and it holds no tokens or ETH. Anyone can initialize it and set an owner and signer. Claims then need that signer's ECDSA signature; if the signer account takes real code, claims revert until the owner sets a new one.

## Evidence

- [initialize](https://etherscan.io/address/0x8af8ebfab011a67c70501f91521c0662125c3c63#code) is public and makes the caller owner; setSignerAddress in the same code is owner-only.
- [getDailyCargo](https://etherscan.io/address/0x8af8ebfab011a67c70501f91521c0662125c3c63#code) requires a signature that recovers with ECDSA to the stored signerAddress.
- [The proxy](https://etherscan.io/address/0x83591cd85e6d4b60e6888f88f588509d13a63e44#readProxyContract) reports owner() zero, empty name and symbol, and its signer slot is zero.

## Reviewer notes

### Mechanism

The proxy delegates to DailyCargo 0x8af8ebfa (EIP-1967 slot). DailyCargo.initialize (DailyCargo.sol line 44) is public with the initializer modifier: it calls __Ownable_init (line 45), making the caller owner, and sets name, symbol and _currentIndex; the initializer version (slot 8) is 0, so it can run once from any caller. getDailyCargo (line 136) requires _verifyDailyCargo (line 147): the eth-signed hash is recovered with OpenZeppelin ECDSA and compared with signerAddress (line 226). OZ tryRecover returns InvalidSignature for address(0) (ECDSA.sol lines 153-154) and recover reverts, so no signature passes while the signer is zero. setSignerAddress (line 502) is owner-only. Once an owner initializes it and sets a signer key, every claim needs that key's ECDSA signature; if the key's account takes real code, recover returns nothing and claims revert until the owner replaces the signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: use at the block: the proxy holds no ETH, has no tokens (slot 0 is 0) and has sent no transaction (nonce 1).
- Ruled out: an ERC-1271 or other path for a signer with code: _verifyDailyCargo only compares the ECDSA recovery with signerAddress (line 226).
- Ruled out: a direct path without signature: getDailyCargo always requires the signature (line 147).
- Ruled out: the same code in use elsewhere: the other Daily Cargo proxy 0xca6d7604 runs implementation 0x27427a8f and already has a card; the implementation 0x8af8ebfa was initialized at its own address (owner 0xdda089b7) with no supply and signer zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
