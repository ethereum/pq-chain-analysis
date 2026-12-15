# The author proposes: not-affected

This address is TreasuryManager implementation code that is not in use on its own. Its constructor ran the initializer, so initialize reverts here, and its manager, owner and pendingOwner are all the zero address. isValidSignature accepts a signature only when the recovered address equals manager, and the recovery reports an error instead of returning the zero address, so no signature here is accepted. setManager, transferOwnership and upgrades are owner-only, and the owner is zero; claimOwnership needs the pending owner, which is zero. No key here can be set again, so nothing breaks when any account moves to real code.

# The author's checks, as run

- [ok] manager-zero: the manager key is unset at this address
    {"call": "0x1eb506b0b73c12510ab6dbc6897e282c946c83c2", "fn": "manager()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] owner-zero: the owner is the zero address
    {"call": "0x1eb506b0b73c12510ab6dbc6897e282c946c83c2", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] pending-zero: no pending owner can claim ownership
    {"call": "0x1eb506b0b73c12510ab6dbc6897e282c946c83c2", "fn": "pendingOwner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] init-reverts: nobody can initialize this address any more
    {"call": "0x1eb506b0b73c12510ab6dbc6897e282c946c83c2", "fn": "initialize(address,address,uint32)()", "args": ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000001", 0], "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] ctor-init: the constructor uses the initializer, which locks initialize at the implementation
    {"source": "0x1eb506b0b73c12510ab6dbc6897e282c946c83c2", "file": "TreasuryManager.sol", "line": 69, "has": "EIP1271Wallet(_weth) initializer {"}
    found: TreasuryManager.sol lines 69-69: ) EIP1271Wallet(_weth) initializer {
- [ok] compare-manager: isValidSignature checks signatures against the stored manager
    {"source": "0x1eb506b0b73c12510ab6dbc6897e282c946c83c2", "file": "TreasuryManager.sol", "line": 182, "has": "return _isValidSignature(data, signature, manager);"}
    found: TreasuryManager.sol lines 182-182: return _isValidSignature(data, signature, manager);
- [ok] match: a signature counts only when recovery reports no error and the recovered address is the manager
    {"source": "0x1eb506b0b73c12510ab6dbc6897e282c946c83c2", "file": "EIP1271Wallet.sol", "line": 247, "has": "if (error == ECDSA.RecoverError.NoError && recovered == signer) {"}
    found: EIP1271Wallet.sol lines 247-247: if (error == ECDSA.RecoverError.NoError && recovered == signer) {
- [ok] zero-error: a recovery that yields the zero address is reported as an error
    {"source": "0x1eb506b0b73c12510ab6dbc6897e282c946c83c2", "file": "ECDSA.sol", "lines": [170, 171], "has": "return (address(0), RecoverError.InvalidSignature);"}
    found: ECDSA.sol lines 170-171: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
- [ok] set-manager: only the owner can set the manager
    {"source": "0x1eb506b0b73c12510ab6dbc6897e282c946c83c2", "file": "TreasuryManager.sol", "line": 130, "has": "function setManager(address newManager) external onlyOwner {"}
    found: TreasuryManager.sol lines 130-130: function setManager(address newManager) external onlyOwner {
- [ok] only-owner: owner-only functions require the caller to be the owner
    {"source": "0x1eb506b0b73c12510ab6dbc6897e282c946c83c2", "file": "BoringOwnable.sol", "line": 55, "has": "require(msg.sender == owner, \"Ownable: caller is not the owner\");"}
    found: BoringOwnable.sol lines 55-55: require(msg.sender == owner, "Ownable: caller is not the owner");
- [ok] claim: only the pending owner can claim ownership
    {"source": "0x1eb506b0b73c12510ab6dbc6897e282c946c83c2", "file": "BoringOwnable.sol", "line": 45, "has": "require(msg.sender == _pendingOwner, \"Ownable: caller != pending owner\");"}
    found: BoringOwnable.sol lines 45-45: require(msg.sender == _pendingOwner, "Ownable: caller != pending owner");
- [ok] upgrade-owner: upgrades are authorised by the owner only
    {"source": "0x1eb506b0b73c12510ab6dbc6897e282c946c83c2", "file": "TreasuryManager.sol", "lines": [190, 192], "has": "internal override onlyOwner {}"}
    found: TreasuryManager.sol lines 190-192: function _authorizeUpgrade( address /* newImplementation */ ) internal override onlyOwner {}
- [ok] only-proxy: the upgrade functions refuse a direct call to the implementation
    {"source": "0x1eb506b0b73c12510ab6dbc6897e282c946c83c2", "file": "UUPSUpgradeable.sol", "lines": [32, 34], "has": "require(address(this) != __self, \"Function must be called through delegatecall\");"}
    found: UUPSUpgradeable.sol lines 32-34: modifier onlyProxy() { require(address(this) != __self, "Function must be called through delegatecall"); require(_getImp
- [ok] proxy-impl: the TreasuryManager proxy runs another implementation at the block
    {"storage": "0x53144559c0d4a3304e2dd9dafbd685247429216d", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000e801b59eb9f6dddd58f35772afdd89e499ec5b0a"}
    found: 0x000000000000000000000000e801b59eb9f6dddd58f35772afdd89e499ec5b0a
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1eb506b0b73c12510ab6dbc6897e282c946c83c2"], "is": 0}
    found: 0
