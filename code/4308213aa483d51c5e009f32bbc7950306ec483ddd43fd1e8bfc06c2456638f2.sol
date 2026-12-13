// heimdall 0.9.2 (decompile), runtime code of 0x909b22c74fe5b9b1063929d58987aad10f08966b, read at block 26,590,000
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
    uint256 public constant tickets = 581409614303370173940515182514315778117531718486;
    uint256 public constant REFEREE_BPS = 1000;
    uint256 public constant NOTICE = 604800;
    uint256 public constant MAX = 2;
    uint256 public constant token = 1289837386427056806448624622383713362776891625052;
    uint256 public constant unresolved_2ab4a2a0 = 9000;
    uint256 public constant unresolved_86150975 = 1000000000000000000;
    
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_d;
    uint256 public burnt;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_f;
    
    error SafeERC20FailedOperation(address);
    
    /// @custom:selector    0x434cc602
    /// @custom:signature   Unresolved_434cc602(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_434cc602(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(0 < (arg1));
        require(!0 < (arg1));
        require((0 + (arg1 + 0x20)) - (uint32(0 + (arg1 + 0x20))));
        require(((var_d + 0x60) > 0xffffffffffffffff) | ((var_d + 0x60) < var_d));
        var_e = keccak256(var_g);
        require(0 < storage_map_a[var_e]);
        require(0 > (0 + storage_map_a[var_e]));
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((0 + storage_map_a[var_e]) >> 0x01) < storage_map_a[var_e]);
        var_e = keccak256(var_e);
        require(!(uint64(storage_map_b[var_e])) < arg2);
        require(((0 + storage_map_a[var_e]) >> 0x01) > (((0 + storage_map_a[var_e]) >> 0x01) + 0x01));
        require(!0);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0);
        require(0x04 > 0x04);
        return 0;
    }
    
    /// @custom:selector    0x3508ca75
    /// @custom:signature   Unresolved_3508ca75(address arg0, uint32 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_3508ca75(address arg0, uint32 arg1, uint256 arg2) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (uint32(arg1)));
        require(((var_d + 0x60) > 0xffffffffffffffff) | ((var_d + 0x60) < var_d));
        var_e = keccak256(var_g);
        require(0 < storage_map_a[var_e]);
        require(0 > (0 + storage_map_a[var_e]));
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((0 + storage_map_a[var_e]) >> 0x01) < storage_map_a[var_e]);
        var_e = keccak256(var_e);
        require(!(uint64(storage_map_b[var_e])) < arg2);
        require(((0 + storage_map_a[var_e]) >> 0x01) > (((0 + storage_map_a[var_e]) >> 0x01) + 0x01));
        require(!0);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0);
        return 0;
    }
    
    /// @custom:selector    0x582805d9
    /// @custom:signature   epochOf(address arg0) public view returns (uint32)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function epochOf(address arg0) public view returns (uint32) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return uint32(storage_map_c[var_a]);
    }
    
    /// @custom:selector    0xfbd4b04f
    /// @custom:signature   Unresolved_fbd4b04f(address arg0, address arg1, address arg2) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fbd4b04f(address arg0, address arg1, address arg2) public payable returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        var_b = 0x04;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), "Boost: not the court");
        uint256 var_c = var_c + 0x40;
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).court(); // staticcall
        require(!ret0.length, "Boost: not the court");
        require(0, "Boost: not the court");
        require(!(msg.sender == 0), "Boost: not the court");
        var_g = 0x20;
        address var_d = address(arg0);
        require(storage_map_d[var_d]);
        var_d = address(arg0);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_026d4d6e(var_g); // staticcall
        address var_g = address(arg0);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_b217c74a(var_g); // staticcall
        if (!0) {
            require(!0);
            var_d = address(arg0);
            storage_map_d[var_d] = 0;
            storage_map_d[var_d] = 0;
            var_d = uint32(storage_map_d[var_d]);
            storage_map_d[var_d] = (uint64(block.timestamp)) | (uint192(storage_map_d[var_d]));
            require(!storage_map_d[var_d]);
            var_d = address(arg0);
            storage_map_d[var_d] = (uint224(storage_map_d[var_d])) | (uint32(0x01 + (storage_map_d[var_d])));
            require((0x01 + (uint32(storage_map_d[var_d]))) > 0xffffffff);
            var_d = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(storage_map_d[var_d] | (0x03e8 == ((storage_map_d[var_d] * 0x03e8) / storage_map_d[var_d])));
            require(address(arg1));
            require(!(address(arg1)) == (address(arg0)));
            require(address(arg2));
            require(!(address(arg2)) == (address(arg0)));
            var_d = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            return abi.encodePacked(0, 0);
            require(storage_map_d[var_d] - ((storage_map_d[var_d] * 0x03e8) / 0x2710) > storage_map_d[var_d]);
        }
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_d = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        var_h = address(arg0);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_b217c74a(var_h); // staticcall
        if (0x20 > ret0.length) {
        }
        require(!0, "Boost: not the court");
        require(((0x60 + var_m) - 0x60) < 0x20);
        require(var_b - (address(var_b)));
        if (address(var_b)) {
        }
        if (var_m == 0x20) {
        }
        require(ret0.length > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xb8f713e8
    /// @custom:signature   Unresolved_b8f713e8(uint32 arg0) public view
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_b8f713e8(uint32 arg0) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(((var_d + 0x60) > 0xffffffffffffffff) | ((var_d + 0x60) < var_d));
        uint256 var_d = var_d + 0x60;
        require(((var_d + 0x60) > 0xffffffffffffffff) | ((var_d + 0x60) < var_d));
        var_d = var_d + 0x60;
        require(((var_d + 0x60) > 0xffffffffffffffff) | ((var_d + 0x60) < var_d));
    }
    
    /// @custom:selector    0x3729736d
    /// @custom:signature   Unresolved_3729736d(address arg0, uint32 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function Unresolved_3729736d(address arg0, uint32 arg1) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (uint32(arg1)));
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
        uint256 var_a = var_a + 0x60;
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
    }
    
    /// @custom:selector    0x0e19dc3a
    /// @custom:signature   Unresolved_0e19dc3a(uint32 arg0) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_0e19dc3a(uint32 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (uint32(arg0)));
        address var_a = address(msg.sender);
        require(storage_map_c[var_a]);
        var_a = address(msg.sender);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_026d4d6e(var_d); // staticcall
        address var_d = address(msg.sender);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_b217c74a(var_d); // staticcall
        require(0, "Boost: convicted, the stake is lost");
        if (((var_j + 0x60) > 0xffffffffffffffff) | ((var_j + 0x60) < var_j)) {
            uint256 var_j = var_j + 0x60;
            require(((var_j + 0x60) > 0xffffffffffffffff) | ((var_j + 0x60) < var_j));
            var_j = var_j + 0x60;
            require(((var_j + 0x60) > 0xffffffffffffffff) | ((var_j + 0x60) < var_j));
            require(((var_j + 0x60) > 0xffffffffffffffff) | ((var_j + 0x60) < var_j));
        }
        require(0x20 > ret0.length);
        require(((var_j + 0x20) > 0xffffffffffffffff) | ((var_j + 0x20) < var_j));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_j = var_j + 0x20;
        require(((var_j + 0x20) - var_j) < 0x20);
        var_e = address(msg.sender);
        var_f = uint64(storage_map_c[var_a]);
        uint256 var_g = var_j.length;
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_b217c74a(var_e, var_f, var_g, var_r); // staticcall
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0xee097924
    /// @custom:signature   forfeit(address arg0, address arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function forfeit(address arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).payBook(); // staticcall
        require(msg.sender - 0, "Boost: not the pay book");
        address var_e = address(arg0);
        require(!storage_map_a[var_e], CustomError_5274afe7());
        var_e = address(arg0);
        storage_map_a[var_e] = 0;
        storage_map_a[var_e] = 0;
        var_e = uint32(storage_map_a[var_e]);
        storage_map_a[var_e] = (uint64(block.timestamp)) | (uint192(storage_map_a[var_e]));
        require((0x01 + (uint32(storage_map_a[var_e]))) > 0xffffffff, CustomError_5274afe7());
        var_e = address(arg0);
        storage_map_a[var_e] = (uint224(storage_map_a[var_e])) | (uint32(0x01 + (storage_map_a[var_e])));
        require(!storage_map_a[var_e], CustomError_5274afe7());
        require(address(arg0) == (address(arg1)), CustomError_5274afe7());
        require(address(arg1), CustomError_5274afe7());
        require(0x2328 - ((storage_map_a[var_e] * 0x2328) / storage_map_a[var_e]), CustomError_5274afe7());
        require(storage_map_a[var_e] - ((storage_map_a[var_e] * 0x2328) / 0x2710) > storage_map_a[var_e], CustomError_5274afe7());
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(burnt > (burnt + (storage_map_a[var_e] - ((storage_map_a[var_e] * 0x2328) / 0x2710))), CustomError_5274afe7());
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        burnt = burnt + (storage_map_a[var_e] - ((storage_map_a[var_e] * 0x2328) / 0x2710));
        require((storage_map_a[var_e] * 0x2328) / 0x2710, CustomError_5274afe7());
        var_e = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_g = address(arg1);
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).many_msg_babbage(var_g); // call
        require(!(success & (var_e == 0x01)), CustomError_5274afe7());
        require(bytes1(!success));
        var_i = var_i;
        require(!((!ret0.length) & (address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).code.length) & (success)), CustomError_5274afe7());
        require(0x20 > ret0.length);
        require(((var_i + 0x20) > 0xffffffffffffffff) | ((var_i + 0x20) < var_i));
        uint256 var_i = var_i + 0x20;
        require(((var_i + 0x20) - var_i) < 0x20);
        require(var_i.length - (address(var_i.length)));
    }
    
    /// @custom:selector    0xf0d4de01
    /// @custom:signature   Unresolved_f0d4de01(address arg0) public view returns (uint64)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f0d4de01(address arg0) public view returns (uint64) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return uint64(storage_map_c[var_a]);
    }
    
    /// @custom:selector    0x1a5eb6ff
    /// @custom:signature   endedAt(address arg0, uint32 arg1) public view returns (uint64)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function endedAt(address arg0, uint32 arg1) public view returns (uint64) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (uint32(arg1)));
        var_a = uint32(arg1);
        return uint64(storage_map_c[var_a]);
    }
    
    /// @custom:selector    0xfc8babf2
    /// @custom:signature   boost(uint32 arg0) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function boost(uint32 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(uint32(arg0) == 0xffffffff, "Boost: a priority ticket keeps its own rule");
        var_b = 0x20;
        address var_f = address(msg.sender);
        require(storage_map_f[var_f]);
        var_f = address(msg.sender);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_026d4d6e(var_b); // staticcall
        address var_b = address(msg.sender);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_b217c74a(var_b); // staticcall
        require(0, "Boost: convicted, the stake is lost");
        var_b = 0x20;
        var_f = msg.sender;
        require(!storage_map_f[var_f]);
        require(((var_j + 0x60) > 0xffffffffffffffff) | ((var_j + 0x60) < var_j));
        uint256 var_j = var_j + 0x60;
        require(((var_j + 0x60) > 0xffffffffffffffff) | ((var_j + 0x60) < var_j));
        var_j = var_j + 0x60;
        require(((var_j + 0x60) > 0xffffffffffffffff) | ((var_j + 0x60) < var_j));
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_026d4d6e(var_b); // staticcall
        if (0x20 > ret0.length) {
        }
        require(0x20 > ret0.length);
        require(((var_j + 0x20) > 0xffffffffffffffff) | ((var_j + 0x20) < var_j));
        var_j = var_j + 0x20;
        require(((var_j + 0x20) - var_j) < 0x20);
        require(var_j.length - var_j.length, "Boost: convicted, the stake is lost");
        require(var_j.length, "Boost: convicted, the stake is lost");
        var_r = 0x6f73740000000000000000000000000000000000000000000000000000000000;
        require(0x20 > ret0.length);
        require(((var_j + 0x20) > 0xffffffffffffffff) | ((var_j + 0x20) < var_j));
        var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_j = var_j + 0x20;
        require(((var_j + 0x20) - var_j) < 0x20);
        var_c = address(msg.sender);
        var_d = uint64(storage_map_f[var_f]);
        uint256 var_e = var_j.length;
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_b217c74a(var_c, var_d, var_e, var_r); // staticcall
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x08185f93
    /// @custom:signature   free(uint256 arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function free(uint256 arg0, uint256 arg1) public payable returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(!arg0);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_daddb179(var_b); // staticcall
        uint256 var_b = arg1;
        (bool success, bytes memory ret0) = address(0).Unresolved_a26f27f4(var_b); // staticcall
        require(0);
        require(0 > 0x093a80);
        var_c = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(block.timestamp < 0x093a80);
        return 0;
        var_b = arg1;
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_e30e3f02(var_b); // staticcall
        require(0);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0);
        var_b = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_92f65d9c(var_b); // staticcall
        return !(!(uint64(var_c)) > arg0);
        require(0xe0 > ret0.length);
        require(((var_e + 0xe0) > 0xffffffffffffffff) | ((var_e + 0xe0) < var_e));
        uint256 var_e = var_e + 0xe0;
        require(((var_e + 0xe0) - var_e) < 0xe0);
        require(((var_e + 0xe0) > 0xffffffffffffffff) | ((var_e + 0xe0) < var_e));
        var_e = var_e + 0xe0;
        require(var_e.length - (uint64(var_e.length)));
        return 0;
        require(0x20 > ret0.length);
        require(((var_e + 0x20) > 0xffffffffffffffff) | ((var_e + 0x20) < var_e));
        var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
        require(var_e.length);
        return var_e.length;
        require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > var_e.length);
        var_c = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_g = var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_92f65d9c(var_g); // staticcall
        return !(!(uint64(var_c)) > arg0);
        if (0xe0 > ret0.length) {
        }
        require(!0);
        return 0;
        require(0x40 > ret0.length);
        require(((var_e + 0x40) > 0xffffffffffffffff) | ((var_e + 0x40) < var_e));
        var_e = var_e + 0x40;
        require(((var_e + 0x40) - var_e) < 0x40);
        if (var_e.length - var_e.length) {
            require(var_e.length - var_e.length);
        }
        require(0x20 > ret0.length);
        require(((var_e + 0x20) > 0xffffffffffffffff) | ((var_e + 0x20) < var_e));
        var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
        require(var_e.length - (address(var_e.length)));
        return 0;
    }
    
    /// @custom:selector    0x65653bb9
    /// @custom:signature   Unresolved_65653bb9(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_65653bb9(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg0 - (arg1), "Boost: lengths differ");
        require(arg0 > 0xffffffffffffffff);
        require(((var_g + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_g));
        uint256 var_g = var_g + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(arg0 > 0xffffffffffffffff);
        var_h = msg.data[4:4];
        require(0 < (arg0));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
        require(!0 < (arg1));
        require((0 + (arg1 + 0x20)) - (uint32(0 + (arg1 + 0x20))));
        require(((var_g + 0x60) > 0xffffffffffffffff) | ((var_g + 0x60) < var_g));
        var_g = var_g + 0x60;
        var_e = keccak256(var_h);
        require(0 < storage_map_a[var_e]);
        require(0 > (0 + storage_map_a[var_e]));
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((0 + storage_map_a[var_e]) >> 0x01) < storage_map_a[var_e]);
        var_e = keccak256(var_e);
        require(!(uint64(storage_map_b[var_e])) < arg2);
        require(((0 + storage_map_a[var_e]) >> 0x01) > (((0 + storage_map_a[var_e]) >> 0x01) + 0x01));
        require(!0);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0);
        return abi.encodePacked(0x20, var_g.length);
    }
    
    /// @custom:selector    0x98807d84
    /// @custom:signature   staked(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function staked(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_c[var_a];
    }
    
    /// @custom:selector    0xda1af3f6
    /// @custom:signature   Unresolved_da1af3f6(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_da1af3f6(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_c[var_a];
    }
}