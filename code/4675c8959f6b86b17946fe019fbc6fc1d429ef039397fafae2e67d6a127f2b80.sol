// heimdall 0.9.2 (decompile), runtime code of 0x3904bcf13fcba7c8d0849cf344d453fc0f53cb02, read at block 26,438,999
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
    uint256 public constant unresolved_6465e69f = 4;
    
    
    /// @custom:selector    0xf7e83aee
    /// @custom:signature   Unresolved_f7e83aee(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f7e83aee(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x2e0ed234
    /// @custom:signature   Unresolved_2e0ed234(uint256 arg0, uint256 arg1) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg18446744073709551615 ["uint256", "bytes32", "int256"]
    function Unresolved_2e0ed234(uint256 arg0, uint256 arg1) public pure returns (bytes memory) {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        uint256 var_a = var_a + (msg.data[msg.data.length - 0x20] + 0x20);
        require(!(((0x20 + var_a) + var_a.length) - (0x20 + var_a)) < 0x40);
        require(!(var_d) > 0xffffffffffffffff);
        require(((0x20 + var_a) + (var_e) + 0x1f) < ((0x20 + var_a) + var_a.length));
        require(!(var_f) > 0xffffffffffffffff);
        require(!((var_a + (uint248(((var_i << 0x05) + 0x20) + 0x1f))) < var_a) | ((var_a + (uint248(((var_i << 0x05) + 0x20) + 0x1f))) > 0xffffffffffffffff));
        var_a = var_a + (uint248(((var_i << 0x05) + 0x20) + 0x1f));
        require(!(0x20 + ((0x20 + var_a) + (var_e) + (var_k << 0x05))) > ((0x20 + var_a) + var_a.length));
        require(!(0x20 + ((0x20 + var_a) + (var_e))) < (0x20 + ((0x20 + var_a) + (var_e) + (var_k << 0x05))));
        require(var_l == (address(var_l)));
        require(var_m == (bytes1(var_m)));
        return abi.encodePacked(0x40, bytes1(var_m), var_a.length);
    }
}