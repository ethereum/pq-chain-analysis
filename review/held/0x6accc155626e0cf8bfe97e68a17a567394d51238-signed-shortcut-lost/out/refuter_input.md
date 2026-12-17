# The author proposes: not-affected

0x6accc155626e0cf8bfe97e68a17a567394d51238 is implementation code and is not used on its own: it is not a proxy, its own token name is the constructor placeholder ATOKEN_IMPL, its total supply is 0, it holds no ETH, its transaction count is 1 (the deployment), and its one-time setup cannot run again (initialize() reverts with 'Contract instance has already been initialized'), so no token, holder or balance lives at this address. The live Aave v3 AAVE deposit token aEthAAVE at 0xA700b4eB416Be35b2911fd5Dee80678ff64fF6C9 is the proxy of this code's kind: its implementation slot reads 0x38769a7da85429ac9d61167fdfeccaae8aa11766 at the block, a different contract, not this address, and it holds the token supply (801,259.689170377536095961 aEthAAVE) in its own storage. The signed shortcuts this row is about are real in this code (permit, metaDelegate and metaDelegateByType recover the named owner with ECDSA, beside a direct approve), but no user state lives here; the live proxy is the address in use, and the row's signed shortcut belongs to the address that runs this code with users' state, not to this implementation address.

# The author's checks, as run

- [ok] code-at-impl: this address holds the verified ATokenWithDelegation runtime code, 14,341 bytes
    {"code": "0x6accc155626e0cf8bfe97e68a17a567394d51238", "is": "contract", "bytes": 14341}
    found: contract, 14,341 bytes
- [ok] not-a-proxy: this address is not itself a proxy: its EIP-1967 implementation slot is empty
    {"storage": "0x6accc155626e0cf8bfe97e68a17a567394d51238", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] placeholder-name: this address's own token name is the constructor placeholder ATOKEN_IMPL, not a live token's name
    {"call": "0x6accc155626e0cf8bfe97e68a17a567394d51238", "fn": "name()(string)", "is": "ATOKEN_IMPL"}
    found: ATOKEN_IMPL
- [ok] zero-supply: this address's own total supply is 0: no holder's balance lives here
    {"call": "0x6accc155626e0cf8bfe97e68a17a567394d51238", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] no-eth: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x6accc155626e0cf8bfe97e68a17a567394d51238"], "is": 0}
    found: 0
- [ok] impl-nonce: its transaction count is 1, the deployment: it never created a contract
    {"nonce": "0x6accc155626e0cf8bfe97e68a17a567394d51238", "is": 1}
    found: 1
- [ok] setup-closed: its one-time setup cannot run again: initialize() reverts with 'Contract instance has already been initialized', so nothing can be set up at this address today
    {"call": "0x6accc155626e0cf8bfe97e68a17a567394d51238", "fn": "initialize(address,address,address,address,uint8,string,string,bytes)", "args": ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", "0x0000000000000000000000000000000000000003", "0x0000000000000000000000000000000000000004", 18, "X", "X", "0x"], "reverts_with": "Contract instance has already been initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Contract instance has already been initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] ctor-name: the constructor sets the token name and symbol to the implementation placeholder ATOKEN_IMPL
    {"source": "0x6accc155626e0cf8bfe97e68a17a567394d51238", "file": "src/contracts/AToken.sol", "line": 48, "has": ") ScaledBalanceTokenBase(pool, 'ATOKEN_IMPL', 'ATOKEN_IMPL', 0) EIP712Base() {"}
    found: src/contracts/AToken.sol lines 48-48: ) ScaledBalanceTokenBase(pool, 'ATOKEN_IMPL', 'ATOKEN_IMPL', 0) EIP712Base() {
- [ok] proxy-name: the proxy 0xA700b4eB416Be35b2911fd5Dee80678ff64fF6C9 is initialized as the Aave Ethereum AAVE token
    {"call": "0xA700b4eB416Be35b2911fd5Dee80678ff64fF6C9", "fn": "name()(string)", "is": "Aave Ethereum AAVE"}
    found: Aave Ethereum AAVE
- [ok] proxy-symbol: the proxy answers aEthAAVE: it is the live Aave v3 AAVE deposit token of this code's kind
    {"call": "0xA700b4eB416Be35b2911fd5Dee80678ff64fF6C9", "fn": "symbol()(string)", "is": "aEthAAVE"}
    found: aEthAAVE
- [ok] proxy-underlying: the proxy's underlying asset is AAVE
    {"call": "0xA700b4eB416Be35b2911fd5Dee80678ff64fF6C9", "fn": "UNDERLYING_ASSET_ADDRESS()(address)", "is": "0x7Fc66500c84A76Ad7e9c93437bFc5Ac33E2DDaE9"}
    found: 0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9
- [ok] proxy-pool: the proxy belongs to the Aave v3 Ethereum Pool
    {"call": "0xA700b4eB416Be35b2911fd5Dee80678ff64fF6C9", "fn": "POOL()(address)", "is": "0x87870Bca3F3fD6335C3F4ce8392D69350B4fA4E2"}
    found: 0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2
- [ok] proxy-impl-slot: the live aEthAAVE proxy's implementation slot reads 0x38769a7da85429ac9d61167fdfeccaae8aa11766 at the block, a different contract, not this address
    {"storage": "0xA700b4eB416Be35b2911fd5Dee80678ff64fF6C9", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000038769a7da85429ac9d61167fdfeccaae8aa11766"}
    found: 0x00000000000000000000000038769a7da85429ac9d61167fdfeccaae8aa11766
- [ok] other-impl-code: the implementation the live proxy points to is a different contract, 14,121 bytes
    {"code": "0x38769a7da85429ac9d61167fdfeccaae8aa11766", "is": "contract", "bytes": 14121}
    found: contract, 14,121 bytes
- [ok] proxy-supply: the live proxy carries the token supply, 801,259.689170377536095961 aEthAAVE (18 decimals), in its own storage
    {"call": "0xA700b4eB416Be35b2911fd5Dee80678ff64fF6C9", "fn": "totalSupply()(uint256)", "is": 801259689170377536095961}
    found: 801259689170377536095961
- [ok] permit-recover: permit recovers the owner with ECDSA and requires the recovered address to equal the owner argument
    {"source": "0x6accc155626e0cf8bfe97e68a17a567394d51238", "file": "src/contracts/AToken.sol", "line": 165, "has": "require(owner == ECDSA.recover(digest, v, r, s), Errors.INVALID_SIGNATURE);"}
    found: src/contracts/AToken.sol lines 165-165: require(owner == ECDSA.recover(digest, v, r, s), Errors.INVALID_SIGNATURE);
- [ok] delegate-recover: metaDelegateByType recovers the delegator with ECDSA and requires the recovered address to equal the delegator argument
    {"source": "0x6accc155626e0cf8bfe97e68a17a567394d51238", "file": "lib/aave-token-v3/src/BaseDelegation.sol", "line": 168, "has": "require(delegator == ECDSA.recover(digest, v, r, s), 'INVALID_SIGNATURE');"}
    found: lib/aave-token-v3/src/BaseDelegation.sol lines 168-168: require(delegator == ECDSA.recover(digest, v, r, s), 'INVALID_SIGNATURE');
- [ok] delegate-recover-2: metaDelegate recovers the delegator with ECDSA the same way for voting and proposition power
    {"source": "0x6accc155626e0cf8bfe97e68a17a567394d51238", "file": "lib/aave-token-v3/src/BaseDelegation.sol", "line": 191, "has": "require(delegator == ECDSA.recover(digest, v, r, s), 'INVALID_SIGNATURE');"}
    found: lib/aave-token-v3/src/BaseDelegation.sol lines 191-191: require(delegator == ECDSA.recover(digest, v, r, s), 'INVALID_SIGNATURE');
- [ok] approve-direct: approve sets an allowance for the calling account by a direct call, with no signature
    {"source": "0x6accc155626e0cf8bfe97e68a17a567394d51238", "file": "src/contracts/IncentivizedERC20.sol", "lines": [140, 142], "has": "_approve(_msgSender(), spender, amount);"}
    found: src/contracts/IncentivizedERC20.sol lines 140-142: function approve(address spender, uint256 amount) external virtual override returns (bool) { _approve(_msgSender(), spen
