# The author proposes: not-affected

0x69184c880eabf596d976ed8ef6d51f25cc93bca0 is a retired Tomi token implementation, not used on its own: the Tomi proxy 0x4385328cc4d643ca98dfea734360c0f596c83449 ran this code from block 23,548,702 to block 23,619,619 and at block 26,438,999 runs implementation 0x8af388839433f5360490ee5b877b154ba28a102d. This address is not a proxy: its EIP-1967 implementation slot reads zero. The code locks its one-time setup at deployment: the constructor calls _disableInitializers, storage slot 0 reads 0xff, and initialize() reverts with 'Initializable: contract is already initialized'. Its own total supply is 0 and its ETH balance is 0, so no token or holder exists here. The code does carry permit and delegateBySig, each recovering the signer with ECDSA, beside a direct approve and delegate; with no token supply and no holder at this address, no holder loses a signed shortcut here.

# The author's checks, as run

- [ok] code: this address holds the 16,842-byte Tomi token implementation code
    {"code": "0x69184c880eabf596d976ed8ef6d51f25cc93bca0", "is": "contract", "bytes": 16842}
    found: contract, 16,842 bytes
- [ok] not-proxy: the EIP-1967 implementation slot reads zero: this address is not itself a proxy
    {"storage": "0x69184c880eabf596d976ed8ef6d51f25cc93bca0", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] setup-locked-slot: storage slot 0 reads 0xff: the one-time setup is disabled at this address
    {"storage": "0x69184c880eabf596d976ed8ef6d51f25cc93bca0", "slot": "0x0", "is": "0xff"}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] setup-locked-source: the constructor disables initializers at deployment
    {"source": "0x69184c880eabf596d976ed8ef6d51f25cc93bca0", "file": "contracts/Tomi.sol", "lines": [87, 90], "has": "_disableInitializers();"}
    found: contracts/Tomi.sol lines 87-90: /// @custom:oz-upgrades-unsafe-allow constructor constructor() { _disableInitializers(); }
- [ok] initialize-reverts: a call to initialize() from an arbitrary account reverts: the setup cannot run here
    {"call": "0x69184c880eabf596d976ed8ef6d51f25cc93bca0", "fn": "initialize()", "from": "0x00000000000000000000000000000000000000aa", "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] no-supply: the contract's own total supply is 0: no token exists at this address
    {"call": "0x69184c880eabf596d976ed8ef6d51f25cc93bca0", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] no-eth: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x69184c880eabf596d976ed8ef6d51f25cc93bca0"], "is": 0}
    found: 0
- [ok] proxy-impl-before: at block 23,548,701 the Tomi proxy's implementation slot held the previous implementation
    {"storage": "0x4385328cc4d643ca98dfea734360c0f596c83449", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "at": 23548701, "is": "0x00000000000000000000000034ff9ccb09b59c882e71c3244aaf55628b2452cd"}
    found: 0x00000000000000000000000034ff9ccb09b59c882e71c3244aaf55628b2452cd
- [ok] proxy-impl-start: at block 23,548,702 the proxy's implementation slot points at this address
    {"storage": "0x4385328cc4d643ca98dfea734360c0f596c83449", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "at": 23548702, "is": "0x00000000000000000000000069184c880eabf596d976ed8ef6d51f25cc93bca0"}
    found: 0x00000000000000000000000069184c880eabf596d976ed8ef6d51f25cc93bca0
- [ok] proxy-impl-end: at block 23,619,619 the proxy still ran this address
    {"storage": "0x4385328cc4d643ca98dfea734360c0f596c83449", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "at": 23619619, "is": "0x00000000000000000000000069184c880eabf596d976ed8ef6d51f25cc93bca0"}
    found: 0x00000000000000000000000069184c880eabf596d976ed8ef6d51f25cc93bca0
- [ok] proxy-impl-after: at block 23,619,620 the proxy's implementation slot changed to 0x5686c1e0: this address is retired
    {"storage": "0x4385328cc4d643ca98dfea734360c0f596c83449", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "at": 23619620, "is": "0x0000000000000000000000005686c1e015a36c9a495016f77aa409c5e428d17a"}
    found: 0x0000000000000000000000005686c1e015a36c9a495016f77aa409c5e428d17a
- [ok] proxy-impl-now: at block 26,438,999 the proxy runs 0x8af38883, a different implementation
    {"storage": "0x4385328cc4d643ca98dfea734360c0f596c83449", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000008af388839433f5360490ee5b877b154ba28a102d"}
    found: 0x0000000000000000000000008af388839433f5360490ee5b877b154ba28a102d
- [ok] proxy-symbol: the proxy is the TOMI token users hold
    {"call": "0x4385328cc4d643ca98dfea734360c0f596c83449", "fn": "symbol()(string)", "is": "TOMI"}
    found: TOMI
- [ok] proxy-name: the proxy is named tomi Token
    {"call": "0x4385328cc4d643ca98dfea734360c0f596c83449", "fn": "name()(string)", "is": "tomi Token"}
    found: tomi Token
- [ok] proxy-supply: the proxy holds the token supply, so the live token is the proxy's
    {"call": "0x4385328cc4d643ca98dfea734360c0f596c83449", "fn": "totalSupply()(uint256)", "is": 6304745306862730861836918320917936950634918}
    found: 6304745306862730861836918320917936950634918
- [ok] live-impl-code: the proxy's current implementation is different code, 16,359 bytes
    {"code": "0x8af388839433f5360490ee5b877b154ba28a102d", "is": "contract", "bytes": 16359}
    found: contract, 16,359 bytes
- [ok] permit-fn: the deployed code has the permit function
    {"selector": "0x69184c880eabf596d976ed8ef6d51f25cc93bca0", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] bysig-fn: the deployed code has the delegateBySig function
    {"selector": "0x69184c880eabf596d976ed8ef6d51f25cc93bca0", "fn": "delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xc3cda520 present
- [ok] approve-fn: the deployed code has a direct approve function
    {"selector": "0x69184c880eabf596d976ed8ef6d51f25cc93bca0", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] delegate-fn: the deployed code has a direct delegate function
    {"selector": "0x69184c880eabf596d976ed8ef6d51f25cc93bca0", "fn": "delegate(address)"}
    found: 0x5c19a95c present
- [ok] permit-recover: permit recovers the signer with the ECDSA helper
    {"source": "0x69184c880eabf596d976ed8ef6d51f25cc93bca0", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 71, "has": "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 71-71: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
- [ok] permit-check: permit requires the recovered address to equal the holder argument
    {"source": "0x69184c880eabf596d976ed8ef6d51f25cc93bca0", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 72, "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 72-72: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] ecrecover: the ECDSA helper calls the ecrecover precompile
    {"source": "0x69184c880eabf596d976ed8ef6d51f25cc93bca0", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "line": 139, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 139-139: address signer = ecrecover(hash, v, r, s);
- [ok] approve-direct: approve sets the caller's allowance directly, with no signature
    {"source": "0x69184c880eabf596d976ed8ef6d51f25cc93bca0", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol", "lines": [141, 143], "has": "function approve(address spender, uint256 amount) public virtual override returns (bool)"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol lines 141-143: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner = _msgSender();
- [ok] bysig-recover: delegateBySig recovers the signer with the ECDSA helper
    {"source": "0x69184c880eabf596d976ed8ef6d51f25cc93bca0", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol", "lines": [173, 189], "has": "address signer = ECDSAUpgradeable.recover("}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol lines 173-189: function delegateBySig( address delegatee, uint256 nonce, uint256 expiry, uint8 v, bytes32 r, bytes32 s ) public virtual
- [ok] bysig-acts: delegateBySig delegates the recovered signer's votes
    {"source": "0x69184c880eabf596d976ed8ef6d51f25cc93bca0", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol", "line": 189, "has": "_delegate(signer, delegatee);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol lines 189-189: _delegate(signer, delegatee);
- [ok] delegate-direct: delegate delegates the caller's own votes directly, with no signature
    {"source": "0x69184c880eabf596d976ed8ef6d51f25cc93bca0", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol", "lines": [166, 167], "has": "function delegate(address delegatee) public virtual override {"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol lines 166-167: function delegate(address delegatee) public virtual override { _delegate(_msgSender(), delegatee);
