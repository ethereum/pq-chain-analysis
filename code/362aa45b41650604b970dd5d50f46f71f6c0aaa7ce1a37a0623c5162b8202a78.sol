// heimdall 0.9.2 (decompile), runtime code of 0x083ee35322c55b8c02653798c8399262894db55a, read at block 26,660,000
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
    uint256 public constant unresolved_c49f91d3 = 63076024560530113402979550242307453568063438748328787417531900361828837441551;
    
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
    mapping(bytes32 => bytes32) storage_map_au;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_ak;
    address public unresolved_dd8fee14;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_y;
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_ae;
    mapping(bytes32 => bytes32) storage_map_at;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_v;
    mapping(bytes32 => bytes32) storage_map_k;
    mapping(bytes32 => bytes32) storage_map_an;
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    uint256 public unresolved_cc7ab483;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_af;
    mapping(bytes32 => bytes32) storage_map_ab;
    uint256 public unresolved_b4d37ac6;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_al;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_ag;
    mapping(bytes32 => bytes32) storage_map_n;
    uint256 public unresolved_0df63210;
    address public unresolved_085d4883;
    mapping(bytes32 => bytes32) storage_map_b;
    uint256 public unresolved_61bc221a;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_ar;
    mapping(bytes32 => bytes32) storage_map_ai;
    mapping(bytes32 => bytes32) storage_map_aq;
    mapping(bytes32 => bytes32) storage_map_ad;
    
    event Event_3985717a();
    event Event_7c3b1b72();
    event Event_f157abe7();
    event Event_1bb72b58();
    event Event_f3df2e3b();
    event Event_03b5c4fc();
    event Event_7da332f1();
    event Event_9f818d62();
    event Event_d16eab93();
    event Event_444c7730();
    
    /// @custom:selector    0xabf7c795
    /// @custom:signature   Unresolved_abf7c795(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_abf7c795(address arg0) public view returns (uint256) {
        address var_b = address(arg0);
        return storage_map_b[var_b];
    }
    
    /// @custom:selector    0x46b445ed
    /// @custom:signature   Unresolved_46b445ed(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_46b445ed(address arg0, address arg1) public view returns (uint256) {
        address var_b = address(arg0);
        var_b = address(arg1);
        return storage_map_b[var_b];
    }
    
    /// @custom:selector    0xe131e94c
    /// @custom:signature   Unresolved_e131e94c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_e131e94c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        var_a = 0x20 + (var_a + (0x20 * ((arg4 + 0x1f) / 0x20)));
        var_c = msg.data[36:36];
        require(!(arg2 < block.number), "only user can trigger");
        uint256 var_e = arg0;
        require(0x01 == (bytes1(storage_map_d[var_e])), "only user can trigger");
        require(msg.sender == (address(storage_map_d[var_e] / 0x0100)), "only user can trigger");
        var_a = var_a + 0x94;
        require(var_a.length < 0x20);
        require(0x41 == var_a.length);
        require(!(bytes1(var_r)) < 0x1b);
        require(0x1b == (bytes1(var_r)));
        require(0x1b == (bytes1(var_r)));
        address var_y = ecrecover(keccak256(var_t), bytes1(var_r), var_c, var_x);
        require(var_y);
        require(address(var_z) == (address(unresolved_085d4883)), "invalid provider signature");
        if (0x1b == (0x1b + (var_r))) {
            if (0x1b == (0x1b + (var_r))) {
            }
        }
        var_e = var_e;
        var_e = var_e;
    }
    
    /// @custom:selector    0x10e13ac0
    /// @custom:signature   Unresolved_10e13ac0(address arg0, address arg1, uint256 arg2, address arg3, uint256 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_10e13ac0(address arg0, address arg1, uint256 arg2, address arg3, uint256 arg4) public payable {
        require(!(!arg2 > unresolved_b4d37ac6), "invalid settleWindow");
        require(!(arg2 > unresolved_b4d37ac6), "invalid settleWindow");
        var_e = address(arg3);
        require(!storage_map_d[var_e], "channel already exists");
        unresolved_61bc221a = 0x01 + unresolved_61bc221a;
        var_e = address(arg3);
        storage_map_d[var_e] = 0x01 + unresolved_61bc221a;
        require(!(!address(arg0)), "channel does not exist");
        var_e = address(arg3);
        require(storage_map_d[var_e], "channel does not exist");
        var_b = 0x20;
        uint256 var_j = var_b + (0x14 + (0x14 + (0x20 + var_j)));
        require(var_j.length < 0x20, "msg.sender should be user");
        require(!(msg.sender == (address(unresolved_085d4883))), "msg.sender should be user");
        require(address(arg0) == msg.sender, "msg.sender should be user");
        require(!address(arg1));
        var_e = address(arg1);
        storage_map_d[var_e] = 0x01 | (uint248(storage_map_d[var_e]));
        storage_map_h[var_e] = arg2;
        storage_map_d[var_e] = (uint96(0x01 | (uint248(storage_map_d[var_e])))) | (0x0100 * (address(arg0)));
        storage_map_i[var_e] = (address(arg3)) | (uint96(storage_map_i[var_e]));
        require(address(arg3));
        require(arg4 > 0);
        address var_n = address(arg0);
        require(address(arg3).code.length);
        (bool success, bytes memory ret0) = address(arg3).{ value: 0 ether }Unresolved_23b872dd(var_n); // call
        require(!(ret0.length < 0x20), "token tansfer from failed");
        require(var_j.length, "token tansfer from failed");
        storage_map_j[var_e] = arg4;
        emit Event_03b5c4fc(msg.sender, address(arg0), address(arg3), address(arg1), storage_map_j[var_e], arg2, keccak256(var_m));
        require(msg.value > 0, "user should deposit eth");
        storage_map_j[var_e] = msg.value;
        emit Event_03b5c4fc(msg.sender, address(arg0), address(arg3), address(arg1), storage_map_j[var_e], arg2, keccak256(var_m));
        require(!(address(arg1)), "provider should not set puppet");
        storage_map_d[var_e] = (uint96(0x01 | (uint248(storage_map_d[var_e])))) | (0x0100 * (address(arg0)));
        storage_map_i[var_e] = (uint96(storage_map_i[var_e])) | (address(arg3));
        storage_map_k[var_e] = arg2;
        emit Event_03b5c4fc(msg.sender, address(arg0), address(arg3), address(arg1), storage_map_j[var_e], arg2, keccak256(var_m));
    }
    
    /// @custom:selector    0x1f933b3d
    /// @custom:signature   Unresolved_1f933b3d(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_1f933b3d(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        var_a = 0x20 + (var_a + (0x20 * ((arg5 + 0x1f) / 0x20)));
        var_c = msg.data[36:36];
        uint256 var_e = arg0;
        require(0x02 == (bytes1(storage_map_d[var_e])));
        require(!block.number > (storage_map_k[var_e]));
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_a = var_a.length + (var_a + 0xb4);
        require(var_a.length < 0x20);
        require(0x41 == var_a.length);
        require(!(bytes1(var_r)) < 0x1b);
        require(0x1b == (bytes1(var_r)));
        require(0x1b == (bytes1(var_r)));
        var_a = var_a + 0x20;
        address var_x = ecrecover(keccak256(var_s), bytes1(var_r), var_c, var_w);
        require(var_x);
        var_a = var_a + 0xc0;
        require(var_a.length < 0x20);
        var_a = var_a + 0x62;
        require(var_a.length < 0x20);
        require(0x41 == var_a.length);
        require(!(bytes1(var_r)) < 0x1b);
        require(0x1b == (bytes1(var_r)));
        require(0x1b == (bytes1(var_r)));
        address var_x = ecrecover(keccak256(var_s), bytes1(var_r), var_c, var_w);
        require(var_x);
        require(!(bytes1(storage_map_d[var_e] / 0x01000000000000000000000000000000000000000000)), "invalid partner signature");
        require(address(storage_map_d[var_e] / 0x0100) == (address(var_am)), "invalid partner signature");
        require(address(unresolved_085d4883) == (address(var_am)), "invalid consignor signature");
        require(!(arg2 > (storage_map_l[var_e])), "invalid partner signature");
        storage_map_m[var_e] = arg2;
        storage_map_n[var_e] = arg1;
        emit Event_444c7730(arg0, storage_map_n[var_e], storage_map_m[var_e], storage_map_o[var_e], storage_map_p[var_e]);
        emit Event_444c7730(arg0, storage_map_n[var_e], storage_map_m[var_e], storage_map_o[var_e], storage_map_p[var_e]);
        require(address(unresolved_085d4883) == (address(var_am)), "invalid partner signature");
        var_e = address(var_am);
        require(0x01 == (bytes1(storage_map_d[var_e])), "invalid consignor signature");
        require(!(arg2 > (storage_map_q[var_e])), "invalid consignor signature");
        storage_map_p[var_e] = arg2;
        storage_map_o[var_e] = arg1;
        emit Event_444c7730(arg0, storage_map_n[var_e], storage_map_m[var_e], storage_map_o[var_e], storage_map_p[var_e]);
        emit Event_444c7730(arg0, storage_map_n[var_e], storage_map_m[var_e], storage_map_o[var_e], storage_map_p[var_e]);
        if (0x1b == (0x1b + (var_r))) {
            if (0x1b == (0x1b + (var_r))) {
            }
        }
        var_e = var_e;
    }
    
    /// @custom:selector    0x9196462e
    /// @custom:signature   Unresolved_9196462e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_9196462e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        uint256 var_a = 0x20 + (var_a + (0x20 * ((arg4 + 0x1f) / 0x20)));
        var_c = msg.data[36:36];
        var_a = var_a + 0x88;
        require(var_a.length < 0x20);
        require(0x41 == var_a.length);
        require(!(bytes1(var_l)) < 0x1b);
        require(0x1b == (bytes1(var_l)));
        require(0x1b == (bytes1(var_l)));
        var_i = 0;
        var_a = var_a + 0x20;
        address var_s = ecrecover(keccak256(var_n), bytes1(var_l), var_c, var_r);
        require(var_s);
        require(address(var_t) == (address(unresolved_085d4883)), "invaild provider signature");
        uint256 var_x = address(arg0);
        require(!(arg2 < (arg1 + storage_map_r[var_x])), "insufficient funds");
        var_w = 0x696e73756666696369656e742066756e64730000000000000000000000000000;
        var_x = address(arg0);
        storage_map_r[var_x] = arg1 + storage_map_r[var_x];
        require(address(arg0));
        address var_u = address(unresolved_dd8fee14);
        uint256 var_v = arg1;
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).{ value: var_i ether }Unresolved_a9059cbb(var_u, var_v, var_w); // call
        require(!(ret0.length < 0x20), "token transfer failed");
        require(var_a.length, "token transfer failed");
        var_x = address(arg0);
        storage_map_r[var_x] = storage_map_r[var_x] - arg1;
        emit Event_3985717a(address(arg0), arg1, arg2, arg3);
        (bool success, bytes memory ret0) = address(unresolved_dd8fee14).transfer(arg1);
        var_x = address(arg0);
        storage_map_r[var_x] = storage_map_r[var_x] - arg1;
        emit Event_3985717a(address(arg0), arg1, arg2, arg3);
        if (0x1b == (0x1b + (var_l))) {
            if (0x1b == (0x1b + (var_l))) {
            }
        }
    }
    
    /// @custom:selector    0x4c622fdc
    /// @custom:signature   Unresolved_4c622fdc(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4c622fdc(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5) public view {
        uint256 var_e = arg0;
        require(0x01 == (bytes1(storage_map_d[var_e])));
        require(!arg2 < block.number);
        var_e = var_e;
        var_e = var_e;
    }
    
    /// @custom:selector    0x56c49c88
    /// @custom:signature   Unresolved_56c49c88(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_56c49c88(address arg0) public {
        var_a = address(arg0);
        storage_map_t[var_a] = 0x01 | (uint248(storage_map_t[var_a]));
        emit Event_f3df2e3b(msg.sender, address(arg0));
    }
    
    /// @custom:selector    0xb8c208b9
    /// @custom:signature   Unresolved_b8c208b9(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_b8c208b9(address arg0, uint256 arg1) public payable {
        require(address(arg0));
        require(arg1 > 0);
        address var_b = address(msg.sender);
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }Unresolved_23b872dd(var_b); // call
        require(!(ret0.length < 0x20), "token tansfer from failed");
        require(var_e.length, "token tansfer from failed");
        address var_f = address(arg0);
        storage_map_u[var_f] = arg1 + storage_map_u[var_f];
        storage_map_u[var_f] = arg1 + storage_map_u[var_f];
        emit Event_9f818d62(address(arg0), arg1, storage_map_u[var_f]);
        var_f = var_f;
        require(msg.value > 0, "invalid deposit");
        var_f = address(arg0);
        storage_map_u[var_f] = msg.value + storage_map_u[var_f];
        storage_map_u[var_f] = msg.value + storage_map_u[var_f];
        emit Event_9f818d62(address(arg0), msg.value, storage_map_u[var_f]);
        var_f = var_f;
    }
    
    /// @custom:selector    0xe2c924ad
    /// @custom:signature   Unresolved_e2c924ad(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e2c924ad(address arg0, address arg1) public view returns (uint256) {
        require(!(!address(arg0)), "channel does not exist");
        var_a = address(arg1);
        require(storage_map_t[var_a], "channel does not exist");
        uint256 var_g = 0x20 + (0x14 + (0x14 + (0x20 + var_g)));
        require(var_g.length < 0x20, "channel does not exist");
        return keccak256(var_j);
    }
    
    /// @custom:selector    0xeee56aa3
    /// @custom:signature   Unresolved_eee56aa3(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_eee56aa3(address arg0) public view returns (uint256) {
        address var_b = address(arg0);
        return storage_map_b[var_b];
    }
    
    /// @custom:selector    0x41ed5496
    /// @custom:signature   Unresolved_41ed5496(address arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_41ed5496(address arg0, address arg1) public view returns (bool) {
        address var_b = address(arg0);
        var_b = address(arg1);
        return bytes1(storage_map_b[var_b]);
    }
    
    /// @custom:selector    0x644a72f8
    /// @custom:signature   Unresolved_644a72f8(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_644a72f8(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public {
        var_a = 0x20 + (var_a + (0x20 * ((arg8 + 0x1f) / 0x20)));
        var_c = msg.data[36:36];
        uint256 var_f = arg0;
        require(0x01 == (bytes1(storage_map_u[var_f])));
        storage_map_u[var_f] = 0x02 | (uint248(storage_map_u[var_f]));
        storage_map_v[var_f] = block.number + (storage_map_v[var_f]);
        require(arg2);
        require(arg2);
        var_a = var_a + 0xc0;
        require(var_a.length < 0x20);
        var_a = var_a + 0x62;
        require(var_a.length < 0x20);
        require(0x41 == var_a.length);
        require(!(bytes1(var_w)) < 0x1b);
        require(0x1b == (bytes1(var_w)));
        require(0x1b == (bytes1(var_w)));
        var_a = var_a + 0x20;
        address var_ac = ecrecover(keccak256(var_k), bytes1(var_w), var_c, var_ab);
        require(var_ac);
        require(!(address(storage_map_u[var_f] / 0x0100) == (address(var_ad))), "invalid partner signature");
        require(!(address(unresolved_085d4883) == (address(var_ad))), "invalid partner signature");
        require(msg.sender == (address(storage_map_u[var_f] / 0x0100)), "only user can trigger");
        if (!arg2 > 0) {
            storage_map_w[var_f] = arg1;
            storage_map_x[var_f] = arg2;
            storage_map_u[var_f] = 0x01000000000000000000000000000000000000000000 | (uint248(storage_map_u[var_f]));
            var_f = arg0;
            if (!arg6 > (storage_map_y[var_f])) {
                var_a = 0x0b + (0x20 + var_a);
                require(!(arg2 > 0), "only provider can trigger");
                require(!(arg6 > (storage_map_y[var_f])), "only provider can trigger");
                var_a = var_a + 0xb4;
                require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "only provider can trigger");
            }
        }
        emit Event_f157abe7(arg0, arg1, arg2, arg5, arg6);
        require(msg.sender == (address(unresolved_085d4883)), "only provider can trigger");
        if (!arg2 > 0) {
        }
        if (0x1b == (0x1b + (var_w))) {
            if (0x1b == (0x1b + (var_w))) {
            }
        }
        if (!msg.sender == (address(storage_map_u[var_f] / 0x0100))) {
        }
        var_f = var_f;
    }
    
    /// @custom:selector    0xe7f546af
    /// @custom:signature   Unresolved_e7f546af(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e7f546af(address arg0) public {
        var_a = address(arg0);
        storage_map_t[var_a] = 0x02 | (uint248(storage_map_t[var_a]));
        emit Event_7c3b1b72(msg.sender, address(arg0));
    }
    
    /// @custom:selector    0x75af2375
    /// @custom:signature   Unresolved_75af2375(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_75af2375(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return abi.encodePacked(bytes1(storage_map_b[var_b]), address(storage_map_b[var_b] / 0x0100), !(!bytes1(storage_map_b[var_b] / 0x01000000000000000000000000000000000000000000)), storage_map_z[var_b], address(storage_map_aa[var_b]), storage_map_ab[var_b], storage_map_ac[var_b], storage_map_ad[var_b], storage_map_ae[var_b], storage_map_af[var_b], storage_map_ag[var_b], storage_map_ah[var_b], storage_map_ai[var_b]);
    }
    
    /// @custom:selector    0x43c8af04
    /// @custom:signature   Unresolved_43c8af04(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_43c8af04(uint256 arg0, uint256 arg1) public payable {
        uint256 var_a = arg0;
        require(0x01 == (bytes1(storage_map_t[var_a])));
        var_a = arg0;
        require(address(storage_map_aj[var_a]));
        require(arg1 > 0);
        address var_d = address(msg.sender);
        require(address(storage_map_aj[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_aj[var_a]).{ value: 0 ether }Unresolved_23b872dd(var_d); // call
        require(!(ret0.length < 0x20), "token tansfer from failed");
        require(var_g.length, "token tansfer from failed");
        storage_map_ak[var_a] = arg1 + (storage_map_ak[var_a]);
        uint256 var_c = arg1;
        emit Event_d16eab93(address(storage_map_t[var_a] / 0x0100), arg0, arg1, var_c + (storage_map_ak[var_a]));
        var_a = var_a;
        require(msg.value > 0, "invalid deposit");
        storage_map_ak[var_a] = msg.value + (storage_map_ak[var_a]);
        var_c = msg.value;
        emit Event_d16eab93(address(storage_map_t[var_a] / 0x0100), arg0, msg.value, var_c + (storage_map_ak[var_a]));
        var_a = var_a;
        var_a = var_a;
    }
    
    /// @custom:selector    0xb6a6db67
    /// @custom:signature   Unresolved_b6a6db67(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_b6a6db67(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        var_a = 0x20 + (var_a + (0x20 * ((arg4 + 0x1f) / 0x20)));
        var_c = msg.data[36:36];
        uint256 var_e = arg0;
        require(0x02 == (bytes1(storage_map_d[var_e])));
        var_e = arg0;
        require(!block.number > (storage_map_k[var_e]));
        var_e = arg0;
        require(!arg2 > (storage_map_al[var_e]));
        var_a = 0x0b + (0x20 + var_a);
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_a = var_a + 0xb4;
        require(var_a.length < 0x20);
        require(0x41 == var_a.length);
        require(!(bytes1(var_v)) < 0x1b);
        require(0x1b == (bytes1(0x1b + (var_v))));
        require(0x1b == (bytes1(0x1b + (var_v))));
        address var_ab = ecrecover(keccak256(var_o), bytes1(0x1b + (var_v)), var_c, var_aa);
        require(var_ab);
        require(address(var_ac) == (address(unresolved_dd8fee14)), "invalid regulator signature");
        emit Event_7da332f1(arg0, storage_map_am[var_e], storage_map_al[var_e]);
        var_e = var_e;
    }
    
    /// @custom:selector    0xf7b5f36c
    /// @custom:signature   Unresolved_f7b5f36c(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f7b5f36c(address arg0) public view returns (uint256) {
        address var_b = address(arg0);
        return storage_map_b[var_b];
    }
    
    /// @custom:selector    0xfd3d3199
    /// @custom:signature   Unresolved_fd3d3199(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fd3d3199(uint256 arg0) public {
        uint256 var_a = arg0;
        require(0x02 == (bytes1(storage_map_t[var_a])), "settleWindow should be over");
        var_a = arg0;
        require(block.number > (storage_map_an[var_a]), "settleWindow should be over");
        require(!(storage_map_ao[var_a] + (storage_map_ap[var_a])) < (storage_map_ap[var_a]));
        require(!(storage_map_ao[var_a] + (storage_map_ap[var_a]) < (storage_map_aq[var_a])), "channel balance should be positive");
        var_a = address(storage_map_aj[var_a]);
        storage_map_t[var_a] = storage_map_t[var_a] - (storage_map_ar[var_a]);
        require(storage_map_as[var_a] > (storage_map_at[var_a]));
        require(!(storage_map_at[var_a]) == (storage_map_as[var_a]));
        require(!(storage_map_as[var_a] - (storage_map_at[var_a]) + (storage_map_aq[var_a])) < (storage_map_aq[var_a]));
        if (storage_map_ap[var_a] > (storage_map_as[var_a] - (storage_map_at[var_a]) + (storage_map_aq[var_a]))) {
        }
    }
    
    /// @custom:selector    0x9fc64543
    /// @custom:signature   Unresolved_9fc64543(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9fc64543(address arg0) public view returns (uint256) {
        address var_b = address(arg0);
        return storage_map_b[var_b];
    }
    
    /// @custom:selector    0x25cd33ab
    /// @custom:signature   Unresolved_25cd33ab(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_25cd33ab(address arg0) public view returns (uint256) {
        address var_b = address(arg0);
        return storage_map_b[var_b];
    }
    
    /// @custom:selector    0xc61cf3a4
    /// @custom:signature   Unresolved_c61cf3a4(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_c61cf3a4(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        uint256 var_a = 0x20 + (var_a + (0x20 * ((arg3 + 0x1f) / 0x20)));
        var_c = msg.data[36:36];
        require(!(arg2 < block.number), "only provider can trigger");
        require(msg.sender == (address(unresolved_085d4883)), "only provider can trigger");
        uint256 var_j = arg1;
        var_a = var_a + 0x88;
        require(var_a.length < 0x20);
        require(0x41 == var_a.length);
        require(!(bytes1(var_o)) < 0x1b);
        require(0x1b == (bytes1(var_o)));
        require(0x1b == (bytes1(var_o)));
        var_l = 0;
        var_a = var_a + 0x20;
        address var_v = ecrecover(keccak256(var_q), bytes1(var_o), var_c, var_u);
        require(var_v);
        require(address(var_w) == (address(unresolved_dd8fee14)), "invaild regulator signature");
        var_z = 0x696e7661696c6420726567756c61746f72207369676e61747572650000000000;
        uint256 var_aa = address(arg0);
        require(!(arg1 - storage_map_au[var_aa]) > storage_map_au[var_aa]);
        var_aa = address(arg0);
        storage_map_au[var_aa] = storage_map_au[var_aa] - (arg1 - storage_map_au[var_aa]);
        storage_map_au[var_aa] = arg1;
        require(address(arg0));
        address var_x = address(unresolved_085d4883);
        uint256 var_y = var_j - storage_map_au[var_aa];
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).{ value: var_l ether }Unresolved_a9059cbb(var_x, var_y, var_z); // call
        require(!(ret0.length < 0x20), "token transfer failed");
        require(var_a.length, "token transfer failed");
        var_aa = address(arg0);
        emit Event_1bb72b58(address(arg0), var_j - storage_map_au[var_aa], storage_map_au[var_aa], arg2);
        (bool success, bytes memory ret0) = address(unresolved_085d4883).transfer(arg1 - storage_map_au[var_aa]);
        var_aa = address(arg0);
        emit Event_1bb72b58(address(arg0), var_j - storage_map_au[var_aa], storage_map_au[var_aa], arg2);
        if (0x1b == (0x1b + (var_o))) {
            if (0x1b == (0x1b + (var_o))) {
            }
        }
        var_aa = var_aa;
    }
}