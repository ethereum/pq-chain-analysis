// heimdall 0.9.2 (decompile), runtime code of 0xcb32b54f5e88d4188ec3a2a0521ddc177992d997, read at block 26,660,000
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
    uint256 public constant unresolved_b43d8f6c = 0;
    
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_a;
    
    event OwnerChanged(address, address, address);
    error NotPendingOwner();
    event OwnerProposed(address, address, address);
    
    /// @custom:selector    0x14afd79e
    /// @custom:signature   ownerOf(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function ownerOf(address arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return address(storage_map_a[var_a]);
    }
    
    /// @custom:selector    0x97003203
    /// @custom:signature   Unresolved_97003203(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_97003203(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(arg0 - (address(arg0)));
        require(msg.sender == (address(arg0)));
        require(!msg.sender == (address(arg0)));
        return 0x01;
        require(arg0 + (arg0 + 0x0100) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x0100)) < 0x14);
        require(0x14 > (arg0 + (arg0 + 0x0100)));
        require(!((0x20 + (arg0 + (arg0 + 0x0100))) >> 0x60) == address(this));
        address var_b = msg.sender;
        uint256 var_c = 0;
        require(address(storage_map_b[var_b]));
        require(!0);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf);
        require(((0x20 + (arg0 + (arg0 + 0x0100))) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(!0x03 < 0x04);
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!0x03);
        require(!0 == (address(storage_map_b[var_b])));
        return 0x01;
        return 0;
        require(0x03);
        return 0;
        return 0x01;
        address var_b = ecrecover(arg1, bytes1((0x20 + (arg0 + (arg0 + 0x0100))) + 0x40), (0x20 + (arg0 + (arg0 + 0x0100))), ((0x20 + (arg0 + (arg0 + 0x0100))) + 0x20));
        require(!var_c);
        if (!address(var_b)) {
        }
        if (0x14 > (arg0 + (arg0 + 0x0100))) {
            var_b = msg.sender;
            if (address(storage_map_b[var_b])) {
                require(0x14 > (arg0 + (arg0 + 0x0100)));
            }
            require(address(storage_map_b[var_b]));
        }
        if (arg0 + (arg0 + 0x0100) < 0x14) {
        }
    }
    
    /// @custom:selector    0x8a91b0e3
    /// @custom:signature   Unresolved_8a91b0e3(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8a91b0e3(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        address var_a = msg.sender;
        storage_map_a[var_a] = uint96(storage_map_a[var_a]);
        storage_map_a[var_a] = uint96(storage_map_a[var_a]);
        emit OwnerChanged(msg.sender, address(storage_map_a[var_a]), 0);
    }
    
    /// @custom:selector    0x10df76b8
    /// @custom:signature   acceptOwner(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function acceptOwner(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        require(msg.sender - (address(storage_map_a[var_a])), CustomError_1853971c());
        var_a = address(arg0);
        storage_map_a[var_a] = msg.sender | (uint96(storage_map_a[var_a]));
        storage_map_a[var_a] = uint96(storage_map_a[var_a]);
        emit OwnerChanged(address(arg0), address(storage_map_a[var_a]), msg.sender);
    }
    
    /// @custom:selector    0xecd05961
    /// @custom:signature   isModuleType(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isModuleType(uint256 arg0) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        return arg0 == 0x01;
    }
    
    /// @custom:selector    0xf551e2ee
    /// @custom:signature   Unresolved_f551e2ee(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_f551e2ee(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        address var_a = msg.sender;
        uint256 var_b = 0;
        require(address(storage_map_a[var_a]));
        require(!arg2);
        require(arg2 - 0x41);
        require(((arg2 + 0x20) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(!0x03 < 0x04);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!0x03);
        require(!0 == (address(storage_map_a[var_a])));
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        require(0x03);
        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        address var_a = ecrecover(arg1, bytes1((arg2 + 0x20) + 0x40), (arg2 + 0x20), ((arg2 + 0x20) + 0x20));
        require(!var_b);
        if (!address(var_a)) {
        }
    }
    
    /// @custom:selector    0x6d61fe70
    /// @custom:signature   Unresolved_6d61fe70(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6d61fe70(uint256 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(address(storage_map_a[var_a]), CustomError_b9fd5ced());
        require(((0x04 + arg0) + 0x20) + (arg0) - ((0x04 + arg0) + 0x20) < 0x20);
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require(!(address(arg0 + 0x20)), CustomError_49e27cff());
        var_a = msg.sender;
        storage_map_a[var_a] = (address(arg0 + 0x20)) | (uint96(storage_map_a[var_a]));
        emit OwnerChanged(msg.sender, 0, address(arg0 + 0x20));
    }
    
    /// @custom:selector    0xb5ed298a
    /// @custom:signature   proposeOwner(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function proposeOwner(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = msg.sender;
        require(!(address(storage_map_a[var_a])), CustomError_49e27cff());
        require(!(!address(arg0)), CustomError_49e27cff());
        var_a = msg.sender;
        require(address(arg0) == (address(storage_map_a[var_a])), CustomError_49e27cff());
        var_a = msg.sender;
        storage_map_a[var_a] = (address(arg0)) | (uint96(storage_map_a[var_a]));
        emit OwnerProposed(msg.sender, address(storage_map_a[var_a]), address(arg0));
    }
    
    /// @custom:selector    0xcaae51b8
    /// @custom:signature   pendingOwnerOf(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function pendingOwnerOf(address arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return address(storage_map_a[var_a]);
    }
}