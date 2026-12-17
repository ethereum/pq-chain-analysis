# The author proposes: not-affected

0x6bc45630ef423f75c3b7280cf819661b2dc3051a is implementation code, not used on its own. Its own token name and symbol are the empty string and its total supply is 0, and it holds no ETH; it is not itself a proxy. The code does have the signed permit and the direct approve the row describes. The token for its pair is the ERC-1967 proxy 0x5a097b014c547718e79030a077a91ae37679eff5, which the treasury 0xed803540037b0ae069c93420f89cd653b6e3df1f names as its xToken; at the block that proxy's implementation slot points to 0xa3a8e0b7aa53a9b9abd795ddb290e93feafe6e97, not this address. The proxy answers name 'Leveraged stETH', symbol 'xstETH' and a total supply of about 382,667 xstETH. At block 19,500,000 the proxy's implementation slot held this address, so this address is a retired implementation of that token. The study's table counts four other direct copies of this code and records no proxy, clone or delegated account running this code anywhere at the block; the four (0xbd09e936de95a7d90b84e3c6ff7d2139511d5aeb, 0x15100606433dc500451e8289984acfceead03149, 0x4bbd78629b2794d73a3def4c502c422de674831d, 0x1ba2de0e2f7fd59535bc5b29d742fd23b050df18) also have total supply 0 at their own addresses.

# The author's checks, as run

- [ok] code-here: this address holds 6,856 bytes of contract code, the verified LeveragedTokenV2 implementation
    {"code": "0x6bc45630ef423f75c3b7280cf819661b2dc3051a", "is": "contract", "bytes": 6856}
    found: contract, 6,856 bytes
- [ok] name-here: this address's own token name is the empty string
    {"call": "0x6bc45630ef423f75c3b7280cf819661b2dc3051a", "fn": "name()(string)", "is": ""}
    found: 
- [ok] symbol-here: this address's own token symbol is the empty string
    {"call": "0x6bc45630ef423f75c3b7280cf819661b2dc3051a", "fn": "symbol()(string)", "is": ""}
    found: 
- [ok] supply-here: no token exists at this address itself: its own total supply is 0
    {"call": "0x6bc45630ef423f75c3b7280cf819661b2dc3051a", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] eth-here: this address holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x6bc45630ef423f75c3b7280cf819661b2dc3051a"], "is": 0}
    found: 0
- [ok] not-proxy: this address is not itself a proxy: its own EIP-1967 slot holds no implementation address
    {"storage": "0x6bc45630ef423f75c3b7280cf819661b2dc3051a", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] treasury-here: this code names 0xed803540037b0ae069c93420f89cd653b6e3df1f as its treasury
    {"call": "0x6bc45630ef423f75c3b7280cf819661b2dc3051a", "fn": "treasury()(address)", "is": "0xed803540037b0ae069c93420f89cd653b6e3df1f"}
    found: 0xed803540037b0ae069c93420f89cd653b6e3df1f
- [ok] ftoken-here: this code names the fstETH fractional token 0xd6b8162e2fb9f3eff09bb8598ca0c8958e33a23d as its fToken
    {"call": "0x6bc45630ef423f75c3b7280cf819661b2dc3051a", "fn": "fToken()(address)", "is": "0xd6b8162e2fb9f3eff09bb8598ca0c8958e33a23d"}
    found: 0xd6b8162e2fb9f3eff09bb8598ca0c8958e33a23d
- [ok] treasury-xtoken: the treasury names the ERC-1967 proxy 0x5a097b014c547718e79030a077a91ae37679eff5 as its xToken
    {"call": "0xed803540037b0ae069c93420f89cd653b6e3df1f", "fn": "xToken()(address)", "is": "0x5a097b014c547718e79030a077a91ae37679eff5"}
    found: 0x5a097b014c547718e79030a077a91ae37679eff5
- [ok] proxy-impl-now: at the block the proxy's implementation slot points to 0xa3a8e0b7aa53a9b9abd795ddb290e93feafe6e97, not this address
    {"storage": "0x5a097b014c547718e79030a077a91ae37679eff5", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000a3a8e0b7aa53a9b9abd795ddb290e93feafe6e97"}
    found: 0x000000000000000000000000a3a8e0b7aa53a9b9abd795ddb290e93feafe6e97
- [ok] proxy-impl-then: at block 19,500,000 this proxy's implementation slot held this address: it is a retired implementation
    {"storage": "0x5a097b014c547718e79030a077a91ae37679eff5", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "at": 19500000, "is": "0x0000000000000000000000006bc45630ef423f75c3b7280cf819661b2dc3051a"}
    found: 0x0000000000000000000000006bc45630ef423f75c3b7280cf819661b2dc3051a
- [ok] proxy-is-erc1967: the proxy's code holds the EIP-1967 implementation-slot constant
    {"bytecode": "0x5a097b014c547718e79030a077a91ae37679eff5", "has": "360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"}
    found: present in 2,091 bytes
- [ok] proxy-name: the proxy answers name 'Leveraged stETH'
    {"call": "0x5a097b014c547718e79030a077a91ae37679eff5", "fn": "name()(string)", "is": "Leveraged stETH"}
    found: Leveraged stETH
- [ok] proxy-symbol: the proxy answers symbol 'xstETH'
    {"call": "0x5a097b014c547718e79030a077a91ae37679eff5", "fn": "symbol()(string)", "is": "xstETH"}
    found: xstETH
- [ok] proxy-supply: the token supply lives at the proxy, not at this address
    {"call": "0x5a097b014c547718e79030a077a91ae37679eff5", "fn": "totalSupply()(uint256)", "is": 382667067094939882237370}
    found: 382667067094939882237370
- [ok] permit-recover: the code's permit recovers the signing address with ECDSA
    {"source": "0x6bc45630ef423f75c3b7280cf819661b2dc3051a", "file": "@openzeppelin/contracts-upgradeable-v4/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 71, "has": "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts-upgradeable-v4/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 71-71: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
- [ok] permit-match: permit requires the recovered address to equal the holder
    {"source": "0x6bc45630ef423f75c3b7280cf819661b2dc3051a", "file": "@openzeppelin/contracts-upgradeable-v4/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 72, "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: @openzeppelin/contracts-upgradeable-v4/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 72-72: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] approve-direct: the code has a direct approve that sets the caller's own allowance
    {"source": "0x6bc45630ef423f75c3b7280cf819661b2dc3051a", "file": "@openzeppelin/contracts-upgradeable-v4/token/ERC20/ERC20Upgradeable.sol", "line": 141, "has": "function approve(address spender, uint256 amount) public virtual override returns (bool) {"}
    found: @openzeppelin/contracts-upgradeable-v4/token/ERC20/ERC20Upgradeable.sol lines 141-141: function approve(address spender, uint256 amount) public virtual override returns (bool) {
- [ok] byte-c1: the copy at 0xbd09e936de95a7d90b84e3c6ff7d2139511d5aeb shares the LeveragedTokenV2 code around the treasury guard
    {"bytecode": "0xbd09e936de95a7d90b84e3c6ff7d2139511d5aeb", "has": "63227e980560e01b815260040160405180910390fd5b"}
    found: present in 6,856 bytes
- [ok] supply-c1: the copy at 0xbd09e936de95a7d90b84e3c6ff7d2139511d5aeb also has total supply 0 at its own address
    {"call": "0xbd09e936de95a7d90b84e3c6ff7d2139511d5aeb", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] byte-c2: the copy at 0x15100606433dc500451e8289984acfceead03149 shares the LeveragedTokenV2 code around the treasury guard
    {"bytecode": "0x15100606433dc500451e8289984acfceead03149", "has": "63227e980560e01b815260040160405180910390fd5b"}
    found: present in 6,856 bytes
- [ok] supply-c2: the copy at 0x15100606433dc500451e8289984acfceead03149 also has total supply 0 at its own address
    {"call": "0x15100606433dc500451e8289984acfceead03149", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] byte-c3: the copy at 0x4bbd78629b2794d73a3def4c502c422de674831d shares the LeveragedTokenV2 code around the treasury guard
    {"bytecode": "0x4bbd78629b2794d73a3def4c502c422de674831d", "has": "63227e980560e01b815260040160405180910390fd5b"}
    found: present in 6,856 bytes
- [ok] supply-c3: the copy at 0x4bbd78629b2794d73a3def4c502c422de674831d also has total supply 0 at its own address
    {"call": "0x4bbd78629b2794d73a3def4c502c422de674831d", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] byte-c4: the copy at 0x1ba2de0e2f7fd59535bc5b29d742fd23b050df18 shares the LeveragedTokenV2 code around the treasury guard
    {"bytecode": "0x1ba2de0e2f7fd59535bc5b29d742fd23b050df18", "has": "63227e980560e01b815260040160405180910390fd5b"}
    found: present in 6,856 bytes
- [ok] supply-c4: the copy at 0x1ba2de0e2f7fd59535bc5b29d742fd23b050df18 also has total supply 0 at its own address
    {"call": "0x1ba2de0e2f7fd59535bc5b29d742fd23b050df18", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
