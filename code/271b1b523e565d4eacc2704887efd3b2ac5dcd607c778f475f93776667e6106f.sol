// heimdall 0.9.2 (decompile), runtime code of 0x2fd817c4a9c2427e48dfb9dd4d60a24c09299ba4, read at block 26,680,000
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
    uint256 public constant collector = 712168577355753292580043844597751803609739701336;
    
    mapping(bytes32 => bytes32) storage_map_a;
    
    
    /// @custom:selector    0xd666a838
    /// @custom:signature   Unresolved_d666a838(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_d666a838(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg2 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xf3fb755a
    /// @custom:signature   Unresolved_f3fb755a(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f3fb755a(uint256 arg0) public pure {
        require(0 - arg0);
        require(!arg0);
        require(!0 > 0x01);
        require(0x0a);
        require(!0 > 0xffffffffffffffff);
        uint256 var_d = var_d + 0x20;
        require(!0);
        require(!arg0);
        require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0);
        require(0x0a);
        require(!0x30 > ((arg0 % 0x0a) + 0x30));
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < var_d.length);
        require(0x0a);
    }
    
    /// @custom:selector    0x6a8a6894
    /// @custom:signature   usedNonces(address arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function usedNonces(address arg0, uint256 arg1) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        var_b = arg1;
        return !(!bytes1(storage_map_a[var_b]));
    }
}