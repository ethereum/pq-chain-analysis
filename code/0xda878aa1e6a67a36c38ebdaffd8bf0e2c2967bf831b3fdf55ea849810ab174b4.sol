// heimdall 0.9.2 (decompile), runtime code of 0x2b598b671a2090028c646b33724c0b6af8921e39, read at block 26,660,000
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
    mapping(bytes32 => bytes32) storage_map_d;
    uint256 public unresolved_affed0e0;
    address public unresolved_c34c08e5;
    uint256 public unresolved_42cde4e8;
    mapping(bytes32 => bytes32) storage_map_f;
    bytes32 store_e;
    
    
    /// @custom:selector    0xf12d394f
    /// @custom:signature   Unresolved_f12d394f(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_f12d394f(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5) public {
        require(!arg0 > 0x0100000000);
        require(!arg1 > 0x0100000000);
        require(!arg2 > 0x0100000000);
        require(!arg5 > 0x0100000000);
        require(msg.sender == (address(unresolved_c34c08e5)), "no-permission");
        require(arg0 == unresolved_42cde4e8, "number-of-v");
        require(!(arg1 == unresolved_42cde4e8), "number-of-sig");
        require(arg1 == unresolved_42cde4e8, "number-of-sig");
        var_b = 0x20;
        require(!0 < unresolved_42cde4e8);
        require(0 < (arg0));
        require(0 < (arg1));
        require(0 < (arg2));
        address var_s = ecrecover(keccak256(var_o), bytes1(0 + (0x20 + (arg0))), (0 + (0x20 + (arg1))), (0 + (0x20 + (arg2))));
        require(var_t);
        require(!(address(var_s) > 0), "not-by-owner");
        address var_u = address(var_s);
        require(!(!bytes1(storage_map_d[var_u])), "not-by-owner");
        unresolved_affed0e0 = 0x01 + unresolved_affed0e0;
        (bool success, bytes memory ret0) = address(arg3).transfer(arg4);
    }
    
    /// @custom:selector    0x025e7c27
    /// @custom:signature   Unresolved_025e7c27(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_025e7c27(uint256 arg0) public view returns (address) {
        require(arg0 < store_e);
        var_a = 0x03;
        return address(storage_map_f[var_a]);
    }
}