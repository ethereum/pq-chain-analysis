// heimdall 0.9.2 (decompile), runtime code of 0xb186bee71b0e12d0c6909e50296c349d15441799, read at block 26,660,000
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
    uint256 public constant unresolved_19c0f409 = 802133136068651273683704018214735315225306887943;
    uint256 public constant unresolved_94430fa5 = 383729645941358223586800115189053225969362399496;
    
    error CustomError_00000000();
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_150b7a02(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (bool) {
        require(0x01ffc9a7 == (msg.data[0] >> 0xe0));
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(!(uint32(arg0)) == 0x150b7a0200000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x150b7a0200000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x150b7a0200000000000000000000000000000000000000000000000000000000);
        return !(!0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
        require(0x1626ba7e == (msg.data[0] >> 0xe0));
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!((arg1 + 0x23) < msg.data.length), CustomError_bf4bf5b8());
        require(arg1 > 0xffffffffffffffff, CustomError_bf4bf5b8());
        require(((var_d + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_d), CustomError_bf4bf5b8());
        uint256 var_d = var_d + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_bf4bf5b8());
        var_e = msg.data[36:36];
        require(((var_d + var_d.length) - var_d) < 0x40, CustomError_bf4bf5b8());
        require(uint256(var_g) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_bf4bf5b8());
        address var_b = ecrecover(arg0, bytes1((var_g >> 0xff) + 0x1b), var_e, uint256(var_g));
        require(!var_k);
        require(address(this) == (address(var_b)));
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        require(0x19822f7c == (msg.data[0] >> 0xe0));
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(msg.sender - 0x4337084d9e255ff0702461cf8895ce9e3b5ff108);
        require(arg0 + (msg.data[arg0 + 0x0104]) > 0xffffffffffffffff);
        require((0x20 + ((0x04 + arg0) + (msg.data[arg0 + 0x0104]))) + (arg0 + (msg.data[arg0 + 0x0104])) - (0x20 + ((0x04 + arg0) + (msg.data[arg0 + 0x0104]))) < 0x40, CustomError_bf4bf5b8());
        require(uint256((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_bf4bf5b8());
        address var_b = ecrecover(arg1, bytes1((((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x20) >> 0xff) + 0x1b), (0x20 + (arg0 + (msg.data[arg0 + 0x0104]))), uint256((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x20));
        require(!var_k);
        require(!address(this) == (address(var_b)));
        require(arg2);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).transfer(arg2);
        require(!ret0.length);
        return 0x01;
        return 0x01;
        require(arg2);
        return 0;
        require(0x19c0f409 == (msg.data[0] >> 0xe0));
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        return 0x8c80e4d123e1a9e787b74a150d3220dabf327707;
        require(0x9265bb9d == (msg.data[0] >> 0xe0));
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg0 > 0xffffffffffffffff);
        require(!(arg0 + 0x23) < msg.data.length);
        require(arg0 > 0xffffffffffffffff);
        require(((arg0 + (arg0 << 0x05)) + 0x24) > msg.data.length);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(0x94430fa5 == (msg.data[0] >> 0xe0));
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        return 0x4337084d9e255ff0702461cf8895ce9e3b5ff108;
        require(0xf0513f6e - (msg.data[0] >> 0xe0), CustomError_3c10b94e());
        require(!msg.data.length, CustomError_3c10b94e());
        require(((msg.data[0] >> 0xe0) == 0x150b7a02) | (((msg.data[0] >> 0xe0) == 0xf23a6e61) | ((msg.data[0] >> 0xe0) == 0xbc197c81)), CustomError_3c10b94e());
        return ;
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!((arg1 + 0x23) < msg.data.length), CustomError_bf4bf5b8());
        require(arg1 > 0xffffffffffffffff, CustomError_bf4bf5b8());
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c), CustomError_bf4bf5b8());
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_bf4bf5b8());
        var_e = msg.data[36:36];
        require(((var_c + var_c.length) - var_c) < 0x40, CustomError_bf4bf5b8());
        require(uint256(var_g) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_bf4bf5b8());
        address var_a = ecrecover(arg0, bytes1((var_g >> 0xff) + 0x1b), var_e, uint256(var_g));
        require(!var_k);
        require(address(this) == (address(var_a)));
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_bc197c81(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (bool) {
        require(0x01ffc9a7 == (msg.data[0] >> 0xe0));
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(!(uint32(arg0)) == 0x150b7a0200000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x150b7a0200000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x150b7a0200000000000000000000000000000000000000000000000000000000);
        return !(!0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
        require(0x1626ba7e == (msg.data[0] >> 0xe0));
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!((arg1 + 0x23) < msg.data.length), CustomError_bf4bf5b8());
        require(arg1 > 0xffffffffffffffff, CustomError_bf4bf5b8());
        require(((var_d + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_d), CustomError_bf4bf5b8());
        uint256 var_d = var_d + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_bf4bf5b8());
        var_e = msg.data[36:36];
        require(((var_d + var_d.length) - var_d) < 0x40, CustomError_bf4bf5b8());
        require(uint256(var_g) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_bf4bf5b8());
        address var_b = ecrecover(arg0, bytes1((var_g >> 0xff) + 0x1b), var_e, uint256(var_g));
        require(!var_k);
        require(address(this) == (address(var_b)));
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        require(0x19822f7c == (msg.data[0] >> 0xe0));
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(msg.sender - 0x4337084d9e255ff0702461cf8895ce9e3b5ff108);
        require(arg0 + (msg.data[arg0 + 0x0104]) > 0xffffffffffffffff);
        require((0x20 + ((0x04 + arg0) + (msg.data[arg0 + 0x0104]))) + (arg0 + (msg.data[arg0 + 0x0104])) - (0x20 + ((0x04 + arg0) + (msg.data[arg0 + 0x0104]))) < 0x40, CustomError_bf4bf5b8());
        require(uint256((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_bf4bf5b8());
        address var_b = ecrecover(arg1, bytes1((((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x20) >> 0xff) + 0x1b), (0x20 + (arg0 + (msg.data[arg0 + 0x0104]))), uint256((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x20));
        require(!var_k);
        require(!address(this) == (address(var_b)));
        require(arg2);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).transfer(arg2);
        require(!ret0.length);
        return 0x01;
        return 0x01;
        require(arg2);
        return 0;
        require(0x19c0f409 == (msg.data[0] >> 0xe0));
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        return 0x8c80e4d123e1a9e787b74a150d3220dabf327707;
        require(0x9265bb9d == (msg.data[0] >> 0xe0));
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg0 > 0xffffffffffffffff);
        require(!(arg0 + 0x23) < msg.data.length);
        require(arg0 > 0xffffffffffffffff);
        require(((arg0 + (arg0 << 0x05)) + 0x24) > msg.data.length);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(0x94430fa5 == (msg.data[0] >> 0xe0));
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        return 0x4337084d9e255ff0702461cf8895ce9e3b5ff108;
        require(0xf0513f6e - (msg.data[0] >> 0xe0), CustomError_3c10b94e());
        require(!msg.data.length, CustomError_3c10b94e());
        require(((msg.data[0] >> 0xe0) == 0x150b7a02) | (((msg.data[0] >> 0xe0) == 0xf23a6e61) | ((msg.data[0] >> 0xe0) == 0xbc197c81)), CustomError_3c10b94e());
        return ;
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_f23a6e61(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (bool) {
        require(0x01ffc9a7 == (msg.data[0] >> 0xe0));
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(!(uint32(arg0)) == 0x150b7a0200000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x150b7a0200000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x150b7a0200000000000000000000000000000000000000000000000000000000);
        return !(!0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
        require(0x1626ba7e == (msg.data[0] >> 0xe0));
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!((arg1 + 0x23) < msg.data.length), CustomError_bf4bf5b8());
        require(arg1 > 0xffffffffffffffff, CustomError_bf4bf5b8());
        require(((var_d + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_d), CustomError_bf4bf5b8());
        uint256 var_d = var_d + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_bf4bf5b8());
        var_e = msg.data[36:36];
        require(((var_d + var_d.length) - var_d) < 0x40, CustomError_bf4bf5b8());
        require(uint256(var_g) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_bf4bf5b8());
        address var_b = ecrecover(arg0, bytes1((var_g >> 0xff) + 0x1b), var_e, uint256(var_g));
        require(!var_k);
        require(address(this) == (address(var_b)));
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        require(0x19822f7c == (msg.data[0] >> 0xe0));
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(msg.sender - 0x4337084d9e255ff0702461cf8895ce9e3b5ff108);
        require(arg0 + (msg.data[arg0 + 0x0104]) > 0xffffffffffffffff);
        require((0x20 + ((0x04 + arg0) + (msg.data[arg0 + 0x0104]))) + (arg0 + (msg.data[arg0 + 0x0104])) - (0x20 + ((0x04 + arg0) + (msg.data[arg0 + 0x0104]))) < 0x40, CustomError_bf4bf5b8());
        require(uint256((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_bf4bf5b8());
        address var_b = ecrecover(arg1, bytes1((((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x20) >> 0xff) + 0x1b), (0x20 + (arg0 + (msg.data[arg0 + 0x0104]))), uint256((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x20));
        require(!var_k);
        require(!address(this) == (address(var_b)));
        require(arg2);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).transfer(arg2);
        require(!ret0.length);
        return 0x01;
        return 0x01;
        require(arg2);
        return 0;
        require(0x19c0f409 == (msg.data[0] >> 0xe0));
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        return 0x8c80e4d123e1a9e787b74a150d3220dabf327707;
        require(0x9265bb9d == (msg.data[0] >> 0xe0));
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg0 > 0xffffffffffffffff);
        require(!(arg0 + 0x23) < msg.data.length);
        require(arg0 > 0xffffffffffffffff);
        require(((arg0 + (arg0 << 0x05)) + 0x24) > msg.data.length);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(0x94430fa5 == (msg.data[0] >> 0xe0));
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        return 0x4337084d9e255ff0702461cf8895ce9e3b5ff108;
        require(0xf0513f6e - (msg.data[0] >> 0xe0), CustomError_3c10b94e());
        require(!msg.data.length, CustomError_3c10b94e());
        require(((msg.data[0] >> 0xe0) == 0x150b7a02) | (((msg.data[0] >> 0xe0) == 0xf23a6e61) | ((msg.data[0] >> 0xe0) == 0xbc197c81)), CustomError_3c10b94e());
        return ;
    }
    
    /// @custom:selector    0x9265bb9d
    /// @custom:signature   Unresolved_9265bb9d(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_9265bb9d(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg0 > 0xffffffffffffffff);
        require(!(arg0 + 0x23) < msg.data.length);
        require(arg0 > 0xffffffffffffffff);
        require(((arg0 + (arg0 << 0x05)) + 0x24) > msg.data.length);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(msg.sender - 0x4337084d9e255ff0702461cf8895ce9e3b5ff108);
        require(arg0 + (msg.data[arg0 + 0x0104]) > 0xffffffffffffffff);
        require((0x20 + ((0x04 + arg0) + (msg.data[arg0 + 0x0104]))) + (arg0 + (msg.data[arg0 + 0x0104])) - (0x20 + ((0x04 + arg0) + (msg.data[arg0 + 0x0104]))) < 0x40, CustomError_bf4bf5b8());
        require(uint256((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_bf4bf5b8());
        address var_e = ecrecover(arg1, bytes1((((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x20) >> 0xff) + 0x1b), (0x20 + (arg0 + (msg.data[arg0 + 0x0104]))), uint256((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x20));
        require(!var_f);
        require(!address(this) == (address(var_e)));
        require(arg2);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).transfer(arg2);
        require(!ret0.length);
        return 0x01;
        require(ret0.length > 0xffffffffffffffff);
        require(((var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_h));
        return 0x01;
        return 0x01;
        require(arg2);
        return 0;
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(!(uint32(arg0)) == 0x150b7a0200000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x150b7a0200000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x150b7a0200000000000000000000000000000000000000000000000000000000);
        return !(!0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
    }
}