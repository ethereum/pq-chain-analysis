# The author proposes: not-affected

Not affected at this address: this is an upgradeable implementation contract (CrossChainBridge_R1, in the project's bridge/contracts/upgrades/ folder, built on OpenZeppelin Initializable, OwnableUpgradeable, PausableUpgradeable and ReentrancyGuardUpgradeable), not a proxy or a standalone contract in use. It was never initialized at its own address: the initializer flag is unset, owner() is the zero address, getAllBridges() returns no bridge and paused() is false. The stored operator is zero and no bridge is registered, so withdraw reverts with 'CrossChainBridge: bridge not found' before it checks any signature; a signature cannot match a zero operator either (ECDSA recovery reverts on the zero address), and changeOperator is owner-only with a zero owner. The setup function initialize is still open: whoever calls it becomes owner and chooses the operator, starting a fresh empty bridge in this address's own storage, and this address holds 0 ETH. The study's runs table lists no proxy, copy, delegate or 7702 account running this code at the block, so it is implementation code never used on its own; like the retired CrossChainBridge_R1 implementation 0x868964b9 (of proxy 0xc437df90) and the Ankr CrossChainBridge implementation 0xd6d4fe09 (of proxy 0xe7ac5115), it is not affected here. checkSignature is a view helper that returns a recovered address and moves nothing.

# The author's checks, as run

- [ok] code-here: the address holds contract code of 11,348 bytes
    {"code": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "is": "contract", "bytes": 11348}
    found: contract, 11,348 bytes
- [ok] owner: owner() is the zero address at the block
    {"call": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] uninit: the initializer flag at slot 0 is unset: initialize has never run
    {"storage": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "slot": 0, "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init-open: initialize still succeeds from a caller: the setup is open
    {"call": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "fn": "initialize(address)()", "args": ["0x0000000000000000000000000000000000000001"], "from": "0x0000000000000000000000000000000000000002", "is": "0x"}
    found: 
- [ok] bridges-empty: getAllBridges() returns no bridge at the block
    {"call": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "fn": "getAllBridges()((uint8,uint8,address,address,uint256,uint256)[])", "is": []}
    found: ()
- [ok] paused: paused() is false at the block
    {"call": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] withdraw-reverts: withdraw reverts before the signature check because no bridge is registered
    {"call": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "fn": "withdraw(address,address,uint256,address,uint256,bytes32,bytes)", "args": ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", 2, "0x0000000000000000000000000000000000000003", 1, "0x0000000000000000000000000000000000000000000000000000000000000001", "0x"], "from": "0x0000000000000000000000000000000000000004", "reverts_with": "CrossChainBridge: bridge not found"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: CrossChainBridge: bridge not found', 'data': '0x08c379a000000000000000000000000000000000000000000000000000)
- [ok] operator-slot: the stored operator slot is zero at the block
    {"storage": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "slot": 201, "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] operator-read: the withdraw signature comparison loads storage slot 201
    {"bytecode": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "has": "60c954"}
    found: present in 11,348 bytes
- [ok] operator-decl: the contract stores one operator address
    {"source": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "file": "CrossChainBridge_R1.sol", "line": 123, "has": "address private _operator;"}
    found: /home/ubuntu/stkr/mainnet/stkr-smartcontract/bridge/contracts/upgrades/CrossChainBridge_R1.sol lines 123-123: address private _operator;
- [ok] recover-cmp: withdraw compares the recovered address with the stored operator
    {"source": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "file": "CrossChainBridge_R1.sol", "line": 319, "has": "require(ECDSAUpgradeable.recover(hash, signature) == _operator, \"CrossChainBridge: bad signature\");"}
    found: /home/ubuntu/stkr/mainnet/stkr-smartcontract/bridge/contracts/upgrades/CrossChainBridge_R1.sol lines 319-319: require(ECDSAUpgradeable.recover(hash, signature) == _operator, "CrossChainBridge: bad signature");
- [ok] ecdsa-zero: ECDSA recovery reverts when it recovers the zero address
    {"source": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "file": "ECDSAUpgradeable.sol", "line": 68, "has": "require(signer != address(0), \"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts-upgradeable/cryptography/ECDSAUpgradeable.sol lines 68-68: require(signer != address(0), "ECDSA: invalid signature");
- [ok] change-owner: changeOperator is owner-only
    {"source": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "file": "CrossChainBridge_R1.sol", "lines": [377, 379], "has": "function changeOperator(address operator) public onlyOwner"}
    found: /home/ubuntu/stkr/mainnet/stkr-smartcontract/bridge/contracts/upgrades/CrossChainBridge_R1.sol lines 377-379: function changeOperator(address operator) public onlyOwner { _operator = operator; }
- [ok] only-owner: onlyOwner requires the caller to equal owner()
    {"source": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "file": "OwnableUpgradeable.sol", "line": 49, "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: @openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol lines 49-49: require(owner() == _msgSender(), "Ownable: caller is not the owner");
- [ok] change-reverts: changeOperator reverts for a caller that is not the owner
    {"call": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "fn": "changeOperator(address)()", "args": ["0x0000000000000000000000000000000000000001"], "from": "0x0000000000000000000000000000000000000004", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] init-sets: initialize sets the operator once
    {"source": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "file": "CrossChainBridge_R1.sol", "lines": [130, 139], "has": "function initialize(address operator) public initializer"}
    found: /home/ubuntu/stkr/mainnet/stkr-smartcontract/bridge/contracts/upgrades/CrossChainBridge_R1.sol lines 130-139: function initialize(address operator) public initializer { __Pausable_init(); __ReentrancyGuard_init(); __Ownable_init()
- [ok] init-owner: the initializer makes its caller the owner
    {"source": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "file": "OwnableUpgradeable.sol", "line": 34, "has": "_owner = msgSender;"}
    found: @openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol lines 34-34: _owner = msgSender;
- [ok] resolve-reverts: bridge resolution reverts when no bridge is registered
    {"source": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "file": "CrossChainBridge_R1.sol", "line": 215, "has": "require(index > 0 && index < _bridges.length, \"CrossChainBridge: bridge not found\");"}
    found: /home/ubuntu/stkr/mainnet/stkr-smartcontract/bridge/contracts/upgrades/CrossChainBridge_R1.sol lines 215-215: require(index > 0 && index < _bridges.length, "CrossChainBridge: bridge not found");
- [ok] check-sig: checkSignature returns the recovered address without comparing it
    {"source": "0x8aeed0ce13064f6658ade6753b80af20f997d21d", "file": "CrossChainBridge_R1.sol", "line": 289, "has": "return ECDSAUpgradeable.recover(hash, signature);"}
    found: /home/ubuntu/stkr/mainnet/stkr-smartcontract/bridge/contracts/upgrades/CrossChainBridge_R1.sol lines 289-289: return ECDSAUpgradeable.recover(hash, signature);
- [ok] eth-bal: the address holds 0 ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x8aeed0ce13064f6658ade6753b80af20f997d21d"], "is": 0}
    found: 0
