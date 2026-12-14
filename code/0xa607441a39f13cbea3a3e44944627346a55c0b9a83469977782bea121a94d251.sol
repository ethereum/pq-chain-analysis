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
    uint256 public constant CLAIM_TARGET = 712266719282903112519429546789453287674616299712;
    string public constant NAME = 0xBytes([78, 97, 116, 105, 118, 101, 67, 108, 97, 105, 109, 83, 119, 101, 101, 112, 101, 114]);
    uint256 public constant NONCE_SLOT = 99021573706197796060589128146303478117323265905468936518108105498743213753647;
    uint256 public constant unresolved_0e065af4 = 19126902939165567969333151876704410306031123532335524300887253784933481836484;
    bytes public constant unresolved_ffa1ad74 = 0xBytes([49]);
    
    bytes32 store_a; // storage slot: var_a
    uint256 tstore_a; // storage slot: unknown
    
    error TargetNotAllowed(address);
    
    /// @custom:selector    0x78addb48
    /// @custom:signature   isAllowedTarget(address arg0) public pure returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isAllowedTarget(address arg0) public pure returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        return arg0 == 0x7cc324f1fd4c0d5eecbcdc66ca12cc07e80540c0;
    }
    
    /// @custom:selector    0xa0f2e784
    /// @custom:signature   sweepNonce() public view returns (uint256)
    function sweepNonce() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_a;
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        return 0x150b7a0200000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x5784f273
    /// @custom:signature   Unresolved_5784f273(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_5784f273(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xc0);
        require(!(arg0 - arg0));
        require(!(arg2 - arg2));
        if (!(var_i + 0x0100 > 0xffffffffffffffff | var_i + 0x0100 < var_i)) {
            uint256 var_i = var_i + 0x0100;
        }
    }
    
    /// @custom:selector    0x95a9d701
    /// @custom:signature   Unresolved_95a9d701(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_95a9d701(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(!(arg2 - arg2));
        require(arg6 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require(!tstore_a, CustomError_b5dfd9e5());
        tstore_a = 0x01;
        require(arg0 == 0x7cc324f1fd4c0d5eecbcdc66ca12cc07e80540c0, CustomError_e356c1d3());
        require(arg3, CustomError_2870c094());
        require(arg2 != address(this), CustomError_4164d5b2());
        require(block.timestamp <= arg4, CustomError_77fd3f2c());
        require(!(arg5 - store_a), CustomError_3ddd5131());
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_e) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_e = msg.data[0x04 + arg1];
            if (!(var_d + 0x0100 > 0xffffffffffffffff | var_d + 0x0100 < var_d)) {
                uint256 var_d = var_d + 0x0100;
            }
        }
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(arg3 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0, address arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_f23a6e61(address arg0, address arg1, uint256 arg2) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        return 0xf23a6e6100000000000000000000000000000000000000000000000000000000;
    }
}