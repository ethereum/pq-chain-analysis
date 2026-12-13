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
    bytes public constant unresolved_ffa1ad74 = 0xBytes([115, 32, 118, 97, 108, 105, 100, 97, 116, 105, 111, 110, 32, 118, 101, 114, 115, 105, 111, 110, 32, 50, 46, 49, 46, 48]);
    
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] > 0x04 + (msg.data.length - 0x04)));
        require(msg.data[0x04 + arg1] == 0x57, "signature.length < 65");
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg1]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg1):0x20 + (0x04 + arg1) + msg.data[0x04 + arg1]];
        require(var_h >= 0x55, "GREATER_OR_EQUAL_TO_20_LENGTH_REQUIRED");
        require(var_h >= 0x57, "GREATER_OR_EQUAL_TO_2_LENGTH_REQUIRED");
        require((0xffff000000000000000000000000000000000000000000000000000000000000 & var_i) >> 0xf0 < 0x2710, "FEE_FACTOR_MORE_THEN_10000");
        if (0 < var_h) {
            require(var_h >= 0x21, "GREATER_OR_EQUAL_TO_32_LENGTH_REQUIRED");
            require(var_h >= 0x41, "GREATER_OR_EQUAL_TO_32_LENGTH_REQUIRED");
            uint256 var_a = var_a + 0x92;
            require(memory[0x20]);
            require(0x690441f9b0b8cc61fa1dc8b56c23504b6f536e24 == address(var_w), "INVALID_MMP_SIGNATURE");
            return 0xb067138100000000000000000000000000000000000000000000000000000000;
        }
    }
}