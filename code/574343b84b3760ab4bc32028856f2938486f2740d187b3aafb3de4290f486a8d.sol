// heimdall 0.9.2 (decompile), runtime code of 0xfb77baf6387594715de8e8b61ce881d72f1ee7cb, read at block 26,660,000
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
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_a;
    
    
    /// @custom:selector    0x4b8a04b6
    /// @custom:signature   Unresolved_4b8a04b6(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_4b8a04b6(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(arg0 == (address(arg0)));
        require(!arg3 > 0xffffffffffffffff);
        require(!(arg3) > 0xffffffffffffffff);
        require(0xb64a53def402e93b7faa484f0a65d0a40a8be2b4 == msg.sender);
        require(!block.timestamp > arg2);
        address var_a = address(arg0);
        uint256 var_b = 0;
        require(storage_map_a[var_a] + 0x01);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_a[var_a] = 0x01 + storage_map_a[var_a];
        uint256 var_j = var_j + 0xc0;
        require(0x40 < (arg3));
        require(!0 > 0x20);
        require(!0x20 > (arg3));
        require(!0x20 < 0x20);
        require(!0x20 > (arg3));
        require(!(arg3) > (arg3));
        require(!(arg3 - 0x20) < 0x20);
        address var_v = ecrecover(keccak256(var_r), bytes1((0x40 + (0x20 + (arg3))) >> 0xf8), uint256(0 + (0x20 + (arg3))), (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff << ((0x20 - (arg3 - 0x20)) << 0x03)) & (0x20 + (0x20 + (arg3))));
        require(var_b);
        require(address(var_v) == (address(arg0)), "bad sig");
        (bool success, bytes memory ret0) = address(arg0).transfer(arg1);
        require(ret0.length == 0, "pull failed");
        (bool success, bytes memory ret0) = address(0xee2c679b92e685e0b407acd2df7a80da08b3bc33).transfer(address(this).balance);
        require(ret0.length == 0, "f");
        require(!0x20 > (arg3));
        require(!(arg3) > (arg3));
        if (!(arg3 - 0x20) < 0x20) {
        }
    }
    
    /// @custom:selector    0xd4636b7a
    /// @custom:signature   Unresolved_d4636b7a(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d4636b7a(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_b[var_b];
    }
}