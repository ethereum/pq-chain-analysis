# The author proposes: not-affected

This address is a TreasuryManager implementation that was never set up for use: its constructor carries the one-time initializer, so initialize() reverts; owner() and manager() are the zero address; setManager reverts for any transaction sender; pendingOwner is zero; and upgradeTo reverts because this address is not a proxy. isValidSignature compares the recovered ECDSA address with the stored manager, which is zero, and ECDSA.tryRecover never treats the zero address as a valid recovery, so no signature can be accepted here. There is no signer key at this address to rotate.

# The author's checks, as run

- [ok] owner-zero: owner() at the block is the zero address, so no owner exists to call owner-only functions
    {"call": "0x8d304f6bdd3ae19525b926850598cddec484b51a", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] manager-zero: the stored manager, the signer isValidSignature compares with, is the zero address
    {"call": "0x8d304f6bdd3ae19525b926850598cddec484b51a", "fn": "manager()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] pending-zero: pendingOwner is the zero address, so claimOwnership cannot be called
    {"call": "0x8d304f6bdd3ae19525b926850598cddec484b51a", "fn": "pendingOwner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] init-reverts: initialize reverts as already initialized, so owner and manager cannot be set
    {"call": "0x8d304f6bdd3ae19525b926850598cddec484b51a", "fn": "initialize(address,address,uint32)", "args": ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", 0], "from": "0x0000000000000000000000000000000000000003", "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002e49)
- [ok] setmanager-reverts: setManager reverts for a caller other than the zero owner
    {"call": "0x8d304f6bdd3ae19525b926850598cddec484b51a", "fn": "setManager(address)", "args": ["0x0000000000000000000000000000000000000002"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] upgrade-reverts: upgradeTo reverts because this address is not a proxy
    {"call": "0x8d304f6bdd3ae19525b926850598cddec484b51a", "fn": "upgradeTo(address)", "args": ["0x0000000000000000000000000000000000000002"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "Function must be called through delegatecall"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Function must be called through delegatecall', 'data': '0x08c379a00000000000000000000000000000000000000000)
- [ok] impl-slot-zero: the EIP-1967 implementation slot is empty, so the address is not a proxy
    {"storage": "0x8d304f6bdd3ae19525b926850598cddec484b51a", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] code-bytes: the address holds the 16,472-byte TreasuryManager contract code
    {"code": "0x8d304f6bdd3ae19525b926850598cddec484b51a", "is": "contract", "bytes": 16472}
    found: contract, 16,472 bytes
- [ok] source-manager: isValidSignature checks signatures against the stored manager
    {"source": "0x8d304f6bdd3ae19525b926850598cddec484b51a", "file": "TreasuryManager.sol", "line": 294, "has": "return _isValidSignature(data, signature, manager);"}
    found: TreasuryManager.sol lines 294-294: return _isValidSignature(data, signature, manager);
- [ok] source-compare: only an ECDSA recovery equal to the manager returns the magic value
    {"source": "0x8d304f6bdd3ae19525b926850598cddec484b51a", "file": "EIP1271Wallet.sol", "lines": [237, 251], "has": "error == ECDSA.RecoverError.NoError && recovered == signer"}
    found: EIP1271Wallet.sol lines 237-251: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover( keccak256( abi.encodePacked( "\x19Ethereum Signed Mess
- [ok] source-ecdsa-zero: a recovery of the zero address is an error, so a zero manager can never match
    {"source": "0x8d304f6bdd3ae19525b926850598cddec484b51a", "file": "ECDSA.sol", "lines": [169, 174], "has": "if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }"}
    found: ECDSA.sol lines 169-174: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] source-setmanager: setManager, the writer of manager, is restricted to the owner
    {"source": "0x8d304f6bdd3ae19525b926850598cddec484b51a", "file": "TreasuryManager.sol", "lines": [158, 161], "has": "function setManager(address newManager) external onlyOwner"}
    found: TreasuryManager.sol lines 158-161: function setManager(address newManager) external onlyOwner { emit ManagementTransferred(manager, newManager); manager = 
- [ok] source-onlyowner: owner-only functions require the caller to equal the zero owner
    {"source": "0x8d304f6bdd3ae19525b926850598cddec484b51a", "file": "BoringOwnable.sol", "lines": [54, 57], "has": "require(msg.sender == owner, \"Ownable: caller is not the owner\")"}
    found: BoringOwnable.sol lines 54-57: modifier onlyOwner() { require(msg.sender == owner, "Ownable: caller is not the owner"); _; }
- [ok] source-claim: claimOwnership requires the caller to equal the zero pendingOwner
    {"source": "0x8d304f6bdd3ae19525b926850598cddec484b51a", "file": "BoringOwnable.sol", "lines": [41, 51], "has": "require(msg.sender == _pendingOwner, \"Ownable: caller != pending owner\")"}
    found: BoringOwnable.sol lines 41-51: function claimOwnership() external { address _pendingOwner = pendingOwner; // Checks require(msg.sender == _pendingOwner
- [ok] source-upgrade: upgradeTo only runs through a delegatecall from a proxy
    {"source": "0x8d304f6bdd3ae19525b926850598cddec484b51a", "file": "UUPSUpgradeable.sol", "lines": [32, 36], "has": "require(address(this) != __self, \"Function must be called through delegatecall\")"}
    found: UUPSUpgradeable.sol lines 32-36: modifier onlyProxy() { require(address(this) != __self, "Function must be called through delegatecall"); require(_getImp
- [ok] source-init-lock: the initializer modifier reverts once the initialized flag is set
    {"source": "0x8d304f6bdd3ae19525b926850598cddec484b51a", "file": "Initializable.sol", "lines": [49, 59], "has": "require(_initializing ? _isConstructor() : !_initialized, \"Initializable: contract is already initialized\")"}
    found: Initializable.sol lines 49-59: modifier initializer() { // If the contract is initializing we ignore whether _initialized is set in order to support mu
- [ok] source-ctor-init: the constructor carries the one-time initializer modifier
    {"source": "0x8d304f6bdd3ae19525b926850598cddec484b51a", "file": "TreasuryManager.sol", "line": 83, "has": ") EIP1271Wallet(_weth) initializer {"}
    found: TreasuryManager.sol lines 83-83: ) EIP1271Wallet(_weth) initializer {
