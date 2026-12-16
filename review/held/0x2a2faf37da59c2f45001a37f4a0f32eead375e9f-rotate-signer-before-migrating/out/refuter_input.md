# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Dormant MappingToken signers must rotate keys before moving to real code

Contract: MappingToken 0x2a2faf37da59c2f45001a37f4a0f32eead375e9f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2a2faf37da59c2f45001a37f4a0f32eead375e9f#code)

Why this severity: Dormant now; once live, a signer whose account takes real code stops counting, and its key can be replaced first.

What happens: Dormant MappingToken implementation: uninitialized, no ETH, receive reverts. Anyone can initialize it; the factory's governor can point its implementation back here. When live, receive takes ECDSA signatures; a signer with real code stops counting (an EIP-7702 delegation works), so rotate first.

What the team can do: Ask each signer for a new key and have the factory's authority grant it quota before that signer's account takes real code.

Evidence:
- [receive](https://etherscan.io/address/0x2a2faf37da59c2f45001a37f4a0f32eead375e9f#code) recovers each signer with ECDSA and requires the recovered address to equal the named signer.
- [The initializer](https://etherscan.io/address/0x2a2faf37da59c2f45001a37f4a0f32eead375e9f#code) is still open at the block: its guard passes and any caller can set the factory, cap, name and domain separator.
- [The factory](https://etherscan.io/address/0x2a2faf37da59c2f45001a37f4a0f32eead375e9f#code) now returns another MappingToken implementation, and its live governor can set the implementation back to this address.

# Sentences of What happens

- what-1: Dormant MappingToken implementation: uninitialized, no ETH, receive reverts.  (checks: code, factory-zero, cap-zero, name-empty, symbol-empty, domain-zero, supply-zero, init-flag-zero, eth-zero, receive-reverts)
- what-2: Anyone can initialize it; the factory's governor can point its implementation back here.  (checks: init-open, init-full-open, init-modifier, init-fn, cap-init, gov-read, gov-code, gov-nonce, gov-mod, gov-setter, key, impl-now, impl-was)
- what-3: When live, receive takes ECDSA signatures; a signer with real code stops counting (an EIP-7702 delegation works), so rotate first.  (checks: receive-recovery, quota-use, quota-sub, quota-map, rotate, rotate-factory)

# Other parts and their checks

- evidence-1: checks receive-recovery
- evidence-2: checks init-modifier, init-open, init-full-open, init-flag-zero, init-flag-ref, init-decl, init-fn, cap-init, factory-zero, cap-zero, name-empty, symbol-empty, domain-zero, supply-zero
- evidence-3: checks impl-now, impl-was, gov-read, gov-code, gov-nonce, gov-mod, gov-setter, key
- justification: checks init-open, receive-recovery, quota-sub, rotate, rotate-factory
- action: checks rotate, rotate-factory, auth-mod, gov-read, gov-auth, gov-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] code: the address holds 12,601 bytes of contract code at the block
    {"code": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "is": "contract", "bytes": 12601}
    found: contract, 12,601 bytes
- [ok] factory-zero: factory() reads zero at the block: the initializer never ran
    {"call": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "fn": "factory()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] cap-zero: cap() reads zero at the block
    {"call": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "fn": "cap()(uint256)", "is": 0}
    found: 0
- [ok] name-empty: name() is empty at the block
    {"call": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "fn": "name()(string)", "is": ""}
    found: 
- [ok] symbol-empty: symbol() is empty at the block
    {"call": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "fn": "symbol()(string)", "is": ""}
    found: 
- [ok] domain-zero: DOMAIN_SEPARATOR() is zero at the block
    {"call": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "fn": "DOMAIN_SEPARATOR()(bytes32)", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] supply-zero: totalSupply() is zero: no token was minted at this address
    {"call": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] init-flag-zero: storage slot 51, the initializer flag, is zero at this address
    {"storage": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "slot": 51, "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init-flag-ref: a MappingToken proxy of the same factory has slot 51 set to 1
    {"storage": "0x3b73c1b2ea59835cbfcadade5462b6ab630d9890", "slot": 51, "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] init-decl: the initializer flag is declared in the base contract
    {"source": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "file": "MappingToken.sol", "lines": [486, 491], "has": "bool private initialized;"}
    found: MappingToken.sol lines 486-491: bool private initialized; /** * @dev Indicates that the contract is in the process of being initialized. */ bool private
- [ok] eth-zero: the address holds 0 wei at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2a2faf37da59c2f45001a37f4a0f32eead375e9f"], "is": 0}
    found: 0
- [ok] receive-reverts: a receive call reverts at the block: with no factory the fee lookup fails
    {"call": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "fn": "receive(uint256,address,uint256,uint256,(address,uint8,bytes32,bytes32)[])", "args": [1, "0x0000000000000000000000000000000000000001", 0, 0, []], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] init-modifier: the initializer guard passes when initialized is false and the address has code
    {"source": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "file": "MappingToken.sol", "lines": [496, 502], "has": "require(initializing || isConstructor() || !initialized, \"Contract instance has already been initialized\");"}
    found: MappingToken.sol lines 496-502: modifier initializer() { require(initializing || isConstructor() || !initialized, "Contract instance has already been in
- [ok] init-open: any caller can run the public initializer at the block and set factory, chain id, token and deployer
    {"call": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "fn": "__MappingToken_init_unchained(address,uint256,address,address)()", "args": ["0xbf515ff38d55737c56d62e8b6a8eea322ec38aa5", 1, "0x0000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000001"], "from": "0x0000000000000000000000000000000000000002", "is": "0x"}
    found: 
- [ok] init-full-open: any caller can run the full initializer at the block and set factory, cap, name and symbol
    {"call": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "fn": "__MappingToken_init(address,uint256,address,address,string,string,uint8,uint256)()", "args": ["0xbf515ff38d55737c56d62e8b6a8eea322ec38aa5", 1, "0x0000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000001", "Test", "TST", 18, 1000000], "from": "0x0000000000000000000000000000000000000002", "is": "0x"}
    found: 
- [ok] init-fn: the public unchained initializer writes factory, token, deployer and the domain separator
    {"source": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "file": "MappingToken.sol", "lines": [2703, 2708], "has": "function __MappingToken_init_unchained(address factory_, uint mainChainId_, address token_, address deployer_) public initializer { factory = factory_; mainChainId = mainChainId_; token = token_; deployer = (token_ == address(0)) ? deployer_ : address(0); _DOMAIN_SEPARATOR = keccak256(abi.encode(DOMAIN_TYPEHASH, keccak256(bytes(name())), _chainId(), address(this)));"}
    found: MappingToken.sol lines 2703-2708: function __MappingToken_init_unchained(address factory_, uint mainChainId_, address token_, address deployer_) public in
- [ok] cap-init: the cap is set only by the initializer, which requires a nonzero value
    {"source": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "file": "MappingToken.sol", "lines": [1302, 1303], "has": "require(cap > 0, \"ERC20Capped: cap is 0\"); _cap = cap;"}
    found: MappingToken.sol lines 1302-1303: require(cap > 0, "ERC20Capped: cap is 0"); _cap = cap;
- [ok] receive-recovery: receive recovers each signer with ecrecover and rejects a zero or mismatched recovery
    {"source": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "file": "MappingToken.sol", "lines": [2458, 2460], "has": "address signatory = ecrecover(digest, signatures[i].v, signatures[i].r, signatures[i].s); require(signatory != address(0), \"invalid signature\"); require(signatory == signatures[i].signatory, \"unauthorized\");"}
    found: MappingToken.sol lines 2458-2460: address signatory = ecrecover(digest, signatures[i].v, signatures[i].r, signatures[i].s); require(signatory != address(0
- [ok] quota-use: receive subtracts the volume from the named signer's stored quota
    {"source": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "file": "MappingToken.sol", "line": 2461, "has": "_decreaseAuthQuota(signatures[i].signatory, volume);"}
    found: MappingToken.sol lines 2461-2461: _decreaseAuthQuota(signatures[i].signatory, volume);
- [ok] quota-sub: the quota subtraction reverts when the signer's stored quota is too low
    {"source": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "file": "MappingToken.sol", "lines": [2423, 2425], "has": "quota = _authQuotas[signatory].sub(decrement);"}
    found: MappingToken.sol lines 2423-2425: function _decreaseAuthQuota(address signatory, uint decrement) virtual internal updateAutoQuota(signatory) returns (uint
- [ok] quota-map: signer quotas are stored in the contract's authQuotas mapping
    {"source": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "file": "MappingToken.sol", "line": 2355, "has": "mapping (address => uint) internal _authQuotas;"}
    found: MappingToken.sol lines 2355-2355: mapping (address => uint) internal _authQuotas; // signatory => quota
- [ok] rotate: the factory can add quota to a new signer key in the stored mapping
    {"source": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "file": "MappingToken.sol", "lines": [2402, 2404], "has": "function increaseAuthQuota(address signatory, uint increment) virtual public updateAutoQuota(signatory) onlyFactory returns (uint quota) { quota = _authQuotas[signatory].add(increment); _authQuotas[signatory] = quota;"}
    found: MappingToken.sol lines 2402-2404: function increaseAuthQuota(address signatory, uint increment) virtual public updateAutoQuota(signatory) onlyFactory retu
- [ok] rotate-factory: the factory's authority can grant a new signer key quota on a mapping token
    {"source": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "file": "MappingToken.sol", "lines": [2852, 2854], "has": "function increaseAuthQuota(address mappingTokenMapped, address signatory, uint increment) virtual external onlyAuthorty returns (uint quota) { quota = MappingBase(mappingTokenMapped).increaseAuthQuota(signatory, increment);"}
    found: MappingToken.sol lines 2852-2854: function increaseAuthQuota(address mappingTokenMapped, address signatory, uint increment) virtual external onlyAuthorty 
- [ok] auth-mod: the factory limits quota changes to its authorities
    {"source": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "file": "MappingToken.sol", "lines": [2827, 2830], "has": "modifier onlyAuthorty { require(authorties[_msgSender()], 'only authorty'); _; }"}
    found: MappingToken.sol lines 2827-2830: modifier onlyAuthorty { require(authorties[_msgSender()], 'only authorty'); _; }
- [ok] gov-read: the factory's governor at the block is 0xc96eCC8456CD0e5B20c1c40989aDad9c1809DA9c
    {"call": "0xbf515ff38d55737c56d62e8b6a8eea322ec38aa5", "fn": "governor()(address)", "is": "0xc96ecc8456cd0e5b20c1c40989adad9c1809da9c"}
    found: 0xc96ecc8456cd0e5b20c1c40989adad9c1809da9c
- [ok] gov-code: the factory's governor is an account without code at the block
    {"code": "0xc96ecc8456cd0e5b20c1c40989adad9c1809da9c", "is": "empty"}
    found: empty, 0 bytes
- [ok] gov-nonce: the factory's governor has sent transactions (nonce 387 at the block)
    {"nonce": "0xc96ecc8456cd0e5b20c1c40989adad9c1809da9c", "is": 387}
    found: 387
- [ok] gov-auth: the factory's governor is one of its quota authorities
    {"call": "0xbf515ff38d55737c56d62e8b6a8eea322ec38aa5", "fn": "authorties(address)(bool)", "args": ["0xc96ecc8456cd0e5b20c1c40989adad9c1809da9c"], "is": true}
    found: True
- [ok] gov-mod: only the factory's governor can call its governance functions
    {"source": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "file": "MappingToken.sol", "lines": [2040, 2043], "has": "modifier governance() { require(msg.sender == governor); _; }"}
    found: MappingToken.sol lines 2040-2043: modifier governance() { require(msg.sender == governor); _; }
- [ok] gov-setter: the factory's governor can set the MappingToken implementation to any address
    {"source": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "file": "MappingToken.sol", "lines": [2801, 2805], "has": "function upgradeProductImplementationsTo_(address _implTokenMapped, address _implMappableToken, address _implMappingToken) public governance { productImplementations[_TokenMapped_] = _implTokenMapped; productImplementations[_MappableToken_] = _implMappableToken; productImplementations[_MappingToken_] = _implMappingToken; }"}
    found: MappingToken.sol lines 2801-2805: function upgradeProductImplementationsTo_(address _implTokenMapped, address _implMappableToken, address _implMappingToke
- [ok] key: the implementation slot read is the MappingToken key
    {"source": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f", "file": "MappingToken.sol", "line": 2318, "has": "bytes32 internal constant _MappingToken_ = 'MappingToken';"}
    found: MappingToken.sol lines 2318-2318: bytes32 internal constant _MappingToken_ = 'MappingToken';
- [ok] impl-now: at the block the factory returns 0x68CcBFd2 as its MappingToken implementation, not this address
    {"call": "0xbf515ff38d55737c56d62e8b6a8eea322ec38aa5", "fn": "productImplementations(bytes32)(address)", "args": ["0x4d617070696e67546f6b656e0000000000000000000000000000000000000000"], "is": "0x68ccbfd2ec1f1d6438b3976c605d91f03a3d204c"}
    found: 0x68ccbfd2ec1f1d6438b3976c605d91f03a3d204c
- [ok] impl-was: at block 12,370,000 the factory returned this address as its MappingToken implementation
    {"call": "0xbf515ff38d55737c56d62e8b6a8eea322ec38aa5", "at": 12370000, "fn": "productImplementations(bytes32)(address)", "args": ["0x4d617070696e67546f6b656e0000000000000000000000000000000000000000"], "is": "0x2a2faf37da59c2f45001a37f4a0f32eead375e9f"}
    found: 0x2a2faf37da59c2f45001a37f4a0f32eead375e9f
