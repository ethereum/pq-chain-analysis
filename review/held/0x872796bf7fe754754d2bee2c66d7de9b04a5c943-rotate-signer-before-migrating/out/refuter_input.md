# The author proposes: not-affected

Not affected at this address: it is a bare ForeignAMB implementation contract that was never initialized on its own. At block 26,438,999 isInitialized() is false, owner() and validatorContract() are the zero address, and sourceChainId() and destinationChainId() are 0. The signature check is reached through executeSignatures (ForeignAMB.sol lines 1484-1485), which calls the recovery loop at line 136; it reverts here because validatorContract() is zero, so no signature recovery is reachable at this address. The ForeignAMB proxy 0x4C36d2919e407f0Cc2Ee3c993ccF8ac26d9CE64e (getBridgeMode 0x2544fbb9) runs another implementation, 0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316 (slot 8 and implementation()), not this address; this address was its implementation at block 12,000,000 and is retired. The study's runs table lists no proxy, clone or copy running this code at the block. Anyone can still call initialize() on this bare implementation (its onlyRelevantSender guard passes because the self-call to upgradeabilityOwner() fails), but that would only set up a new, empty bridge at this address with a validator contract and owner chosen by the caller. It holds 0 ETH and no priced tokens.

# The author's checks, as run

- [ok] code: the address holds the 10,453-byte ForeignAMB contract code
    {"code": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "is": "contract", "bytes": 10453}
    found: contract, 10,453 bytes
- [ok] init-false: the initializer flag is false: the contract was never initialized here
    {"call": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "fn": "isInitialized()(bool)", "is": false}
    found: False
- [ok] init-slot: the isInitialized storage slot is zero
    {"storage": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "slot": "0x078d888f9b66f3f8bfa10909e31f1e16240db73449f0500afdbbe3a70da457cc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] owner-zero: no owner is set
    {"call": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] val-zero: no validator contract is set
    {"call": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "fn": "validatorContract()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] val-slot: the stored validator contract slot is zero
    {"storage": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "slot": "0xab54f3fbbe62c59b7876a9bf9bd5e0c22dbae93f4d8ee0438f7ce62b198eb0e0", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] src-zero: the source chain id is 0
    {"call": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "fn": "sourceChainId()(uint256)", "is": 0}
    found: 0
- [ok] dst-zero: the destination chain id is 0
    {"call": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "fn": "destinationChainId()(uint256)", "is": 0}
    found: 0
- [ok] ecrecover-src: each validator signature is recovered with ecrecover
    {"source": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "file": "ForeignAMB.sol", "line": 136, "has": "address recoveredAddress = ecrecover(hash, v, r, s);"}
    found: ForeignAMB.sol lines 136-136: address recoveredAddress = ecrecover(hash, v, r, s);
- [ok] exec-src: executeSignatures is the external relay entry point and runs the signature check against validatorContract()
    {"source": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "file": "ForeignAMB.sol", "lines": [1484, 1485], "has": "function executeSignatures(bytes _data, bytes _signatures) external { Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);"}
    found: ForeignAMB.sol lines 1484-1485: function executeSignatures(bytes _data, bytes _signatures) external { Message.hasEnoughValidSignatures(_data, _signature
- [ok] val-src: validatorContract() reads the stored validator contract address
    {"source": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "file": "ForeignAMB.sol", "lines": [384, 385], "has": "function validatorContract() public view returns (IBridgeValidators) { return IBridgeValidators(addressStorage[VALIDATOR_CONTRACT]);"}
    found: ForeignAMB.sol lines 384-385: function validatorContract() public view returns (IBridgeValidators) { return IBridgeValidators(addressStorage[VALIDATOR
- [ok] exec-reverts: executeSignatures reverts at the block because validatorContract() is the zero address
    {"call": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "fn": "executeSignatures(bytes,bytes)", "args": ["0x", "0x"], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] proxy-mode: the mainnet ForeignAMB proxy answers the arbitrary-message-bridge mode
    {"call": "0x4C36d2919e407f0Cc2Ee3c993ccF8ac26d9CE64e", "fn": "getBridgeMode()(bytes4)", "is": "0x2544fbb9"}
    found: 0x2544fbb9
- [ok] our-mode: this implementation answers the same arbitrary-message-bridge mode
    {"call": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "fn": "getBridgeMode()(bytes4)", "is": "0x2544fbb9"}
    found: 0x2544fbb9
- [ok] proxy-impl: the proxy's implementation() answers 0x098f51bd..., not this address
    {"call": "0x4C36d2919e407f0Cc2Ee3c993ccF8ac26d9CE64e", "fn": "implementation()(address)", "is": "0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316"}
    found: 0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316
- [ok] proxy-slot: the proxy's implementation slot 8 holds 0x098f51bd... at the block
    {"storage": "0x4C36d2919e407f0Cc2Ee3c993ccF8ac26d9CE64e", "slot": "0x0000000000000000000000000000000000000000000000000000000000000008", "is": "0x000000000000000000000000098f51bdfb5d6d319dd4fdf06b64773d25bd1316"}
    found: 0x000000000000000000000000098f51bdfb5d6d319dd4fdf06b64773d25bd1316
- [ok] proxy-slot-12m: the proxy ran this implementation at block 12,000,000: this address is a retired implementation
    {"storage": "0x4C36d2919e407f0Cc2Ee3c993ccF8ac26d9CE64e", "slot": "0x0000000000000000000000000000000000000000000000000000000000000008", "is": "0x000000000000000000000000872796bf7fe754754d2bee2c66d7de9b04a5c943", "at": 12000000}
    found: 0x000000000000000000000000872796bf7fe754754d2bee2c66d7de9b04a5c943
- [ok] new-ver: the proxy's current implementation is ForeignAMB version 6.2.0
    {"call": "0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316", "fn": "getBridgeInterfacesVersion()(uint64,uint64,uint64)", "is": [6, 2, 0]}
    found: 6, 2, 0
- [ok] our-ver: this address's code reports ForeignAMB version 5.5.0
    {"call": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "fn": "getBridgeInterfacesVersion()(uint64,uint64,uint64)", "is": [5, 5, 0]}
    found: 5, 5, 0
- [ok] init-src: initialize is the only function that sets the validator contract, and it requires the contract not to be initialized
    {"source": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "file": "ForeignAMB.sol", "lines": [917, 930], "has": "function initialize( uint256 _sourceChainId, uint256 _destinationChainId, address _validatorContract, uint256 _maxGasPerTx, uint256 _gasPrice, uint256 _requiredBlockConfirmations, address _owner ) external onlyRelevantSender returns (bool) { require(!isInitialized()); require(AddressUtils.isContract(_validatorContract)); _setChainIds(_sourceChainId, _destinationChainId); addressStorage[VALIDATOR_CONTRACT] = _validatorContract;"}
    found: ForeignAMB.sol lines 917-930: function initialize( uint256 _sourceChainId, uint256 _destinationChainId, address _validatorContract, uint256 _maxGasPer
- [ok] guard-src: initialize's onlyRelevantSender guard passes when the contract's self-call to upgradeabilityOwner() fails
    {"source": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "file": "ForeignAMB.sol", "line": 435, "has": "!address(this).call(abi.encodeWithSelector(UPGRADEABILITY_OWNER)) ||"}
    found: ForeignAMB.sol lines 435-435: !address(this).call(abi.encodeWithSelector(UPGRADEABILITY_OWNER)) || // covers usage without calling through storage pro
- [ok] no-upgrade-owner: this address has no upgradeabilityOwner() function, so the self-call in onlyRelevantSender fails
    {"call": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "fn": "upgradeabilityOwner()(address)", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] init-open: any caller can initialize this bare implementation at the block, which would only set up a new bridge with the caller's chosen validator contract and owner
    {"call": "0x872796bf7fe754754d2bee2c66d7de9b04a5c943", "fn": "initialize(uint256,uint256,address,uint256,uint256,uint256,address)(bool)", "args": [1, 2, "0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2", 100000, 1, 1, "0x000000000000000000000000000000000000bEEF"], "from": "0x000000000000000000000000000000000000dEaD", "is": true}
    found: True
- [ok] eth-bal: the address holds 0 ETH at the block
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x872796bf7fe754754d2bee2c66d7de9b04a5c943"], "is": 0}
    found: 0
