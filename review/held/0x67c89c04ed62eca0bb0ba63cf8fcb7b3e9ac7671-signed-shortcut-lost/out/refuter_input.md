# The author proposes: not-affected

0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671 is the Token contract's implementation code, not used on its own: it is not a proxy, no address runs its code at the block (the study's tables list no proxy, clone, delegated account or other copy), its token state is empty (no name, total supply 0), its ETH balance is 0, and its transaction count is 1, the deployment. Its one-time setup is disabled at this address: the constructor calls _disableInitializers(), the version byte at storage slot 0 is at its maximum, and initialize reverts with "Initializable: contract is already initialized", so no token or holder can exist here. The code's signed paths are permit's ECDSA recovery and delegateBySig beside direct approve and delegate; with no supply and no holders here, no holder loses a signed shortcut at this address.

# The author's checks, as run

- [ok] code-at-address: this address holds the 24,571-byte Token code
    {"code": "0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671", "is": "contract", "bytes": 24571}
    found: contract, 24,571 bytes
- [ok] setup-slot: storage slot 0 holds 255: the version byte is at its maximum
    {"storage": "0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671", "slot": "0x0000000000000000000000000000000000000000000000000000000000000000", "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] setup-disabled: the constructor disables the initializers at deployment
    {"source": "0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671", "file": "contracts/Token.sol", "line": 119, "has": "_disableInitializers();"}
    found: contracts/Token.sol lines 119-119: _disableInitializers();
- [ok] setup-max: _disableInitializers sets the version byte to its maximum
    {"source": "0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "lines": [144, 149], "has": "_initialized = type(uint8).max;"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 144-149: function _disableInitializers() internal virtual { require(!_initializing, "Initializable: contract is initializing"); i
- [ok] setup-modifier: the initializer modifier reverts once the version byte is at least 1
    {"source": "0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "lines": [83, 88], "has": "\"Initializable: contract is already initialized\""}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 83-88: modifier initializer() { bool isTopLevelCall = !_initializing; require( (isTopLevelCall && _initialized < 1) || (!Addres
- [ok] initializer: the token is set up through initialize()
    {"source": "0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671", "file": "contracts/Token.sol", "lines": [129, 134], "has": "function initialize("}
    found: contracts/Token.sol lines 129-134: function initialize( IService service_, address pool_, TokenInfo memory info, address primaryTGE_ ) external initializer
- [ok] setup-reverts: initialize reverts: the setup cannot run at this address
    {"call": "0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671", "fn": "initialize(address,address,(uint8,string,string,string,uint256,uint8),address)", "args": ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000001", [1, "X", "X", "", 0, 18], "0x0000000000000000000000000000000000000001"], "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] no-supply: no token supply exists at this address
    {"call": "0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] no-name: this address has no token name: its token state is empty
    {"call": "0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671", "fn": "name()(string)", "is": ""}
    found: 
- [ok] nonce: its transaction count is 1, the deployment
    {"nonce": "0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671", "is": 1}
    found: 1
- [ok] eth-zero: its ETH balance is 0
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671"], "is": 0}
    found: 0
- [ok] permit-recover: permit recovers the signer with ECDSA
    {"source": "0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol", "line": 71, "has": "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol lines 71-71: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
- [ok] permit-check: permit requires the recovered address to equal the owner argument
    {"source": "0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol", "line": 72, "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol lines 72-72: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] ecrecover: the recovery calls the ecrecover precompile
    {"source": "0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "line": 152, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 152-152: address signer = ecrecover(hash, v, r, s);
- [ok] approve-direct: a direct approve sits beside permit
    {"source": "0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol", "line": 141, "has": "function approve(address spender, uint256 amount) public virtual override returns (bool) {"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol lines 141-141: function approve(address spender, uint256 amount) public virtual override returns (bool) {
- [ok] delegate-by-sig: delegateBySig authorises a delegation with an ECDSA signature
    {"source": "0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol", "lines": [152, 166], "has": "function delegateBySig("}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol lines 152-166: function delegateBySig( address delegatee, uint256 nonce, uint256 expiry, uint8 v, bytes32 r, bytes32 s ) public virtual
- [ok] delegate-direct: a direct delegate sits beside delegateBySig
    {"source": "0x67c89c04ed62eca0bb0ba63cf8fcb7b3e9ac7671", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol", "line": 145, "has": "function delegate(address delegatee) public virtual override {"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol lines 145-145: function delegate(address delegatee) public virtual override {
