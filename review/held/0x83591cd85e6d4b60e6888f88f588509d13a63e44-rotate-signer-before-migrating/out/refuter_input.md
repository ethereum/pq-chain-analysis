# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Daily Cargo proxy never set up; its signer must rotate before moving to code

Contract: FreeNFTDailyCargo 0x83591cd85e6d4b60e6888f88f588509d13a63e44
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x8af8ebfab011a67c70501f91521c0662125c3c63#code)

Why this severity: Breaks only if the signer account takes real code after setup; the owner can set a new signer first.

What happens: This Daily Cargo proxy is uninitialized: owner, name, symbol and signer are unset and it holds no tokens or ETH. Anyone can initialize it and set an owner and signer. Claims then need that signer's ECDSA signature; if the signer account takes real code, claims revert until the owner sets a new one.

What the team can do: Set up the proxy with a signer that can be replaced, and replace it before the signer account moves to real code.

Evidence:
- [initialize](https://etherscan.io/address/0x8af8ebfab011a67c70501f91521c0662125c3c63#code) is public and makes the caller owner; setSignerAddress in the same code is owner-only.
- [getDailyCargo](https://etherscan.io/address/0x8af8ebfab011a67c70501f91521c0662125c3c63#code) requires a signature that recovers with ECDSA to the stored signerAddress.
- [The proxy](https://etherscan.io/address/0x83591cd85e6d4b60e6888f88f588509d13a63e44#readProxyContract) reports owner() zero, empty name and symbol, and its signer slot is zero.

# Sentences of What happens

- what-1: This Daily Cargo proxy is uninitialized: owner, name, symbol and signer are unset and it holds no tokens or ETH.  (checks: init-flag, no-owner, no-name, no-symbol, signer-slot, no-index, eth-balance)
- what-2: Anyone can initialize it and set an owner and signer.  (checks: init-open-src, init-owner-src, init-call, setter-src)
- what-3: Claims then need that signer's ECDSA signature; if the signer account takes real code, claims revert until the owner sets a new one.  (checks: require-src, verify-src, ecdsa-src, ecdsa-zero, setter-src)

# Other parts and their checks

- evidence-1: checks init-open-src, init-owner-src, setter-src
- evidence-2: checks require-src, verify-src, ecdsa-src
- evidence-3: checks no-owner, no-name, no-symbol, signer-slot
- justification: checks verify-src, setter-src, init-flag
- action: checks init-open-src, setter-src
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] proxy-code: the address holds the 1,091-byte proxy contract code
    {"code": "0x83591cd85e6d4b60e6888f88f588509d13a63e44", "is": "contract", "bytes": 1091}
    found: contract, 1,091 bytes
- [ok] impl-slot: the EIP-1967 implementation slot names 0x8af8ebfa as the code this proxy runs
    {"storage": "0x83591cd85e6d4b60e6888f88f588509d13a63e44", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000008af8ebfab011a67c70501f91521c0662125c3c63"}
    found: 0x0000000000000000000000008af8ebfab011a67c70501f91521c0662125c3c63
- [ok] proxy-src: the address runs an ERC1967 proxy that delegates to its implementation
    {"source": "0x83591cd85e6d4b60e6888f88f588509d13a63e44", "file": "contracts/DailyCargoProxy.sol", "lines": [7, 8], "has": "contract DailyCargoProxy is ERC1967Proxy {"}
    found: contracts/DailyCargoProxy.sol lines 7-8: contract DailyCargoProxy is ERC1967Proxy { constructor(address impl, bytes memory data) ERC1967Proxy(impl, data) {}
- [ok] init-flag: the Initializable version flag (slot 8) is 0: the proxy was never initialized
    {"storage": "0x83591cd85e6d4b60e6888f88f588509d13a63e44", "slot": "0x8", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init-src: Initializable keeps its version in _initialized
    {"source": "0x8af8ebfab011a67c70501f91521c0662125c3c63", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 62, "has": "uint8 private _initialized;"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 62-62: uint8 private _initialized;
- [ok] init-call: initialize() succeeds from an arbitrary caller at the block: the proxy is uninitialized
    {"call": "0x83591cd85e6d4b60e6888f88f588509d13a63e44", "data": "0x8129fc1c", "from": "0x0000000000000000000000000000000000001234", "is": "0x"}
    found: 0x
- [ok] init-open-src: initialize is public with no access control
    {"source": "0x8af8ebfab011a67c70501f91521c0662125c3c63", "file": "contracts/DailyCargo.sol", "line": 44, "has": "function initialize() public initializer {"}
    found: contracts/DailyCargo.sol lines 44-44: function initialize() public initializer {
- [ok] init-owner-src: initialize makes the caller the owner through Ownable
    {"source": "0x8af8ebfab011a67c70501f91521c0662125c3c63", "file": "contracts/DailyCargo.sol", "line": 45, "has": "__Ownable_init();"}
    found: contracts/DailyCargo.sol lines 45-45: __Ownable_init();
- [ok] init-index-src: initialize starts the token id at 1 and leaves the collection empty
    {"source": "0x8af8ebfab011a67c70501f91521c0662125c3c63", "file": "contracts/DailyCargo.sol", "line": 49, "has": "_currentIndex = _startTokenId();"}
    found: contracts/DailyCargo.sol lines 49-49: _currentIndex = _startTokenId();
- [ok] no-owner: owner() returns zero: no owner is set
    {"call": "0x83591cd85e6d4b60e6888f88f588509d13a63e44", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-name: name() is empty: initialize never set it
    {"call": "0x83591cd85e6d4b60e6888f88f588509d13a63e44", "fn": "name()(string)", "is": ""}
    found: 
- [ok] no-symbol: symbol() is empty: initialize never set it
    {"call": "0x83591cd85e6d4b60e6888f88f588509d13a63e44", "fn": "symbol()(string)", "is": ""}
    found: 
- [ok] no-index: _currentIndex (slot 0) is 0: no token was ever minted
    {"storage": "0x83591cd85e6d4b60e6888f88f588509d13a63e44", "slot": "0x0", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] index-src: ERC721A keeps the next token id in _currentIndex, its first storage variable
    {"source": "0x8af8ebfab011a67c70501f91521c0662125c3c63", "file": "erc721a/contracts/ERC721A.sol", "line": 98, "has": "uint256 internal _currentIndex;"}
    found: erc721a/contracts/ERC721A.sol lines 98-98: uint256 internal _currentIndex;
- [ok] no-supply: totalSupply() returns 2^256-1: the token counter is 0 and no supply exists
    {"call": "0x83591cd85e6d4b60e6888f88f588509d13a63e44", "fn": "totalSupply()(uint256)", "is": "115792089237316195423570985008687907853269984665640564039457584007913129639935"}
    found: 115792089237316195423570985008687907853269984665640564039457584007913129639935
- [ok] supply-src: totalSupply subtracts from _currentIndex unchecked, so 0 reads as 2^256-1
    {"source": "0x8af8ebfab011a67c70501f91521c0662125c3c63", "file": "erc721a/contracts/ERC721A.sol", "lines": [161, 166], "has": "return _currentIndex - _burnCounter - _startTokenId();"}
    found: erc721a/contracts/ERC721A.sol lines 161-166: function totalSupply() public view virtual override returns (uint256) { // Counter underflow is impossible as _burnCount
- [ok] signer-slot: the stored signer slot (slot 266) is 0: no signer is set
    {"storage": "0x83591cd85e6d4b60e6888f88f588509d13a63e44", "slot": "0x10a", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] signer-src: DailyCargo keeps the trusted signer in signerAddress
    {"source": "0x8af8ebfab011a67c70501f91521c0662125c3c63", "file": "contracts/DailyCargo.sol", "line": 72, "has": "address signerAddress;"}
    found: contracts/DailyCargo.sol lines 72-72: address signerAddress;
- [ok] verify-src: the signature check compares the ECDSA recovery with the stored signer
    {"source": "0x8af8ebfab011a67c70501f91521c0662125c3c63", "file": "contracts/DailyCargo.sol", "lines": [225, 227], "has": "recover(signature) == signerAddress"}
    found: contracts/DailyCargo.sol lines 225-227: function _verifyDailyCargo(bytes memory signature, uint256 _streakCount, uint256 _lastMintedTimestamp) internal view ret
- [ok] ecdsa-src: recover reverts on any recovery error
    {"source": "0x8af8ebfab011a67c70501f91521c0662125c3c63", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [88, 91], "has": "_throwError(error);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 88-91: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered, RecoverErro
- [ok] ecdsa-zero: a recovery that yields zero is an error, so no valid signature recovers to the zero signer
    {"source": "0x8af8ebfab011a67c70501f91521c0662125c3c63", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [153, 154], "has": "return (address(0), RecoverError.InvalidSignature);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 153-154: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
- [ok] eth-balance: the proxy holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x83591cd85e6d4b60e6888f88f588509d13a63e44"], "is": 0}
    found: 0
- [ok] nonce: the proxy has sent no transaction since its creation
    {"nonce": "0x83591cd85e6d4b60e6888f88f588509d13a63e44", "is": 1}
    found: 1
- [ok] impl-owner: the implementation is initialized with owner 0xdda089b7
    {"call": "0x8af8ebfab011a67c70501f91521c0662125c3c63", "fn": "owner()(address)", "is": "0xdda089b7a30b3f2aa819acbef6e96cc4627e1a4a"}
    found: 0xdda089b7a30b3f2aa819acbef6e96cc4627e1a4a
- [ok] impl-name: the implementation is initialized with the Daily Cargo name
    {"call": "0x8af8ebfab011a67c70501f91521c0662125c3c63", "fn": "name()(string)", "is": "Daily Cargo"}
    found: Daily Cargo
- [ok] impl-supply: the implementation has no supply
    {"call": "0x8af8ebfab011a67c70501f91521c0662125c3c63", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] impl-signer: the implementation's signer slot is also 0
    {"storage": "0x8af8ebfab011a67c70501f91521c0662125c3c63", "slot": "0x10a", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-eth: the implementation holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x8af8ebfab011a67c70501f91521c0662125c3c63"], "is": 0}
    found: 0
- [ok] impl-flag: the implementation's Initializable flag is 1: it was initialized
    {"storage": "0x8af8ebfab011a67c70501f91521c0662125c3c63", "slot": "0x8", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] ca6d-name: the other Daily Cargo proxy is named Daily Cargo
    {"call": "0xca6d7604ae55ba1ba864c26692a91979f25cdb96", "fn": "name()(string)", "is": "Daily Cargo"}
    found: Daily Cargo
- [ok] ca6d-supply: the other Daily Cargo proxy has 15,805 tokens minted
    {"call": "0xca6d7604ae55ba1ba864c26692a91979f25cdb96", "fn": "totalSupply()(uint256)", "is": 15805}
    found: 15805
- [ok] ca6d-impl: the other Daily Cargo proxy runs implementation 0x27427a8f
    {"storage": "0xca6d7604ae55ba1ba864c26692a91979f25cdb96", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000027427a8f21a499b766a51a4b6efa547d943fe6fd"}
    found: 0x00000000000000000000000027427a8f21a499b766a51a4b6efa547d943fe6fd
- [ok] setter-src: the owner can replace the signer key
    {"source": "0x8af8ebfab011a67c70501f91521c0662125c3c63", "file": "contracts/DailyCargo.sol", "lines": [502, 503], "has": "function setSignerAddress(address _signerAddress) public onlyOwner {"}
    found: contracts/DailyCargo.sol lines 502-503: function setSignerAddress(address _signerAddress) public onlyOwner { signerAddress = _signerAddress;
- [ok] require-src: getDailyCargo requires a valid signature before minting or extending a streak
    {"source": "0x8af8ebfab011a67c70501f91521c0662125c3c63", "file": "contracts/DailyCargo.sol", "line": 147, "has": "require(_verifyDailyCargo(_signature, addressStreak, lastMintedTimestamp), \"invalid signature.\");"}
    found: contracts/DailyCargo.sol lines 147-147: require(_verifyDailyCargo(_signature, addressStreak, lastMintedTimestamp), "invalid signature.");
