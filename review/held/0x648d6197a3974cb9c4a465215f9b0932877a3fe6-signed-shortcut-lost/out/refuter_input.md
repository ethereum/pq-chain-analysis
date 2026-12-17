# The author proposes: not-affected

0x648d6197a3974cb9c4a465215f9b0932877a3fe6 is upgradeable implementation code, not used on its own: it is not a proxy, no address runs its code at the block (the study's scan lists no proxy, clone, delegated account or other copy), its token state is empty (no name, total supply 0), its ETH balance is 0, and its transaction count is 1, the deployment. Its one-time setup is disabled at this address: the constructor disables the initializers, the Initializable slot reads its highest version, and initialize() reverts with InvalidInitialization, so no token or holder can exist here. The code's signed path is permit's ECDSA recovery beside the direct approve; with no supply and no holders here, no holder loses a signed shortcut at this address.

# The author's checks, as run

- [ok] code-at-address: this address holds the 9,624-byte USDTzController code
    {"code": "0x648d6197a3974cb9c4a465215f9b0932877a3fe6", "is": "contract", "bytes": 9624}
    found: contract, 9,624 bytes
- [ok] setup-slot: the Initializable slot reads its highest version: the one-time setup is disabled at this address
    {"storage": "0x648d6197a3974cb9c4a465215f9b0932877a3fe6", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 18446744073709551615}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] setup-slot-source: Initializable keeps its version in that slot
    {"source": "0x648d6197a3974cb9c4a465215f9b0932877a3fe6", "file": "USDTzController.sol", "line": 824, "has": "bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;"}
    found: USDTzController.sol lines 824-824: bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;
- [ok] setup-disabled: the constructor disables the initializers
    {"source": "0x648d6197a3974cb9c4a465215f9b0932877a3fe6", "file": "USDTzController.sol", "line": 1331, "has": "_disableInitializers();"}
    found: USDTzController.sol lines 1331-1331: _disableInitializers();
- [ok] initializer: the code is set up through initialize()
    {"source": "0x648d6197a3974cb9c4a465215f9b0932877a3fe6", "file": "USDTzController.sol", "line": 1334, "has": "function initialize() public initializer {"}
    found: USDTzController.sol lines 1334-1334: function initialize() public initializer {
- [ok] setup-reverts: initialize() reverts with InvalidInitialization (0xf92ee8a9): the setup cannot run at this address
    {"call": "0x648d6197a3974cb9c4a465215f9b0932877a3fe6", "fn": "initialize()", "reverts_with": "0xf92ee8a9"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xf92ee8a9'})
- [ok] no-supply: no token exists at this address
    {"call": "0x648d6197a3974cb9c4a465215f9b0932877a3fe6", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] no-name: this address has no token name: its token state is empty
    {"call": "0x648d6197a3974cb9c4a465215f9b0932877a3fe6", "fn": "name()(string)", "is": ""}
    found: 
- [ok] nonce: its transaction count is 1, the deployment: nothing has been sent from it
    {"nonce": "0x648d6197a3974cb9c4a465215f9b0932877a3fe6", "is": 1}
    found: 1
- [ok] eth-zero: its ETH balance is 0
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x648d6197a3974cb9c4a465215f9b0932877a3fe6"], "is": 0}
    found: 0
- [ok] permit-recover: the signed path is permit's recovery of the signer
    {"source": "0x648d6197a3974cb9c4a465215f9b0932877a3fe6", "file": "USDTzController.sol", "line": 1157, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: USDTzController.sol lines 1157-1157: address signer = ECDSA.recover(hash, v, r, s);
- [ok] permit-check: permit requires the recovered address to equal the owner argument
    {"source": "0x648d6197a3974cb9c4a465215f9b0932877a3fe6", "file": "USDTzController.sol", "line": 1158, "has": "if (signer != owner) revert ERC2612InvalidSigner(signer, owner);"}
    found: USDTzController.sol lines 1158-1158: if (signer != owner) revert ERC2612InvalidSigner(signer, owner);
- [ok] ecrecover: the recovery calls the ecrecover precompile
    {"source": "0x648d6197a3974cb9c4a465215f9b0932877a3fe6", "file": "USDTzController.sol", "line": 78, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: USDTzController.sol lines 78-78: address signer = ecrecover(hash, v, r, s);
- [ok] approve-direct: a direct approve sits beside permit
    {"source": "0x648d6197a3974cb9c4a465215f9b0932877a3fe6", "file": "USDTzController.sol", "line": 969, "has": "function approve(address spender, uint256 value) public virtual returns (bool) {"}
    found: USDTzController.sol lines 969-969: function approve(address spender, uint256 value) public virtual returns (bool) {
