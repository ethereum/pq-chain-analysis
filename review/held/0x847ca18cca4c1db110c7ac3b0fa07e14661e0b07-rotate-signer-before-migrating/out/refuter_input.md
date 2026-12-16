# The author proposes: not-affected

This address is the Dharma smart wallet version 9 implementation contract, not a wallet in use. Its stored user signing key (storage slot 0) is unset and its action nonce (slot 1) is 0, so no signed action has ever been accepted here. The initializer that sets a key reverts now that the address has code, so the address cannot be set up again; apart from actions validated by the code's signature checks, only the account recovery manager's recover can set a key, and a key set there would at most start an empty wallet at this address. The Dharma upgrade beacon 0x000000000026750c571ce882b17016557279adaa names version 17 (0xe8ae73226ec718b63dc30f41533a025ec07d8047), not this code, and the study's run table lists no proxy, delegatecall, clone or EIP-7702 account running it and no other copy. It holds no ETH and none of Dai, USDC, Sai, cSAI, cDAI, cUSDC, dDai or dUSDC, the tokens the code handles.

# The author's checks, as run

- [ok] contract: the address holds the 24,189-byte verified contract code
    {"code": "0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07", "is": "contract", "bytes": 24189}
    found: contract, 24,189 bytes
- [ok] source-name: the verified source declares the contract DharmaSmartWalletImplementationV9
    {"source": "0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07", "file": "DharmaSmartWalletImplementationV9.sol", "line": 428, "has": "contract DharmaSmartWalletImplementationV9 is"}
    found: DharmaSmartWalletImplementationV9.sol lines 428-428: contract DharmaSmartWalletImplementationV9 is
- [ok] version: the code reports smart wallet version 9
    {"call": "0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07", "fn": "getVersion()(uint256)", "is": 9}
    found: 9
- [ok] key-zero: the stored user signing key in slot 0 is unset
    {"storage": "0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07", "slot": "0x0", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] key-decl: the user signing key is the state variable in storage slot 0
    {"source": "0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07", "file": "DharmaSmartWalletImplementationV9.sol", "line": 440, "has": "The user signing key associated with this account is in storage slot 0"}
    found: DharmaSmartWalletImplementationV9.sol lines 440-440: // The user signing key associated with this account is in storage slot 0.
- [ok] nonce-zero: the action nonce in slot 1 is 0: no signed action has ever been accepted here
    {"storage": "0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07", "slot": "0x1", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] nonce-decl: the action nonce is the state variable in storage slot 1
    {"source": "0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07", "file": "DharmaSmartWalletImplementationV9.sol", "line": 444, "has": "The nonce associated with this account is in storage slot 1"}
    found: DharmaSmartWalletImplementationV9.sol lines 444-444: // The nonce associated with this account is in storage slot 1. Every time a
- [ok] init-reverts: initialize reverts now that the address has code, so it can never set a key here
    {"call": "0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07", "fn": "initialize(address)", "args": ["0x1111111111111111111111111111111111111111"], "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x', 'code': 3})
- [ok] init-guard: initialize is only callable during contract creation
    {"source": "0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07", "file": "DharmaSmartWalletImplementationV9.sol", "line": 554, "has": "assembly { if extcodesize(address) { revert(0, 0) } }"}
    found: DharmaSmartWalletImplementationV9.sol lines 554-554: assembly { if extcodesize(address) { revert(0, 0) } }
- [ok] recover-guard: only the account recovery manager can call recover
    {"source": "0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07", "file": "DharmaSmartWalletImplementationV9.sol", "lines": [1343, 1347], "has": "if (msg.sender != _ACCOUNT_RECOVERY_MANAGER)"}
    found: DharmaSmartWalletImplementationV9.sol lines 1343-1347: function recover(address newUserSigningKey) external { // Only the Account Recovery Manager contract may call this funct
- [ok] recover-sets-key: recover sets a new user signing key
    {"source": "0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07", "file": "DharmaSmartWalletImplementationV9.sol", "line": 1353, "has": "_setUserSigningKey(newUserSigningKey);"}
    found: DharmaSmartWalletImplementationV9.sol lines 1353-1353: _setUserSigningKey(newUserSigningKey);
- [ok] recover-reverts: recover reverts for any caller other than the account recovery manager
    {"call": "0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07", "fn": "recover(address)", "args": ["0x1111111111111111111111111111111111111111"], "from": "0x2222222222222222222222222222222222222222", "reverts_with": "Only the account recovery manager may call this function."}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Only the account recovery manager may call this function.', 'data': '0x08c379a0000000000000000000000000000)
- [ok] manager-const: the account recovery manager is the hard-coded address 0x0000000000DfEd903aD76996FC07BF89C0127B1E
    {"source": "0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07", "file": "DharmaSmartWalletImplementationV9.sol", "lines": [468, 470], "has": "0x0000000000DfEd903aD76996FC07BF89C0127B1E"}
    found: DharmaSmartWalletImplementationV9.sol lines 468-470: address internal constant _ACCOUNT_RECOVERY_MANAGER = address( 0x0000000000DfEd903aD76996FC07BF89C0127B1E );
- [ok] beacon-name: the beacon's code names it DharmaUpgradeBeacon
    {"bytecode": "0x000000000026750c571ce882b17016557279adaa", "has": "446861726d6155706772616465426561636f6e"}
    found: present in 110 bytes
- [ok] beacon-slot: the Dharma upgrade beacon's slot 0 names implementation 0xe8ae73226ec718b63dc30f41533a025ec07d8047 at the block, not this address
    {"storage": "0x000000000026750c571ce882b17016557279adaa", "slot": "0x0", "is": "0x000000000000000000000000e8ae73226ec718b63dc30f41533a025ec07d8047"}
    found: 0x000000000000000000000000e8ae73226ec718b63dc30f41533a025ec07d8047
- [ok] beacon-version: the implementation the beacon names reports version 17, not this version 9 code
    {"call": "0xe8ae73226ec718b63dc30f41533a025ec07d8047", "fn": "getVersion()(uint256)", "is": 17}
    found: 17
- [ok] eth-zero: the address holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07"], "is": "0"}
    found: 0
- [ok] dai-zero: the address holds no Dai
    {"call": "0x6B175474E89094C44Da98b954EedeAC495271d0F", "fn": "balanceOf(address)(uint256)", "args": ["0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07"], "is": "0"}
    found: 0
- [ok] usdc-zero: the address holds no USDC
    {"call": "0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48", "fn": "balanceOf(address)(uint256)", "args": ["0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07"], "is": "0"}
    found: 0
- [ok] sai-zero: the address holds no Sai
    {"call": "0x89d24A6b4CcB1B6fAA2625fE562bDD9a23260359", "fn": "balanceOf(address)(uint256)", "args": ["0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07"], "is": "0"}
    found: 0
- [ok] csai-zero: the address holds no cSAI
    {"call": "0xF5DCe57282A584D2746FaF1593d3121Fcac444dC", "fn": "balanceOf(address)(uint256)", "args": ["0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07"], "is": "0"}
    found: 0
- [ok] cdai-zero: the address holds no cDAI
    {"call": "0x5d3a536E4D6DbD6114cc1Ead35777bAB948E3643", "fn": "balanceOf(address)(uint256)", "args": ["0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07"], "is": "0"}
    found: 0
- [ok] cusdc-zero: the address holds no cUSDC
    {"call": "0x39AA39c021dfbaE8faC545936693aC917d5E7563", "fn": "balanceOf(address)(uint256)", "args": ["0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07"], "is": "0"}
    found: 0
- [ok] ddai-zero: the address holds no dDai
    {"call": "0x00000000001876eB1444c986fD502e618c587430", "fn": "balanceOf(address)(uint256)", "args": ["0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07"], "is": "0"}
    found: 0
- [ok] dusdc-zero: the address holds no dUSDC
    {"call": "0x00000000008943c65cAf789FFFCF953bE156f6f8", "fn": "balanceOf(address)(uint256)", "args": ["0x847ca18cca4c1db110c7ac3b0fa07e14661e0b07"], "is": "0"}
    found: 0
