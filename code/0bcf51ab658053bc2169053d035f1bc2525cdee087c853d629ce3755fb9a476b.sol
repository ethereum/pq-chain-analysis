// heimdall 0.9.2 (decompile), runtime code of 0xb53a63fdcb7c76e0c0bfcbd42f16275374ab9465, read at block 26,680,000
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
    uint256 public constant relayer = 942806925393215177813265975270145885508109991998;
    uint256 public constant treasury = 12055766187797218572534544086872830800047795188;
    
    mapping(bytes32 => bytes32) storage_map_c;
    bytes32 store_a;
    bytes32 store_b;
    
    
    /// @custom:selector    0x4f64b2be
    /// @custom:signature   tokens(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function tokens(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < store_a);
        require(!arg0 < store_a);
        return address(store_b >> 0);
    }
    
    /// @custom:selector    0x2ada8a32
    /// @custom:signature   Unresolved_2ada8a32(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_2ada8a32(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg3 > 0xffffffffffffffff);
        require(!(arg3 + 0x23) < msg.data.length);
        require(arg3 > 0xffffffffffffffff);
        require(((arg3 + (arg3)) + 0x24) > msg.data.length);
        require(!0xa524ecb8ca2592ac3ed9a562fd467c02e09e003e == msg.sender);
        require(!address(arg0));
        require(arg3 - 0x41);
        require(block.timestamp > arg2);
        address var_a = address(arg0);
        require(storage_map_c[var_a] > (storage_map_c[var_a] + 0x01));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(arg1 - (storage_map_c[var_a] + 0x01));
        require(0x20 > (arg3));
        require(0x40 > (arg3));
        require(!0x40 < (arg3));
        require(!arg1);
        require(arg1);
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(0 > 0xffffffffffffffff);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        uint256 var_d = var_d + 0x20;
        require(0 > 0xffffffffffffffff);
        require(!arg1);
        require(!0);
        require(0x30 > (0x30 + (arg1 % 0x0a)));
        require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < var_d.length);
        require(((var_d + 0x40) > 0xffffffffffffffff) | ((var_d + 0x40) < var_d));
    }
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   nonces(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function nonces(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_c[var_a];
    }
    
    /// @custom:selector    0xb77dc868
    /// @custom:signature   Unresolved_b77dc868(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_b77dc868(uint256 arg0, uint256 arg1) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(!arg0);
        require(arg0);
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(0 > 0xffffffffffffffff);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        uint256 var_c = var_c + 0x20;
        require(0 > 0xffffffffffffffff);
        require(!arg0);
        require(!0);
        require(0x30 > (0x30 + (arg0 % 0x0a)));
        require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < var_c.length);
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
    }
}