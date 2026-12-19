// heimdall 0.9.2 (decompile), runtime code of 0x60f0c4f3c13a05fe37759b736e56dae9853ac0e8, read at block 26,660,000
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
    
    /// @custom:selector    0x05b959ef
    /// @custom:signature   Unresolved_05b959ef(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_05b959ef(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg1 > 0xffffffffffffffff);
        require(((msg.data.length - arg1) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg2 > 0xffffffffffffffff);
        require(!(arg2 + 0x23) < msg.data.length);
        require(arg2 > 0xffffffffffffffff);
        require(((arg2 + (arg2 << 0x05)) + 0x24) > msg.data.length);
        require(arg2);
        return 0;
        require(!(arg1) + 0x20);
        require(!(arg1) < 0x04);
        require(!0x04 > (arg1));
        require(!(arg1) == 0x01);
        return !(arg1 == 0x01);
        require(((var_d + 0xa0) > 0xffffffffffffffff) | ((var_d + 0xa0) < var_d));
        uint256 var_d = var_d + 0xa0;
        require(!(arg1) < 0x04);
        require((arg1 + 0x40) > 0xffffffffffffffff);
        require(arg1 + (arg1 + 0x40) > 0xffffffffffffffff);
        require(((var_d + (uint248(((arg1 + (arg1 + 0x40) + 0x1f) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248(((arg1 + (arg1 + 0x40) + 0x1f) + 0x20) + 0x1f))) < var_d));
        var_d = var_d + (uint248(((arg1 + (arg1 + 0x40) + 0x1f) + 0x20) + 0x1f));
        require((arg1 + 0x60) > 0xffffffffffffffff);
        require(arg1 + (arg1 + 0x60) > 0xffffffffffffffff);
        require(((var_d + 0xa0) > 0xffffffffffffffff) | ((var_d + 0xa0) < var_d));
        require(!(arg1) < 0x04);
        require((arg1 + 0x40) > 0xffffffffffffffff);
        require(arg1 + (arg1 + 0x40) > 0xffffffffffffffff);
    }
}