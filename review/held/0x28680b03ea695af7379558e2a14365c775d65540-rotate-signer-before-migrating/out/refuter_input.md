# The author proposes: not-affected

This address is the verified DharmaSmartWalletImplementationV14Staging logic contract, not a wallet. Its initializer can only run while the contract is being constructed, so at this address it reverts. The user signing key in slot 0 is zero and the action nonce in slot 1 is zero; setting the key rejects zero, so no key was ever set here. The upgrade beacon this code reads selects a different implementation, 0x5eE0f1936519CD300bC3fC1B808DA5f8527aDE1D (version 1015), and the beacon at 0x000000000026750c571ce882b17016557279adaa that the version 17 implementation 0xe8ae73226ec718b63dc30f41533a025ec07d8047 reads names that version 17 implementation; this version 1014 implementation is not selected by either beacon. It holds no ETH, Dai or USDC (getBalances returns zero for all six balances). The Dharma key or the recovery manager has a path to set a user key here, but that only makes an empty wallet of Dharma's own; an implementation never initialized or used on its own is not affected here.

# The author's checks, as run

- [ok] impl: the verified source names this contract the V14 staging implementation
    {"source": "0x28680b03ea695af7379558e2a14365c775d65540", "file": "DharmaSmartWalletImplementationV14Staging.sol", "line": 416, "has": "contract DharmaSmartWalletImplementationV14Staging is"}
    found: DharmaSmartWalletImplementationV14Staging.sol lines 416-416: contract DharmaSmartWalletImplementationV14Staging is
- [ok] init-fn: initialize is the initializer that sets the user signing key
    {"source": "0x28680b03ea695af7379558e2a14365c775d65540", "file": "DharmaSmartWalletImplementationV14Staging.sol", "line": 528, "has": "function initialize(address userSigningKey) external {"}
    found: DharmaSmartWalletImplementationV14Staging.sol lines 528-528: function initialize(address userSigningKey) external {
- [ok] init-guard: the initializer reverts once the address has contract code
    {"source": "0x28680b03ea695af7379558e2a14365c775d65540", "file": "DharmaSmartWalletImplementationV14Staging.sol", "line": 530, "has": "assembly { if extcodesize(address) { revert(0, 0) } }"}
    found: DharmaSmartWalletImplementationV14Staging.sol lines 530-530: assembly { if extcodesize(address) { revert(0, 0) } }
- [ok] init-reverts: initialize reverts at this address at the pinned block
    {"call": "0x28680b03ea695af7379558e2a14365c775d65540", "fn": "initialize(address)", "args": ["0x0000000000000000000000000000000000000001"], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] key-slot: storage slot 0, the user signing key, is zero
    {"storage": "0x28680b03ea695af7379558e2a14365c775d65540", "slot": 0, "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] key-nonzero: setting the user signing key rejects zero, so a zero slot means no key was ever set
    {"source": "0x28680b03ea695af7379558e2a14365c775d65540", "file": "DharmaSmartWalletImplementationV14Staging.sol", "lines": [1565, 1573], "has": "if (userSigningKey == address(0)) { revert(_revertReason(14)); }"}
    found: DharmaSmartWalletImplementationV14Staging.sol lines 1565-1573: function _setUserSigningKey(address userSigningKey) internal { // Ensure that a user signing key is set on this smart wa
- [ok] key-call: the wallet reports no user signing key
    {"call": "0x28680b03ea695af7379558e2a14365c775d65540", "fn": "getUserSigningKey()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] nonce-slot: storage slot 1, the action nonce, is zero
    {"storage": "0x28680b03ea695af7379558e2a14365c775d65540", "slot": 1, "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] nonce-inc: an accepted action increments the action nonce
    {"source": "0x28680b03ea695af7379558e2a14365c775d65540", "file": "DharmaSmartWalletImplementationV14Staging.sol", "line": 1796, "has": "_nonce++;"}
    found: DharmaSmartWalletImplementationV14Staging.sol lines 1796-1796: _nonce++;
- [ok] version: the implementation reports version 1014
    {"call": "0x28680b03ea695af7379558e2a14365c775d65540", "fn": "getVersion()(uint256)", "is": 1014}
    found: 1014
- [ok] beacon-src: getImplementation reads the upgrade beacon at 0x0000000000b45D6593312ac9fdE193F3D0633644
    {"source": "0x28680b03ea695af7379558e2a14365c775d65540", "file": "DharmaSmartWalletImplementationV14Staging.sol", "line": 1217, "has": "0x0000000000b45D6593312ac9fdE193F3D0633644"}
    found: DharmaSmartWalletImplementationV14Staging.sol lines 1217-1217: 0x0000000000b45D6593312ac9fdE193F3D0633644
- [ok] beacon-impl: the upgrade beacon this code reads selects implementation 0x5eE0f1936519CD300bC3fC1B808DA5f8527aDE1D, not this address
    {"call": "0x28680b03ea695af7379558e2a14365c775d65540", "fn": "getImplementation()(address)", "is": "0x5eE0f1936519CD300bC3fC1B808DA5f8527aDE1D"}
    found: 0x5ee0f1936519cd300bc3fc1b808da5f8527ade1d
- [ok] v15-version: the implementation the beacon selects reports version 1015
    {"call": "0x5eE0f1936519CD300bC3fC1B808DA5f8527aDE1D", "fn": "getVersion()(uint256)", "is": 1015}
    found: 1015
- [ok] main-beacon: the beacon at 0x000000000026750c571ce882b17016557279adaa names implementation 0xe8ae73226ec718b63dc30f41533a025ec07d8047, not this address
    {"storage": "0x000000000026750c571ce882b17016557279adaa", "slot": 0, "is": "0xe8ae73226ec718b63dc30f41533a025ec07d8047"}
    found: 0x000000000000000000000000e8ae73226ec718b63dc30f41533a025ec07d8047
- [ok] v17-version: the implementation the beacon names reports version 17
    {"call": "0xe8ae73226ec718b63dc30f41533a025ec07d8047", "fn": "getVersion()(uint256)", "is": 17}
    found: 17
- [ok] v17-beacon: the version 17 implementation's code contains the beacon address 0x000000000026750c571ce882b17016557279adaa
    {"bytecode": "0xe8ae73226ec718b63dc30f41533a025ec07d8047", "has": "26750c571ce882b17016557279adaa"}
    found: present in 16,022 bytes
- [ok] balances: the wallet holds no Dai, USDC, Ether or dToken underlying balance at the block
    {"call": "0x28680b03ea695af7379558e2a14365c775d65540", "fn": "getBalances()(uint256,uint256,uint256,uint256,uint256,uint256)", "is": [0, 0, 0, 0, 0, 0]}
    found: 0, 0, 0, 0, 0, 0
- [ok] setkey: setUserSigningKey can install a new user signing key after validating signatures
    {"source": "0x28680b03ea695af7379558e2a14365c775d65540", "file": "DharmaSmartWalletImplementationV14Staging.sol", "lines": [702, 714], "has": "function setUserSigningKey("}
    found: DharmaSmartWalletImplementationV14Staging.sol lines 702-714: function setUserSigningKey( address userSigningKey, uint256 minimumActionGas, bytes calldata userSignature, bytes callda
- [ok] recover-guard: recover can install a key only when called by the account recovery manager
    {"source": "0x28680b03ea695af7379558e2a14365c775d65540", "file": "DharmaSmartWalletImplementationV14Staging.sol", "line": 905, "has": "if (msg.sender != _ACCOUNT_RECOVERY_MANAGER) {"}
    found: DharmaSmartWalletImplementationV14Staging.sol lines 905-905: if (msg.sender != _ACCOUNT_RECOVERY_MANAGER) {
