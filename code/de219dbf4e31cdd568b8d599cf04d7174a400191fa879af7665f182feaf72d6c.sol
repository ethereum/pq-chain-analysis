// heimdall 0.9.2 (decompile), runtime code of 0xd2a50bd133a8cc66f383788eb83045efe76dc25f, read at block 26,660,000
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
    mapping(bytes32 => bytes32) storage_map_a;
    
    event OwnerRegistered(address, address);
    error NotInitialized(address);
    
    /// @custom:selector    0x173bf7da
    /// @custom:signature   Unresolved_173bf7da(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_173bf7da(uint256 arg0) public pure {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x20709efc
    /// @custom:signature   ecdsaValidatorStorage(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function ecdsaValidatorStorage(address arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return address(storage_map_a[var_a]);
    }
    
    /// @custom:selector    0xd68f6025
    /// @custom:signature   Unresolved_d68f6025(address arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_d68f6025(address arg0, uint256 arg1) public view returns (bytes memory) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(address(arg0) - (address(storage_map_a[var_a])), "not owner");
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        uint256 var_g = var_g + 0x20;
        return abi.encodePacked(0x20, var_g.length);
    }
    
    /// @custom:selector    0x97003203
    /// @custom:signature   Unresolved_97003203(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_97003203(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        uint256 var_b = 0;
        require(arg0 + (arg0 + 0x0100) > 0xffffffffffffffff);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf + (arg0 + (arg0 + 0x0100)));
        require(((0x20 + (arg0 + (arg0 + 0x0100))) + 0x40) < 0x1b);
        require(!(bytes1((0x20 + (arg0 + (arg0 + 0x0100))) + 0x40)) == 0x1b);
        require(!(bytes1((0x20 + (arg0 + (arg0 + 0x0100))) + 0x40)) == 0x1b);
        address var_a = ecrecover(arg1, bytes1((0x20 + (arg0 + (arg0 + 0x0100))) + 0x40), (0x20 + (arg0 + (arg0 + 0x0100))), ((0x20 + (arg0 + (arg0 + 0x0100))) + 0x20));
        require(!var_b);
        if (address(var_a) == (address(storage_map_a[var_a]))) {
            if (((var_h + 0x60) > 0xffffffffffffffff) | ((var_h + 0x60) < var_h)) {
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                return 0;
                require(address(var_a) == (address(storage_map_a[var_a])));
                require(((var_h + 0x60) > 0xffffffffffffffff) | ((var_h + 0x60) < var_h));
                require(!(0x1b + ((0x20 + (arg0 + (arg0 + 0x0100))) + 0x40)) > 0xff);
            }
        }
    }
    
    /// @custom:selector    0x8a91b0e3
    /// @custom:signature   Unresolved_8a91b0e3(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8a91b0e3(uint256 arg0) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(!(address(storage_map_a[var_a])), CustomError_f91bd6f1());
        var_a = msg.sender;
        storage_map_a[var_a] = uint96(storage_map_a[var_a]);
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
        uint256 var_b = 0;
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf + (arg2));
        require(((arg2 + 0x20) + 0x40) < 0x1b);
        require(!(bytes1((arg2 + 0x20) + 0x40)) == 0x1b);
        require(!(bytes1((arg2 + 0x20) + 0x40)) == 0x1b);
        address var_a = ecrecover(arg1, bytes1((arg2 + 0x20) + 0x40), (arg2 + 0x20), ((arg2 + 0x20) + 0x20));
        require(!var_b);
        if (address(var_a) == (address(storage_map_a[var_a]))) {
            if (((var_h + 0x60) > 0xffffffffffffffff) | ((var_h + 0x60) < var_h)) {
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                require(address(var_a) == (address(storage_map_a[var_a])));
                require(((var_h + 0x60) > 0xffffffffffffffff) | ((var_h + 0x60) < var_h));
                require(!(0x1b + ((arg2 + 0x20) + 0x40)) > 0xff);
            }
        }
    }
    
    /// @custom:selector    0xecd05961
    /// @custom:signature   isModuleType(uint256 arg0) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isModuleType(uint256 arg0) public pure returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 == 0x01);
        return !(!arg0 == 0x01);
        return !(!arg0 == 0x04);
    }
    
    /// @custom:selector    0xd60b347f
    /// @custom:signature   isInitialized(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isInitialized(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!address(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x6d61fe70
    /// @custom:signature   Unresolved_6d61fe70(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_6d61fe70(uint256 arg0, uint256 arg1) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(0x14 > (arg0));
        address var_a = msg.sender;
        storage_map_a[var_a] = (uint96(storage_map_a[var_a])) | ((arg0 + 0x20) >> 0x60);
        emit OwnerRegistered(msg.sender, (arg0 + 0x20) >> 0x60);
    }
}