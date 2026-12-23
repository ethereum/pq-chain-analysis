// heimdall 0.9.2 (decompile), runtime code of 0xd6572c7cd671ecf75d920adcd200b00343959600, read at block 26,660,000
// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0;

/// @title            Decompiled Contract
/// @author           Jonathan Becker <jonathan@jbecker.dev>
/// @custom:version   heimdall-rs v0.9.2
///
/// @notice           This contract was decompiled using the heimdall-rs decompiler.
///                     It was generated directly by tracing the EVM opcodes from this contract.
///                     As a result, it may not compile or even be valid solidity code.
///                     Despite this, it should be obvious what each function does. Overall
///                     logic should have been preserved throughout decompiling.
///
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    uint256 public constant proxiableUUID = e07c8dba;
    bytes public constant UPGRADE_INTERFACE_VERSION = 0xBytes([53, 46, 48, 46, 48]);
    
    bytes32 store_w;
    mapping(bytes32 => bytes32) storage_map_a;
    address store_c;
    address storage_map_p[storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff];
    mapping(bytes32 => bytes32) storage_map_p;
    bytes32 store_u;
    mapping(bytes32 => bytes32) storage_map_f;
    bytes32 store_o;
    uint256 store_m;
    bytes32 store_v;
    bytes32 store_j;
    address store_k;
    bytes32 store_e;
    bytes32 store_h;
    address store_b;
    bytes32 store_l;
    bytes32 store_i;
    bytes32 store_g;
    uint256 store_n;
    bytes32 store_q;
    bytes32 store_r;
    bytes32 store_s;
    bytes32 store_t;
    bytes32 store_d;
    
    event TokenAdded(uint8, address);
    error ERC1967NonPayable();
    event Initialized(uint64);
    event TokenRemoved(uint8, address);
    event AdminTransferred(address, address);
    event Upgraded(address);
    event TokenUnlockProposed(bytes32, address);
    event TokenUnlockCancelled(bytes32, address);
    event TokenLockProposed(bytes32, address);
    event ProposerAdded(address);
    event TokenLockCancelled(bytes32, address);
    event VaultTransferred(address, address);
    
    /// @custom:selector    0x6842efac
    /// @custom:signature   cancelUnlock(bytes32 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function cancelUnlock(bytes32 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, "Wait until expired to cancel");
        uint256 var_a = arg0;
        require(!(address(storage_map_a[var_a]) > 0x01), "Wait until expired to cancel");
        require(uint40(arg0 >> 0xd0) > (uint40(arg0 >> 0xd0) + 0x054600), "Wait until expired to cancel");
        require(!(block.timestamp > (uint40(arg0 >> 0xd0) + 0x054600)), "Wait until expired to cancel");
        var_a = arg0;
        storage_map_a[var_a] = uint96(storage_map_a[var_a]);
        require(!(uint64(arg0 >> 0x80)), "Invalid tokenIndex");
        require(bytes1(arg0 >> 0xc0) < 0xc0, "Invalid tokenIndex");
        var_a = bytes1(arg0 >> 0xc0);
        require(!(bytes1(storage_map_a[var_a]) > 0x06), "Invalid tokenIndex");
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (bytes1(storage_map_a[var_a]))) > 0xff, "Invalid tokenIndex");
        require(bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_a[var_a])) > 0x4d, "Invalid tokenIndex");
        require(!((!uint64(arg0 >> 0x80)) | (uint64(arg0 >> 0x80) * (0x0a ** (bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_a[var_a])))) / (uint64(arg0 >> 0x80)) == (0x0a ** (bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_a[var_a])))))), "Invalid tokenIndex");
        var_a = var_a;
        require(!(address(storage_map_a[var_a])), "Invalid tokenIndex");
        var_a = address(storage_map_a[var_a]);
        require(storage_map_a[var_a] > (storage_map_a[var_a] + (uint64(arg0 >> 0x80) * (0x0a ** (bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_a[var_a])))))), "Invalid tokenIndex");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_a[var_a] = storage_map_a[var_a] + (uint64(arg0 >> 0x80) * (0x0a ** (bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_a[var_a])))));
        emit TokenUnlockCancelled(arg0, address(storage_map_a[var_a]));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require((0x06 - (bytes1(storage_map_a[var_a]))) > 0xff, "Invalid tokenIndex");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(bytes1(0x06 - (storage_map_a[var_a])) > 0x4d, "Invalid tokenIndex");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(0x0a ** (bytes1(0x06 - (storage_map_a[var_a])))), "Invalid tokenIndex");
        require(!(bytes1(arg0 >> 0xc0) < 0x40), "Invalid tokenIndex");
        require((uint64(arg0 >> 0x80) * 0xe8d4a51000) / (uint64(arg0 >> 0x80)) - 0xe8d4a51000, "Invalid tokenIndex");
        var_a = var_a;
        require(!(address(storage_map_a[var_a])), "Invalid tokenIndex");
        var_a = var_a;
        require(!(address(storage_map_a[var_a])), "Invalid tokenIndex");
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(!((arg1 + 0x23) < msg.data.length), CustomError_e07c8dba());
        require(arg1 > 0xffffffffffffffff, CustomError_e07c8dba());
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c), CustomError_e07c8dba());
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_e07c8dba());
        require(!(0xe38ed202c14da987fddb52060fd5a28ebc1ffe7b == address(this)), CustomError_e07c8dba());
        require(0xe38ed202c14da987fddb52060fd5a28ebc1ffe7b == address(this), CustomError_e07c8dba());
        require(!(msg.sender == (address(store_b))), "Require admin");
        (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
        require(0xc9f76b5ec45e5cdef99837d7b6d2467235c1df8933c8ca56df5c35afa2c7d444, CustomError_4c9c8ce3());
        require(!address(arg0).code.length, CustomError_4c9c8ce3());
        store_c = (address(arg0)) | (uint96(store_c));
        emit Upgraded(address(arg0));
        require(!var_c.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(var_j); // delegatecall
        require(!ret0.length);
        require(!var_k);
        require(!var_k, CustomError_9996b315());
        require(!var_k, CustomError_9996b315());
        require(!address(arg0).code.length, CustomError_9996b315());
        require(ret0.length > 0xffffffffffffffff, CustomError_1425ea42());
        require(((var_c + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_c), CustomError_1425ea42());
        var_c = var_c + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f));
        require(!var_c.length, CustomError_1425ea42());
        require(!var_c.length, CustomError_9996b315());
        require(!address(arg0).code.length, CustomError_9996b315());
        require(msg.value, CustomError_b398979f());
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        require(!(address(store_c) == 0xe38ed202c14da987fddb52060fd5a28ebc1ffe7b), CustomError_e07c8dba());
    }
    
    /// @custom:selector    0xd3faf8d8
    /// @custom:signature   addToken(uint8 arg0, address arg1) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function addToken(uint8 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (bytes1(arg0)));
        require(arg1 - (address(arg1)));
        require(!(msg.sender == (address(store_b))), "Require admin");
        var_a = var_a;
        require(address(storage_map_a[var_a]), "Token index occupied");
        require(!(bytes1(arg0)), "Token with decimals 6 should have index 1-63");
        require(!(address(arg1)), "Token with decimals 6 should have index 1-63");
        require(address(arg1) - 0x01, "Token with decimals 6 should have index 1-63");
        require(0x0c, "Token with decimals 6 should have index 1-63");
        require(!(bytes1(arg0) < 0x40), "Token with decimals 6 should have index 1-63");
        var_a = bytes1(arg0);
        storage_map_a[var_a] = (address(arg1)) | (uint96(storage_map_a[var_a]));
        emit TokenAdded(bytes1(arg0), address(arg1));
        require(0, "Token with decimals other than 6 or 18 should have index 192-255");
        require(bytes1(arg0) < 0xc0, "Token with decimals other than 6 or 18 should have index 192-255");
        var_a = bytes1(arg0);
        storage_map_a[var_a] = (uint248(storage_map_a[var_a])) | 0x12;
        var_a = bytes1(arg0);
        storage_map_a[var_a] = (address(arg1)) | (uint96(storage_map_a[var_a]));
        emit TokenAdded(bytes1(arg0), address(arg1));
        require(!(bytes1(arg0) < 0x40), "Token with decimals 18 should have index 64-191");
        require(!(bytes1(arg0) < 0xc0), "Token with decimals 18 should have index 64-191");
        var_a = bytes1(arg0);
        storage_map_a[var_a] = (address(arg1)) | (uint96(storage_map_a[var_a]));
        emit TokenAdded(bytes1(arg0), address(arg1));
        require(!(!(bytes1(arg0)) < 0x40), "Token with decimals 18 should have index 64-191");
        var_a = bytes1(arg0);
        storage_map_a[var_a] = (address(arg1)) | (uint96(storage_map_a[var_a]));
        emit TokenAdded(bytes1(arg0), address(arg1));
        (bool success, bytes memory ret0) = address(arg1).decimals(); // staticcall
        require(0x20 > ret0.length);
        require(((var_i + 0x20) > 0xffffffffffffffff) | ((var_i + 0x20) < var_i));
        uint256 var_i = var_i + 0x20;
        require(((var_i + 0x20) - var_i) < 0x20);
        require(var_i.length - (bytes1(var_i.length)));
    }
    
    /// @custom:selector    0x2e1a7d4d
    /// @custom:signature   withdraw(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdraw(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, "Transfer failed");
        address var_a = address(msg.sender);
        require(!storage_map_a[var_a], "Transfer failed");
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg0);
        require(!ret0.length, "Transfer failed");
        require(ret0.length > 0xffffffffffffffff, "Require a proposer");
        require(((var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_h), "Require a proposer");
    }
    
    /// @custom:selector    0x7458f504
    /// @custom:signature   cancelLock(bytes32 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function cancelLock(bytes32 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, "Wait until expired to cancel");
        uint256 var_a = arg0;
        require(!(address(storage_map_a[var_a]) > 0x01), "Wait until expired to cancel");
        require(uint40(arg0 >> 0xd0) > (uint40(arg0 >> 0xd0) + 0x03f480), "Wait until expired to cancel");
        require(!(block.timestamp > (uint40(arg0 >> 0xd0) + 0x03f480)), "Wait until expired to cancel");
        var_a = arg0;
        storage_map_a[var_a] = uint96(storage_map_a[var_a]);
        require(!(uint64(arg0 >> 0x80)), "Transfer failed");
        require(bytes1(arg0 >> 0xc0) < 0xc0, "Transfer failed");
        var_a = bytes1(arg0 >> 0xc0);
        require(!(bytes1(storage_map_a[var_a]) > 0x06), "Transfer failed");
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (bytes1(storage_map_a[var_a]))) > 0xff, "Transfer failed");
        require(bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_a[var_a])) > 0x4d, "Transfer failed");
        require(!((!uint64(arg0 >> 0x80)) | (uint64(arg0 >> 0x80) * (0x0a ** (bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_a[var_a])))) / (uint64(arg0 >> 0x80)) == (0x0a ** (bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_a[var_a])))))), "Transfer failed");
        var_a = var_a;
        require(!(address(storage_map_a[var_a])), "Transfer failed");
        require(address(storage_map_a[var_a]) - 0x01, "Transfer failed");
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).transfer(uint64(arg0 >> 0x80) * (0x0a ** (bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_a[var_a])))));
        require(!ret0.length, "Transfer failed");
        emit TokenLockCancelled(arg0, address(storage_map_a[var_a]));
        require(ret0.length > 0xffffffffffffffff);
        require(((var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_h));
        require(uint0(arg0 >> 0xc8));
        var_a = var_a;
        require(address(store_b));
        uint256 var_f = address(store_b);
        var_d = 0x64;
        require(((var_h + 0xa0) > 0xffffffffffffffff) | ((var_h + 0xa0) < var_h));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_h = var_h + 0xa0;
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).{ value: 0 ether }Unresolved_23b872dd(var_f); // call
        require(!ret0.length);
        require(!var_k);
        require(!var_k, CustomError_5274afe7());
        require(!var_k, CustomError_5274afe7());
        require(var_k, CustomError_5274afe7());
        require(((0x60 + var_k) - 0x60) < 0x20, CustomError_5274afe7());
        require(var_d - var_d, CustomError_5274afe7());
        require(!var_d, CustomError_5274afe7());
        emit TokenLockCancelled(arg0, address(storage_map_a[var_a]));
        require(!(address(storage_map_a[var_a]).code.length), CustomError_9996b315());
        require(ret0.length > 0xffffffffffffffff, CustomError_1425ea42());
        require(((var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_h), CustomError_1425ea42());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f));
        require(!var_h.length, CustomError_1425ea42());
        require(!var_h.length, CustomError_9996b315());
        require(!(address(storage_map_a[var_a]).code.length), CustomError_9996b315());
        require(var_h.length, CustomError_5274afe7());
        require(var_h.length, CustomError_5274afe7());
        emit TokenLockCancelled(arg0, address(storage_map_a[var_a]));
        require(((var_h + 0x80) < var_h) | ((var_h + 0x80) > 0xffffffffffffffff), "Invalid tokenIndex");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        if ((0x06 - (storage_map_a[var_a])) > 0xff) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require((0x06 - (bytes1(storage_map_a[var_a]))) > 0xff, "Invalid tokenIndex");
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(bytes1(0x06 - (storage_map_a[var_a])) > 0x4d, "Invalid tokenIndex");
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(!(0x0a ** (bytes1(0x06 - (storage_map_a[var_a])))), "Invalid tokenIndex");
            require(!(bytes1(arg0 >> 0xc0) < 0x40), "Invalid tokenIndex");
            var_a = var_a;
            require((uint64(arg0 >> 0x80) * 0xe8d4a51000) / (uint64(arg0 >> 0x80)) - 0xe8d4a51000, "Invalid tokenIndex");
            require(!(address(storage_map_a[var_a])), "Invalid tokenIndex");
            require(address(storage_map_a[var_a]) - 0x01, "Invalid tokenIndex");
        }
        var_a = var_a;
        if (!address(storage_map_a[var_a])) {
            require(!(address(storage_map_a[var_a])), "Invalid tokenIndex");
            require(address(storage_map_a[var_a]) - 0x01, "Invalid tokenIndex");
        }
    }
    
    /// @custom:selector    0x4952444e
    /// @custom:signature   proposedUnlock(bytes32 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function proposedUnlock(bytes32 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return address(storage_map_a[var_a]);
    }
    
    /// @custom:selector    0xb5836e6f
    /// @custom:signature   proposerOfIndex(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function proposerOfIndex(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < store_d);
        return address(store_e >> 0);
    }
    
    /// @custom:selector    0x6e9960c3
    /// @custom:signature   getAdmin() public view returns (address)
    function getAdmin() public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_b);
    }
    
    /// @custom:selector    0x9c20c97c
    /// @custom:signature   Unresolved_9c20c97c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_9c20c97c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xe0);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(!arg1, "The activeSince should be within 5 days from now");
        require(block.timestamp > (block.timestamp + 0x01fa40), "The activeSince should be within 5 days from now");
        require(!(arg2 > (block.timestamp + 0x01fa40)), "The activeSince should be within 5 days from now");
        require(block.timestamp > (block.timestamp + 0x069780), "The activeSince should be within 5 days from now");
        require(!(arg2 < (block.timestamp + 0x069780)), "The activeSince should be within 5 days from now");
        if (((var_h + 0x40) > 0xffffffffffffffff) | ((var_h + 0x40) < var_h)) {
            uint256 var_h = var_h + 0x40;
            require(((var_h + 0x40) > 0xffffffffffffffff) | ((var_h + 0x40) < var_h), "The activeSince should be after 1.5 days from now");
            require(0x03 > (0x03 + var_h.length), "The activeSince should be after 1.5 days from now");
            require(arg0 - ((0x2b * (arg0)) / 0x2b), "The activeSince should be after 1.5 days from now");
            require(0x1d > (0x1d + (0x2b * (arg0))), "The activeSince should be after 1.5 days from now");
            require((0x03 + var_h.length) > ((0x03 + var_h.length) + (0x1d + (0x2b * (arg0)))), "The activeSince should be after 1.5 days from now");
            require(!(arg1 < 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000), "The activeSince should be after 1.5 days from now");
            require(!((arg1 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) < 0x04ee2d6d415b85acef8100000000), "The activeSince should be after 1.5 days from now");
            require(!(((arg1 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) < 0x2386f26fc10000), "The activeSince should be after 1.5 days from now");
            require(!((((arg1 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) < 0x05f5e100), "The activeSince should be after 1.5 days from now");
            require(!(((((arg1 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) < 0x2710), "The activeSince should be after 1.5 days from now");
            require(!((((((arg1 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) / 0x2710) < 0x64), "The activeSince should be after 1.5 days from now");
            require(!(((((((arg1 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) / 0x2710) / 0x64) < 0x0a), "The activeSince should be after 1.5 days from now");
            require(0x0c > 0x8b, "The activeSince should be after 1.5 days from now");
            require(0x8b > 0x8c, "The activeSince should be after 1.5 days from now");
        }
    }
    
    /// @custom:selector    0x02ba3d05
    /// @custom:signature   proposerIndex(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function proposerIndex(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x0be48ce1
    /// @custom:signature   proposeLock(bytes32 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function proposeLock(bytes32 arg0) public payable {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20, "Request not from the current chain");
        require(!(!bytes1(arg0 >> 0x78)), "Request not from the current chain");
        require((block.timestamp + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd5d00) > block.timestamp, "createdTime too late");
        require(!(uint40(arg0 >> 0xd0) > (block.timestamp + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd5d00)), "createdTime too late");
        require(block.timestamp > (block.timestamp + 0x3c), "createdTime too late");
        require(!(uint40(arg0 >> 0xd0) < (block.timestamp + 0x3c)), "createdTime too late");
        require(bytes1(arg0 >> 0xc8) - 0x01, "Invalid reqId");
        uint256 var_f = arg0;
        require(!(!address(storage_map_f[var_f])), "Invalid reqId");
        require(!(msg.sender > 0x01), "Transferred amount (tx.value) insufficient");
        require(!(uint64(arg0 >> 0x80)), "Transferred amount (tx.value) insufficient");
        require(bytes1(arg0 >> 0xc0) < 0xc0, "Transferred amount (tx.value) insufficient");
        var_f = bytes1(arg0 >> 0xc0);
        require(!(bytes1(storage_map_f[var_f]) > 0x06), "Transferred amount (tx.value) insufficient");
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (bytes1(storage_map_f[var_f]))) > 0xff, "Transferred amount (tx.value) insufficient");
        require(bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_f[var_f])) > 0x4d, "Transferred amount (tx.value) insufficient");
        require(!((!uint64(arg0 >> 0x80)) | (uint64(arg0 >> 0x80) * (0x0a ** (bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_f[var_f])))) / (uint64(arg0 >> 0x80)) == (0x0a ** (bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_f[var_f])))))), "Transferred amount (tx.value) insufficient");
        var_f = var_f;
        require(!(address(storage_map_f[var_f])), "Transferred amount (tx.value) insufficient");
        require(address(storage_map_f[var_f]) == 0x01, "Transferred amount (tx.value) insufficient");
        require(!(msg.value < (uint64(arg0 >> 0x80) * (0x0a ** (bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_f[var_f])))))), "Transferred amount (tx.value) insufficient");
        var_f = arg0;
        storage_map_f[var_f] = msg.sender | (uint96(storage_map_f[var_f]));
        require(!(uint0(arg0 >> 0xc8)), "Transfer failed");
        var_f = var_f;
        require(!(address(store_g)), "Transfer failed");
        require(!(address(storage_map_f[var_f]) == 0x01), "Transfer failed");
        (bool success, bytes memory ret0) = address(store_g).transfer(uint64(arg0 >> 0x80) * (0x0a ** (bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_f[var_f])))));
        require(!ret0.length, "Transfer failed");
        emit TokenLockProposed(arg0, msg.sender);
        require(ret0.length > 0xffffffffffffffff);
        require(((var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_i));
        var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        address var_c = address(msg.sender);
        var_a = 0x64;
        require(((var_i + 0xa0) > 0xffffffffffffffff) | ((var_i + 0xa0) < var_i));
        var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_i = var_i + 0xa0;
        (bool success, bytes memory ret0) = address(storage_map_f[var_f]).{ value: 0 ether }Unresolved_23b872dd(var_c); // call
        require(!ret0.length);
        require(!var_k);
        require(!var_k, CustomError_5274afe7());
        require(!var_k, CustomError_5274afe7());
        require(var_k, CustomError_5274afe7());
        require(((0x60 + var_k) - 0x60) < 0x20, CustomError_5274afe7());
        require(var_a - var_a, CustomError_5274afe7());
        require(!var_a, CustomError_5274afe7());
        emit TokenLockProposed(arg0, msg.sender);
        require(!(address(storage_map_f[var_f]).code.length), CustomError_9996b315());
        require(ret0.length > 0xffffffffffffffff, CustomError_1425ea42());
        require(((var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_i), CustomError_1425ea42());
        var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_i = var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f));
        require(!var_i.length, CustomError_1425ea42());
        require(!var_i.length, CustomError_9996b315());
        require(!(address(storage_map_f[var_f]).code.length), CustomError_9996b315());
        require(var_i.length, CustomError_5274afe7());
        require(var_i.length, CustomError_5274afe7());
        emit TokenLockProposed(arg0, msg.sender);
        require(!(address(storage_map_f[var_f])) == 0x01);
        emit TokenLockProposed(arg0, msg.sender);
        var_c = address(msg.sender);
        require(((var_i + 0xa0) > 0xffffffffffffffff) | ((var_i + 0xa0) < var_i));
        var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_i = var_i + 0xa0;
        (bool success, bytes memory ret0) = address(storage_map_f[var_f]).{ value: 0 ether }Unresolved_23b872dd(var_c); // call
        require(!ret0.length);
        require(!var_k);
        require(!var_k, CustomError_5274afe7());
        require(!var_k, CustomError_5274afe7());
        require(var_k, CustomError_5274afe7());
        require(var_k, CustomError_5274afe7());
        emit TokenLockProposed(arg0, msg.sender);
        require(!(address(storage_map_f[var_f]).code.length), CustomError_9996b315());
        require(ret0.length > 0xffffffffffffffff, CustomError_1425ea42());
        require(((var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_i), CustomError_1425ea42());
        var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_i = var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f));
        require(!var_i.length, CustomError_1425ea42());
        require(!var_i.length, CustomError_9996b315());
        require(!(address(storage_map_f[var_f]).code.length), CustomError_9996b315());
        require(var_i.length, CustomError_5274afe7());
        require(var_i.length, CustomError_5274afe7());
        emit TokenLockProposed(arg0, msg.sender);
        var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        if ((0x06 - (storage_map_f[var_f])) > 0xff) {
            var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require((0x06 - (bytes1(storage_map_f[var_f]))) > 0xff, "Vault not activated");
            var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(bytes1(0x06 - (storage_map_f[var_f])) > 0x4d, "Vault not activated");
            var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(!(0x0a ** (bytes1(0x06 - (storage_map_f[var_f])))), "Vault not activated");
            require(!(bytes1(arg0 >> 0xc0) < 0x40), "Vault not activated");
            var_f = var_f;
            require((uint64(arg0 >> 0x80) * 0xe8d4a51000) / (uint64(arg0 >> 0x80)) - 0xe8d4a51000, "Vault not activated");
            require(!(address(storage_map_f[var_f])), "Vault not activated");
            var_f = arg0;
            storage_map_f[var_f] = msg.sender | (uint96(storage_map_f[var_f]));
            require(address(storage_map_f[var_f]) == 0x01, "Vault not activated");
            var_f = var_f;
            require(!(uint0(arg0 >> 0xc8)), "Vault not activated");
            require(!(address(store_g)), "Vault not activated");
        }
        require(!(address(storage_map_f[var_f]) == 0x01), "Invalid tokenIndex");
        emit TokenLockProposed(arg0, msg.sender);
        var_f = var_f;
        if (!address(storage_map_f[var_f])) {
            require(!(address(storage_map_f[var_f])), "Vault not activated");
            var_f = arg0;
            storage_map_f[var_f] = msg.sender | (uint96(storage_map_f[var_f]));
            require(address(storage_map_f[var_f]) == 0x01, "Vault not activated");
            var_f = var_f;
            require(!(uint0(arg0 >> 0xc8)), "Vault not activated");
            require(!(address(store_g)), "Vault not activated");
        }
        require(!(address(storage_map_f[var_f]) == 0x01), "Invalid tokenIndex");
        emit TokenLockProposed(arg0, msg.sender);
    }
    
    /// @custom:selector    0x59355736
    /// @custom:signature   lockedBalanceOf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function lockedBalanceOf(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0xd2dd9f79
    /// @custom:signature   transferVault(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferVault(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(address(store_b), "Require vault");
        require(msg.sender - (address(store_b)), "Require vault");
        store_b = (address(arg0)) | (uint96(store_b));
        emit VaultTransferred(address(store_b), address(arg0));
    }
    
    /// @custom:selector    0xd3c7c2c7
    /// @custom:signature   getSupportedTokens() public view
    function getSupportedTokens() public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (!0 < 0xff) {
            if (0 > 0xffffffffffffffff) {
                if (((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c)) {
                    uint256 var_c = var_c + 0x20;
                    if (0 > 0xffffffffffffffff) {
                        if (0 > 0xffffffffffffffff) {
                            if (((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c)) {
                                if (0 > 0xffffffffffffffff) {
                                    if (0x01 > 0xff) {
                                        var_a = var_a;
                                        if (address(storage_map_a[var_a])) {
                                            if (0 == 0xff) {
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x1cd099ce
    /// @custom:signature   proposedLock(bytes32 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function proposedLock(bytes32 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return address(storage_map_a[var_a]);
    }
    
    /// @custom:selector    0x3e36a423
    /// @custom:signature   executorsForIndex(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function executorsForIndex(uint256 arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < store_h);
        require(0 < (store_i));
        require(((var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f))) < var_c));
        uint248 var_c = var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f));
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0x75d1a9d6
    /// @custom:signature   initialize(address arg0, address arg1, address arg2, address[] arg3, uint256 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function initialize(address arg0, address arg1, address arg2, address[] arg3, uint256 arg4) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(!(uint64(store_j)), "Already a proposer");
        require(0x01 == (uint64(store_j)), "Already a proposer");
        require(!(!uint64(store_j)), "Already a proposer");
        require(address(this).code.length, "Already a proposer");
        store_j = 0x01 | (uint192(store_j));
        require(!(bytes1(store_j >> 0x40)), "Already a proposer");
        store_b = (uint96(store_b)) | (address(arg0));
        emit AdminTransferred(0, address(arg0));
        store_b = (address(arg1)) | (uint96(store_b));
        emit VaultTransferred(0, address(arg1));
        address var_a = address(arg2);
        require(storage_map_a[var_a], "Already a proposer");
        require(!store_d < 0x010000000000000000);
        store_d = store_d + 0x01;
        require(!store_d < store_d);
        store_k = (uint96(store_k)) | (address(arg2) << 0);
        var_a = address(arg2);
        storage_map_a[var_a] = store_d;
        emit ProposerAdded(address(arg2));
        require(arg3 > 0xffffffffffffffff);
        require(((var_h + (uint248((0x20 + (arg3 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + (arg3 << 0x05)) + 0x1f))) < var_h));
        uint256 var_h = var_h + (uint248((0x20 + (arg3 << 0x05)) + 0x1f));
        require(((0x04 + arg3) + 0x20) < (((0x04 + arg3) + 0x20) + (arg3 << 0x05)));
        require((arg3 + 0x20) - (address(arg3 + 0x20)));
        require(store_l, "Executors already initialized");
        require(!arg4, "Threshold must be greater than 0");
        require(!(store_h < 0x010000000000000000), "Threshold must be greater than 0");
        store_h = store_h + 0x01;
        require(!(store_h < store_h), "Threshold must be greater than 0");
        require(0, "Threshold must be greater than 0");
        require(var_h.length > 0xffffffffffffffff, "Threshold must be greater than 0");
        require(var_h.length > 0x010000000000000000, "Threshold must be greater than 0");
        store_m = var_h.length;
        require(var_h.length < (store_m), "Threshold must be greater than 0");
        var_a = 0x62b06dc26f501623e58fdbd953a9d10d4870fbffb250857082446df79c892fda + store_h;
        require((keccak256(var_a) + var_h.length) < (keccak256(var_a) + (store_m)), "Threshold must be greater than 0");
        require(!(store_l < 0x010000000000000000), "Threshold must be greater than 0");
        store_l = store_l + 0x01;
        require(!(store_l < store_l), "Threshold must be greater than 0");
        store_n = (0 & (store_n)) | (arg4 << 0);
        require(!(store_b < 0x010000000000000000), "Threshold must be greater than 0");
        store_b = store_b + 0x01;
        require(!(store_b < store_b), "Threshold must be greater than 0");
        store_o = (0 & (store_o)) | 0x01;
        require(!(bytes1(store_j >> 0x40)), "Threshold must be greater than 0");
        store_j = uint248(store_j);
        emit Initialized(0x01);
        require(!(!uint64(store_j)), CustomError_f92ee8a9());
        if (uint64(store_j)) {
        }
        if (0x01 == (uint64(store_j))) {
        }
    }
    
    /// @custom:selector    0x8d928af8
    /// @custom:signature   getVault() public view returns (address)
    function getVault() public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_b);
    }
    
    /// @custom:selector    0x63bf8d6a
    /// @custom:signature   removeToken(uint8 arg0) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function removeToken(uint8 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (bytes1(arg0)));
        require(!(msg.sender == (address(store_b))), "Require admin");
        require(!(bytes1(arg0)), "No token for this tokenIndex");
        var_a = var_a;
        require(!(address(storage_map_a[var_a])), "No token for this tokenIndex");
        var_a = bytes1(arg0);
        storage_map_a[var_a] = uint96(storage_map_a[var_a]);
        require(!(bytes1(arg0) < 0xc0), "No token for this tokenIndex");
        var_a = bytes1(arg0);
        storage_map_a[var_a] = uint248(storage_map_a[var_a]);
        emit TokenRemoved(bytes1(arg0), address(storage_map_a[var_a]));
        emit TokenRemoved(bytes1(arg0), address(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0xaf05a1e3
    /// @custom:signature   Unresolved_af05a1e3(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_af05a1e3(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f));
        require(((0x04 + arg1) + 0x20) < (((0x04 + arg1) + 0x20) + (arg1 << 0x05)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg2 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg2 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg2) + 0x20) < (((0x04 + arg2) + 0x20) + (arg2 << 0x05)));
        require(arg3 > 0xffffffffffffffff);
        require(!(arg3 + 0x23) < msg.data.length);
    }
    
    /// @custom:selector    0x09d632d3
    /// @custom:signature   removeProposer(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function removeProposer(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!(msg.sender == (address(store_b))), "Require admin");
        address var_a = address(arg0);
        require(!storage_map_a[var_a], "Not an existing proposer");
        var_a = address(arg0);
        storage_map_a[var_a] = 0;
        require(storage_map_a[var_a] < store_d, "Not an existing proposer");
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + store_d) > store_d, "Not an existing proposer");
        require(!((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + store_d) < store_d), "Not an existing proposer");
        var_a = 0xd1028ee8b04e383c5a05bb344e0e3bf65a78ced42fbbac56a26c8b6f5a4f7103;
        require((storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > storage_map_a[var_a], "Not an existing proposer");
        require(!((storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < store_d), "Not an existing proposer");
        var_a = 0xd1028ee8b04e383c5a05bb344e0e3bf65a78ced42fbbac56a26c8b6f5a4f7103;
        storage_map_p[storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff] = (uint96(storage_map_p[storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff])) | (address(store_q >> 0) << 0);
        var_a = address(store_q >> 0);
        storage_map_a[var_a] = storage_map_a[var_a];
        require(!store_d, "Not an existing proposer");
    }
    
    /// @custom:selector    0x3f489914
    /// @custom:signature   withdraw(uint8 arg0, uint256 arg1) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdraw(uint8 arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (bytes1(arg0)));
        require(!(msg.sender == (address(store_b))), "Require admin");
        var_a = var_a;
        require(!address(storage_map_a[var_a]));
        address var_d = address(msg.sender);
        var_b = 0x44;
        require(((var_h + 0x80) < var_h) | ((var_h + 0x80) > 0xffffffffffffffff));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_h = var_h + 0x80;
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).{ value: 0 ether }Unresolved_a9059cbb(var_d); // call
        require(!ret0.length);
        require(!var_j);
        require(!var_j, CustomError_5274afe7());
        require(!var_j, CustomError_5274afe7());
        require(var_j, CustomError_5274afe7());
        require(((0x60 + var_j) - 0x60) < 0x20, CustomError_5274afe7());
        require(var_b - var_b, CustomError_5274afe7());
        require(!var_b, CustomError_5274afe7());
        require(!(address(storage_map_a[var_a]).code.length), CustomError_9996b315());
        require(ret0.length > 0xffffffffffffffff, CustomError_1425ea42());
        require(((var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_h), CustomError_1425ea42());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f));
        require(!var_h.length, CustomError_1425ea42());
        require(!var_h.length, CustomError_9996b315());
        require(!(address(storage_map_a[var_a]).code.length), CustomError_9996b315());
        require(var_h.length, CustomError_5274afe7());
        require(var_h.length, CustomError_5274afe7());
    }
    
    /// @custom:selector    0x75829def
    /// @custom:signature   transferAdmin(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferAdmin(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!(address(store_b) == msg.sender), "Require admin");
        store_b = (uint96(store_b)) | (address(arg0));
        emit AdminTransferred(address(store_b), address(arg0));
    }
    
    /// @custom:selector    0x4ee4f2ef
    /// @custom:signature   exeActiveSinceForIndex(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function exeActiveSinceForIndex(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < store_b);
        return (store_r) >> 0;
    }
    
    /// @custom:selector    0xd87fea5a
    /// @custom:signature   getActiveExecutors() public view returns (bytes memory)
    function getActiveExecutors() public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if ((store_b + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > store_b) {
            if (!(store_b + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < store_b) {
                if ((store_s >> 0) > block.timestamp) {
                    if (!store_b + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) {
                        if (!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (store_b + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) < store_h) {
                            if (0 < (store_t)) {
                                if (((var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f))) < var_d)) {
                                    uint248 var_d = var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f));
                                    if (!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (store_b + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) < store_l) {
                                        if (!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (store_b + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) < store_b) {
                                            return abi.encodePacked(0x80, (store_u) >> 0, (store_v) >> 0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (store_b + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff), var_d.length);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x05c7d67b
    /// @custom:signature   proposeUnlock(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function proposeUnlock(bytes32 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        address var_a = address(msg.sender);
        require(!storage_map_a[var_a], "Request not from the current chain");
        require(!(!bytes1(arg0 >> 0x78)), "Request not from the current chain");
        require((block.timestamp + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd5d00) > block.timestamp, "createdTime too late");
        require(!(uint40(arg0 >> 0xd0) > (block.timestamp + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd5d00)), "createdTime too late");
        require(block.timestamp > (block.timestamp + 0x3c), "createdTime too late");
        require(!(uint40(arg0 >> 0xd0) < (block.timestamp + 0x3c)), "createdTime too late");
        require(bytes1(arg0 >> 0xc8) - 0x02, "Invalid reqId");
        var_a = arg0;
        require(!(!address(storage_map_a[var_a])), "Invalid reqId");
        require(!(address(arg1) > 0x01), "Invalid tokenIndex");
        require(!(uint64(arg0 >> 0x80)), "Invalid tokenIndex");
        require(bytes1(arg0 >> 0xc0) < 0xc0, "Invalid tokenIndex");
        var_a = bytes1(arg0 >> 0xc0);
        require(!(bytes1(storage_map_a[var_a]) > 0x06), "Invalid tokenIndex");
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (bytes1(storage_map_a[var_a]))) > 0xff, "Invalid tokenIndex");
        require(bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_a[var_a])) > 0x4d, "Invalid tokenIndex");
        require(!((!uint64(arg0 >> 0x80)) | (uint64(arg0 >> 0x80) * (0x0a ** (bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_a[var_a])))) / (uint64(arg0 >> 0x80)) == (0x0a ** (bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_a[var_a])))))), "Invalid tokenIndex");
        var_a = var_a;
        require(!(address(storage_map_a[var_a])), "Invalid tokenIndex");
        var_a = address(storage_map_a[var_a]);
        require(storage_map_a[var_a] - (uint64(arg0 >> 0x80) * (0x0a ** (bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_a[var_a]))))) > storage_map_a[var_a], "Invalid tokenIndex");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_a[var_a] = storage_map_a[var_a] - (uint64(arg0 >> 0x80) * (0x0a ** (bytes1(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa + (storage_map_a[var_a])))));
        var_a = arg0;
        storage_map_a[var_a] = (address(arg1)) | (uint96(storage_map_a[var_a]));
        emit TokenUnlockProposed(arg0, address(arg1));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require((0x06 - (bytes1(storage_map_a[var_a]))) > 0xff, "Invalid tokenIndex");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(bytes1(0x06 - (storage_map_a[var_a])) > 0x4d, "Invalid tokenIndex");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(0x0a ** (bytes1(0x06 - (storage_map_a[var_a])))), "Invalid tokenIndex");
        require(!(bytes1(arg0 >> 0xc0) < 0x40), "Invalid tokenIndex");
        require((uint64(arg0 >> 0x80) * 0xe8d4a51000) / (uint64(arg0 >> 0x80)) - 0xe8d4a51000, "Invalid tokenIndex");
        var_a = var_a;
        require(!(address(storage_map_a[var_a])), "Invalid tokenIndex");
        var_a = var_a;
        require(!(address(storage_map_a[var_a])), "Invalid tokenIndex");
    }
    
    /// @custom:selector    0xb03cd418
    /// @custom:signature   addProposer(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function addProposer(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!(msg.sender == (address(store_b))), "Require admin");
        address var_a = address(arg0);
        require(storage_map_a[var_a], "Already a proposer");
        require(!store_d < 0x010000000000000000);
        store_d = store_d + 0x01;
        require(!store_d < store_d);
        store_k = (uint96(store_k)) | (address(arg0) << 0);
        var_a = address(arg0);
        storage_map_a[var_a] = store_d;
        emit ProposerAdded(address(arg0));
    }
    
    /// @custom:selector    0xf7e2cb39
    /// @custom:signature   exeThresholdForIndex(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function exeThresholdForIndex(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < store_l);
        return (store_w) >> 0;
    }
    
    /// @custom:selector    0x835454d9
    /// @custom:signature   Unresolved_835454d9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_835454d9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f));
        require(((0x04 + arg1) + 0x20) < (((0x04 + arg1) + 0x20) + (arg1 << 0x05)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg2 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg2 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg2) + 0x20) < (((0x04 + arg2) + 0x20) + (arg2 << 0x05)));
        require(arg3 > 0xffffffffffffffff);
        require(!(arg3 + 0x23) < msg.data.length);
    }
}