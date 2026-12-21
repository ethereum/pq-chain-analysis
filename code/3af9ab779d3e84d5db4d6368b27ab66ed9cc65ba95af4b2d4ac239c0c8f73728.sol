// heimdall 0.9.2 (decompile), runtime code of 0x8bcb3f5d855f5b2a1f1398690daaa7866992bde7, read at block 26,660,000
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
    uint256 public constant POLICY_VERSION = 1;
    
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_b;
    
    event Event_02019295();
    error InvalidSignature();
    
    /// @custom:selector    0xb8d14337
    /// @custom:signature   Unresolved_b8d14337(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b8d14337(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg1 - (address(arg1)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg2 + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg2 + 0x1f)) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (arg2 + 0x1f)) + 0x1f));
        var_e = msg.data[36:36];
        uint256 var_g = var_c;
        require(!arg0);
        require(!address(arg1));
        require(((var_g + var_g.length) - var_g) < 0x80);
        require(var_h > 0xffffffffffffffff);
        require(!((var_g + (var_i)) + 0x3f) < ((var_g + var_g.length) + 0x20));
        require(var_j > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (var_j << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (var_j << 0x05)) + 0x1f))) < var_c));
        var_c = var_c + (uint248((0x20 + (var_j << 0x05)) + 0x1f));
        require(((var_g + (var_i)) + (var_k << 0x05) + 0x40) > ((var_g + var_g.length) + 0x20));
        require(((var_g + (var_i)) + 0x40) < ((var_g + (var_i)) + (var_k << 0x05) + 0x40));
        require(var_l > 0xffffffffffffffff);
        require(((var_g + var_g.length) - ((var_g + (var_i)) + (var_m)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0xc0);
        require(((var_c + 0xc0) > 0xffffffffffffffff) | ((var_c + 0xc0) < var_c));
        var_c = var_c + 0xc0;
        require(var_n - (address(var_n)));
        require(var_p > 0xffffffffffffffff);
        require(!((var_g + (var_i)) + (var_m) + (var_q) + 0x5f) < ((var_g + var_g.length) + 0x20));
        require(var_r > 0xffffffffffffffff);
        require(var_s - 0x01, "KSV: window too large");
        require(!var_c.length, "KSV: window too large");
        require(!(!var_t), "KSV: window too large");
        require(!(var_t > (var_u)), "KSV: window too large");
        require(!(var_t > 0xffffffffffff), "KSV: window too large");
        require(!(!(var_t) > 0xffffffffffff), "KSV: window too large");
        require(0x01, "KSV: token limit off target");
        require(((var_c + 0x60) > 0xffffffffffffffff) | ((var_c + 0x60) < var_c), "KSV: token limit off target");
        var_c = var_c + 0x60;
        address var_a = address(msg.sender);
        storage_map_a[var_a] = var_c.length;
        storage_map_b[var_a] = (uint96(storage_map_b[var_a])) | (address(var_e));
        storage_map_c[var_a] = var_ac;
        emit Event_02019295(address(msg.sender), arg0, address(arg1), keccak256(var_aa));
        require(!(address(var_ae)), "KSV: token limit off target");
        require(0 < (var_af), "KSV: token limit off target");
        require(!(0 < (var_af)), "KSV: token limit off target");
        require(address(var_ae) - (address(var_ag)), "KSV: token limit off target");
        require(0 < 0, "KSV: duplicate token limit");
        require(!(0 < (var_af)), "KSV: duplicate token limit");
        require(!(0 < (var_af)), "KSV: duplicate token limit");
        require(address(var_ag) == (address(var_ag)), "KSV: duplicate token limit");
        require(!(!var_t), "KSV: invalid window");
    }
    
    /// @custom:selector    0xaa992ef4
    /// @custom:signature   sessionKeyOf(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function sessionKeyOf(address arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return address(storage_map_b[var_a]);
    }
    
    /// @custom:selector    0x97003203
    /// @custom:signature   Unresolved_97003203(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_97003203(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(arg0 + (arg0 + 0x0100) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x0100) < 0x61);
        address var_a = msg.sender;
        require(!address(storage_map_b[var_a]));
        require(0x20 > (arg0 + (arg0 + 0x0100)));
        require((0x20 + (arg0 + (arg0 + 0x0100))) - storage_map_a[var_a]);
        return 0x01;
        require((arg0 + (arg0 + 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf) > (arg0 + (arg0 + 0x0100)));
        require(0x20 > (arg0 + (arg0 + 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf));
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9f + (arg0 + (arg0 + 0x0100))) > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9f + (arg0 + (arg0 + 0x0100))) + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9f + (arg0 + (arg0 + 0x0100))) + 0x1f)) + 0x1f))) < var_d));
        var_e = msg.data[68:115792089237316195423570985008687907853269984665640564039457584007913129639907];
        require(keccak256(var_e) - (storage_map_c[var_a]));
        var_d = keccak256(var_g);
        require(((var_d + 0x60) > 0xffffffffffffffff) | ((var_d + 0x60) < var_d));
        var_d = var_d + 0x60;
        require((arg0 + (arg0 + 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf) > (arg0 + (arg0 + 0x0100)));
        require(arg0 + (arg0 + 0x0100) > (arg0 + (arg0 + 0x0100)));
        require(arg0 + (arg0 + 0x0100) - (arg0 + (arg0 + 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf) > 0xffffffffffffffff, CustomError_8baa579f());
        require(((var_d + (uint248((0x20 + (arg0 + (arg0 + 0x0100) - (arg0 + (arg0 + 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf) + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (arg0 + (arg0 + 0x0100) - (arg0 + (arg0 + 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf) + 0x1f)) + 0x1f))) < var_d), CustomError_8baa579f());
        var_d = var_d + (uint248((0x20 + (arg0 + (arg0 + 0x0100) - (arg0 + (arg0 + 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf) + 0x1f)) + 0x1f));
        var_e = msg.data[115792089237316195423570985008687907853269984665640564039457584007913129639907:115792089237316195423570985008687907853269984665640564039457584007913129639935];
        require(0x40 == var_d.length, CustomError_8baa579f());
        var_b = 0x1b + (var_k >> 0xff);
        var_d = var_d;
        require(ret0.length, CustomError_8baa579f());
        var_a = 0x8baa579f;
        require(address(storage_map_b[var_a]) == (address(var_b.length)));
        require(!0x01);
        return 0x01;
        require(((0x20 + ((0x04 + arg0) + (arg0 + 0x0100))) + (arg0 + (arg0 + 0x0100)) - (0x20 + ((0x04 + arg0) + (arg0 + 0x0100))) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9f) < 0x80);
        require(((0x20 + (arg0 + (arg0 + 0x0100))) + 0x80) > 0xffffffffffffffff);
        require(!(0x3f + ((0x20 + ((0x04 + arg0) + (arg0 + 0x0100))) + ((0x20 + (arg0 + (arg0 + 0x0100))) + 0x80))) < (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf + (arg0 + (arg0 + 0x0100) + (0x20 + ((0x04 + arg0) + (arg0 + 0x0100))))));
        require(((0x20 + (arg0 + (arg0 + 0x0100))) + ((0x20 + (arg0 + (arg0 + 0x0100))) + 0x80) + 0x20) > 0xffffffffffffffff);
        require(0x41 == var_d.length, CustomError_8baa579f());
        return 0x01;
        return 0x01;
        return 0x01;
    }
    
    /// @custom:selector    0x8a91b0e3
    /// @custom:signature   Unresolved_8a91b0e3(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8a91b0e3(uint256 arg0) public pure {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x2c7ae861
    /// @custom:signature   sessionIdOf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function sessionIdOf(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0xf551e2ee
    /// @custom:signature   Unresolved_f551e2ee(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_f551e2ee(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 < 0x61);
        address var_a = msg.sender;
        require(!address(storage_map_b[var_a]));
        require(0x20 > (arg2));
        require((arg2 + 0x20) - storage_map_a[var_a]);
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        require((arg2 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf) > (arg2));
        require(0x20 > (arg2 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf));
        require((arg2 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9f) > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + ((arg2 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9f) + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + ((arg2 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9f) + 0x1f)) + 0x1f))) < var_d));
        var_e = msg.data[68:115792089237316195423570985008687907853269984665640564039457584007913129639907];
        require(keccak256(var_e) - (storage_map_c[var_a]));
        var_d = keccak256(var_g);
        require(((var_d + 0x60) > 0xffffffffffffffff) | ((var_d + 0x60) < var_d));
        require((arg2 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf) > (arg2));
        require(arg2 > (arg2));
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xecd05961
    /// @custom:signature   isModuleType(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isModuleType(uint256 arg0) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        return arg0 == 0x01;
    }
    
    /// @custom:selector    0xd60b347f
    /// @custom:signature   isInitialized(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isInitialized(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!address(storage_map_b[var_a]));
    }
    
    /// @custom:selector    0x6d61fe70
    /// @custom:signature   Unresolved_6d61fe70(uint256 arg0, uint32 arg1, address arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_6d61fe70(uint256 arg0, uint32 arg1, address arg2, uint256 arg3) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(!arg0);
        require(0x04 > (arg0));
        require(uint32(arg0 + 0x20) + 0x472ebcc900000000000000000000000000000000000000000000000000000000);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (((0x04 + arg0) + 0x20) + (arg0) - ((0x04 + arg0) + 0x20))) < 0x60);
        require(((arg0 + 0x20) + 0x24) - (address((arg0 + 0x20) + 0x24)));
        require(((arg0 + 0x20) + 0x44) > 0xffffffffffffffff);
        require(!(((0x04 + arg0) + 0x20) + ((arg0 + 0x20) + 0x44) + 0x23) < (((0x04 + arg0) + 0x20) + (arg0)));
        require((arg0 + 0x20) + ((arg0 + 0x20) + 0x44)  > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + ((arg0 + 0x20) + ((arg0 + 0x20) + 0x44)  + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + ((arg0 + 0x20) + ((arg0 + 0x20) + 0x44)  + 0x1f)) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + ((arg0 + 0x20) + ((arg0 + 0x20) + 0x44)  + 0x1f)) + 0x1f));
        require((((0x04 + arg0) + 0x20) + ((arg0 + 0x20) + 0x44) + 0x24) + ((arg0 + 0x20) + ((arg0 + 0x20) + 0x44) ) > (((0x04 + arg0) + 0x20) + (arg0)));
        var_e = msg.data[72:72];
        uint256 var_g = var_c;
        require(!(arg0 + 0x20) );
        require(!address((arg0 + 0x20) + 0x24));
        require(((var_g + var_g.length) - var_g) < 0x80);
        require(var_h > 0xffffffffffffffff);
        require(!((var_g + (var_i)) + 0x3f) < ((var_g + var_g.length) + 0x20));
        require(var_j > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (var_j << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (var_j << 0x05)) + 0x1f))) < var_c));
        var_c = var_c + (uint248((0x20 + (var_j << 0x05)) + 0x1f));
        require(((var_g + (var_i)) + (var_k << 0x05) + 0x40) > ((var_g + var_g.length) + 0x20));
        require(((var_g + (var_i)) + 0x40) < ((var_g + (var_i)) + (var_k << 0x05) + 0x40));
        require(var_l > 0xffffffffffffffff);
        require(((var_g + var_g.length) - ((var_g + (var_i)) + (var_m)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0xc0);
        require(((var_c + 0xc0) > 0xffffffffffffffff) | ((var_c + 0xc0) < var_c));
        var_c = var_c + 0xc0;
        require(var_n - (address(var_n)));
        require(var_p > 0xffffffffffffffff);
        require(!((var_g + (var_i)) + (var_m) + (var_q) + 0x5f) < ((var_g + var_g.length) + 0x20));
        require(var_r > 0xffffffffffffffff);
        require(var_s - 0x01, "KSV: window too large");
        require(!var_c.length, "KSV: window too large");
        require(!(!var_t), "KSV: window too large");
        require(!(var_t > (var_u)), "KSV: window too large");
        require(!(var_t > 0xffffffffffff), "KSV: window too large");
        require(!(!(var_t) > 0xffffffffffff), "KSV: window too large");
        require(0x01, "KSV: token limit off target");
        require(((var_c + 0x60) > 0xffffffffffffffff) | ((var_c + 0x60) < var_c), "KSV: token limit off target");
        var_c = var_c + 0x60;
        address var_a = address(msg.sender);
        storage_map_a[var_a] = var_c.length;
        storage_map_b[var_a] = (uint96(storage_map_b[var_a])) | (address(var_e));
        storage_map_c[var_a] = var_ac;
        emit Event_02019295(address(msg.sender), ((arg0 + 0x20) ), address((arg0 + 0x20) + 0x24), keccak256(var_aa));
        require(!(address(var_ae)), "KSV: token limit off target");
        require(0 < (var_af), "KSV: token limit off target");
        require(!(0 < (var_af)), "KSV: token limit off target");
        require(address(var_ae) - (address(var_ag)), "KSV: token limit off target");
        require(0 < 0, "KSV: duplicate token limit");
        require(!(0 < (var_af)), "KSV: duplicate token limit");
        require(!(0 < (var_af)), "KSV: duplicate token limit");
        require(address(var_ag) == (address(var_ag)), "KSV: duplicate token limit");
        require(!(!var_t), "KSV: invalid window");
    }
    
    /// @custom:selector    0x8103508d
    /// @custom:signature   Unresolved_8103508d(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8103508d(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_c[var_a];
    }
}