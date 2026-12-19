// heimdall 0.9.2 (decompile), runtime code of 0xaabfc82312ff7296d3f9ebe77dd035a10e140d14, read at block 26,660,000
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
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (bool) {
        uint256 var_a = 0x04 + arg0;
        uint256 var_b = var_a + (msg.data[0x0100 + var_a]);
        if (!0x41 == (msg.data[var_a + (msg.data[0x0100 + var_a])])) {
            uint256 var_e = msg.data[0x60 + var_b];
            var_g = 0x19457468657265756d205369676e6564204d6573736167653a0a333200000000;
            address var_j = ecrecover(keccak256(var_g), var_e >> 0xf8, msg.data[0x20 + var_b], msg.data[0x40 + var_b]);
            return !(address(this) == var_j);
            return 0x01;
        }
    }
}