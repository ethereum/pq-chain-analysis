# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Dormant LiquidityBondLockerV3 signer must rotate before taking real code

Contract: LiquidityBondLockerV3 0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17 · project energi-core
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17#code)

Why this severity: Dormant and uninitialized; a signer key set here fails if its account takes real code, and the owner can replace it.

What happens: Dormant and uninitialized: no owner, signer or bond is set, and it holds no ETH. Anyone can initialize to set a signer and become owner; setSigner is owner-only. The lock path checks ECDSA against the stored signer with no ERC-1271 path; an EIP-7702 delegation still works, real code does not.

What the team can do: Initialize with an owner and signer you control, then replace the signer with setSigner before its account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17#code) checks ECDSA against the stored signer with no ERC-1271 path.
- The [same source](https://etherscan.io/address/0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17#code) lets initialize set the signer and make the caller owner; setSigner is owner-only.
- At the block the [contract](https://etherscan.io/address/0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17#code) is uninitialized, holds no ETH, and its lock call reverts because bond 1 does not exist.

# Sentences of What happens

- what-1: Dormant and uninitialized: no owner, signer or bond is set, and it holds no ETH.  (checks: slot0, init-open, owner, signer, set-bond, eth, lock-call)
- what-2: Anyone can initialize to set a signer and become owner; setSigner is owner-only.  (checks: init-open, init-guard, init-src, init-ownable, owner-init, set-signer)
- what-3: The lock path checks ECDSA against the stored signer with no ERC-1271 path; an EIP-7702 delegation still works, real code does not.  (checks: req-signer, recover, compare, ecdsa-op, erc1271, erc1271-legacy)

# Other parts and their checks

- evidence-1: checks recover, compare, erc1271, erc1271-legacy
- evidence-2: checks init-src, init-ownable, owner-init, set-signer
- evidence-3: checks slot0, init-open, eth, lock-call
- justification: checks slot0, init-open, owner, signer, init-src, owner-init, set-signer, recover, compare, ecdsa-op
- action: checks init-open, init-guard, init-src, init-ownable, owner-init, set-signer
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "energi-core"}

# The author's checks, as run

- [ok] code: the address holds the 14,779-byte LiquidityBondLockerV3 code
    {"code": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "is": "contract", "bytes": 14779}
    found: contract, 14,779 bytes
- [ok] slot0: the initializer flag at slot 0 is zero: initialize has never run
    {"storage": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "slot": "0x0", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init-open: initialize still succeeds from any caller: the initializer is open at the block
    {"call": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "data": "0xcc2a9a5b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000006", "from": "0x0000000000000000000000000000000000000009", "is": "0x"}
    found: 0x
- [ok] owner: no owner is set
    {"call": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signer: no signer key is set
    {"call": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "fn": "signer()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] nonce: no signed lock has been accepted
    {"call": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "fn": "nonce()(uint256)", "is": 0}
    found: 0
- [ok] paused: the contract is not paused
    {"call": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] eth: the address holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17"], "is": 0}
    found: 0
- [ok] lock-call: the signed function reverts at bondExists because bond 1 does not exist
    {"call": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "fn": "lockPositionChild(uint256,uint256,uint256,bytes,bool,uint256)", "args": [1, 1, 1, "0x", false, 1], "reverts_with": "LiquidityBondLocker: Bond does not exist"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: LiquidityBondLocker: Bond does not exist', 'data': '0x08c379a000000000000000000000000000000000000000000000)
- [ok] set-bond: setBond, which writes a bond, is owner-only
    {"source": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "file": "contracts/LiquidityBondLockerV3.sol", "lines": [517, 534], "has": ") external onlyOwner {"}
    found: contracts/LiquidityBondLockerV3.sol lines 517-534: function setBond( uint256 _bondId, address _collection, address _token0, address _token1, uint256 _requiredAmount1, uint
- [ok] set-signer: only the owner can call setSigner to replace the signer
    {"source": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "file": "contracts/LiquidityBondLockerV3.sol", "line": 612, "has": "function setSigner(address _newSigner) external onlyOwner {"}
    found: contracts/LiquidityBondLockerV3.sol lines 612-612: function setSigner(address _newSigner) external onlyOwner {
- [ok] init-src: initialize sets the signer from its argument
    {"source": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "file": "contracts/LiquidityBondLockerV3.sol", "line": 183, "has": "signer = signer_;"}
    found: contracts/LiquidityBondLockerV3.sol lines 183-183: signer = signer_;
- [ok] init-ownable: initialize calls the owner initializer
    {"source": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "file": "contracts/LiquidityBondLockerV3.sol", "line": 187, "has": "__Ownable_init();"}
    found: contracts/LiquidityBondLockerV3.sol lines 187-187: __Ownable_init();
- [ok] owner-init: the owner initializer makes the caller the owner
    {"source": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "file": "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol", "line": 34, "has": "_transferOwnership(_msgSender());"}
    found: @openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol lines 34-34: _transferOwnership(_msgSender());
- [ok] init-guard: initialize is guarded by the initializer modifier
    {"source": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "file": "contracts/LiquidityBondLockerV3.sol", "line": 174, "has": ") external initializer {"}
    found: contracts/LiquidityBondLockerV3.sol lines 174-174: ) external initializer {
- [ok] init-flag: the initializer flag is the first state variable, at slot 0
    {"source": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 39, "has": "bool private _initialized;"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 39-39: bool private _initialized;
- [ok] req-signer: the signed lock path requires a signer to be set
    {"source": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "file": "contracts/LiquidityBondLockerV3.sol", "line": 214, "has": "require(signer != address(0), \"LiquidityBondLocker: Signer not set\");"}
    found: contracts/LiquidityBondLockerV3.sol lines 214-214: require(signer != address(0), "LiquidityBondLocker: Signer not set");
- [ok] recover: the lock path recovers the signer with ECDSA
    {"source": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "file": "contracts/LiquidityBondLockerV3.sol", "line": 396, "has": "address recoveredSigner = ECDSA.recover(ethSignedMessageHash, _signature);"}
    found: contracts/LiquidityBondLockerV3.sol lines 396-396: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, _signature);
- [ok] compare: the recovered address must equal the stored signer
    {"source": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "file": "contracts/LiquidityBondLockerV3.sol", "line": 398, "has": "require(recoveredSigner == signer, \"LiquidityBondLocker: Invalid signature\");"}
    found: contracts/LiquidityBondLockerV3.sol lines 398-398: require(recoveredSigner == signer, "LiquidityBondLocker: Invalid signature");
- [ok] ecdsa-op: ECDSA.recover uses the ecrecover opcode, which returns nothing for an account with real code under EIP-8151
    {"source": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 148, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 148-148: address signer = ecrecover(hash, v, r, s);
- [ok] msg-addr: the signed message binds this contract's address
    {"source": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "file": "contracts/LiquidityBondLockerV3.sol", "line": 393, "has": "abi.encodePacked(basePositions[_bondId], _amount0, _amount1, address(this), nonce, msg.sender)"}
    found: contracts/LiquidityBondLockerV3.sol lines 393-393: abi.encodePacked(basePositions[_bondId], _amount0, _amount1, address(this), nonce, msg.sender)
- [ok] erc1271: the final ERC-1271 selector is absent from the runtime code
    {"selector": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] erc1271-legacy: the legacy ERC-1271 selector is absent from the runtime code
    {"selector": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] team: the verified source names Energi Core as its author
    {"source": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "file": "contracts/LiquidityBondLockerV3.sol", "line": 25, "has": "@author Energi Core"}
    found: contracts/LiquidityBondLockerV3.sol lines 25-25: * @author Energi Core
- [ok] impl-slot: the EIP-1967 implementation slot at this address is empty: it is not a proxy
    {"storage": "0x94ad2ab3d5e492f074de1577ca3071e8bbbf0c17", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] proxy1: proxy 0xa656327c points at implementation 0x314b6002, not this address
    {"storage": "0xa656327cafd497f98f8744a0cea3a17e0a7df4df", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000314b600280591d72d6070c5a5793b587fd7f5bfc"}
    found: 0x000000000000000000000000314b600280591d72d6070c5a5793b587fd7f5bfc
- [ok] proxy2: proxy 0xff9ce80e points at implementation 0x314b6002, not this address
    {"storage": "0xff9ce80ecfdd2748b160520b3f033379f4a9e888", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000314b600280591d72d6070c5a5793b587fd7f5bfc"}
    found: 0x000000000000000000000000314b600280591d72d6070c5a5793b587fd7f5bfc
