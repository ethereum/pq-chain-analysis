// heimdall 0.9.2 (decompile), runtime code of 0xbf330faab9904e3edc6af3e6df68abe0b1d5437b, read at block 26,590,000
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
    uint256 public constant unresolved_414c42b6 = 400000;
    uint256 public constant unresolved_e1e158a5 = 5000000000000000;
    uint256 public constant unresolved_311b7523 = 34;
    uint256 public constant unresolved_aa8320ec = 1229036078095637974387767611894732869923471561865;
    uint256 public constant unresolved_fac52ae3 = 212;
    uint256 public constant unresolved_8162baf0 = 64;
    uint256 public constant unresolved_4c7d2f18 = 100000;
    uint256 public constant unresolved_f1d678c2 = 20000;
    uint256 public constant unresolved_0347da78 = 3;
    uint256 public constant unresolved_2a995db2 = 8;
    uint256 public constant unresolved_7ff35938 = 25200;
    uint256 public constant unresolved_ca48b20b = 400000;
    uint256 public constant unresolved_573255f4 = 791029249220373428144786343706740844140886971397;
    uint256 public constant unresolved_5c0cef46 = 32;
    uint256 public constant unresolved_16058115 = 3600;
    uint256 public constant unresolved_ba0bba40 = 843248077497837032458929254371322995671724772350;
    uint256 public constant unresolved_ff37656e = 256;
    uint256 public constant unresolved_b7dec1b7 = 1796760000;
    uint256 public constant unresolved_fc1338fb = 33;
    
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_ah;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_am;
    mapping(bytes32 => bytes32) storage_map_aj;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_w;
    mapping(bytes32 => bytes32) storage_map_ao;
    mapping(bytes32 => bytes32) storage_map_as;
    mapping(bytes32 => bytes32) storage_map_ac;
    mapping(bytes32 => bytes32) storage_map_ap;
    uint64 public unresolved_ac03f489;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_ak;
    bytes32 store_s;
    mapping(bytes32 => bytes32) storage_map_y;
    bytes32 store_h;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_ae;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_d;
    address public unresolved_e986a177;
    mapping(bytes32 => bytes32) storage_map_v;
    mapping(bytes32 => bytes32) storage_map_an;
    mapping(bytes32 => bytes32) storage_map_l;
    address public unresolved_47dd63f5;
    mapping(bytes32 => bytes32) storage_map_ab;
    mapping(bytes32 => bytes32) storage_map_af;
    address public unresolved_76c63a89;
    mapping(bytes32 => bytes32) storage_map_al;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_ag;
    mapping(bytes32 => bytes32) storage_map_n;
    bytes32 store_k;
    bool public unresolved_c4edcca3;
    address public unresolved_833e490f;
    address public unresolved_f31a5389;
    address public unresolved_21858521;
    address public unresolved_daddb179;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_aq;
    mapping(bytes32 => bytes32) storage_map_ai;
    mapping(bytes32 => bytes32) storage_map_ar;
    bytes32 unresolved_c4edcca3t;
    mapping(bytes32 => bytes32) storage_map_ad;
    
    event Event_c25490f8();
    event Event_84839975();
    event Event_4561e408();
    event Event_3c561462();
    event Event_a45db257();
    event Event_d1ba2a65();
    event Event_d1c19fbc();
    event Event_acee5470();
    event Event_dd369322();
    
    /// @custom:selector    0x724287bd
    /// @custom:signature   Unresolved_724287bd(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_724287bd(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_b = arg0;
        (bool success, bytes memory ret0) = address(0x8a8efa727bff12977ca19612fae176b2e7a75405).Unresolved_e142a998(var_b); // staticcall
        require(!address(unresolved_f31a5389).code.length);
        var_b = arg0;
        (bool success, bytes memory ret0) = address(unresolved_f31a5389).Unresolved_309ee8e3(var_b); // call
        var_b = arg0;
        (bool success, bytes memory ret0) = address(unresolved_f31a5389).Unresolved_c2b408e3(var_b); // staticcall
        var_b = 0;
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).Unresolved_9e94f10c(var_b); // staticcall
        var_b = 0;
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).Unresolved_8d45e9d3(var_b); // staticcall
        uint256 var_c = 0;
        require((0 - storage_map_d[var_c]) > 0);
        var_c = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(0 - storage_map_d[var_c]) < 0);
        require(!0 < 0);
        require(!0);
        require(!address(unresolved_47dd63f5).code.length);
        var_b = 0;
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).Unresolved_73a77dee(var_b); // call
        require(!address(unresolved_f31a5389).code.length);
        var_b = arg0;
        (bool success, bytes memory ret0) = address(unresolved_f31a5389).Unresolved_7ccdb82b(var_b); // call
        emit Event_c25490f8(arg0, 0, 0);
        require(((var_h + 0) > 0xffffffffffffffff) | ((var_h + 0) < var_h), "PayBook: nothing to cover");
        uint256 var_h = var_h + 0;
        emit Event_c25490f8(arg0, 0, 0);
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x40 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x9ddaf5aa
    /// @custom:signature   Unresolved_9ddaf5aa(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9ddaf5aa(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < 0x03);
        return address(store_h);
    }
    
    /// @custom:selector    0x74929b8e
    /// @custom:signature   Unresolved_74929b8e(uint256 arg0) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_74929b8e(uint256 arg0) public payable returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, "PayBook: not the tickets");
        require(msg.sender - (address(unresolved_21858521)), "PayBook: not the tickets");
        var_c = 0x18;
        var_d = 0x506179426f6f6b3a206e6f7420746865207469636b6574730000000000000000;
        if (uint64(unresolved_ac03f489) > (uint64(unresolved_ac03f489) + 0x08)) {
            require(uint64(unresolved_ac03f489) > (uint64(unresolved_ac03f489) + 0x08));
            require(uint64(unresolved_ac03f489) < (uint64(unresolved_ac03f489) + 0x08));
            require(uint64(unresolved_ac03f489) < (uint64(unresolved_ac03f489) + 0x08));
            require(!(uint64(unresolved_ac03f489)) < (uint64(unresolved_ac03f489) + 0x08));
            require(0 == ((store_k >> 0x80) == arg0));
            require(!0);
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0);
            uint32 var_e = uint32(storage_map_l[var_e] >> 0x50);
            return abi.encodePacked(0x01, 0xffffffffffffffff, storage_map_m[var_e], uint32(storage_map_n[var_e] >> 0x40), uint32(storage_map_n[var_e] >> 0x60), uint64(storage_map_n[var_e] >> 0x80), uint64(storage_map_n[var_e] >> 0xc0));
            return abi.encodePacked(0, 0, 0, 0, 0, 0, 0);
            return abi.encodePacked(0, 0, 0, 0, 0, 0, 0);
            var_e = bytes1(uint64(unresolved_ac03f489));
            require(uint64(storage_map_l[var_e] >> 0x70) - 0xffffffffffffffff);
            require(uint64(storage_map_l[var_e] >> 0x70) == (uint64(unresolved_ac03f489)));
            require(uint64(storage_map_l[var_e] >> 0x70) == (uint64(unresolved_ac03f489)));
            require(0x01);
            require(!0x01);
            require(uint64(unresolved_ac03f489) == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            unresolved_ac03f489 = (uint192(unresolved_ac03f489)) | (uint64(unresolved_ac03f489 + 0x01));
            require(uint64(unresolved_ac03f489) > (uint64(unresolved_ac03f489) + 0x01));
            var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(uint64(unresolved_ac03f489) == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            require(!(uint64(storage_map_l[var_e] >> 0x70)) == (uint64(unresolved_ac03f489)));
            require(uint64(storage_map_l[var_e] >> 0x70) == (uint64(unresolved_ac03f489)));
        }
        uint64 var_b = uint64(unresolved_ac03f489);
        (bool success, bytes memory ret0) = address(0x8a8efa727bff12977ca19612fae176b2e7a75405).Unresolved_6ad4e251(var_b, var_c); // staticcall
        require(0x20 > ret0.length);
        require(((var_n + 0x20) > 0xffffffffffffffff) | ((var_n + 0x20) < var_n));
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_n = var_n + 0x20;
        require(((var_n + 0x20) - var_n) < 0x20);
        require(var_n.length - var_n.length);
        if (!(uint64(storage_map_l[var_e] >> 0x70)) == (uint64(unresolved_ac03f489))) {
        }
        var_e = bytes1(uint64(unresolved_ac03f489));
        if (uint64(storage_map_l[var_e] >> 0x70) == (uint64(unresolved_ac03f489))) {
            if (!(uint64(storage_map_l[var_e] >> 0x70)) == (uint64(unresolved_ac03f489))) {
                if (((var_n + 0x40) > 0xffffffffffffffff) | ((var_n + 0x40) < var_n)) {
                    var_n = var_n + 0x40;
                    if (0) {
                        var_e = bytes1(uint64(unresolved_ac03f489));
                        emit Event_d1ba2a65(uint64(unresolved_ac03f489), uint32(storage_map_l[var_e] >> 0x50), 0, 0);
                        var_e = uint32(storage_map_l[var_e] >> 0x50);
                        if (!storage_map_l[var_e] >> 0xa0) {
                            storage_map_l[var_e] = address(storage_map_l[var_e]);
                            var_e = bytes1(uint64(unresolved_ac03f489));
                            if (uint64(unresolved_ac03f489) == (uint64(storage_map_l[var_e] >> 0x70))) {
                                if (uint64(unresolved_ac03f489) == (uint64(storage_map_l[var_e] >> 0x70))) {
                                    emit Event_a45db257(uint64(unresolved_ac03f489), uint32(storage_map_l[var_e] >> 0x50), address(storage_map_l[var_e]), storage_map_l[var_e] >> 0xa0);
                                    (bool success, bytes memory ret0) = address(storage_map_l[var_e]).transfer(storage_map_l[var_e] >> 0xa0);
                                    var_e = address(storage_map_l[var_e]);
                                    if (storage_map_l[var_e] > (storage_map_l[var_e] + (storage_map_l[var_e] >> 0xa0))) {
                                        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                                        storage_map_l[var_e] = storage_map_l[var_e] + (storage_map_l[var_e] >> 0xa0);
                                        emit Event_3c561462(address(storage_map_l[var_e]), storage_map_l[var_e] >> 0xa0);
                                        var_e = bytes1(uint64(unresolved_ac03f489));
                                        if (uint64(storage_map_l[var_e] >> 0x70) == (uint64(unresolved_ac03f489))) {
                                            if (0x01) {
                                                require(uint64(storage_map_l[var_e] >> 0x70) == (uint64(unresolved_ac03f489)));
                                            }
                                            var_e = uint32(storage_map_l[var_e] >> 0x50);
                                            require(!(uint64(storage_map_l[var_e] >> 0x70)) == (uint64(unresolved_ac03f489)));
                                        }
                                        require(((var_n + 0x40) > 0xffffffffffffffff) | ((var_n + 0x40) < var_n));
                                        require(0);
                                        var_e = uint32(storage_map_l[var_e] >> 0x20);
                                        require(!storage_map_l[var_e] >> 0xa0);
                                        require(uint64(unresolved_ac03f489) == (uint64(storage_map_l[var_e] >> 0x70)));
                                        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                                        require(uint64(unresolved_ac03f489) == (uint64(storage_map_l[var_e] >> 0x70)));
                                        storage_map_l[var_e] = (uint224(storage_map_l[var_e])) | (uint32((0x01 + (storage_map_l[var_e] >> 0x20)) << 0x20));
                                        require(storage_map_l[var_e] > (storage_map_l[var_e] + (storage_map_l[var_e] >> 0xa0)));
                                        var_e = uint32(0x01 + (storage_map_l[var_e] >> 0x20));
                                        require(uint64(storage_map_l[var_e] >> 0x70) == (uint64(unresolved_ac03f489)));
                                        require(uint32(storage_map_l[var_e] >> 0x20) > (uint32(storage_map_l[var_e] >> 0x20) + 0x40));
                                        var_e = uint32(storage_map_l[var_e] >> 0x20);
                                        require(uint32(storage_map_l[var_e] >> 0x20) < (uint32(storage_map_l[var_e])));
                                        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                                        require(!(bytes1(storage_map_o[var_e] >> 0xe0)) == 0x02);
                                        require(uint32(storage_map_l[var_e] >> 0x20) == 0xffffffff);
                                        require(uint32(0x01 + (storage_map_l[var_e] >> 0x20)) - (uint32(storage_map_l[var_e] >> 0x20) + 0x40));
                                        require(uint32(0x01 + (storage_map_l[var_e] >> 0x20)) < (uint32(storage_map_l[var_e])));
                                        require(bytes1(storage_map_o[var_e] >> 0xe0) == 0x02);
                                        storage_map_o[var_e] = 0x0300000000000000000000000000000000000000000000000000000000 | (uint248(storage_map_o[var_e]));
                                        storage_map_l[var_e] = 0x010000000000000000 | (uint32(storage_map_l[var_e] << 0x30) | (uint216(storage_map_l[var_e])));
                                        require(!(uint32(storage_map_l[var_e] >> 0x20)) < (uint32(storage_map_l[var_e])));
                                        require(uint64(storage_map_o[var_e] >> 0xa0) > (uint64(storage_map_o[var_e] >> 0xa0) + 0x0a8c));
                                        require(block.timestamp < (uint64(storage_map_o[var_e] >> 0xa0) + 0x0a8c));
                                    }
                                    require(storage_map_p[var_e]);
                                    require(0x01);
                                    require(0x01);
                                    var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                                    require(!(uint64(storage_map_q[var_e])) > (store_k >> 0x80));
                                    require(!(uint64(storage_map_q[var_e])) > (store_k >> 0x80));
                                }
                                require(uint64(unresolved_ac03f489) > (uint64(unresolved_ac03f489) + 0x01));
                                var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                                require(uint64(storage_map_q[var_e]) == (store_k >> 0x80));
                            }
                            require(uint64(unresolved_ac03f489) > (uint64(unresolved_ac03f489) + 0x01));
                            storage_map_o[var_e] = 0x0300000000000000000000000000000000000000000000000000000000 | (uint248(storage_map_o[var_e]));
                            storage_map_l[var_e] = 0x010000000000000000 | (uint32(storage_map_l[var_e] << 0x30) | (uint216(storage_map_l[var_e])));
                            require(storage_map_p[var_e]);
                            require(!storage_map_p[var_e]);
                        }
                    }
                }
            }
        }
        var_b = uint64(unresolved_ac03f489);
        uint32 var_c = uint32(storage_map_l[var_e] >> 0x20);
        (bool success, bytes memory ret0) = address(unresolved_e986a177).Unresolved_57d3ad5b(var_b, var_c, var_d); // staticcall
        if (0) {
        }
        require(0x20 > ret0.length);
        require(((var_n + 0x20) > 0xffffffffffffffff) | ((var_n + 0x20) < var_n));
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_n = var_n + 0x20;
        require(((var_n + 0x20) - var_n) < 0x20);
        require(var_n.length - var_n.length);
        if (uint32(storage_map_l[var_e])) {
            require(uint32(storage_map_l[var_e]));
        }
    }
    
    /// @custom:selector    0xff86b5b5
    /// @custom:signature   Unresolved_ff86b5b5(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_ff86b5b5(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg1 - (address(arg1)));
        require(arg3 - arg3);
        require(!(msg.sender == (address(unresolved_c4edcca3))), "PayBook: not the redo book");
        require(!arg3);
        uint256 var_b = arg0;
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).Unresolved_9e94f10c(var_b); // staticcall
        var_b = arg0;
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).Unresolved_8d45e9d3(var_b); // staticcall
        uint256 var_e = arg0;
        require((0 - storage_map_l[var_e]) > 0);
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(0 - storage_map_l[var_e]) < 0);
        require(!arg2 < 0);
        require(!arg2);
        require(!arg3);
        require(!address(unresolved_47dd63f5).code.length);
        var_b = arg0;
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).Unresolved_73a77dee(var_b); // call
        return arg2;
        require(((var_h + 0) > 0xffffffffffffffff) | ((var_h + 0) < var_h));
        uint256 var_h = var_h + 0;
        return arg2;
        var_e = arg0;
        require(storage_map_l[var_e] > (storage_map_l[var_e] + arg2));
        return 0;
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        if (0x20 > ret0.length) {
        }
        var_b = arg0;
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).Unresolved_9e94f10c(var_b); // staticcall
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x4a6f1478
    /// @custom:signature   Unresolved_4a6f1478() public payable
    function Unresolved_4a6f1478() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        (bool success, bytes memory ret0) = address(0x8a8efa727bff12977ca19612fae176b2e7a75405).Unresolved_(var_c); // staticcall
        require(!ret0.length);
        require(((0x60 + var_d) - 0x60) < 0x80);
        require(var_e - (address(var_e)));
        require(var_f - (address(var_f)));
        require(var_g - (uint64(var_g)));
        require(var_h - (address(var_h)));
        require(address(var_e));
        var_e = 0xcc829c4500000000000000000000000000000000000000000000000000000000;
        var_b = address(var_e);
        (bool success, bytes memory ret0) = address(unresolved_21858521).Unresolved_cc829c45(var_b); // call
        require(!0);
        (bool success, bytes memory ret0) = address(store_s).Unresolved_a66f42c0(var_b); // staticcall
        require(0);
        require(!address(0).code.length);
        var_e = 0xee09792400000000000000000000000000000000000000000000000000000000;
        var_b = address(var_e);
        (bool success, bytes memory ret0) = address(0).Unresolved_ee097924(var_b); // call
        require(address(var_f));
        require(((var_j + 0) > 0xffffffffffffffff) | ((var_j + 0) < var_j));
        require(0x20 > ret0.length);
        require(((var_j + 0x20) > 0xffffffffffffffff) | ((var_j + 0x20) < var_j));
        uint256 var_j = var_j + 0x20;
        require(((var_j + 0x20) - var_j) < 0x20);
        require(var_j.length - (address(var_j.length)));
        if (0x20 > ret0.length) {
        }
        require(ret0.length > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xccfae93c
    /// @custom:signature   Unresolved_ccfae93c(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ccfae93c(uint256 arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        (bool success, bytes memory ret0) = address(unresolved_daddb179).Unresolved_53e06571(var_b); // staticcall
        (bool success, bytes memory ret0) = address(0).Unresolved_de0ecacf(var_b); // staticcall
        require(msg.sender - 0, "PayBook: not the floor");
        require(!address(unresolved_47dd63f5).code.length);
        uint256 var_b = arg0;
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).Unresolved_91dfe428(var_b); // call
        require(((var_e + 0) > 0xffffffffffffffff) | ((var_e + 0) < var_e));
        uint256 var_e = var_e + 0;
        require(0x20 > ret0.length);
        require(((var_e + 0x20) > 0xffffffffffffffff) | ((var_e + 0x20) < var_e));
        var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
        require(var_e.length - (address(var_e.length)));
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0xe5eb9339
    /// @custom:signature   Unresolved_e5eb9339(uint64 arg0) public view returns (bool)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_e5eb9339(uint64 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, "PayBook: run out of the ring");
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a), "PayBook: run out of the ring");
        uint256 var_a = var_a + 0xc0;
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a), "PayBook: run out of the ring");
        var_a = var_a + 0xc0;
        uint64 var_b = bytes1(arg0);
        require(uint64(storage_map_t[var_b] >> 0x70) == arg0, "PayBook: run out of the ring");
        require(!(uint64(storage_map_t[var_b] >> 0x70) < arg0), "PayBook: run out of the ring");
        return abi.encodePacked(uint32(var_a.length), uint32(var_ab), !(!var_ac), !(!var_ad), uint32(var_ae), uint64(var_af));
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0xc0;
        return abi.encodePacked(uint32(var_a.length), uint32(var_ab), !(!var_ac), !(!var_ad), uint32(var_ae), uint64(var_af));
    }
    
    /// @custom:selector    0x29e8dbf6
    /// @custom:signature   Unresolved_29e8dbf6(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_29e8dbf6(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_u[var_a];
    }
    
    /// @custom:selector    0x7f54235a
    /// @custom:signature   Unresolved_7f54235a(uint64 arg0, uint32 arg1, uint256 arg2, uint256 arg3, uint64 arg4, uint256 arg5, uint64 arg6, uint256 arg7, uint256 arg8, uint32 arg9, uint32 arg10, uint64 arg11, uint64 arg12, uint64 arg13, uint256 arg14, uint32 arg15, uint32 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint256 arg23, uint256 arg24) public payable
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint64", "bytes8", "int64"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint32", "bytes4", "int32"]
    /// @param              arg10 ["uint32", "bytes4", "int32"]
    /// @param              arg11 ["uint64", "bytes8", "int64"]
    /// @param              arg12 ["uint64", "bytes8", "int64"]
    /// @param              arg13 ["uint64", "bytes8", "int64"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint32", "bytes4", "int32"]
    /// @param              arg16 ["uint32", "bytes4", "int32"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg18 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg20 ["uint256", "bytes32", "int256"]
    /// @param              arg21 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    function Unresolved_7f54235a(uint64 arg0, uint32 arg1, uint256 arg2, uint256 arg3, uint64 arg4, uint256 arg5, uint64 arg6, uint256 arg7, uint256 arg8, uint32 arg9, uint32 arg10, uint64 arg11, uint64 arg12, uint64 arg13, uint256 arg14, uint32 arg15, uint32 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint256 arg23, uint256 arg24) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0320);
        require(arg0 - (uint64(arg0)));
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a), "PayBook: hour final");
        uint256 var_a = var_a + 0xc0;
        uint64 var_b = bytes1(uint64(arg0));
        require(uint64(storage_map_t[var_b] >> 0x70) == (uint64(arg0)), "PayBook: hour final");
        require(!(uint64(storage_map_t[var_b] >> 0x70) < (uint64(arg0))), "PayBook: hour final");
        require(var_k, "PayBook: hour final");
        var_b = bytes1(uint64(arg0));
        require(uint64(storage_map_t[var_b] >> 0x70) == (uint64(arg0)), "PayBook: no standing summary");
        require(!(uint64(storage_map_t[var_b] >> 0x70) == (uint64(arg0))), "PayBook: no standing summary");
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a), "PayBook: no standing summary");
        var_a = var_a + 0x40;
        var_o = 0x20;
        var_b = bytes1(uint64(arg0));
        require(uint32(storage_map_t[var_b] >> 0x20) > (uint32(storage_map_t[var_b] >> 0x20) + 0x40));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(uint32(storage_map_t[var_b] >> 0x20) < (uint32(storage_map_t[var_b])));
        var_b = uint32(storage_map_t[var_b] >> 0x20);
        require(!(bytes1(storage_map_v[var_b] >> 0xe0)) == 0x02);
        require(uint32(storage_map_t[var_b] >> 0x20) == 0xffffffff);
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(uint32(0x01 + (storage_map_t[var_b] >> 0x20)) - (uint32(storage_map_t[var_b] >> 0x20) + 0x40));
        storage_map_t[var_b] = (uint224(storage_map_t[var_b])) | (uint32((0x01 + (storage_map_t[var_b] >> 0x20)) << 0x20));
        require(uint32(0x01 + (storage_map_t[var_b] >> 0x20)) < (uint32(storage_map_t[var_b])));
        var_b = uint32(0x01 + (storage_map_t[var_b] >> 0x20));
        require(bytes1(storage_map_v[var_b] >> 0xe0) == 0x02);
        require(!(uint32(storage_map_t[var_b] >> 0x20)) < (uint32(storage_map_t[var_b])));
        var_b = uint32(storage_map_t[var_b] >> 0x20);
        require(uint64(storage_map_v[var_b] >> 0xa0) > (uint64(storage_map_v[var_b] >> 0xa0) + 0x0a8c));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(block.timestamp < (uint64(storage_map_v[var_b] >> 0xa0) + 0x0a8c));
        require(!storage_map_w[var_b]);
        require(!storage_map_w[var_b]);
        require(storage_map_w[var_b]);
        require(0);
        var_b = uint32(storage_map_t[var_b] >> 0x50);
        require(arg0 - (uint64(arg0)));
        require(arg1 - (uint32(arg1)));
        require(arg4 - (uint64(arg4)));
        require(arg6 - (uint64(arg6)));
        require(arg9 - (uint32(arg9)));
        require(arg10 - (uint32(arg10)));
        require(arg11 - (uint64(arg11)));
        require(arg12 - (uint64(arg12)));
        require(arg13 - (uint64(arg13)));
        require(arg15 - (uint32(arg15)));
        require(arg16 - (uint32(arg16)));
        require(((var_a + 0x0340) > 0xffffffffffffffff) | ((var_a + 0x0340) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x0340;
        require(!storage_map_t[var_b] == (keccak256(var_ap)));
        require(storage_map_w[var_b]);
        require(arg0 - (uint64(arg0)));
        uint64 var_ar = uint64(arg0);
        (bool success, bytes memory ret0) = address(unresolved_76c63a89).Unresolved_c0aa0e8a(var_ar); // staticcall
        require(0x80 > ret0.length);
        require(((var_a + 0x80) > 0xffffffffffffffff) | ((var_a + 0x80) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x80;
        require(((var_a + 0x80) - var_a) < 0x80);
        require(arg0 - (uint64(arg0)));
        emit Event_d1ba2a65(uint64(arg0), uint32(storage_map_t[var_b] >> 0x50), 0, 0);
        var_b = uint32(storage_map_t[var_b] >> 0x50);
        if (!storage_map_t[var_b] >> 0xa0) {
            storage_map_t[var_b] = address(storage_map_t[var_b]);
            var_b = bytes1(uint64(arg0));
            require(!(storage_map_t[var_b] >> 0xa0), "PayBook: not its header");
            require(uint64(arg0) == (uint64(storage_map_t[var_b] >> 0x70)), "PayBook: not its header");
            emit Event_a45db257(uint64(arg0), uint32(storage_map_t[var_b] >> 0x50), address(storage_map_t[var_b]), storage_map_t[var_b] >> 0xa0);
            (bool success, bytes memory ret0) = address(storage_map_t[var_b]).transfer(storage_map_t[var_b] >> 0xa0);
            var_b = address(storage_map_t[var_b]);
            require(uint64(arg0) == (uint64(storage_map_t[var_b] >> 0x70)), "PayBook: not its header");
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            storage_map_t[var_b] = storage_map_t[var_b] + (storage_map_t[var_b] >> 0xa0);
            emit Event_3c561462(address(storage_map_t[var_b]), storage_map_t[var_b] >> 0xa0);
            var_b = uint32(storage_map_t[var_b] >> 0x50);
            require(storage_map_t[var_b] > (storage_map_t[var_b] + (storage_map_t[var_b] >> 0xa0)), "PayBook: not its header");
        }
        storage_map_v[var_b] = 0x0300000000000000000000000000000000000000000000000000000000 | (uint248(storage_map_v[var_b]));
        storage_map_t[var_b] = 0x010000000000000000 | (uint32(storage_map_t[var_b] << 0x30) | (uint216(storage_map_t[var_b])));
        require(!storage_map_w[var_b]);
        require(!storage_map_w[var_b]);
        var_b = uint32(storage_map_t[var_b] >> 0x50);
        require(arg0 - (uint64(arg0)));
        require(arg1 - (uint32(arg1)));
        require(arg4 - (uint64(arg4)));
        require(arg6 - (uint64(arg6)));
        require(arg9 - (uint32(arg9)));
        require(arg10 - (uint32(arg10)));
        require(arg11 - (uint64(arg11)));
        require(arg12 - (uint64(arg12)));
        require(arg13 - (uint64(arg13)));
        require(arg15 - (uint32(arg15)));
        require(arg16 - (uint32(arg16)));
        if (!(uint64(storage_map_x[var_b])) > (store_k >> 0x80)) {
            if (!(uint64(storage_map_x[var_b])) > (store_k >> 0x80)) {
                require(!(uint64(storage_map_x[var_b])) > (store_k >> 0x80));
                var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                require(!(uint64(storage_map_x[var_b])) > (store_k >> 0x80));
                require(uint64(arg0) > (uint64(arg0) + 0x01));
            }
            require(uint64(storage_map_x[var_b]) == (store_k >> 0x80));
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(uint64(arg0) > (uint64(arg0) + 0x01));
        }
        uint64 var_m = uint64(arg0);
        uint64 var_n = uint32(storage_map_t[var_b] >> 0x20);
        (bool success, bytes memory ret0) = address(unresolved_e986a177).Unresolved_57d3ad5b(var_m, var_n, var_o); // staticcall
        if (0) {
        }
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(var_a.length - var_a.length);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
    }
    
    /// @custom:selector    0x010b56c6
    /// @custom:signature   Unresolved_010b56c6(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_010b56c6(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!(0x93b48d3299e5484fc5f73950dfeac25eeed0cbfe == msg.sender), "PayBook: already wired");
        require(!(bytes1(unresolved_c4edcca3 >> 0xa0)), "PayBook: already wired");
        require(!(!bytes1(unresolved_c4edcca3 >> 0xa0)), "PayBook: already wired");
        var_b = 0x20;
        require(address(arg0));
        (bool success, bytes memory ret0) = address(arg0).Unresolved_1bf784ec(var_b); // staticcall
        require(!(address(this) == 0), "PayBook: not this pay book's redo book");
        unresolved_c4edcca3 = (uint96(unresolved_c4edcca3)) | (address(arg0));
        require(0x20 > ret0.length);
        require(((var_f + 0x20) > 0xffffffffffffffff) | ((var_f + 0x20) < var_f));
        uint256 var_f = var_f + 0x20;
        require(((var_f + 0x20) - var_f) < 0x20);
        require(var_f.length - (address(var_f.length)));
        require(!(address(arg0)), "PayBook: not this pay book's redo book");
        unresolved_c4edcca3 = (uint96(unresolved_c4edcca3)) | (address(arg0));
    }
    
    /// @custom:selector    0xdc863289
    /// @custom:signature   Unresolved_dc863289(uint256 arg0, uint32 arg1, uint256 arg2, uint256 arg3, uint64 arg4, uint256 arg5, uint64 arg6, uint256 arg7, uint256 arg8, uint32 arg9, uint32 arg10, uint64 arg11, uint64 arg12, uint64 arg13, uint256 arg14, uint32 arg15, uint32 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint256 arg23, uint256 arg24, uint256 arg25) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint64", "bytes8", "int64"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint32", "bytes4", "int32"]
    /// @param              arg10 ["uint32", "bytes4", "int32"]
    /// @param              arg11 ["uint64", "bytes8", "int64"]
    /// @param              arg12 ["uint64", "bytes8", "int64"]
    /// @param              arg13 ["uint64", "bytes8", "int64"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint32", "bytes4", "int32"]
    /// @param              arg16 ["uint32", "bytes4", "int32"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg18 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg20 ["uint256", "bytes32", "int256"]
    /// @param              arg21 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    function Unresolved_dc863289(uint256 arg0, uint32 arg1, uint256 arg2, uint256 arg3, uint64 arg4, uint256 arg5, uint64 arg6, uint256 arg7, uint256 arg8, uint32 arg9, uint32 arg10, uint64 arg11, uint64 arg12, uint64 arg13, uint256 arg14, uint32 arg15, uint32 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint256 arg23, uint256 arg24, uint256 arg25) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0340);
        require(0x0320 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg25 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(!bytes1(unresolved_c4edcca3 >> 0xa0));
        require(msg.value < 0x11c37937e08000);
        require(!address(0x8a8efa727bff12977ca19612fae176b2e7a75405).code.length);
        require(arg0 - (uint64(arg0)));
        uint256 var_b = uint64(arg0);
        require(arg1 - (uint32(arg1)));
        require(arg4 - (uint64(arg4)));
        require(arg6 - (uint64(arg6)));
        require(arg9 - (uint32(arg9)));
        require(arg10 - (uint32(arg10)));
        require(arg11 - (uint64(arg11)));
        require(arg12 - (uint64(arg12)));
        require(arg13 - (uint64(arg13)));
        require(arg15 - (uint32(arg15)));
        require(arg16 - (uint32(arg16)));
        (bool success, bytes memory ret0) = address(0x8a8efa727bff12977ca19612fae176b2e7a75405).Unresolved_e3f7cd14(var_b); // staticcall
        require(msg.sender == tx.origin, "PayBook: post from a plain account");
        require(!(msg.sender == tx.origin), "PayBook: post from a plain account");
        require(!(arg25), "PayBook: the body must come with the summary");
        require(address(msg.sender).code.length, "PayBook: post from a plain account");
        require(((var_ab + 0) > 0xffffffffffffffff) | ((var_ab + 0) < var_ab), "PayBook: deposit below 0.005 ETH");
    }
    
    /// @custom:selector    0x37aa7901
    /// @custom:signature   Unresolved_37aa7901(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_37aa7901(uint256 arg0) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 % 0xdc, "PayBook: a run and its part, each");
        require((arg0 / 0xdc) > 0xffffffffffffffff);
        require(((var_h + (uint248((0x20 + ((arg0 / 0xdc) << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + ((arg0 / 0xdc) << 0x05)) + 0x1f))) < var_h));
        require((arg0 / 0xdc) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xf7f86cb4
    /// @custom:signature   Unresolved_f7f86cb4(bool arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_f7f86cb4(bool arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (uint64(arg0)));
        bool var_a = bytes1(uint64(arg0));
        require(uint64(storage_map_u[var_a] >> 0x70) == (uint64(arg0)), "PayBook: no such candidate");
        require(!(uint64(storage_map_u[var_a] >> 0x70) == (uint64(arg0))), "PayBook: no such candidate");
        var_a = arg1;
        require(!(bytes1(storage_map_y[var_a] >> 0xe0)) == 0x01);
        uint256 var_d = arg2;
        (bool success, bytes memory ret0) = address(unresolved_e986a177).Unresolved_33abea93(var_d); // call
        var_a = arg1;
        storage_map_y[var_a] = (uint248(storage_map_y[var_a])) | 0x0200000000000000000000000000000000000000000000000000000000;
        var_a = arg1;
        storage_map_u[var_a] = address(storage_map_u[var_a]);
        require(!storage_map_z[var_a]);
        require(!storage_map_u[var_a] >> 0xa0);
        require(((storage_map_u[var_a] >> 0xa0) - 0) > (storage_map_u[var_a] >> 0xa0));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0 > ((storage_map_u[var_a] >> 0xa0) - 0));
        require((storage_map_u[var_a] >> 0xa0) - 0);
        require(!address(0).code.length);
        var_d = uint64(arg0);
        (bool success, bytes memory ret0) = address(0).{ value: (storage_map_u[var_a] >> 0xa0) - 0 }Unresolved_d8aed145(var_d); // call
        if (((var_h + 0) > 0xffffffffffffffff) | ((var_h + 0) < var_h)) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            if (0 > (0 + (((storage_map_u[var_a] >> 0xa0) - 0) >> 0x01))) {
                require(((var_h + 0) > 0xffffffffffffffff) | ((var_h + 0) < var_h));
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                require(0 > (0 + (((storage_map_u[var_a] >> 0xa0) - 0) >> 0x01)));
                var_a = uint32(storage_map_u[var_a] >> 0x20);
                require(uint32(storage_map_u[var_a] >> 0x20) > (uint32(storage_map_u[var_a] >> 0x20) + 0x40));
                storage_map_u[var_a] = (uint224(storage_map_u[var_a])) | (uint32((storage_map_u[var_a] >> 0x20) << 0x20));
                require(uint32(storage_map_u[var_a] >> 0x20) < (uint32(storage_map_u[var_a])));
                var_a = uint32(storage_map_u[var_a] >> 0x20);
                emit Event_acee5470(uint64(arg0), arg1, 0, 0x22, 0 + (((storage_map_u[var_a] >> 0xa0) - 0) >> 0x01));
                (bool success, bytes memory ret0) = address(0).transfer(0 + (((storage_map_u[var_a] >> 0xa0) - 0) >> 0x01));
                var_a = 0;
                require(!(bytes1(storage_map_y[var_a] >> 0xe0)) == 0x02);
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                storage_map_u[var_a] = storage_map_u[var_a] + (0 + (((storage_map_u[var_a] >> 0xa0) - 0) >> 0x01));
                emit Event_3c561462(0, 0 + (((storage_map_u[var_a] >> 0xa0) - 0) >> 0x01));
                require(uint32(storage_map_u[var_a] >> 0x20) < (uint32(storage_map_u[var_a])));
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                require(storage_map_u[var_a] > (storage_map_u[var_a] + (0 + (((storage_map_u[var_a] >> 0xa0) - 0) >> 0x01))));
            }
            require(uint32(storage_map_u[var_a] >> 0x20) == 0xffffffff);
        }
        var_d = uint64(arg0);
        var_e = arg1;
        (bool success, bytes memory ret0) = address(unresolved_e986a177).Unresolved_c575f9f4(var_d, var_e); // staticcall
        if (!storage_map_u[var_a] >> 0xa0) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        require(!(arg1 < (uint32(storage_map_u[var_a]))), "PayBook: no such candidate");
    }
    
    /// @custom:selector    0x127de213
    /// @custom:signature   Unresolved_127de213(bool arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint64 arg6) public payable returns (uint32)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint64", "bytes8", "int64"]
    function Unresolved_127de213(bool arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint64 arg6) public payable returns (uint32) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (uint64(arg0)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 - (address(arg3)));
        var_b = 0x04;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), "PayBook: not the hourly post");
        uint256 var_c = var_c + 0x40;
        (bool success, bytes memory ret0) = address(unresolved_daddb179).Unresolved_1afa06c2(var_f); // staticcall
        require(!ret0.length, "PayBook: not the hourly post");
        require(!bytes1(unresolved_c4edcca3 >> 0xa0));
        require(msg.value < 0x11c37937e08000);
        require(!arg1);
        require(!address(0x8a8efa727bff12977ca19612fae176b2e7a75405).code.length);
        bool var_h = uint64(arg0);
        (bool success, bytes memory ret0) = address(0x8a8efa727bff12977ca19612fae176b2e7a75405).Unresolved_87c24432(var_h); // staticcall
        bool var_d = bytes1(uint64(arg0));
        require(uint64(storage_map_aa[var_d] >> 0x70) == (uint64(arg0)));
        require(!(uint64(storage_map_aa[var_d] >> 0x70)) < (uint64(arg0)));
        storage_map_aa[var_d] = (uint64(arg0 << 0x70)) | (uint80(storage_map_aa[var_d]));
        require(uint32(storage_map_aa[var_d]) == 0xffffffff);
        var_d = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_aa[var_d] = (uint224(storage_map_aa[var_d])) | (uint32(0x01 + (storage_map_aa[var_d])));
        require(uint64(arg0) > (uint64(unresolved_ac03f489 >> 0x40)));
        unresolved_ac03f489 = (uint64(arg0 << 0x40)) | (uint192(unresolved_ac03f489));
        var_d = uint32(storage_map_aa[var_d]);
        storage_map_ab[var_d] = (address(arg3)) | (uint96(0x0100000000000000000000000000000000000000000000000000000000 | (uint64(block.timestamp << 0xa0) | (uint176(storage_map_ab[var_d])))));
        storage_map_ac[var_d] = 0;
        storage_map_aa[var_d] = arg1;
        storage_map_ad[var_d] = 0;
        storage_map_ae[var_d] = 0;
        storage_map_af[var_d] = 0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
        var_c = var_c + 0x40;
        var_d = uint32(storage_map_aa[var_d]);
        storage_map_aa[var_d] = (address(var_c.length)) | (uint96(var_p << 0xa0));
        var_d = uint32(storage_map_aa[var_d]);
        require(arg2 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) < var_c));
        var_d = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_r = msg.data[36:36];
        storage_map_ae[var_d] = keccak256(var_r);
        require(0x8c > (arg2));
        require(0x90 > (arg2));
        require(0x94 > (arg2));
        require(0x9c > (arg2));
        require(0xa4 > (arg2));
        require(0xac > (arg2));
        storage_map_ag[var_d] = (uint32(((arg2 + 0x20) + 0x8c) >> 0xa0)) | (uint32(((arg2 + 0x20) + 0x90) >> 0x80) | (uint192((((arg2 + 0x20) + 0x94) >> 0xc0) | (uint64(((arg2 + 0x20) + 0x9c) >> 0x40) | (uint64((arg2 + 0x20) + 0xa4) | (uint64(storage_map_ag[var_d])))))));
        storage_map_ad[var_d] = ((arg2 + 0x20) + 0x6c);
        emit Event_84839975(uint64(arg0), uint32(storage_map_aa[var_d]), address(arg3), arg1, 0x40, (arg2));
        return uint32(storage_map_aa[var_d]);
        require(!(address(arg3)), "PayBook: not the hourly post");
        require(((0x60 + var_x) - 0x60) < 0x20);
        require(var_b - (address(var_b)));
        if (msg.sender == (address(var_b))) {
        }
        if (0x20 == var_x) {
        }
    }
    
    /// @custom:selector    0xaece7040
    /// @custom:signature   Unresolved_aece7040(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_aece7040(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_b = arg0;
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).Unresolved_9e94f10c(var_b); // staticcall
        var_b = arg0;
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).Unresolved_8d45e9d3(var_b); // staticcall
        uint256 var_c = arg0;
        require((0 - storage_map_d[var_c]) > 0);
        var_c = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(0 - storage_map_d[var_c]) < 0);
        return 0;
        require(0x20 > ret0.length);
        require(((var_f + 0x20) > 0xffffffffffffffff) | ((var_f + 0x20) < var_f));
        uint256 var_f = var_f + 0x20;
        require(((var_f + 0x20) - var_f) < 0x20);
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x12bc29e7
    /// @custom:signature   Unresolved_12bc29e7(address arg0, address arg1, address arg2, address arg3, address arg4, address arg5, address arg6, address arg7, address arg8) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_12bc29e7(address arg0, address arg1, address arg2, address arg3, address arg4, address arg5, address arg6, address arg7, address arg8) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0120);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(arg4 - (address(arg4)));
        require(arg5 - (address(arg5)));
        require(0x0124 > msg.data.length, "PayBook: already wired");
        require(!(0x93b48d3299e5484fc5f73950dfeac25eeed0cbfe == msg.sender), "PayBook: already wired");
        require(!(bytes1(unresolved_c4edcca3 >> 0xa0)), "PayBook: already wired");
        require(!(!bytes1(unresolved_c4edcca3 >> 0xa0)), "PayBook: already wired");
        var_b = 0x20;
        require(address(arg0));
        require(address(arg1));
        require(address(arg2));
        require(address(arg3));
        require(address(arg4));
        require(address(arg5));
        require(arg6 - (address(arg6)));
        require(address(arg6));
        require(arg7 - (address(arg7)));
        require(address(arg7));
        require(arg8 - (address(arg8)));
        require(!address(arg8));
        unresolved_47dd63f5 = (address(arg0)) | (uint96(unresolved_47dd63f5));
        unresolved_daddb179 = (address(arg1)) | (uint96(unresolved_daddb179));
        unresolved_21858521 = (address(arg2)) | (uint96(unresolved_21858521));
        unresolved_76c63a89 = (address(arg3)) | (uint96(unresolved_76c63a89));
        unresolved_833e490f = (address(arg4)) | (uint96(unresolved_833e490f));
        unresolved_f31a5389 = (address(arg5)) | (uint96(unresolved_f31a5389));
        require(0 < 0x03);
        require(arg7 - (address(arg7)));
        (bool success, bytes memory ret0) = address(arg7).Unresolved_e986a177(var_b); // staticcall
        unresolved_e986a177 = (uint96(unresolved_e986a177)) | 0;
        emit Event_dd369322(address(arg0), address(arg1), address(arg2), address(arg3), address(arg4), address(arg5));
        require(0x20 > ret0.length);
        require(((var_j + 0x20) > 0xffffffffffffffff) | ((var_j + 0x20) < var_j));
        uint256 var_j = var_j + 0x20;
        require(((var_j + 0x20) - var_j) < 0x20);
        require(var_j.length - (address(var_j.length)));
        unresolved_e986a177 = (uint96(unresolved_e986a177)) | (address(var_j.length));
        emit Event_dd369322(address(arg0), address(arg1), address(arg2), address(arg3), address(arg4), address(arg5));
        require(arg6 - (address(arg6)));
    }
    
    /// @custom:selector    0x5af36e3e
    /// @custom:signature   Unresolved_5af36e3e(uint64 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_5af36e3e(uint64 arg0, uint256 arg1) public payable {
        require(msg.value);
        if ((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40) {
            var_a = arg1;
            require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40, "PayBook: nothing to refund");
            var_a = bytes1(arg0);
            require(!(storage_map_u[var_a] >> 0xa0), "PayBook: nothing to refund");
            require(0 == (uint64(storage_map_u[var_a] >> 0x70) == arg0), "PayBook: nothing to refund");
            var_a = arg1;
            require(!(uint64(storage_map_u[var_a] >> 0x70) > arg0), "PayBook: nothing to refund");
            storage_map_u[var_a] = address(storage_map_u[var_a]);
            var_a = bytes1(arg0);
            require(!(storage_map_u[var_a] >> 0xa0), "PayBook: nothing to refund");
            require(arg0 == (uint64(storage_map_u[var_a] >> 0x70)), "PayBook: nothing to refund");
            emit Event_a45db257(uint64(arg0), arg1, address(storage_map_u[var_a]), storage_map_u[var_a] >> 0xa0);
            (bool success, bytes memory ret0) = address(storage_map_u[var_a]).transfer(storage_map_u[var_a] >> 0xa0);
            var_a = address(storage_map_u[var_a]);
            require(arg0 == (uint64(storage_map_u[var_a] >> 0x70)), "PayBook: nothing to refund");
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            storage_map_u[var_a] = storage_map_u[var_a] + (storage_map_u[var_a] >> 0xa0);
            emit Event_3c561462(address(storage_map_u[var_a]), storage_map_u[var_a] >> 0xa0);
            var_a = arg1;
            require(storage_map_u[var_a] > (storage_map_u[var_a] + (storage_map_u[var_a] >> 0xa0)), "PayBook: nothing to refund");
        }
        var_a = arg1;
        require(bytes1(storage_map_y[var_a] >> 0xe0) == 0x01, "PayBook: still contestable");
        require(bytes1(storage_map_u[var_a] >> 0x40), "PayBook: still contestable");
        var_a = arg1;
        require(uint64(storage_map_y[var_a] >> 0xa0) > (uint64(storage_map_y[var_a] >> 0xa0) + 0x0a8c), "PayBook: still contestable");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(block.timestamp < (uint64(storage_map_y[var_a] >> 0xa0) + 0x0a8c)), "PayBook: still contestable");
        require(!(!block.timestamp < (uint64(storage_map_y[var_a] >> 0xa0) + 0x0a8c)), "PayBook: still contestable");
        uint64 var_f = arg0;
        uint256 var_g = arg1;
        (bool success, bytes memory ret0) = address(unresolved_e986a177).Unresolved_57d3ad5b(var_f, var_g); // staticcall
        require(0x20 > ret0.length);
        require(((var_i + 0x20) > 0xffffffffffffffff) | ((var_i + 0x20) < var_i));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_i = var_i + 0x20;
        require(((var_i + 0x20) - var_i) < 0x20);
        require(var_i.length - var_i.length, "PayBook: still contestable");
        require(var_i.length, "PayBook: still contestable");
        if (storage_map_u[var_a] >> 0x40) {
        }
    }
    
    /// @custom:selector    0x51cff8d9
    /// @custom:signature   Unresolved_51cff8d9(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_51cff8d9(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = msg.sender;
        require(!storage_map_u[var_a], "PayBook: withdrawal failed");
        var_a = msg.sender;
        storage_map_u[var_a] = 0;
        emit Event_d1c19fbc(msg.sender, address(arg0), storage_map_u[var_a]);
        (bool success, bytes memory ret0) = address(arg0).transfer(storage_map_u[var_a]);
        require(!ret0.length, "PayBook: withdrawal failed");
        require(ret0.length > 0xffffffffffffffff, "PayBook: nothing owed");
        require(((var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_i), "PayBook: nothing owed");
    }
    
    /// @custom:selector    0x736a601b
    /// @custom:signature   Unresolved_736a601b(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_736a601b(uint256 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(0 == ((store_k >> 0x80) == arg0));
        require(0);
        return 0x01;
        require(uint64(unresolved_ac03f489) > (uint64(unresolved_ac03f489 >> 0x40)));
        return 0;
        bytes1 var_b = bytes1(unresolved_ac03f489);
        require(uint64(storage_map_t[var_b] >> 0x70) == (uint64(unresolved_ac03f489)));
        require(uint64(storage_map_t[var_b] >> 0x70) == (uint64(unresolved_ac03f489)));
        require(!(uint64(storage_map_t[var_b] >> 0x70)) == (uint64(unresolved_ac03f489)));
        return 0x01;
        var_b = uint32(storage_map_t[var_b] >> 0x20);
        require(uint64(storage_map_v[var_b] >> 0xa0) > (uint64(storage_map_v[var_b] >> 0xa0) + 0x0a8c));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return !(block.timestamp < (uint64(storage_map_v[var_b] >> 0xa0) + 0x0a8c));
        require(!(uint32(storage_map_t[var_b] >> 0x20)) < (uint32(storage_map_t[var_b])));
        return 0x01;
    }
    
    /// @custom:selector    0xbbebab07
    /// @custom:signature   Unresolved_bbebab07(uint256 arg0) public payable
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_bbebab07(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0120);
        require(0xe0 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg7 > 0xffffffffffffffff);
        require(((msg.data.length - arg7) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        (bool success, bytes memory ret0) = address(0x8a8efa727bff12977ca19612fae176b2e7a75405).Unresolved_(var_c); // staticcall
        require(!ret0.length);
        require(((0x60 + var_d) - 0x60) < 0x80);
        require(var_e - (address(var_e)));
        require(var_f - (address(var_f)));
        require(var_g - (uint64(var_g)));
        require(var_h - (address(var_h)));
        require(address(var_e));
        var_e = 0xcc829c4500000000000000000000000000000000000000000000000000000000;
        var_b = address(var_e);
        (bool success, bytes memory ret0) = address(unresolved_21858521).Unresolved_cc829c45(var_b); // call
        require(!0);
        (bool success, bytes memory ret0) = address(store_s).Unresolved_a66f42c0(var_b); // staticcall
        require(0);
        require(!address(0).code.length);
        var_e = 0xee09792400000000000000000000000000000000000000000000000000000000;
        var_b = address(var_e);
        (bool success, bytes memory ret0) = address(0).Unresolved_ee097924(var_b); // call
        require(address(var_f));
        require(((var_j + 0) > 0xffffffffffffffff) | ((var_j + 0) < var_j));
        require(0x20 > ret0.length);
        require(((var_j + 0x20) > 0xffffffffffffffff) | ((var_j + 0x20) < var_j));
        uint256 var_j = var_j + 0x20;
        require(((var_j + 0x20) - var_j) < 0x20);
        require(var_j.length - (address(var_j.length)));
        if (0x20 > ret0.length) {
        }
        require(ret0.length > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x14c2fe91
    /// @custom:signature   Unresolved_14c2fe91(uint256 arg0, uint64 arg1, uint32 arg2, bool arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    /// @param              arg26 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg27 ["uint256", "bytes32", "int256"]
    function Unresolved_14c2fe91(uint256 arg0, uint64 arg1, uint32 arg2, bool arg3, uint256 arg4) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0380);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length) < 0x0320);
        require(arg26 - (bytes1(arg26)));
        require(arg27 > 0xffffffffffffffff);
        require(arg27 > 0xffffffffffffffff);
        require(arg1 - (uint64(arg1)));
        uint64 var_a = bytes1(uint64(arg1));
        require(uint64(storage_map_u[var_a] >> 0x70) == (uint64(arg1)), "PayBook: no such candidate");
        require(!(uint64(storage_map_u[var_a] >> 0x70) == (uint64(arg1))), "PayBook: no such candidate");
        var_a = arg0;
        require(!(bytes1(storage_map_y[var_a] >> 0xe0)) == 0x01);
        require(uint64(storage_map_y[var_a] >> 0xa0) > (uint64(storage_map_y[var_a] >> 0xa0) + 0x0a8c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!block.timestamp < (uint64(storage_map_y[var_a] >> 0xa0) + 0x0a8c));
        require(!block.timestamp < (uint64(storage_map_y[var_a] >> 0xa0) + 0x0a8c));
        require(arg1 - (uint64(arg1)));
        require(arg2 - (uint32(arg2)));
        uint64 var_d = uint64(arg1);
        uint256 var_e = arg0;
        (bool success, bytes memory ret0) = address(unresolved_e986a177).Unresolved_57d3ad5b(var_d, var_e); // staticcall
        require(0x20 > ret0.length);
        require(((var_i + 0x20) > 0xffffffffffffffff) | ((var_i + 0x20) < var_i));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_i = var_i + 0x20;
        require(((var_i + 0x20) - var_i) < 0x20);
        require(var_i.length - var_i.length, "PayBook: window closed");
        require(!var_i.length, "PayBook: window closed");
        require(!(arg0 < (uint32(storage_map_u[var_a]))), "PayBook: no such candidate");
    }
    
    /// @custom:selector    0x26cefffb
    /// @custom:signature   Unresolved_26cefffb(uint256 arg0) public payable
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_26cefffb(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0100);
        require(0xe0 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg7 > 0xffffffffffffffff);
        require(((msg.data.length - arg7) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        (bool success, bytes memory ret0) = address(0x8a8efa727bff12977ca19612fae176b2e7a75405).Unresolved_(var_c); // staticcall
        require(!ret0.length);
        require(((0x60 + var_d) - 0x60) < 0x80);
        require(var_e - (address(var_e)));
        require(var_f - (address(var_f)));
        require(var_g - (uint64(var_g)));
        require(var_h - (address(var_h)));
        require(address(var_e));
        var_e = 0xcc829c4500000000000000000000000000000000000000000000000000000000;
        var_b = address(var_e);
        (bool success, bytes memory ret0) = address(unresolved_21858521).Unresolved_cc829c45(var_b); // call
        require(!0);
        (bool success, bytes memory ret0) = address(store_s).Unresolved_a66f42c0(var_b); // staticcall
        require(0);
        require(!address(0).code.length);
        var_e = 0xee09792400000000000000000000000000000000000000000000000000000000;
        var_b = address(var_e);
        (bool success, bytes memory ret0) = address(0).Unresolved_ee097924(var_b); // call
        require(address(var_f));
        require(((var_j + 0) > 0xffffffffffffffff) | ((var_j + 0) < var_j));
        require(0x20 > ret0.length);
        require(((var_j + 0x20) > 0xffffffffffffffff) | ((var_j + 0x20) < var_j));
        uint256 var_j = var_j + 0x20;
        require(((var_j + 0x20) - var_j) < 0x20);
        require(var_j.length - (address(var_j.length)));
        if (0x20 > ret0.length) {
        }
        require(ret0.length > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x6d05ca62
    /// @custom:signature   Unresolved_6d05ca62(bool arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_6d05ca62(bool arg0, uint256 arg1) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40, "PayBook: run out of the ring");
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a), "PayBook: run out of the ring");
        uint256 var_a = var_a + 0x01c0;
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a), "PayBook: run out of the ring");
        var_a = var_a + 0xc0;
        bool var_b = bytes1(arg0);
        require(uint64(storage_map_t[var_b] >> 0x70) == arg0, "PayBook: run out of the ring");
        require(!(uint64(storage_map_t[var_b] >> 0x70) < arg0), "PayBook: run out of the ring");
        require(arg1 < (uint32(var_a.length)), "PayBook: run out of the ring");
        var_b = arg1;
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a), "PayBook: run out of the ring");
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x01c0;
        var_b = arg1;
        return abi.encodePacked(var_a.length, var_bn, address(var_bo), uint64(var_bp), bytes1(var_bq), !(!var_br), var_bs, var_bt, var_bu, uint64(var_bv), uint32(var_bw), uint32(var_bx), uint64(var_by), uint64(var_bz));
        return abi.encodePacked(var_a.length, var_bn, address(var_bo), uint64(var_bp), bytes1(var_bq), !(!var_br), var_bs, var_bt, var_bu, uint64(var_bv), uint32(var_bw), uint32(var_bx), uint64(var_by), uint64(var_bz));
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
    }
    
    /// @custom:selector    0xfb7cb3c0
    /// @custom:signature   Unresolved_fb7cb3c0(bool arg0, uint256 arg1) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_fb7cb3c0(bool arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(msg.sender - address(this), "PayBook: crediting's own frame");
        bool var_e = bytes1(arg0);
        require(uint64(storage_map_l[var_e] >> 0x70) == arg0, "PayBook: not final");
        require(!(uint64(storage_map_l[var_e] >> 0x70) == arg0), "PayBook: not final");
        require(((var_g + 0x40) > 0xffffffffffffffff) | ((var_g + 0x40) < var_g), "PayBook: not final");
        uint256 var_g = var_g + 0x40;
        require(0, "PayBook: not final");
        var_e = bytes1(arg0);
        emit Event_d1ba2a65(uint64(arg0), uint32(storage_map_l[var_e] >> 0x50), 0, 0);
        var_e = uint32(storage_map_l[var_e] >> 0x50);
        require(!(storage_map_l[var_e] >> 0xa0), "PayBook: not final");
        storage_map_l[var_e] = address(storage_map_l[var_e]);
        var_e = bytes1(arg0);
        require(arg0 == (uint64(storage_map_l[var_e] >> 0x70)), "PayBook: not final");
        require(arg0 == (uint64(storage_map_l[var_e] >> 0x70)), "PayBook: not final");
        emit Event_a45db257(uint64(arg0), uint32(storage_map_l[var_e] >> 0x50), address(storage_map_l[var_e]), storage_map_l[var_e] >> 0xa0);
        (bool success, bytes memory ret0) = address(storage_map_l[var_e]).transfer(storage_map_l[var_e] >> 0xa0);
        var_e = address(storage_map_l[var_e]);
        require(storage_map_l[var_e] > (storage_map_l[var_e] + (storage_map_l[var_e] >> 0xa0)), "PayBook: not final");
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_l[var_e] = storage_map_l[var_e] + (storage_map_l[var_e] >> 0xa0);
        emit Event_3c561462(address(storage_map_l[var_e]), storage_map_l[var_e] >> 0xa0);
        var_e = bytes1(arg0);
        require(uint64(storage_map_l[var_e] >> 0x70) == arg0, "PayBook: not final");
        require(!(uint64(storage_map_l[var_e] >> 0x70) == arg0), "PayBook: not final");
        var_e = uint32(storage_map_l[var_e] >> 0x50);
        require(!(storage_map_p[var_e]), "PayBook: not the winner's credit part");
        require(!(!storage_map_p[var_e]), "PayBook: not the winner's credit part");
        require(bytes1(storage_map_l[var_e] >> 0x48), "PayBook: credited");
        var_l = 0x11;
        bool var_d = arg0;
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).Unresolved_32454345(var_d, var_l); // staticcall
        require(0 | (0x0e10 == 0));
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(!(!var_g.length | (0x0e10 == ((var_g.length * 0x0e10) / var_g.length))), "PayBook: not the winner's credit part");
        require(arg1 > 0xffffffffffffffff, "PayBook: not the winner's credit part");
        require(((var_g + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_g), "PayBook: not the winner's credit part");
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_g = var_g + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        var_o = msg.data[36:36];
        require(!(storage_map_al[var_e] == (keccak256(var_o))), "PayBook: not the winner's credit part");
        require(!(bytes1(storage_map_l[var_e] >> 0x40)), "PayBook: not final");
        var_d = 0x20;
        var_e = uint32(storage_map_l[var_e] >> 0x50);
        if ((storage_map_o[var_e] >> 0xe0) == 0x01) {
        }
        var_e = bytes1(arg0);
        if (uint32(storage_map_l[var_e] >> 0x20) > (uint32(storage_map_l[var_e] >> 0x20) + 0x40)) {
            var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            if (uint32(storage_map_l[var_e] >> 0x20) < (uint32(storage_map_l[var_e]))) {
                var_e = uint32(storage_map_l[var_e] >> 0x20);
                if (!(storage_map_o[var_e] >> 0xe0) == 0x02) {
                    if (uint32(storage_map_l[var_e] >> 0x20) == 0xffffffff) {
                        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                        if (uint32(0x01 + (storage_map_l[var_e] >> 0x20)) - (uint32(storage_map_l[var_e] >> 0x20) + 0x40)) {
                            storage_map_l[var_e] = (uint224(storage_map_l[var_e])) | (uint32((0x01 + (storage_map_l[var_e] >> 0x20)) << 0x20));
                            if (uint32(0x01 + (storage_map_l[var_e] >> 0x20)) < (uint32(storage_map_l[var_e]))) {
                                var_e = uint32(0x01 + (storage_map_l[var_e] >> 0x20));
                                if ((storage_map_o[var_e] >> 0xe0) == 0x02) {
                                    if (!(uint32(storage_map_l[var_e] >> 0x20)) < (uint32(storage_map_l[var_e]))) {
                                        var_e = uint32(storage_map_l[var_e] >> 0x20);
                                        require(uint32(storage_map_l[var_e] >> 0x20) > (uint32(storage_map_l[var_e] >> 0x20) + 0x40));
                                        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                                        require(uint32(storage_map_l[var_e] >> 0x20) < (uint32(storage_map_l[var_e])));
                                        require(!(bytes1(storage_map_o[var_e] >> 0xe0)) == 0x02);
                                        require(uint32(storage_map_l[var_e] >> 0x20) == 0xffffffff);
                                        require(uint32(0x01 + (storage_map_l[var_e] >> 0x20)) - (uint32(storage_map_l[var_e] >> 0x20) + 0x40));
                                        require(uint32(0x01 + (storage_map_l[var_e] >> 0x20)) < (uint32(storage_map_l[var_e])));
                                        storage_map_o[var_e] = 0x0300000000000000000000000000000000000000000000000000000000 | (uint248(storage_map_o[var_e]));
                                        storage_map_l[var_e] = 0x010000000000000000 | (uint32(storage_map_l[var_e] << 0x30) | (uint216(storage_map_l[var_e])));
                                        require(bytes1(storage_map_o[var_e] >> 0xe0) == 0x02);
                                        require(!(uint32(storage_map_l[var_e] >> 0x20)) < (uint32(storage_map_l[var_e])));
                                        require(uint64(storage_map_o[var_e] >> 0xa0) > (uint64(storage_map_o[var_e] >> 0xa0) + 0x0a8c));
                                    }
                                    require(block.timestamp < (uint64(storage_map_o[var_e] >> 0xa0) + 0x0a8c));
                                    require(storage_map_p[var_e]);
                                    require(0x01);
                                    var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                                    require(!(uint64(storage_map_q[var_e])) > (store_k >> 0x80));
                                    require(!(uint64(storage_map_q[var_e])) > (store_k >> 0x80));
                                }
                                require(arg0 > (arg0 + 0x01));
                                var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                                require(uint64(storage_map_q[var_e]) == (store_k >> 0x80));
                            }
                            require(arg0 > (arg0 + 0x01));
                            storage_map_o[var_e] = 0x0300000000000000000000000000000000000000000000000000000000 | (uint248(storage_map_o[var_e]));
                            storage_map_l[var_e] = 0x010000000000000000 | (uint32(storage_map_l[var_e] << 0x30) | (uint216(storage_map_l[var_e])));
                            require(storage_map_p[var_e]);
                            require(!storage_map_p[var_e]);
                        }
                    }
                }
            }
        }
        bool var_b = arg0;
        bool var_c = uint32(storage_map_l[var_e] >> 0x20);
        (bool success, bytes memory ret0) = address(unresolved_e986a177).Unresolved_57d3ad5b(var_b, var_c, var_d); // staticcall
        if (0) {
        }
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(var_g.length - var_g.length);
    }
    
    /// @custom:selector    0x53965c92
    /// @custom:signature   Unresolved_53965c92(uint256 arg0, uint256 arg1, uint64 arg2, uint32 arg3, bool arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg27 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg28 ["uint256", "bytes32", "int256"]
    function Unresolved_53965c92(uint256 arg0, uint256 arg1, uint64 arg2, uint32 arg3, bool arg4, uint256 arg5) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x03a0);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbc + msg.data.length) < 0x0320);
        require(arg27 - (bytes1(arg27)));
        require(arg28 > 0xffffffffffffffff);
        require(arg28 > 0xffffffffffffffff);
        require(0 < (arg0));
        require(0 > 0x08);
        require(0 > 0x0a);
        require(0x08 > 0x0a);
        require(0x0a > (arg0));
        require(0x02 < 0x02);
        require(0 > 0x08);
        require(0x08 > (arg0));
        require(0x08 < 0x08);
        require(0x0a > (0x0a + (uint16(0x08 + (arg0 + 0x20)) >> 0xf0)));
        require(0x0a > (0x0a + (uint16(0x08 + (arg0 + 0x20)) >> 0xf0)));
        require(0 > 0x08);
        if (0x08 > (arg0)) {
            require(0x08 > (arg0));
        }
        require(arg2 - (uint64(arg2)));
        uint64 var_a = bytes1(uint64(arg2));
        require(uint64(storage_map_u[var_a] >> 0x70) == (uint64(arg2)), "PayBook: no such candidate");
        require(!(uint64(storage_map_u[var_a] >> 0x70) == (uint64(arg2))), "PayBook: no such candidate");
        var_a = arg1;
        require(!(bytes1(storage_map_y[var_a] >> 0xe0)) == 0x01);
        require(uint64(storage_map_y[var_a] >> 0xa0) > (uint64(storage_map_y[var_a] >> 0xa0) + 0x0a8c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!block.timestamp < (uint64(storage_map_y[var_a] >> 0xa0) + 0x0a8c));
        require(!block.timestamp < (uint64(storage_map_y[var_a] >> 0xa0) + 0x0a8c));
        require(arg2 - (uint64(arg2)));
        require(arg3 - (uint32(arg3)));
        uint64 var_e = uint64(arg2);
        uint256 var_f = arg1;
        (bool success, bytes memory ret0) = address(unresolved_e986a177).Unresolved_57d3ad5b(var_e, var_f); // staticcall
        require(0x20 > ret0.length);
        require(((var_i + 0x20) > 0xffffffffffffffff) | ((var_i + 0x20) < var_i));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_i = var_i + 0x20;
        require(((var_i + 0x20) - var_i) < 0x20);
        require(var_i.length - var_i.length, "PayBook: window closed");
        require(!var_i.length, "PayBook: window closed");
        require(!(arg1 < (uint32(storage_map_u[var_a]))), "PayBook: no such candidate");
    }
    
    /// @custom:selector    0x120a4b38
    /// @custom:signature   Unresolved_120a4b38(address arg0, uint64 arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_120a4b38(address arg0, uint64 arg1, address arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (uint64(arg1)));
        require(arg2 - (address(arg2)));
        require(!(msg.sender == (address(unresolved_c4edcca3))), "PayBook: not the redo book");
        address var_b = address(arg0);
        (bool success, bytes memory ret0) = address(unresolved_21858521).Unresolved_cc829c45(var_b); // call
        require(!0);
        (bool success, bytes memory ret0) = address(store_s).Unresolved_a66f42c0(var_b); // staticcall
        require(0);
        require(!address(0).code.length);
        var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0).Unresolved_ee097924(var_b); // call
        require(((var_e + 0) > 0xffffffffffffffff) | ((var_e + 0) < var_e));
        uint256 var_e = var_e + 0;
        require(0x20 > ret0.length);
        require(((var_e + 0x20) > 0xffffffffffffffff) | ((var_e + 0x20) < var_e));
        var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
        require(var_e.length - (address(var_e.length)));
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0xdf18e047
    /// @custom:signature   Unresolved_df18e047(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_df18e047(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_u[var_a];
    }
    
    /// @custom:selector    0xec652cc2
    /// @custom:signature   Unresolved_ec652cc2(address arg0, uint64 arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ec652cc2(address arg0, uint64 arg1, address arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (uint64(arg1)));
        require(arg2 - (address(arg2)));
        (bool success, bytes memory ret0) = address(unresolved_daddb179).Unresolved_53e06571(var_b); // staticcall
        (bool success, bytes memory ret0) = address(0).Unresolved_de0ecacf(var_b); // staticcall
        (bool success, bytes memory ret0) = address(0).Unresolved_26474529(var_b); // staticcall
        require(msg.sender - 0, "PayBook: not the floor's pick book");
        address var_b = address(arg0);
        (bool success, bytes memory ret0) = address(unresolved_21858521).Unresolved_cc829c45(var_b); // call
        require(!0);
        (bool success, bytes memory ret0) = address(store_s).Unresolved_a66f42c0(var_b); // staticcall
        require(0);
        require(!address(0).code.length);
        var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0).Unresolved_ee097924(var_b); // call
        require(((var_f + 0) > 0xffffffffffffffff) | ((var_f + 0) < var_f));
        uint256 var_f = var_f + 0;
        require(0x20 > ret0.length);
        require(((var_f + 0x20) > 0xffffffffffffffff) | ((var_f + 0x20) < var_f));
        var_f = var_f + 0x20;
        require(((var_f + 0x20) - var_f) < 0x20);
        require(var_f.length - (address(var_f.length)));
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        require(0x20 > ret0.length);
        require(((var_f + 0x20) > 0xffffffffffffffff) | ((var_f + 0x20) < var_f));
        var_f = var_f + 0x20;
        require(((var_f + 0x20) - var_f) < 0x20);
        require(var_f.length - (address(var_f.length)));
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x138068ef
    /// @custom:signature   Unresolved_138068ef(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_138068ef(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_b = arg0;
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).Unresolved_9e94f10c(var_b); // staticcall
        require(0 > 0);
        uint256 var_c = arg0;
        require(0 == (storage_map_d[var_c] < 0));
        return 0;
        require(0x20 > ret0.length);
        require(((var_f + 0x20) > 0xffffffffffffffff) | ((var_f + 0x20) < var_f));
        uint256 var_f = var_f + 0x20;
        require(((var_f + 0x20) - var_f) < 0x20);
    }
    
    /// @custom:selector    0x19050026
    /// @custom:signature   Unresolved_19050026(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint64 arg5) public payable returns (uint32)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint64", "bytes8", "int64"]
    function Unresolved_19050026(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint64 arg5) public payable returns (uint32) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (uint64(arg0)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(!bytes1(unresolved_c4edcca3 >> 0xa0));
        require(msg.value < 0x11c37937e08000);
        require(!arg1);
        require(!address(0x8a8efa727bff12977ca19612fae176b2e7a75405).code.length);
        bool var_b = uint64(arg0);
        (bool success, bytes memory ret0) = address(0x8a8efa727bff12977ca19612fae176b2e7a75405).Unresolved_87c24432(var_b); // staticcall
        bool var_h = bytes1(uint64(arg0));
        require(uint64(storage_map_am[var_h] >> 0x70) == (uint64(arg0)));
        require(!(uint64(storage_map_am[var_h] >> 0x70)) < (uint64(arg0)));
        storage_map_am[var_h] = (uint64(arg0 << 0x70)) | (uint80(storage_map_am[var_h]));
        require(uint32(storage_map_am[var_h]) == 0xffffffff);
        var_h = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_am[var_h] = (uint224(storage_map_am[var_h])) | (uint32(0x01 + (storage_map_am[var_h])));
        require(uint64(arg0) > (uint64(unresolved_ac03f489 >> 0x40)));
        unresolved_ac03f489 = (uint64(arg0 << 0x40)) | (uint192(unresolved_ac03f489));
        var_h = uint32(storage_map_am[var_h]);
        storage_map_an[var_h] = (address(msg.sender)) | (uint96(0x0100000000000000000000000000000000000000000000000000000000 | (uint64(block.timestamp << 0xa0) | (uint176(storage_map_an[var_h])))));
        storage_map_ao[var_h] = 0;
        storage_map_am[var_h] = arg1;
        storage_map_ap[var_h] = 0;
        storage_map_aq[var_h] = 0;
        storage_map_ar[var_h] = 0;
        require(((var_k + 0x40) > 0xffffffffffffffff) | ((var_k + 0x40) < var_k));
        uint256 var_k = var_k + 0x40;
        var_h = uint32(storage_map_am[var_h]);
        storage_map_am[var_h] = (address(var_k.length)) | (uint96(var_m << 0xa0));
        var_h = uint32(storage_map_am[var_h]);
        require(arg2 > 0xffffffffffffffff);
        require(((var_k + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) > 0xffffffffffffffff) | ((var_k + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) < var_k));
        var_h = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_o = msg.data[36:36];
        storage_map_aq[var_h] = keccak256(var_o);
        require(0x8c > (arg2));
        require(0x90 > (arg2));
        require(0x94 > (arg2));
        require(0x9c > (arg2));
        require(0xa4 > (arg2));
        require(0xac > (arg2));
        storage_map_as[var_h] = (uint32(((arg2 + 0x20) + 0x8c) >> 0xa0)) | (uint32(((arg2 + 0x20) + 0x90) >> 0x80) | (uint192((((arg2 + 0x20) + 0x94) >> 0xc0) | (uint64(((arg2 + 0x20) + 0x9c) >> 0x40) | (uint64((arg2 + 0x20) + 0xa4) | (uint64(storage_map_as[var_h])))))));
        storage_map_ap[var_h] = ((arg2 + 0x20) + 0x6c);
        emit Event_84839975(uint64(arg0), uint32(storage_map_am[var_h]), address(msg.sender), arg1, 0x40, (arg2));
        return uint32(storage_map_am[var_h]);
    }
    
    /// @custom:selector    0x6e98b0ff
    /// @custom:signature   Unresolved_6e98b0ff() public payable
    function Unresolved_6e98b0ff() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(!(0x93b48d3299e5484fc5f73950dfeac25eeed0cbfe == msg.sender), "PayBook: setup ended");
        require(bytes1(unresolved_c4edcca3 >> 0xa0), "PayBook: setup ended");
        require(!(!address(unresolved_47dd63f5)), "PayBook: not wired");
        require(!(address(unresolved_c4edcca3)), "PayBook: not wired");
        unresolved_c4edcca3 = 0x010000000000000000000000000000000000000000 | (uint248(unresolved_c4edcca3));
        emit Event_4561e408();
        require(((var_e + 0x60) > 0xffffffffffffffff) | ((var_e + 0x60) < var_e), "PayBook: not wired");
        uint256 var_e = var_e + 0x60;
        require(0 < 0x40, "PayBook: not wired");
        require(((var_e + 0x80) > 0xffffffffffffffff) | ((var_e + 0x80) < var_e), "PayBook: not wired");
        var_e = var_e + 0x80;
        require(!var_e.length, "PayBook: not wired");
    }
    
    /// @custom:selector    0xe57d6051
    /// @custom:signature   Unresolved_e57d6051(address arg0, uint64 arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e57d6051(address arg0, uint64 arg1, address arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (uint64(arg1)));
        require(arg2 - (address(arg2)));
        (bool success, bytes memory ret0) = address(unresolved_c4edcca3t).Unresolved_d40f2ddb(var_b); // staticcall
        (bool success, bytes memory ret0) = address(0).Unresolved_5f7a04ae(var_b); // staticcall
        require(msg.sender - 0, "PayBook: not the two-faced book");
        address var_b = address(arg0);
        (bool success, bytes memory ret0) = address(unresolved_21858521).Unresolved_cc829c45(var_b); // call
        require(!0);
        (bool success, bytes memory ret0) = address(store_s).Unresolved_a66f42c0(var_b); // staticcall
        require(0);
        require(!address(0).code.length);
        var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0).Unresolved_ee097924(var_b); // call
        require(((var_e + 0) > 0xffffffffffffffff) | ((var_e + 0) < var_e));
        uint256 var_e = var_e + 0;
        require(0x20 > ret0.length);
        require(((var_e + 0x20) > 0xffffffffffffffff) | ((var_e + 0x20) < var_e));
        var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
        require(var_e.length - (address(var_e.length)));
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
    }
}