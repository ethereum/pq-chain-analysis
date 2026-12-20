// heimdall 0.9.2 (decompile), runtime code of 0x0d6942cf33c95074fdd4cfed84b7fd75e8d1ad90, read at block 26,660,000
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
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_e;
    uint256 public unresolved_affed0e0;
    uint256 public unresolved_42cde4e8;
    mapping(bytes32 => bytes32) storage_map_c;
    bytes32 store_f;
    string public unresolved_239bdf80;
    
    event Event_145a7667();
    
    /// @custom:selector    0x0ae4a584
    /// @custom:signature   Unresolved_0ae4a584(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_0ae4a584(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6) public {
        require(!arg0 > 0x0100000000);
        require(!arg1 > 0x0100000000);
        require(!arg2 > 0x0100000000);
        require(!arg3 > 0x0100000000);
        var_a = var_a + (0x20 + (0x20 * (arg3)));
        var_c = msg.data[36:36];
        require(!arg6 > 0x0100000000);
        require(var_a.length == unresolved_42cde4e8);
        require(!var_a.length == var_a.length);
        require(!var_a.length == var_a.length);
        require(var_a.length == var_a.length);
        var_a = 0x20 + ((0x20 + (0x14 + (0x14 + (0x01 + (0x01 + (0x20 + var_a)))))) + (arg6));
        require(!0 < unresolved_42cde4e8);
        require(!var_c);
        address var_w = ecrecover(keccak256(var_c), bytes1(var_c), var_c, var_c);
        require(var_x);
        require(var_c);
        emit Event_145a7667(!(!var_c), keccak256(var_c), address(var_w));
        require(!(address(var_w)) > 0);
        address var_y = address(var_w);
        var_x = 0x02;
        require(bytes1(storage_map_c[var_y] / 0x01));
        require(var_x);
        unresolved_affed0e0 = unresolved_affed0e0 + 0x01;
        (bool success, bytes memory ret0) = address(arg4).transfer(arg5);
        require(ret0.length == 0);
    }
    
    /// @custom:selector    0xf9fbd554
    /// @custom:signature   Unresolved_f9fbd554(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f9fbd554(uint256 arg0) public view returns (bytes memory) {
        require(!arg0 > 0x0100000000);
        var_a = var_a + (0x20 + (((0x1f + (((0x0100 * (!bytes1(unresolved_239bdf80))) - 0x01) & (unresolved_239bdf80) / 0x02)) / 0x20) * 0x20));
        require(!(((0x0100 * (!bytes1(unresolved_239bdf80))) - 0x01) & (unresolved_239bdf80)) / 0x02);
        require(0x1f < (((0x0100 * (!bytes1(unresolved_239bdf80))) - 0x01) & (unresolved_239bdf80) / 0x02));
        var_e = 0x04;
        require((0x20 + var_a) + (((0x0100 * (!bytes1(unresolved_239bdf80))) - 0x01) & (unresolved_239bdf80) / 0x02) > (0x20 + (0x20 + var_a)));
        require(!(var_a.length + var_a.length) > 0xffffffffffffffff);
        var_a = var_a + (0x20 + (uint248(0x1f + (var_a.length + var_a.length))));
        require(!var_a.length + var_a.length);
        require((var_a.length + 0) < var_a.length);
        require(!bytes1(var_a.length));
        return abi.encodePacked((0x20 + var_a) - var_a, var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_j));
        return abi.encodePacked((0x20 + var_a) - var_a, var_a.length);
    }
    
    /// @custom:selector    0xaa5df9e2
    /// @custom:signature   Unresolved_aa5df9e2(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_aa5df9e2(uint256 arg0) public view returns (address) {
        require(arg0 < store_f);
        var_a = 0x03;
        return address(storage_map_g[var_a] / 0x01);
    }
}