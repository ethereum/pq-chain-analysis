// Decompiled with heimdall 0.9.2.
// One address that runs this code: 0xdb768d496543cb319adbb1eb17b92461f7dcc176
// Runtime code read at Ethereum mainnet block 26,660,000.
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
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_e;
    bytes32 store_a;
    bytes32 store_b;
    bytes32 store_d;
    
    
    /// @custom:selector    0x737a3ca4
    /// @custom:signature   Unresolved_737a3ca4(uint256 arg0) public payable returns (uint64)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_737a3ca4(uint256 arg0) public payable returns (uint64) {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
        uint32 var_g = uint32(store_a);
        require(!0 > var_c.length);
        uint256 var_j = 0;
        (bool success, bytes memory ret0) = address(store_b).{ value: var_j ether }Unresolved_b19a437e(var_g); // call
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == (uint64(var_c.length)));
        require(!0x01 > (0xffffffff - (uint32(store_a))));
        store_a = (uint32(store_a + 0x01)) | (uint224(store_a));
        return uint64(var_c.length);
    }
    
    /// @custom:selector    0x496d76ff
    /// @custom:signature   Unresolved_496d76ff(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_496d76ff(uint256 arg0) public payable {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
        var_g = 0x20;
        require(!0 > var_c.length);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_c0fd8bde(var_g); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_j == (bytes1(var_j)));
        require(var_l == (uint32(var_l)));
    }
    
    /// @custom:selector    0x5f327e1c
    /// @custom:signature   registerApplicationContracts(uint16 arg0, bytes32 arg1) public payable
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function registerApplicationContracts(uint16 arg0, bytes32 arg1) public payable {
        require(arg0 == (uint16(arg0)));
        require(msg.sender == (address(store_a / 0x0100000000)), "Only owner can register new chains!");
        uint16 var_f = uint16(arg0);
        storage_map_c[var_f] = arg1;
    }
    
    /// @custom:selector    0xff206cf8
    /// @custom:signature   getCurrentMsg() public view returns (bytes memory)
    function getCurrentMsg() public view returns (bytes memory) {
        if (store_d) {
            if (!(store_d) == ((store_d >> 0x01) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_d >> 0x01)) / 0x20) * 0x20));
                if (store_d) {
                    if (!(store_d) == ((store_d >> 0x01) < 0x20)) {
                        if (!store_d >> 0x01) {
                            if (0x1f < (store_d >> 0x01)) {
                                uint256 var_a = 0;
                                if ((0x20 + var_c) + (store_d >> 0x01) > (0x20 + (0x20 + var_c))) {
                                    if (!0 > var_c.length) {
                                        return abi.encodePacked(0x20, var_c.length);
                                        return abi.encodePacked(0x20, var_c.length);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}