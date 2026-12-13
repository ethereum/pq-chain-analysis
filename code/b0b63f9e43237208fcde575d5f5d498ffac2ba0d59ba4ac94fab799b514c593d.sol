// heimdall 0.9.2 (decompile), runtime code of 0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1, read at block 26,590,000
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
    uint256 public constant DRAW_DELAY = 60;
    uint256 public constant MAX_DRAWS = 2;
    uint256 public constant MIN_DEPOSIT = 1000000000000000000;
    uint256 public constant token = 1289837386427056806448624622383713362776891625052;
    uint256 public constant unresolved_119b2a9d = 3;
    uint256 public constant VOID = 4;
    uint256 public constant unresolved_74070c25 = 1;
    bytes public constant unresolved_40a8c537 = ;
    uint256 public constant escrow = 1072786948246346069455269378219238065609926454283;
    uint256 public constant unresolved_eb15712b = 86400;
    uint256 public constant MAX_TRIES = 24;
    uint256 public constant boost = 825554316144519649110351255616188552293405726315;
    uint256 public constant unresolved_c3d38195 = 9223372036854775808;
    uint256 public constant tickets = 581409614303370173940515182514315778117531718486;
    uint256 public constant unresolved_938f1032 = 3600;
    uint256 public constant beacons = 579007861575267054901100916107263181183312816912;
    uint256 public constant unresolved_a29bdd00 = 128;
    uint256 public constant unresolved_7506c980 = 2;
    uint256 public constant launchpad = 862518998177323937412877333085147193179650499411;
    uint256 public constant MAX_ENTRIES = 16;
    
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    uint256 public caseCount;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_n;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_k;
    
    event Event_611fdb1d();
    event Answered(uint256, address, uint8);
    event Event_e3d8c22f();
    event Offered(uint256, address, uint256, uint256, uint256);
    event Event_61cbbce3();
    
    /// @custom:selector    0xebde028e
    /// @custom:signature   Unresolved_ebde028e(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ebde028e(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x3b304147
    /// @custom:signature   draw(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function draw(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, "Court: nothing to draw");
        uint256 var_a = arg0;
        uint256 var_b = 0;
        require(bytes1(storage_map_b[var_a] >> 0xe8) == 0x01, "Court: nothing to draw");
        require(!(address(storage_map_c[var_a])), "Court: nothing to draw");
        require(!(!address(storage_map_c[var_a])), "Court: nothing to draw");
        uint256 var_d = uint64(storage_map_b[var_a] >> 0xa0);
        (bool success, bytes memory ret0) = address(0x656b9c47e896a4b615b6a766e317fa72c6396b10).Unresolved_989a3317(var_d); // staticcall
        require(!uint64(var_b));
        require(((var_j + 0x80) > 0xffffffffffffffff) | ((var_j + 0x80) < var_j));
        uint256 var_j = var_j + 0x80;
        var_a = (storage_map_d[var_a]) >> 0xe0;
        require(0 < 0x18);
        require(!0 < 0x18);
        require(!address(storage_map_c[var_a]));
        require((bytes1(storage_map_e[var_a] >> 0x68) + 0x01) > 0xff);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_e[var_a] = (uint248(storage_map_e[var_a])) | (bytes1(((storage_map_e[var_a] >> 0x68) + 0x01) << 0x68));
        storage_map_c[var_a] = uint96(storage_map_c[var_a]);
        require(bytes1(storage_map_b[var_a] >> 0xe0) == 0xff);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = (uint248(storage_map_b[var_a])) | (bytes1(((storage_map_b[var_a] >> 0xe0) + 0x01) << 0xe0));
        require(bytes1((storage_map_b[var_a] >> 0xe0) + 0x01) < 0x02);
        require(!(bytes1((storage_map_b[var_a] >> 0xe0) + 0x01)) < 0x02);
        var_a = (storage_map_d[var_a]) >> 0xe0;
        require((storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > storage_map_a[var_a]);
        storage_map_a[var_a] = storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
        require(!address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).code.length);
        uint256 var_m = (storage_map_c[var_a]) >> 0xc0;
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_7c339b93(var_m); // call
        require(!address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).code.length);
        var_m = uint64(storage_map_e[var_a]);
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_7c339b93(var_m); // call
        storage_map_b[var_a] = 0x030000000000000000000000000000000000000000000000000000000000 | (uint248(storage_map_b[var_a]));
        var_m = (storage_map_c[var_a]) >> 0xc0;
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_b1eb0fb7(var_m); // staticcall
        var_a = var_n;
        var_m = uint64(storage_map_e[var_a]);
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_b1eb0fb7(var_m); // staticcall
        var_a = var_n;
        storage_map_a[var_a] = 0;
        storage_map_a[var_a] = 0;
        require(bytes1(storage_map_f[var_a] >> 0xd0));
        require(bytes1(storage_map_f[var_a] >> 0xc8));
        require((bytes1(storage_map_e[var_a] >> 0x68) + 0) > 0xff);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(bytes1((storage_map_e[var_a] >> 0x68) + 0)) < 0x02);
        require(storage_map_a[var_a] >> 0xa0);
        var_m = address(storage_map_b[var_a]);
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).Unresolved_a9059cbb(var_m); // call
        require(!0);
        require((storage_map_a[var_a] >> 0xa0) - (storage_map_a[var_a] >> 0xa0));
        require((storage_map_a[var_a] >> 0xa0) - (storage_map_a[var_a] >> 0xa0) > (storage_map_a[var_a] >> 0xa0));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_m = address(storage_map_a[var_a]);
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).Unresolved_a9059cbb(var_m); // call
        require(!0, "Court: transfer failed");
        var_a = var_a;
        emit Event_611fdb1d(arg0, !(!bytes1(storage_map_f[var_a] >> 0xc8)), !(!bytes1(storage_map_f[var_a] >> 0xd0)), storage_map_a[var_a] >> 0xa0);
        return ;
        require(0x20 > ret0.length);
        require(((var_j + 0x20) > 0xffffffffffffffff) | ((var_j + 0x20) < var_j));
        var_j = var_j + 0x20;
        require(((var_j + 0x20) - var_j) < 0x20);
        require(var_j.length - var_j.length, "Court: transfer failed");
        require(!var_j.length, "Court: transfer failed");
        var_a = var_a;
        emit Event_611fdb1d(arg0, !(!bytes1(storage_map_f[var_a] >> 0xc8)), !(!bytes1(storage_map_f[var_a] >> 0xd0)), storage_map_a[var_a] >> 0xa0);
        return ;
        var_a = var_a;
        emit Event_611fdb1d(arg0, !(!bytes1(storage_map_f[var_a] >> 0xc8)), !(!bytes1(storage_map_f[var_a] >> 0xd0)), storage_map_a[var_a] >> 0xa0);
        return ;
        require(0x20 > ret0.length);
        require(((var_j + 0x20) > 0xffffffffffffffff) | ((var_j + 0x20) < var_j));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_j = var_j + 0x20;
        require(((var_j + 0x20) - var_j) < 0x20);
        if (!((storage_map_a[var_a] >> 0xa0) * ((storage_map_e[var_a] >> 0x68) + 0) / (storage_map_a[var_a] >> 0xa0) == ((storage_map_e[var_a] >> 0x68) + 0)) | (!storage_map_a[var_a] >> 0xa0)) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(!((storage_map_a[var_a] >> 0xa0) * (bytes1((storage_map_e[var_a] >> 0x68) + 0)) / (storage_map_a[var_a] >> 0xa0) == (bytes1((storage_map_e[var_a] >> 0x68) + 0))) | (!storage_map_a[var_a] >> 0xa0));
        }
        require(0x0200 > ret0.length);
        require(((var_j + 0x0200) > 0xffffffffffffffff) | ((var_j + 0x0200) < var_j));
        var_j = var_j + 0x0200;
        require(((var_j + 0x0200) - var_j) < 0x0200);
        require(((var_j + 0x0200) > 0xffffffffffffffff) | ((var_j + 0x0200) < var_j));
        var_j = var_j + 0x0200;
        require(var_j.length - (address(var_j.length)));
        require(var_v - (uint64(var_v)));
        require(var_x - (uint24(var_x)));
        require(var_z - (var_z));
        require(var_ab - (address(var_ab)));
        if (0x0200 > ret0.length) {
        }
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_f[var_a] = (uint40(block.timestamp << 0xd8)) | (uint216(storage_map_f[var_a]));
        require((block.timestamp + 0x3c) < block.timestamp);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_m = block.timestamp + 0x3c;
        (bool success, bytes memory ret0) = address(0x656b9c47e896a4b615b6a766e317fa72c6396b10).roundAt(var_m); // staticcall
        storage_map_b[var_a] = storage_map_a[var_a] | (uint192(storage_map_b[var_a]));
        var_a = (storage_map_d[var_a]) >> 0xe0;
        storage_map_c[var_a] = (uint224(storage_map_c[var_a])) | (uint32(storage_map_a[var_a] << 0xa0));
        if ((block.timestamp + 0x3c) > (block.timestamp + 0x0e4c)) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            storage_map_f[var_a] = (uint40((block.timestamp + 0x0e4c) << 0xa0)) | (uint216(storage_map_f[var_a]));
            emit Event_e3d8c22f(arg0, bytes1(storage_map_b[var_a] >> 0xe0), uint64(storage_map_b[var_a] >> 0xa0));
            return ;
            if (0x20 > ret0.length) {
            }
            if (block.timestamp > (uint40(storage_map_e[var_a] >> 0x40))) {
            }
            require((block.timestamp + 0x3c) > (block.timestamp + 0x0e4c), "Court: that drand round is not on Ethereum yet");
        }
        if (0x40 > ret0.length) {
        }
        require(!(!block.timestamp > (uint40(storage_map_f[var_a] >> 0xa0))), "Court: nothing to draw");
        if ((storage_map_b[var_a] >> 0xe8) == 0x01) {
        }
    }
    
    /// @custom:selector    0x66eff206
    /// @custom:signature   prune(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function prune(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60, "Court: a case draws from that pool");
        var_a = arg1;
        require(storage_map_a[var_a], "Court: a case draws from that pool");
        var_a = arg1;
        require(!arg2 < storage_map_a[var_a]);
        var_a = keccak256(var_a);
        uint256 var_d = arg0;
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_09c79735(var_d); // staticcall
        require(0);
        var_d = arg0;
        (bool success, bytes memory ret0) = address(0x9714b08495fac98bc19fd15b6fc4049c19c1a353).Unresolved_badc2dff(var_d); // staticcall
        require(!(uint96(var_a)), "Court: its wallet holds what it stands for");
        var_a = address(storage_map_g[var_a] >> 0);
        require(block.timestamp < (uint40(storage_map_a[var_a] >> 0x30)), "Court: its wallet holds what it stands for");
        require(((var_h + 0xc0) > 0xffffffffffffffff) | ((var_h + 0xc0) < var_h), "Court: its wallet holds what it stands for");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_h = var_h + 0xc0;
        require(!(!uint16(var_o)), "Court: its wallet holds what it stands for");
        require(uint40(var_p) > block.timestamp, "Court: its wallet holds what it stands for");
        var_a = arg1;
        var_a = address(storage_map_g[var_a] >> 0);
        require(!(0 < 0x10), "Court: its wallet holds what it stands for");
        require(!(storage_map_a[var_a] > 0x10), "Court: its wallet holds what it stands for");
        require((storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > storage_map_a[var_a], "Court: its wallet holds what it stands for");
        require(!((storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < storage_map_a[var_a]), "Court: its wallet holds what it stands for");
        var_r = 0x20;
        require(uint40(var_v) > (uint40(var_v) + 0x015180));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(uint40(var_v) + 0x015180) < block.timestamp);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_026d4d6e(var_r); // staticcall
        uint256 var_r = address(storage_map_g[var_a] >> 0);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_b217c74a(var_r); // staticcall
        if (0) {
        }
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        if (var_h.length - var_h.length) {
            require(var_h.length - var_h.length);
        }
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        var_s = address(storage_map_g[var_a] >> 0);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_b217c74a(var_s); // staticcall
        if (0x20 > ret0.length) {
        }
        if (!uint16(var_o)) {
        }
        if (((var_h + 0xc0) > 0xffffffffffffffff) | ((var_h + 0xc0) < var_h)) {
            if (0x0100 > ret0.length) {
            }
            require(((var_h + 0xc0) > 0xffffffffffffffff) | ((var_h + 0xc0) < var_h));
        }
    }
    
    /// @custom:selector    0x80cd2464
    /// @custom:signature   offer(uint256 arg0, uint256 arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function offer(uint256 arg0, uint256 arg1, uint256 arg2) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        uint256 var_b = arg0;
        (bool success, bytes memory ret0) = address(0x9714b08495fac98bc19fd15b6fc4049c19c1a353).Unresolved_8ad045f4(var_b); // staticcall
        require(arg1 < arg2, "Court: not stages of that model");
        require(!(!arg2 > 0), "Court: not stages of that model");
        var_b = arg0;
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_09c79735(var_b); // staticcall
        require(0);
        var_b = arg0;
        (bool success, bytes memory ret0) = address(0x9714b08495fac98bc19fd15b6fc4049c19c1a353).Unresolved_badc2dff(var_b); // staticcall
        require(!(uint96(var_e)), "Court: nothing to add, or too many at once");
        require(!0, "Court: nothing to add, or too many at once");
        require(!(0 < 0x10), "Court: nothing to add, or too many at once");
        require(arg1 < arg2, "Court: nothing to add, or too many at once");
        var_e = arg1;
        var_e = arg1;
        var_e = msg.sender;
        require(storage_map_i[var_e] < 0x10, "Court: nothing to add, or too many at once");
        var_e = msg.sender;
        require(0x10 > storage_map_i[var_e], "Court: nothing to add, or too many at once");
        require(0 > 0x10, "Court: nothing to add, or too many at once");
        var_e = msg.sender;
        require((0x10 - storage_map_i[var_e]) > 0x10, "Court: nothing to add, or too many at once");
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_i[var_e] < 0x010000000000000000), "Court: nothing to add, or too many at once");
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_i[var_e] = storage_map_i[var_e] + 0x01;
        require(!(storage_map_i[var_e] < storage_map_i[var_e]), "Court: nothing to add, or too many at once");
        require(0, "Court: nothing to add, or too many at once");
        require(!(!0 > 0x80), "Court: nothing to add, or too many at once");
        emit Offered(arg0, msg.sender, arg1, arg2, 0x10);
        return ;
        require(!0, "Court: nothing to add, or too many at once");
        emit Offered(arg0, msg.sender, arg1, arg2, 0x10);
        return ;
        var_e = address(msg.sender);
        require(block.timestamp < (uint40(storage_map_i[var_e] >> 0x30)));
        require(((var_k + 0xc0) > 0xffffffffffffffff) | ((var_k + 0xc0) < var_k));
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_k = var_k + 0xc0;
        require(uint16(var_o));
        require(uint40(var_p) > block.timestamp);
        require(uint40(var_q) > (uint40(var_q) + 0x015180));
        require(!(uint40(var_q) + 0x015180) < block.timestamp);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_026d4d6e(var_s); // staticcall
        address var_s = address(msg.sender);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_b217c74a(var_s); // staticcall
        if (0) {
        }
        require(0x20 > ret0.length);
        require(((var_k + 0x20) > 0xffffffffffffffff) | ((var_k + 0x20) < var_k));
        var_k = var_k + 0x20;
        require(((var_k + 0x20) - var_k) < 0x20);
        if (var_k.length - var_k.length) {
            require(var_k.length - var_k.length);
        }
        require(0x20 > ret0.length);
        require(((var_k + 0x20) > 0xffffffffffffffff) | ((var_k + 0x20) < var_k));
        var_k = var_k + 0x20;
        require(((var_k + 0x20) - var_k) < 0x20);
        var_t = address(msg.sender);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_b217c74a(var_t); // staticcall
        if (0x20 > ret0.length) {
        }
        if (!uint16(var_o)) {
        }
        if (((var_k + 0xc0) > 0xffffffffffffffff) | ((var_k + 0xc0) < var_k)) {
            if (0x0100 > ret0.length) {
            }
            if (0) {
            }
            require(((var_k + 0xc0) > 0xffffffffffffffff) | ((var_k + 0xc0) < var_k), "Court: not stages of that model");
        }
        require(!(arg1 < arg2), "Court: not stages of that model");
        if (0xc0 > ret0.length) {
        }
    }
    
    /// @custom:selector    0xb4a539f4
    /// @custom:signature   Unresolved_b4a539f4(uint16 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint64 arg5, uint32 arg6) public payable returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint64", "bytes8", "int64"]
    /// @param              arg6 ["uint32", "bytes4", "int32"]
    function Unresolved_b4a539f4(uint16 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint64 arg5, uint32 arg6) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1 * 0xe0)) + 0x24) > msg.data.length);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg1, "Court: one to 16 tickets, each with its proof");
        require(!(arg1 > 0x10), "Court: one to 16 tickets, each with its proof");
        require(!(arg1 > 0x10), "Court: one to 16 tickets, each with its proof");
        require(!(!(arg1) > 0x10), "Court: one to 16 tickets, each with its proof");
        address var_f = msg.sender;
        require(!arg0 > (uint32(storage_map_k[var_f])));
        require(!arg0 > (uint32(storage_map_k[var_f])));
        uint16 var_b = arg0;
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_bba97ceb(var_b); // staticcall
        require(!0);
        var_b = arg0;
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_92f65d9c(var_b); // staticcall
        require(!0 < (arg1));
        require(((msg.data.length - (arg1 + 0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc) < 0xe0);
        require(((var_h + 0xe0) > 0xffffffffffffffff) | ((var_h + 0xe0) < var_h));
        var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(msg.data[(arg1 + 0) + 0x24] - (address(msg.data[(arg1 + 0) + 0x24])));
        require(msg.data[(arg1 + 0) + 0x44] - (uint32(msg.data[(arg1 + 0) + 0x44])));
        require(msg.data[(arg1 + 0) + 0x64] - (bytes1(msg.data[(arg1 + 0) + 0x64])));
        require(msg.data[(arg1 + 0) + 0xa4] - (uint64(msg.data[(arg1 + 0) + 0xa4])));
        require(msg.data[(arg1 + 0) + 0xc4] - (uint32(msg.data[(arg1 + 0) + 0xc4])));
        if (uint16(storage_map_k[var_f] >> 0x20)) {
            if (uint40(storage_map_k[var_f] >> 0x80) > (uint40(storage_map_k[var_f] >> 0x80) + 0x015180)) {
                var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                require(uint16(storage_map_k[var_f] >> 0x20));
                require(uint40(storage_map_k[var_f] >> 0x80) > (uint40(storage_map_k[var_f] >> 0x80) + 0x015180));
                storage_map_l[var_f] = (uint224(storage_map_l[var_f])) | (uint32(storage_map_k[var_f]));
                storage_map_l[var_f] = (uint240(storage_map_l[var_f])) | (uint16((storage_map_k[var_f] >> 0x20) << 0x20));
                storage_map_l[var_f] = (uint40(storage_map_k[var_f])) | (uint216(storage_map_l[var_f]));
                storage_map_l[var_f] = (uint40(storage_map_k[var_f])) | (uint216(storage_map_l[var_f]));
                storage_map_l[var_f] = (uint40(storage_map_k[var_f])) | (uint216(storage_map_l[var_f]));
                storage_map_l[var_f] = (uint64(storage_map_k[var_f])) | (uint192(storage_map_l[var_f]));
                require((uint40(storage_map_k[var_f] >> 0x80) + 0x015180) < block.timestamp);
                var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                var_h = var_h + 0xc0;
                var_j = uint16(arg1);
                storage_map_k[var_f] = (uint64(var_j << 0xa8)) | (uint32(arg0) | (uint24(storage_map_k[var_f])) | (uint16(arg1 << 0x20)) | (uint40(block.timestamp << 0x30)) | (uint40((storage_map_k[var_f] >> 0x58) << 0x58)) | (uint40(var_f << 0x80)));
                emit Event_61cbbce3(msg.sender, arg0, (arg1));
                return ;
                require(((var_h + 0xc0) > 0xffffffffffffffff) | ((var_h + 0xc0) < var_h));
                var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                var_h = var_h + 0x40;
                var_f = msg.sender;
                require(((var_h + 0x40) > 0xffffffffffffffff) | ((var_h + 0x40) < var_h));
                storage_map_k[var_f] = 0;
                require(0 < 0x02);
            }
        }
        require(0xe0 > ret0.length);
        require(((var_h + 0xe0) > 0xffffffffffffffff) | ((var_h + 0xe0) < var_h));
        var_h = var_h + 0xe0;
        require(((var_h + 0xe0) - var_h) < 0xe0);
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        require(var_h.length - var_h.length, "Court: the list has left the ring");
        require(!var_h.length, "Court: the list has left the ring");
        uint16 var_c = arg0;
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).listAt(var_c); // staticcall
        if (0xe0 > ret0.length) {
        }
        require(arg0 == (uint32(storage_map_k[var_f])), "Court: no newer list, nor more tickets");
        require(!(arg0 == (uint32(storage_map_k[var_f]))), "Court: no newer list, nor more tickets");
        require(arg1, "Court: one to 16 tickets, each with its proof");
        require(arg1, "Court: one to 16 tickets, each with its proof");
        require(!(arg1), "Court: one to 16 tickets, each with its proof");
    }
    
    /// @custom:selector    0x295d1bb6
    /// @custom:signature   poolOf(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function poolOf(uint256 arg0, uint256 arg1) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        var_a = arg1;
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0xfac7f7a6
    /// @custom:signature   judged(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function judged(bytes32 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0xcc74d3a1
    /// @custom:signature   Unresolved_cc74d3a1(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_cc74d3a1(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        var_a = arg1;
        require(!arg2 < storage_map_a[var_a]);
        var_a = keccak256(var_a);
        return address(storage_map_g[var_a] >> 0);
    }
    
    /// @custom:selector    0x47056d0b
    /// @custom:signature   Unresolved_47056d0b(uint256 arg0, uint256 arg1, address arg2) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_47056d0b(uint256 arg0, uint256 arg1, address arg2) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg2 - (address(arg2)));
        var_a = arg1;
        var_a = address(arg2);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x2d60b07d
    /// @custom:signature   Unresolved_2d60b07d(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, address arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint256 arg23, uint256 arg24, uint256 arg25, uint256 arg26, uint256 arg27, uint256 arg28, uint256 arg29, uint256 arg30, uint256 arg31) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg18 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg20 ["uint256", "bytes32", "int256"]
    /// @param              arg21 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    /// @param              arg27 ["uint256", "bytes32", "int256"]
    /// @param              arg28 ["uint256", "bytes32", "int256"]
    /// @param              arg29 ["uint256", "bytes32", "int256"]
    /// @param              arg30 ["uint256", "bytes32", "int256"]
    /// @param              arg31 ["uint256", "bytes32", "int256"]
    function Unresolved_2d60b07d(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, address arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint256 arg23, uint256 arg24, uint256 arg25, uint256 arg26, uint256 arg27, uint256 arg28, uint256 arg29, uint256 arg30, uint256 arg31) public payable {
        require(msg.value);
        require(0x01e0 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg15 > 0xffffffffffffffff);
        require(arg15 > 0xffffffffffffffff);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdfc + msg.data.length) < 0x01e0);
        require(arg31 > 0xffffffffffffffff);
        require(arg31 > 0xffffffffffffffff);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(arg0)), "Court: only the receipt's buyer accuses");
        require(arg0 - (address(arg0)));
        uint256 var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_fc484a8c(var_b); // staticcall
        require(arg15 - 0x41);
        require(((arg15 + 0x20) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(arg16 - (address(arg16)));
        var_b = address(arg16);
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_fc484a8c(var_b); // staticcall
        require(0x20 > ret0.length);
        require(((var_q + 0x20) > 0xffffffffffffffff) | ((var_q + 0x20) < var_q));
        uint256 var_q = var_q + 0x20;
        require(((var_q + 0x20) - var_q) < 0x20);
        address var_r = ecrecover(0, bytes1((arg15 + 0x20) + 0x40), (arg15 + 0x20), ((arg15 + 0x20) + 0x20));
        require(!var_w);
        require(!address(var_r));
        require(arg16 - (address(arg16)));
        var_b = address(arg16);
        var_c = arg17;
        var_d = arg18;
        var_e = arg19;
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_fc484a8c(var_b, var_c, var_d, var_e); // staticcall
        if (0x20 > ret0.length) {
        }
        require(0x20 > ret0.length);
        require(((var_q + 0x20) > 0xffffffffffffffff) | ((var_q + 0x20) < var_q));
        var_q = var_q + 0x20;
        require(((var_q + 0x20) - var_q) < 0x20);
        if (arg15 - 0x41) {
            require(arg15 - 0x41);
        }
    }
    
    /// @custom:selector    0x545b34b0
    /// @custom:signature   stampOf(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function stampOf(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        require(arg1 < (uint40(storage_map_a[var_a] >> 0x30)));
        require(((var_c + 0xc0) > 0xffffffffffffffff) | ((var_c + 0xc0) < var_c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + 0xc0;
        require(uint16(var_k));
        require(uint40(var_l) > arg1);
        return 0;
        require(uint40(var_n) > (uint40(var_n) + 0x015180));
        require(!(uint40(var_n) + 0x015180) < arg1);
        require((uint40(var_n) + 0x015180) < arg1);
        return 0;
        return uint16(var_k);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_026d4d6e(var_o); // staticcall
        address var_o = address(arg0);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_b217c74a(var_o); // staticcall
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        require(var_c.length - var_c.length);
        require(var_c.length);
        return uint16(var_k);
        return 0;
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        var_p = address(arg0);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_b217c74a(var_p); // staticcall
        if (0x20 > ret0.length) {
        }
        require(!uint16(var_k));
        return 0;
        require(((var_c + 0xc0) > 0xffffffffffffffff) | ((var_c + 0xc0) < var_c));
    }
    
    /// @custom:selector    0x0eaf641a
    /// @custom:signature   Unresolved_0eaf641a(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0eaf641a(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0xedd004e5
    /// @custom:signature   next(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function next(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, "Court: its referee may still answer");
        uint256 var_a = arg0;
        require(bytes1(storage_map_b[var_a] >> 0xe8) == 0x01, "Court: its referee may still answer");
        require(!(block.timestamp > (uint40(storage_map_f[var_a] >> 0xa0))), "Court: its referee may still answer");
        require(!address(storage_map_c[var_a]));
        require((bytes1(storage_map_e[var_a] >> 0x68) + 0x01) > 0xff);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_e[var_a] = (uint248(storage_map_e[var_a])) | (bytes1(((storage_map_e[var_a] >> 0x68) + 0x01) << 0x68));
        storage_map_c[var_a] = uint96(storage_map_c[var_a]);
        require(bytes1(storage_map_b[var_a] >> 0xe0) == 0xff);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = (uint248(storage_map_b[var_a])) | (bytes1(((storage_map_b[var_a] >> 0xe0) + 0x01) << 0xe0));
        require(bytes1((storage_map_b[var_a] >> 0xe0) + 0x01) < 0x02);
        require(!(bytes1((storage_map_b[var_a] >> 0xe0) + 0x01)) < 0x02);
        var_a = (storage_map_d[var_a]) >> 0xe0;
        require((storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > storage_map_a[var_a]);
        storage_map_a[var_a] = storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
        require(!address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).code.length);
        uint256 var_d = (storage_map_c[var_a]) >> 0xc0;
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_7c339b93(var_d); // call
        require(!address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).code.length);
        var_d = uint64(storage_map_e[var_a]);
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_7c339b93(var_d); // call
        storage_map_b[var_a] = 0x030000000000000000000000000000000000000000000000000000000000 | (uint248(storage_map_b[var_a]));
        var_d = (storage_map_c[var_a]) >> 0xc0;
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_b1eb0fb7(var_d); // staticcall
        var_a = var_i;
        var_d = uint64(storage_map_e[var_a]);
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_b1eb0fb7(var_d); // staticcall
        var_a = var_i;
        storage_map_a[var_a] = 0;
        storage_map_a[var_a] = 0;
        require(bytes1(storage_map_f[var_a] >> 0xd0));
        require(bytes1(storage_map_f[var_a] >> 0xc8));
        require((bytes1(storage_map_e[var_a] >> 0x68) + 0) > 0xff);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(bytes1((storage_map_e[var_a] >> 0x68) + 0)) < 0x02);
        require(storage_map_a[var_a] >> 0xa0);
        var_d = address(storage_map_b[var_a]);
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).Unresolved_a9059cbb(var_d); // call
        require(!0);
        require((storage_map_a[var_a] >> 0xa0) - (storage_map_a[var_a] >> 0xa0));
        require((storage_map_a[var_a] >> 0xa0) - (storage_map_a[var_a] >> 0xa0) > (storage_map_a[var_a] >> 0xa0));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_d = address(storage_map_a[var_a]);
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).Unresolved_a9059cbb(var_d); // call
        require(!0, "Court: transfer failed");
        var_a = var_a;
        emit Event_611fdb1d(arg0, !(!bytes1(storage_map_f[var_a] >> 0xc8)), !(!bytes1(storage_map_f[var_a] >> 0xd0)), storage_map_a[var_a] >> 0xa0);
        return ;
        require(0x20 > ret0.length);
        require(((var_l + 0x20) > 0xffffffffffffffff) | ((var_l + 0x20) < var_l));
        uint256 var_l = var_l + 0x20;
        require(((var_l + 0x20) - var_l) < 0x20);
        require(var_l.length - var_l.length, "Court: transfer failed");
        require(!var_l.length, "Court: transfer failed");
        var_a = var_a;
        emit Event_611fdb1d(arg0, !(!bytes1(storage_map_f[var_a] >> 0xc8)), !(!bytes1(storage_map_f[var_a] >> 0xd0)), storage_map_a[var_a] >> 0xa0);
        return ;
        var_a = var_a;
        emit Event_611fdb1d(arg0, !(!bytes1(storage_map_f[var_a] >> 0xc8)), !(!bytes1(storage_map_f[var_a] >> 0xd0)), storage_map_a[var_a] >> 0xa0);
        return ;
        require(0x20 > ret0.length);
        require(((var_l + 0x20) > 0xffffffffffffffff) | ((var_l + 0x20) < var_l));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_l = var_l + 0x20;
        require(((var_l + 0x20) - var_l) < 0x20);
        if (!((storage_map_a[var_a] >> 0xa0) * ((storage_map_e[var_a] >> 0x68) + 0) / (storage_map_a[var_a] >> 0xa0) == ((storage_map_e[var_a] >> 0x68) + 0)) | (!storage_map_a[var_a] >> 0xa0)) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(!((storage_map_a[var_a] >> 0xa0) * (bytes1((storage_map_e[var_a] >> 0x68) + 0)) / (storage_map_a[var_a] >> 0xa0) == (bytes1((storage_map_e[var_a] >> 0x68) + 0))) | (!storage_map_a[var_a] >> 0xa0));
        }
        require(0x0200 > ret0.length);
        require(((var_l + 0x0200) > 0xffffffffffffffff) | ((var_l + 0x0200) < var_l));
        var_l = var_l + 0x0200;
        require(((var_l + 0x0200) - var_l) < 0x0200);
        require(((var_l + 0x0200) > 0xffffffffffffffff) | ((var_l + 0x0200) < var_l));
        var_l = var_l + 0x0200;
        require(var_l.length - (address(var_l.length)));
        require(var_o - (uint64(var_o)));
        require(var_q - (uint24(var_q)));
        require(var_s - (var_s));
        require(var_u - (address(var_u)));
        if (0x0200 > ret0.length) {
        }
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_f[var_a] = (uint40(block.timestamp << 0xd8)) | (uint216(storage_map_f[var_a]));
        require((block.timestamp + 0x3c) < block.timestamp);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_d = block.timestamp + 0x3c;
        (bool success, bytes memory ret0) = address(0x656b9c47e896a4b615b6a766e317fa72c6396b10).roundAt(var_d); // staticcall
        storage_map_b[var_a] = storage_map_a[var_a] | (uint192(storage_map_b[var_a]));
        var_a = (storage_map_d[var_a]) >> 0xe0;
        storage_map_c[var_a] = (uint224(storage_map_c[var_a])) | (uint32(storage_map_a[var_a] << 0xa0));
        if ((block.timestamp + 0x3c) > (block.timestamp + 0x0e4c)) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            storage_map_f[var_a] = (uint40((block.timestamp + 0x0e4c) << 0xa0)) | (uint216(storage_map_f[var_a]));
            emit Event_e3d8c22f(arg0, bytes1(storage_map_b[var_a] >> 0xe0), uint64(storage_map_b[var_a] >> 0xa0));
            return ;
            if (0x20 > ret0.length) {
            }
            require((block.timestamp + 0x3c) > (block.timestamp + 0x0e4c), "Court: its referee may still answer");
        }
        require(!(bytes1(storage_map_b[var_a] >> 0xe8) == 0x01), "Court: its referee may still answer");
    }
    
    /// @custom:selector    0x820581c4
    /// @custom:signature   Unresolved_820581c4(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_820581c4(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - arg1);
        require(msg.sender - 0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b);
        var_a = storage_map_a[var_a];
        require(bytes1(storage_map_b[var_a] >> 0xe8) == 0x02);
        require(!(storage_map_b[var_a]) >> 0xf8);
        require(arg1);
        require((storage_map_c[var_a] >> 0xc0) - arg0);
        storage_map_f[var_a] = 0x010000000000000000000000000000000000000000000000000000 | (uint248(storage_map_f[var_a]));
        require(!bytes1(storage_map_e[var_a] >> 0x70));
        require(0 == (block.timestamp > 0x6b1861c0));
        uint256 var_d = address(storage_map_f[var_a]);
        (bool success, bytes memory ret0) = address(0x65d74f0cd185658817212125964ada48bad9d356).Unresolved_cc829c45(var_d); // call
        require(!0x909b22c74fe5b9b1063929d58987aad10f08966b);
        require(!(storage_map_b[var_a]) >> 0xf8);
        storage_map_b[var_a] = (bytes1(((storage_map_b[var_a] >> 0xf8) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) << 0xf8)) | (uint248(storage_map_b[var_a]));
        require(!bytes1((storage_map_b[var_a] >> 0xf8) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff));
        storage_map_b[var_a] = 0x030000000000000000000000000000000000000000000000000000000000 | (uint248(storage_map_b[var_a]));
        var_d = (storage_map_n[var_a]) >> 0xc0;
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_b1eb0fb7(var_d); // staticcall
        var_a = var_f;
        var_d = uint64(storage_map_e[var_a]);
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_b1eb0fb7(var_d); // staticcall
        var_a = var_f;
        storage_map_a[var_a] = 0;
        storage_map_a[var_a] = 0;
        require(bytes1(storage_map_f[var_a] >> 0xd0));
        require(!bytes1(storage_map_f[var_a] >> 0xd0));
        require((bytes1(storage_map_e[var_a] >> 0x68) + 0) > 0xff);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(bytes1((storage_map_e[var_a] >> 0x68) + 0)) < 0x02);
        require(storage_map_a[var_a] >> 0xa0);
        var_d = address(storage_map_b[var_a]);
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).Unresolved_a9059cbb(var_d); // call
        require(!0);
        require((storage_map_a[var_a] >> 0xa0) - (storage_map_a[var_a] >> 0xa0));
        require((storage_map_a[var_a] >> 0xa0) - (storage_map_a[var_a] >> 0xa0) > (storage_map_a[var_a] >> 0xa0));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_d = address(storage_map_a[var_a]);
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).Unresolved_a9059cbb(var_d); // call
        require(!0, "Court: transfer failed");
        var_a = var_a;
        emit Event_611fdb1d(storage_map_a[var_a], !(!bytes1(storage_map_f[var_a] >> 0xc8)), !(!bytes1(storage_map_f[var_a] >> 0xd0)), storage_map_a[var_a] >> 0xa0);
        return ;
        require(0x20 > ret0.length);
        require(((var_k + 0x20) > 0xffffffffffffffff) | ((var_k + 0x20) < var_k));
        uint256 var_k = var_k + 0x20;
        require(((var_k + 0x20) - var_k) < 0x20);
        require(var_k.length - var_k.length, "Court: transfer failed");
        require(!var_k.length, "Court: transfer failed");
        var_l = 0x436f7572743a207472616e73666572206661696c656400000000000000000000;
        var_a = var_a;
        emit Event_611fdb1d(storage_map_a[var_a], !(!bytes1(storage_map_f[var_a] >> 0xc8)), !(!bytes1(storage_map_f[var_a] >> 0xd0)), storage_map_a[var_a] >> 0xa0);
        return ;
        var_a = var_a;
        emit Event_611fdb1d(storage_map_a[var_a], !(!bytes1(storage_map_f[var_a] >> 0xc8)), !(!bytes1(storage_map_f[var_a] >> 0xd0)), storage_map_a[var_a] >> 0xa0);
        return ;
        require(0x20 > ret0.length);
        require(((var_k + 0x20) > 0xffffffffffffffff) | ((var_k + 0x20) < var_k));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_k = var_k + 0x20;
        require(((var_k + 0x20) - var_k) < 0x20);
        require(!((storage_map_a[var_a] >> 0xa0) * (bytes1((storage_map_e[var_a] >> 0x68) + 0)) / (storage_map_a[var_a] >> 0xa0) == (bytes1((storage_map_e[var_a] >> 0x68) + 0))) | (!storage_map_a[var_a] >> 0xa0));
        require(0x0200 > ret0.length);
        require(((var_k + 0x0200) > 0xffffffffffffffff) | ((var_k + 0x0200) < var_k));
        var_k = var_k + 0x0200;
        require(((var_k + 0x0200) - var_k) < 0x0200);
        require(((var_k + 0x0200) > 0xffffffffffffffff) | ((var_k + 0x0200) < var_k));
        var_k = var_k + 0x0200;
        require(var_k.length - (address(var_k.length)));
        require(var_o - (uint64(var_o)));
        require(var_q - (uint24(var_q)));
        require(var_s - (var_s));
        require(var_u - (address(var_u)));
        if (0x0200 > ret0.length) {
        }
        return ;
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_d = address(storage_map_f[var_a]);
        var_e = address(storage_map_n[var_a]);
        uint256 var_j = address(storage_map_d[var_a]);
        (bool success, bytes memory ret0) = address(0x909b22c74fe5b9b1063929d58987aad10f08966b).Unresolved_fbd4b04f(var_d, var_e, var_j, var_l); // call
        if (0 > 0) {
            if (0) {
                require(0 > 0, "Court: not the escrow");
                require(0, "Court: not the escrow");
            }
            require(0 > 0, "Court: not the escrow");
        }
        return ;
    }
    
    /// @custom:selector    0x8290213c
    /// @custom:signature   answer(uint256 arg0, uint8 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function answer(uint256 arg0, uint8 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (bytes1(arg1)));
        uint256 var_a = arg0;
        require(bytes1(storage_map_b[var_a] >> 0xe8) == 0x01, "Court: not this case's referee, or too late");
        require(msg.sender == (address(storage_map_c[var_a])), "Court: not this case's referee, or too late");
        require(!(msg.sender == (address(storage_map_c[var_a]))), "Court: not this case's referee, or too late");
        require(!(bytes1(arg1) < 0x01), "Court: no such side");
        require(!(!(bytes1(arg1)) > 0x04), "Court: no such side");
        emit Answered(arg0, msg.sender, bytes1(arg1));
        require(bytes1(arg1) == 0x04);
        require(!address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).code.length);
        uint256 var_d = (storage_map_c[var_a]) >> 0xc0;
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_7c339b93(var_d); // call
        require(!address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).code.length);
        var_d = uint64(storage_map_e[var_a]);
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_7c339b93(var_d); // call
        storage_map_b[var_a] = (bytes1(arg1 << 0xf0)) | (uint248(storage_map_b[var_a]));
        var_a = (storage_map_d[var_a]) >> 0xe0;
        require((storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > storage_map_a[var_a]);
        storage_map_a[var_a] = storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
        storage_map_b[var_a] = 0x030000000000000000000000000000000000000000000000000000000000 | (uint248(storage_map_b[var_a]));
        var_d = (storage_map_c[var_a]) >> 0xc0;
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_b1eb0fb7(var_d); // staticcall
        var_a = var_h;
        var_d = uint64(storage_map_e[var_a]);
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).Unresolved_b1eb0fb7(var_d); // staticcall
        var_a = var_h;
        storage_map_a[var_a] = 0;
        storage_map_a[var_a] = 0;
        require(bytes1(storage_map_f[var_a] >> 0xd0));
        require(bytes1(storage_map_f[var_a] >> 0xc8));
        require((bytes1(storage_map_e[var_a] >> 0x68) + 0) > 0xff);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(bytes1((storage_map_e[var_a] >> 0x68) + 0)) < 0x02);
        require(storage_map_a[var_a] >> 0xa0);
        var_d = address(storage_map_b[var_a]);
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).Unresolved_a9059cbb(var_d); // call
        require(!0);
        require((storage_map_a[var_a] >> 0xa0) - (storage_map_a[var_a] >> 0xa0));
        require((storage_map_a[var_a] >> 0xa0) - (storage_map_a[var_a] >> 0xa0) > (storage_map_a[var_a] >> 0xa0));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_d = address(storage_map_a[var_a]);
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).Unresolved_a9059cbb(var_d); // call
        require(!0, "Court: transfer failed");
        var_a = var_a;
        emit Event_611fdb1d(arg0, !(!bytes1(storage_map_f[var_a] >> 0xc8)), !(!bytes1(storage_map_f[var_a] >> 0xd0)), storage_map_a[var_a] >> 0xa0);
        return ;
        require(0x20 > ret0.length);
        require(((var_l + 0x20) > 0xffffffffffffffff) | ((var_l + 0x20) < var_l));
        uint256 var_l = var_l + 0x20;
        require(((var_l + 0x20) - var_l) < 0x20);
        require(var_l.length - var_l.length, "Court: transfer failed");
        require(!var_l.length, "Court: transfer failed");
        var_a = var_a;
        emit Event_611fdb1d(arg0, !(!bytes1(storage_map_f[var_a] >> 0xc8)), !(!bytes1(storage_map_f[var_a] >> 0xd0)), storage_map_a[var_a] >> 0xa0);
        return ;
        var_a = var_a;
        emit Event_611fdb1d(arg0, !(!bytes1(storage_map_f[var_a] >> 0xc8)), !(!bytes1(storage_map_f[var_a] >> 0xd0)), storage_map_a[var_a] >> 0xa0);
        return ;
        require(0x20 > ret0.length);
        require(((var_l + 0x20) > 0xffffffffffffffff) | ((var_l + 0x20) < var_l));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_l = var_l + 0x20;
        require(((var_l + 0x20) - var_l) < 0x20);
        if (!((storage_map_a[var_a] >> 0xa0) * ((storage_map_e[var_a] >> 0x68) + 0) / (storage_map_a[var_a] >> 0xa0) == ((storage_map_e[var_a] >> 0x68) + 0)) | (!storage_map_a[var_a] >> 0xa0)) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(!((storage_map_a[var_a] >> 0xa0) * (bytes1((storage_map_e[var_a] >> 0x68) + 0)) / (storage_map_a[var_a] >> 0xa0) == (bytes1((storage_map_e[var_a] >> 0x68) + 0))) | (!storage_map_a[var_a] >> 0xa0));
        }
        require(0x0200 > ret0.length);
        require(((var_l + 0x0200) > 0xffffffffffffffff) | ((var_l + 0x0200) < var_l));
        var_l = var_l + 0x0200;
        require(((var_l + 0x0200) - var_l) < 0x0200);
        require(((var_l + 0x0200) > 0xffffffffffffffff) | ((var_l + 0x0200) < var_l));
        var_l = var_l + 0x0200;
        require(var_l.length - (address(var_l.length)));
        require(var_o - (uint64(var_o)));
        require(var_q - (uint24(var_q)));
        require(var_s - (var_s));
        require(var_u - (address(var_u)));
        if (0x0200 > ret0.length) {
        }
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = (uint240(storage_map_b[var_a]) | (bytes1(arg1 << 0xf0))) | 0x020000000000000000000000000000000000000000000000000000000000;
        var_a = (storage_map_d[var_a]) >> 0xe0;
        require((storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > storage_map_a[var_a]);
        storage_map_a[var_a] = storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
        var_d = (storage_map_c[var_a]) >> 0xc0;
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).disputeOf(var_d); // staticcall
        var_a = var_h;
        storage_map_a[var_a] = (uint248(storage_map_a[var_a])) | 0x01;
        var_d = uint64(storage_map_e[var_a]);
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).disputeOf(var_d); // staticcall
        var_a = var_h;
        storage_map_a[var_a] = (uint248(storage_map_a[var_a])) | 0x01;
        require(bytes1(arg1) == 0x01);
        require(!address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).code.length);
        var_d = (storage_map_c[var_a]) >> 0xc0;
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).acquit(var_d); // call
        require(!address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).code.length);
        var_d = (storage_map_c[var_a]) >> 0xc0;
        var_e = msg.sender;
        (bool success, bytes memory ret0) = address(0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b).assign(var_d, var_e); // call
        require((bytes1(storage_map_b[var_a] >> 0xf8) + 0x01) > 0xff);
        require(0x0200 > ret0.length);
        require(((var_l + 0x0200) > 0xffffffffffffffff) | ((var_l + 0x0200) < var_l));
        var_l = var_l + 0x0200;
        require(((var_l + 0x0200) - var_l) < 0x0200);
        require(((var_l + 0x0200) > 0xffffffffffffffff) | ((var_l + 0x0200) < var_l));
        var_l = var_l + 0x0200;
        require(var_l.length - (address(var_l.length)));
        require(var_o - (uint64(var_o)));
        require(var_q - (uint24(var_q)));
        require(var_s - (var_s));
        require(var_u - (address(var_u)));
        if (0x0200 > ret0.length) {
        }
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!(bytes1(arg1)) < 0x01), "Court: no such side");
        require(!(!block.timestamp > (uint40(storage_map_f[var_a] >> 0xa0))), "Court: not this case's referee, or too late");
        if ((storage_map_b[var_a] >> 0xe8) == 0x01) {
        }
    }
}