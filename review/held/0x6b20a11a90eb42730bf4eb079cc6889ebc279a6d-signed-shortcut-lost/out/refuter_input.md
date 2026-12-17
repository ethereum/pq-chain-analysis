# The author proposes: not-affected

0x6b20a11a90eb42730bf4eb079cc6889ebc279a6d is upgradeable implementation code and is not used on its own. It is not a proxy: its EIP-1967 implementation slot is empty. No proxy points at it at the block (the study's runs table records proxies_here 0, run_by_proxy 0, run_by_delegate 0 and run_by_7702 0); its own total supply is 0, it holds no ETH, and its transaction count is 1, the deployment. Its one-time setup is disabled at this address: the constructor calls _disableInitializers(), the OpenZeppelin 5 Initializable version slot holds its highest value (type(uint64).max), and initialize() reverts with InvalidInitialization (0xf92ee8a9), so no token, holder or balance exists here and the permit and delegateBySig signed shortcuts in this code have nothing to move. The study's runs table records one other direct deployment of this code (copies_direct 1, copies_same_deployer 0), not named in the tables; it is a separate address, and each copy in use needs its own row.

# The author's checks, as run

- [ok] code-at-address: the address holds the verified Token_v4 implementation code, 15,116 bytes
    {"code": "0x6b20a11a90eb42730bf4eb079cc6889ebc279a6d", "is": "contract", "bytes": 15116}
    found: contract, 15,116 bytes
- [ok] not-a-proxy: the EIP-1967 implementation slot is empty: this address is not a proxy
    {"storage": "0x6b20a11a90eb42730bf4eb079cc6889ebc279a6d", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] constructor-disables: the constructor disables the initializers at deployment
    {"source": "0x6b20a11a90eb42730bf4eb079cc6889ebc279a6d", "file": "contracts/Token_v4.sol", "lines": [30, 32], "has": "constructor() { _disableInitializers(); }"}
    found: contracts/Token_v4.sol lines 30-32: constructor() { _disableInitializers(); }
- [ok] initializer-declared: the one-time setup is the initializer function initialize
    {"source": "0x6b20a11a90eb42730bf4eb079cc6889ebc279a6d", "file": "contracts/Token_v4.sol", "lines": [34, 39], "has": ") initializer public {"}
    found: contracts/Token_v4.sol lines 34-39: function initialize( string memory name, string memory symbol, uint256 initialSupply, address _treasury ) initializer pu
- [ok] lock-slot-declared: OpenZeppelin 5 Initializable keeps its version in this namespaced slot
    {"source": "0x6b20a11a90eb42730bf4eb079cc6889ebc279a6d", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 77, "has": "INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 77-77: bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;
- [ok] lock-slot: the Initializable version slot holds its highest value (type(uint64).max): the initializers are disabled at this address
    {"storage": "0x6b20a11a90eb42730bf4eb079cc6889ebc279a6d", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x000000000000000000000000000000000000000000000000ffffffffffffffff"}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] initialize-reverts: initialize() reverts with InvalidInitialization (0xf92ee8a9): the one-time setup cannot run at this address
    {"call": "0x6b20a11a90eb42730bf4eb079cc6889ebc279a6d", "fn": "initialize(string,string,uint256,address)", "args": ["X", "X", 0, "0x0000000000000000000000000000000000000001"], "from": "0x0000000000000000000000000000000000000002", "reverts_with": "0xf92ee8a9"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xf92ee8a9'})
- [ok] upgrade-reverts: a direct call to upgradeToAndCall reverts with UUPSUnauthorizedCallContext (0xe07c8dba): upgrades run only through a proxy
    {"call": "0x6b20a11a90eb42730bf4eb079cc6889ebc279a6d", "fn": "upgradeToAndCall(address,bytes)", "args": ["0x0000000000000000000000000000000000000001", "0x"], "reverts_with": "0xe07c8dba"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xe07c8dba'})
- [ok] no-supply: the address's own total supply is 0: no token or holder balance exists here
    {"call": "0x6b20a11a90eb42730bf4eb079cc6889ebc279a6d", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] no-eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x6b20a11a90eb42730bf4eb079cc6889ebc279a6d"], "is": 0}
    found: 0
- [ok] deployment-nonce: its transaction count is 1, the deployment: it never sent a transaction
    {"nonce": "0x6b20a11a90eb42730bf4eb079cc6889ebc279a6d", "is": 1}
    found: 1
- [ok] permit-source: permit recovers the holder's signature with ECDSA
    {"source": "0x6b20a11a90eb42730bf4eb079cc6889ebc279a6d", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "lines": [49, 66], "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 49-66: function permit( address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s ) public
- [ok] delegate-by-sig-source: delegateBySig recovers the delegator's signature with ECDSA
    {"source": "0x6b20a11a90eb42730bf4eb079cc6889ebc279a6d", "file": "@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol", "lines": [166, 177], "has": "address signer = ECDSA.recover("}
    found: @openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol lines 166-177: function delegateBySig( address delegatee, uint256 nonce, uint256 expiry, uint8 v, bytes32 r, bytes32 s ) public virtual
