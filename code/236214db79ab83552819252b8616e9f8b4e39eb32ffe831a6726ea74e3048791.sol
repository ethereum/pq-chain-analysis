// heimdall 0.9.2 (decompile), runtime code of 0x4caeaa1509795fe3fad3300bf2ac791e7985bc85, read at block 26,660,000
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
    bytes public constant unresolved_9cfd7cff = 0xBytes([99, 105, 114, 99, 108, 101, 46, 55, 55, 48, 50, 45, 115, 105, 110, 103, 108, 101, 45, 111, 119, 110, 101, 114, 46, 49, 46, 48, 46, 48]);
    uint256 public constant unresolved_26bd0c4e = 437778444494287501623262565829017686419599375493;
    bytes public constant unresolved_84b0196e = 0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000001d436972636c655f53696e676c654f776e6572373730324163636f756e740000000000000000000000000000000000000000000000000000000000000000000005312e302e300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    uint256 public constant unresolved_94430fa5 = 150797238586684342137401109178576904242;
    bytes public constant unresolved_a3f4df7e = 0xBytes([67, 105, 114, 99, 108, 101, 95, 83, 105, 110, 103, 108, 101, 79, 119, 110, 101, 114, 55, 55, 48, 50, 65, 99, 99, 111, 117, 110, 116]);
    
    error CustomError_00000000();
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(address(arg0) - arg0);
        require(address(arg1) - arg1);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(0x4caeaa1509795fe3fad3300bf2ac791e7985bc85 == address(this), CustomError_c0863cf0());
        return 0x150b7a0200000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 - 0x41);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        uint256 var_a = var_a + 0x40;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
        var_a = var_a + 0x60;
        require(arg1 > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_a));
        var_a = var_a + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        var_j = msg.data[36:36];
        require(var_a.length - 0x41);
        require(var_v > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        address var_b = ecrecover(keccak256(var_w), bytes1(var_w), var_j, var_v);
        require(!var_aa);
        require(!address(var_b));
        require(!0 < 0x04);
        require(!0);
        require(0);
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x34fcd5be
    /// @custom:signature   Unresolved_34fcd5be(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_34fcd5be(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (bytes memory) {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(0x4caeaa1509795fe3fad3300bf2ac791e7985bc85 == address(this), CustomError_c0863cf0());
        require(!0x71727de22e5e9d8baf0edac6f37da032 == msg.sender);
        require(!0x71727de22e5e9d8baf0edac6f37da032 == msg.sender);
        require(arg0 > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_d));
        uint256 var_d = var_d + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(arg0 > 0xffffffffffffffff);
        require(0 < ((0x20 + (arg0 << 0x05)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0));
        require(0 < (arg0));
        require(!0 < (arg0));
        require(address((arg0 + 0x20) + ((arg0 + 0x20) + 0)) - ((arg0 + 0x20) + ((arg0 + 0x20) + 0)));
        require(!0 < (arg0));
        require(!0 < (arg0));
        require((arg0 + 0x20) + ((arg0 + 0x20) + 0) + ((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x40) > 0xffffffffffffffff);
        require((arg0 + 0x20) + ((arg0 + 0x20) + 0) + ((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x40) > 0xffffffffffffffff);
        if (0 < (var_h)) {
        }
        return abi.encodePacked(0x20, var_d.length);
        require(!(msg.sender == address(this)), CustomError_5c427cd9());
    }
    
    /// @custom:selector    0xb50322c5
    /// @custom:signature   Unresolved_b50322c5(uint256 arg0, uint48 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    function Unresolved_b50322c5(uint256 arg0, uint48 arg1) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (uint48(arg1)));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        uint256 var_a = var_a + 0x40;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(((var_a + 0xa0) > 0xffffffffffffffff) | ((var_a + 0xa0) < var_a));
        return keccak256(var_w);
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint32 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint32 arg1, uint256 arg2, uint256 arg3) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120, CustomError_c0863cf0());
        require(0x4caeaa1509795fe3fad3300bf2ac791e7985bc85 == address(this), CustomError_c0863cf0());
        require(msg.sender - 0x71727de22e5e9d8baf0edac6f37da032);
        require(address(arg0) - (arg0));
        require(address(arg0) - address(this));
        require(arg0 + (msg.data[arg0 + 0x64]) > 0xffffffffffffffff);
        require(arg0 + (msg.data[arg0 + 0x64]));
        require(arg0 + (msg.data[arg0 + 0x64]) > 0xffffffffffffffff);
        require(arg0 + (msg.data[arg0 + 0x64]) < 0x04);
        require(arg0 + (msg.data[arg0 + 0x64]) > 0xffffffffffffffff);
        require(0x04 > (arg0 + (msg.data[arg0 + 0x64])), CustomError_27a26388());
        require(0x04 < 0x04, CustomError_27a26388());
        require(!(uint32(0x20 + (arg0 + (msg.data[arg0 + 0x64]))) == 0xb61d27f600000000000000000000000000000000000000000000000000000000), CustomError_27a26388());
        require(!(uint32(0x20 + (arg0 + (msg.data[arg0 + 0x64]))) == 0xb61d27f600000000000000000000000000000000000000000000000000000000), CustomError_27a26388());
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        return !(!0x4e2312e000000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(address(arg0) - arg0);
        require(address(arg1) - arg1);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xb61d27f6
    /// @custom:signature   Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable returns (bytes memory) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(address(arg0) - arg0);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(0x4caeaa1509795fe3fad3300bf2ac791e7985bc85 == address(this), CustomError_c0863cf0());
        require(!0x71727de22e5e9d8baf0edac6f37da032 == msg.sender);
        require(!0x71727de22e5e9d8baf0edac6f37da032 == msg.sender);
        require(arg2 > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) < var_d));
        (bool success, bytes memory ret0) = address(arg0).transfer(arg1);
        var_d = (var_d + ret0.length) + 0x20;
        return abi.encodePacked(0x20, var_d.length);
        return abi.encodePacked(0x20, var_d.length, var_l);
        require(!(msg.sender == address(this)), CustomError_5c427cd9());
    }
    
    /// @custom:selector    0x291220d2
    /// @custom:signature   Unresolved_291220d2(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_291220d2(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        uint256 var_a = var_a + 0x40;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
        return keccak256(var_u);
    }
}