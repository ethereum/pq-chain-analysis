// heimdall 0.9.2 (decompile), runtime code of 0x1559574710cfb8537f038db7c6669cd5d5530e7d, read at block 26,660,000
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
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_am;
    mapping(bytes32 => bytes32) storage_map_aj;
    mapping(bytes32 => bytes32) storage_map_ao;
    mapping(bytes32 => bytes32) storage_map_as;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_bl;
    bytes32 store_p;
    mapping(bytes32 => bytes32) storage_map_ap;
    bytes32 store_bd;
    mapping(bytes32 => bytes32) storage_map_au;
    mapping(bytes32 => bytes32) storage_map_bo;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_ba;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_at;
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_bj;
    mapping(bytes32 => bytes32) storage_map_d;
    bytes32 store_al;
    mapping(bytes32 => bytes32) storage_map_k;
    mapping(bytes32 => bytes32) storage_map_bc;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_bh;
    mapping(bytes32 => bytes32) storage_map_az;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    bytes32 store_o;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_av;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_n;
    mapping(bytes32 => bytes32) storage_map_be;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_ar;
    mapping(bytes32 => bytes32) storage_map_ai;
    mapping(bytes32 => bytes32) storage_map_bn;
    mapping(bytes32 => bytes32) storage_map_ah;
    mapping(bytes32 => bytes32) storage_map_bm;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_w;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_ay;
    mapping(bytes32 => bytes32) storage_map_ac;
    bytes32 store_bb;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_ax;
    mapping(bytes32 => bytes32) storage_map_y;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_ae;
    bytes32 store_ak;
    mapping(bytes32 => bytes32) storage_map_bi;
    mapping(bytes32 => bytes32) storage_map_bk;
    mapping(bytes32 => bytes32) storage_map_v;
    mapping(bytes32 => bytes32) storage_map_an;
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_ab;
    mapping(bytes32 => bytes32) storage_map_af;
    mapping(bytes32 => bytes32) storage_map_bf;
    mapping(bytes32 => bytes32) storage_map_ag;
    mapping(bytes32 => bytes32) storage_map_aw;
    mapping(bytes32 => bytes32) storage_map_aq;
    mapping(bytes32 => bytes32) storage_map_bg;
    mapping(bytes32 => bytes32) storage_map_ad;
    
    event Event_e8110b4e();
    event Event_9d9f6622();
    event Event_1b87d077();
    event Event_9a8a5493();
    event Event_6c666557();
    
    /// @custom:selector    0x60297df3
    /// @custom:signature   Unresolved_60297df3(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_60297df3(uint256 arg0, uint256 arg1) public view returns (uint256) {
        uint256 var_a = arg1;
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x83e0fef5
    /// @custom:signature   Unresolved_83e0fef5(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_83e0fef5(uint256 arg0, uint256 arg1) public payable {
        require(!address(this) == 0x1559574710cfb8537f038db7c6669cd5d5530e7d);
        uint256 var_a = arg1;
        require(!(bytes1(storage_map_b[var_a])) > 0x04);
        require(bytes1(storage_map_b[var_a]) == 0x01);
        require(address(storage_map_c[var_a]));
        require(!(storage_map_d[var_a] + (storage_map_e[var_a])) < (storage_map_e[var_a]));
        require(!(block.number < (storage_map_d[var_a] + (storage_map_e[var_a]))), "Dispute not timeout");
        storage_map_c[var_a] = uint96(storage_map_c[var_a]);
        storage_map_f[var_a] = 0;
        storage_map_e[var_a] = 0;
        storage_map_g[var_a] = 0;
        require(!(address(storage_map_h[var_a]) == (address(storage_map_c[var_a]))), "Nonexist peer");
        require(!(address(storage_map_i[var_a]) == (address(storage_map_c[var_a]))), "Nonexist peer");
        require(0x01 < 0x02);
        require(!(storage_map_f[var_a] + (storage_map_j[0x08 + (0x04 + keccak256(var_a))])) < (storage_map_j[0x08 + (0x04 + keccak256(var_a))]));
        require(0x01 < 0x02);
        storage_map_j[0x08 + (0x04 + keccak256(var_a))] = (storage_map_f[var_a]) + (storage_map_j[0x08 + (0x04 + keccak256(var_a))]);
        require(!0);
        require(!(storage_map_k[var_a] + (storage_map_l[0 + (keccak256(var_a) + 0x04)])) < (storage_map_l[0 + (keccak256(var_a) + 0x04)]));
        require(!(storage_map_m[var_a]) > (storage_map_k[var_a] + (storage_map_l[0 + (keccak256(var_a) + 0x04)])));
        uint256 var_j = keccak256(var_a);
        require(address(0x964f338bf3a7c08986caef06fc7be464d98dcc35).code.length);
        (bool success, bytes memory ret0) = address(0x964f338bf3a7c08986caef06fc7be464d98dcc35).Unresolved_c8ed149e(var_j); // delegatecall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!(ret0.length < 0xc0), "Token mismatch of recipient channel");
        require(!(0 < 0x40), "Token mismatch of recipient channel");
        require(!(0 < 0x40), "Token mismatch of recipient channel");
        emit Event_e8110b4e(arg1, address(storage_map_c[var_a]), storage_map_g[var_a], storage_map_f[var_a]);
        require(storage_map_f[var_a], "Token mismatch of recipient channel");
        var_a = arg1;
        require(storage_map_g[var_a], "Token mismatch of recipient channel");
        var_a = storage_map_g[var_a];
        require(!(bytes1(storage_map_n[var_a]) > 0x02), "Token mismatch of recipient channel");
        require(!(bytes1(storage_map_n[var_a]) > 0x02), "Token mismatch of recipient channel");
        require(!(bytes1(storage_map_n[var_a]) == (bytes1(storage_map_n[var_a]))), "Token mismatch of recipient channel");
        require(bytes1(storage_map_n[var_a]) == (bytes1(storage_map_n[var_a])), "Token mismatch of recipient channel");
        var_a = storage_map_g[var_a];
        require(!(bytes1(storage_map_b[var_a]) > 0x04), "Nonexist peer");
        require(bytes1(storage_map_b[var_a]) == 0x01, "Nonexist peer");
        require(!(address(storage_map_h[var_a]) == (address(storage_map_c[var_a]))), "Nonexist peer");
        require(!(address(storage_map_i[var_a]) == (address(storage_map_c[var_a]))), "Nonexist peer");
        require(!bytes1(store_o));
        var_a = address(storage_map_n[var_a] / 0x0100);
        var_l = keccak256(var_a);
        require(address(0x964f338bf3a7c08986caef06fc7be464d98dcc35).code.length);
        (bool success, bytes memory ret0) = address(0x964f338bf3a7c08986caef06fc7be464d98dcc35).Unresolved_d6b89e3a(var_l); // delegatecall
        require(!ret0.length < 0x20);
        require(!(var_g.length + (storage_map_f[var_a])) < (storage_map_f[var_a]));
        require(!((var_g.length + (storage_map_f[var_a])) > storage_map_a[var_a]), "Balance exceeds limit");
        require(0x01 < 0x02, "Balance exceeds limit");
        var_a = var_a;
        var_l = arg1;
        require(address(store_p).code.length);
        (bool success, bytes memory ret0) = address(store_p).{ value: storage_map_f[var_a] ether }Unresolved_8e0cc176(var_l); // call
        var_a = var_a;
    }
    
    /// @custom:selector    0x79e90087
    /// @custom:signature   Unresolved_79e90087(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_79e90087(uint256 arg0, uint256 arg1) public payable {
        require(!address(this) == 0x1559574710cfb8537f038db7c6669cd5d5530e7d);
        require(!arg1 > 0x0100000000);
        var_e = msg.data[36:36];
        var_a = 0x40 + var_a;
        var_a = (var_a + 0x60) + 0x20;
        require(!0x03);
        require(!var_a.length < (var_m));
        require(!0 < 0x0a);
        require(!0 == (uint0(var_n)));
        require(!(bytes1(0 | (0x01 * (var_n)))) > 0x05);
        require(((0 | (0x01 * (bytes1(var_n)))) / 0x08) < var_a.length);
        require(!(bytes1(0 | (0x01 * (var_n)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_n)))) == 0);
        require(!(bytes1(0 | (0x01 * (var_n)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_n)))) == 0x02);
        require(0x02 < var_a.length);
        var_a = var_a + (0x20 + (0x20 * (var_s)));
        require(!var_r);
        require(var_r - 0x01);
        require(0x02 < var_a.length);
        require(!var_a.length < (var_m));
        uint256 var_ab = 0;
        var_a = 0x40 + var_a;
        var_a = (var_a + 0xa0) + 0x20;
        require(!0x05);
        require(!var_a.length < (var_m));
        require(!0 < 0x0a);
        require(!0 == (uint0(var_n)));
        require(!(bytes1(0 | (0x01 * (var_n)))) > 0x05);
        require(((0 | (0x01 * (bytes1(var_n)))) / 0x08) < var_a.length);
        require(!(bytes1(0 | (0x01 * (var_n)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_n)))) == 0);
        require(!(bytes1(0 | (0x01 * (var_n)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_n)))) == 0x02);
        require(0x03 < var_a.length, "Check co-sigs failed");
        require(!(var_aj), "Check co-sigs failed");
        var_a = 0x40 + var_a;
        require(var_aj - 0x01, "Check co-sigs failed");
        require(0x03 < var_a.length, "Check co-sigs failed");
        require(!(var_a.length < (var_m)), "Check co-sigs failed");
        uint256 var_ao = var_a.length;
        require(!(bytes1(storage_map_q[var_ao]) > 0x04), "Check co-sigs failed");
        require(bytes1(storage_map_q[var_ao]) == 0x01, "Check co-sigs failed");
        require(bytes1(storage_map_q[var_ao]) == 0x01, "Check co-sigs failed");
        require(var_aq < 0x20, "Check co-sigs failed");
        require((var_aq + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Check co-sigs failed");
        require(0x02 == (var_av), "Check co-sigs failed");
        require(!(0 < 0x02), "Check co-sigs failed");
        require(0x01, "Check co-sigs failed");
        var_ao = var_ao;
        require(!(var_be > (storage_map_t[var_ao])), "Settle accounts mismatch");
        require(var_be > (storage_map_u[var_ao]), "Settle accounts mismatch");
        require(!(var_r < block.number), "Settle accounts mismatch");
        require(0 < (var_bf), "Settle accounts mismatch");
        require(!(address(var_bg) == (address(var_bh))), "Settle accounts mismatch");
        require(0x01 < (var_bf), "Settle accounts mismatch");
        require(address(var_bi) == (address(var_e)), "Settle accounts mismatch");
        var_a = 0x40 + var_a;
        require(0 < (var_bf));
        require(0x01 < (var_bf));
        uint256 var_bs = keccak256(var_ao);
        require(address(0x964f338bf3a7c08986caef06fc7be464d98dcc35).code.length);
        (bool success, bytes memory ret0) = address(0x964f338bf3a7c08986caef06fc7be464d98dcc35).Unresolved_d6b89e3a(var_bs); // delegatecall
        require(!ret0.length < 0x20);
        require((var_a.length + (var_bt)) == var_a.length);
        require(!0x03 > 0x04);
        require(!(bytes1(storage_map_q[var_ao])) > 0x04);
        require(!(bytes1(storage_map_q[var_ao])) == 0x03);
        require(!0 < 0x40);
        emit Event_6c666557(var_a.length, 0xd6b89e3a00000000000000000000000000000000000000000000000000000000);
        require(!0 < 0x02);
        require(0 < 0x02);
        require(!(var_bh) > 0);
        require(0 < 0x02);
        require(0 < 0x02);
        var_bs = var_a.length;
        require(address(store_p).code.length);
        (bool success, bytes memory ret0) = address(store_p).{ value: var_ab ether }Unresolved_8e0cc176(var_bs); // call
        require(!(bytes1(storage_map_q[var_ao])) > 0x04);
        require(bytes1(storage_map_q[var_ao]) == 0);
        require(!(bytes1(storage_map_q[var_ao])) > 0x04);
        var_ao = bytes1(storage_map_q[var_ao]);
        require(!0x01 > storage_map_w[var_ao]);
        require(!(bytes1(storage_map_q[var_ao])) > 0x04);
        var_ao = bytes1(storage_map_q[var_ao]);
        storage_map_w[var_ao] = storage_map_w[var_ao] - 0x01;
        require(!0x03 > 0x04);
        var_ao = 0x03;
        require(!(0x01 + storage_map_w[var_ao]) < storage_map_w[var_ao]);
        require(!0x03 > 0x04);
        var_ao = 0x03;
        var_ap = arg0;
        storage_map_w[var_ao] = 0x01 + storage_map_w[var_ao];
        require(!0x03 > 0x04);
        require(address(var_bg) == (address(var_bh)), "Settle accounts mismatch");
        var_ao = var_ao;
        require(0 < (var_av));
        require(0x41 == (var_bx));
        require(!(var_by) < 0x1b);
        require(0x1b == (bytes1(var_by)));
        require(0x1b == (bytes1(var_by)));
        require(var_ap);
        require(0 < 0x02, "Check co-sigs failed");
        require(address(storage_map_x[0x04 + keccak256(var_ao)]) == (address(var_cg)), "Check co-sigs failed");
        require(0, "Check co-sigs failed");
        var_ao = var_ao;
        require(0x1b == (bytes1(0x1b + (var_by))));
        require(0x1b == (bytes1(0x1b + (var_by))));
        require(var_ap);
        var_ao = var_ao;
        require(!(bytes1(storage_map_q[var_ao])) > 0x04);
    }
    
    /// @custom:selector    0xe59f3686
    /// @custom:signature   Unresolved_e59f3686(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e59f3686(uint256 arg0, uint256 arg1) public payable {
        require(!address(this) == 0x1559574710cfb8537f038db7c6669cd5d5530e7d);
        require(!arg1 > 0x0100000000);
        var_d = msg.data[36:36];
        var_a = 0x40 + var_a;
        var_a = (var_a + 0x40) + 0x20;
        require(!0x02);
        require(!var_a.length < (var_k));
        require(!0 < 0x0a);
        require(!0 == (uint0(var_l)));
        require(!(bytes1(0 | (0x01 * (var_l)))) > 0x05);
        require(((0 | (0x01 * (bytes1(var_l)))) / 0x08) < var_a.length);
        require(!(bytes1(0 | (0x01 * (var_l)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_l)))) == 0);
        require(!(bytes1(0 | (0x01 * (var_l)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_l)))) == 0x02);
        require(!(var_p), "Check co-sigs failed");
        var_a = 0x40 + var_a;
        require(var_p - 0x01, "Check co-sigs failed");
        require(!(var_a.length < (var_k)), "Check co-sigs failed");
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        require(0 < (var_aj), "Check co-sigs failed");
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        require(!(var_a.length < (var_k)), "Check co-sigs failed");
        uint256 var_be = var_a.length;
        uint256 var_bf = arg0 + 0x06;
        require(!(bytes1(storage_map_y[var_be]) > 0x04), "Check co-sigs failed");
        require(bytes1(storage_map_y[var_be]) == 0x01, "Check co-sigs failed");
        require(0 < (var_aj), "Check co-sigs failed");
        require(var_bg < 0x20, "Check co-sigs failed");
        require(0 < (var_aj), "Check co-sigs failed");
        require(0x02 == (var_bj), "Check co-sigs failed");
        require(!(0 < 0x02), "Check co-sigs failed");
        require(0x01, "Check co-sigs failed");
        var_be = var_be;
        require(!(address(storage_map_z[var_be]) == (address(var_d))), "Nonexist peer");
        require(!(address(storage_map_aa[var_be]) == (address(var_d))), "Nonexist peer");
        if (0x01 < 0x02) {
            require(0x01 < 0x02);
            storage_map_ab[0x08 + (0x04 + keccak256(var_be))] = var_br;
            storage_map_ac[0x03 + (0x08 + (0x04 + keccak256(var_be)))] = var_bs;
            storage_map_ad[0x03 + (0x08 + (0x04 + keccak256(var_be)))] = var_bt;
            require(var_p > (storage_map_ae[0x03 + (0x08 + (0x04 + keccak256(var_be)))]));
            require(!0 == (var_bw + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff));
        }
        require(!0 < (var_bw - 0x01));
        require(0x01 < (var_aj));
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        require(!var_a.length < (var_k));
        require(!0 < 0x0a);
        require(!0 == (uint0(var_l)));
        require(!(bytes1(0 | (0x01 * (var_l)))) > 0x05);
        require(!0x01 == ((0 | (0x01 * (bytes1(var_l)))) / 0x08));
        require(!0x02 == ((0 | (0x01 * (bytes1(var_l)))) / 0x08));
        require(!0x03 == ((0 | (0x01 * (bytes1(var_l)))) / 0x08));
        require(!0x04 == ((0 | (0x01 * (bytes1(var_l)))) / 0x08));
        require(!0x05 == ((0 | (0x01 * (bytes1(var_l)))) / 0x08));
        require(!0x06 == ((0 | (0x01 * (bytes1(var_l)))) / 0x08));
        require(!0x07 == ((0 | (0x01 * (bytes1(var_l)))) / 0x08));
        require(!(bytes1(0 | (0x01 * (var_l)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_l)))) == 0);
        require(!(bytes1(0 | (0x01 * (var_l)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_l)))) == 0x02);
        require(!(var_a.length > var_a.length), "Non-ascending channelIds");
        if (!var_a.length < var_a.length) {
        }
        var_be = var_be;
        require(0 < (var_bj));
        require(0x41 == (var_cs));
        require(!(var_ct) < 0x1b);
        require(0x1b == (bytes1(var_ct)));
        require(0x1b == (bytes1(var_ct)));
        require(var_bf);
        require(0 < 0x02, "Check co-sigs failed");
        require(address(storage_map_ah[0x04 + keccak256(var_be)]) == (address(var_cy)), "Check co-sigs failed");
        require(0, "Check co-sigs failed");
        var_be = var_be;
        var_be = var_be;
    }
    
    /// @custom:selector    0xff7fb411
    /// @custom:signature   Unresolved_ff7fb411(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_ff7fb411(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable {
        require(!address(this) == 0x1559574710cfb8537f038db7c6669cd5d5530e7d);
        require(!arg3 > 0x0100000000);
        uint256 var_a = arg1;
        require(!(bytes1(storage_map_b[var_a]) > 0x04), "Nonexist peer");
        require(bytes1(storage_map_b[var_a]) == 0x02, "Nonexist peer");
        require(!(address(storage_map_h[var_a]) == (address(arg2))), "Nonexist peer");
        require(!(address(storage_map_i[var_a]) == (address(arg2))), "Nonexist peer");
        var_g = msg.data[36:36];
        require(0x01 < 0x02);
        require(storage_map_ai[0x03 + (0x08 + (keccak256(var_a) + 0x04))] == keccak256(var_g));
        var_h = 0x40 + var_h;
        var_h = (var_h + 0x60) + 0x20;
        require(!0x03);
        require(!var_h.length < (var_s));
        require(!0 < 0x0a);
        require(!0 == (uint0(var_t)));
        require(!(bytes1(0 | (0x01 * (var_t)))) > 0x05);
        require(((0 | (0x01 * (bytes1(var_t)))) / 0x08) < var_h.length);
        require(!(bytes1(0 | (0x01 * (var_t)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_t)))) == 0);
        require(!(bytes1(0 | (0x01 * (var_t)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_t)))) == 0x02);
        var_h = var_h + (0x20 + (0x20 * (var_y)));
        require(!var_x);
        var_k = this.code[23095:23095];
        require(!var_h.length < (var_s));
        storage_map_ai[0x03 + (0x08 + (keccak256(var_a) + 0x04))] = var_k;
        var_a = arg1;
        require(0x01 < 0x02);
        uint256 var_ac = (0x20 + (0x20 + (0x04 + var_h))) - (0x04 + var_h);
        require(!0 < (0x20 * (var_ae)));
        require(address(store_ak).code.length);
        (bool success, bytes memory ret0) = address(store_ak).Unresolved_7cac39cf(var_ac); // staticcall
        var_h = var_h + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_h.length > 0x0100000000);
        require(!((var_h + var_h.length) + 0x20) > (var_h + ret0.length));
        require(!(var_af > 0x0100000000) | (((var_h + var_h.length) + 0x20) + (var_af * 0x20) > (var_h + ret0.length)));
        require(!0 < (var_af));
        require(0 < (var_af));
        require(!(var_ag + 0) < 0);
        require(0x01 < 0x02);
        require(0 < (var_ae));
        require(0 < (var_af));
        require(0x01 < 0x02);
        var_a = var_a;
    }
    
    /// @custom:selector    0xbd199ca5
    /// @custom:signature   Unresolved_bd199ca5(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_bd199ca5(uint256 arg0) public view returns (address) {
        return address(store_al);
    }
    
    /// @custom:selector    0x7a2654ed
    /// @custom:signature   Unresolved_7a2654ed(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_7a2654ed(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(!address(this) == 0x1559574710cfb8537f038db7c6669cd5d5530e7d);
        uint256 var_a = arg1;
        require(!(bytes1(storage_map_b[var_a]) > 0x04), "Pending withdraw intent exists");
        require(bytes1(storage_map_b[var_a]) == 0x01, "Pending withdraw intent exists");
        require(!(address(storage_map_c[var_a])), "Pending withdraw intent exists");
        require(!(address(storage_map_h[var_a]) == (address(msg.sender))), "Nonexist peer");
        require(!(address(storage_map_i[var_a]) == (address(msg.sender))), "Nonexist peer");
        require(!0x01 > 0x01);
        require(0x01 < 0x02);
        require(0x01 < 0x02);
        require(0x01 < 0x02);
        require(0 < 0x02);
        require(0x01 < 0x02);
        require(!(storage_map_am[0x03 + (0 + (keccak256(var_a) + 0x04))] + (storage_map_an[0x08 + (keccak256(var_a) + 0x04)])) < (storage_map_an[0x08 + (keccak256(var_a) + 0x04)]));
        require(!(storage_map_ao[0x08 + (keccak256(var_a) + 0x04)]) > (storage_map_am[0x03 + (0 + (keccak256(var_a) + 0x04))] + (storage_map_an[0x08 + (keccak256(var_a) + 0x04)])));
        var_a = var_a;
    }
    
    /// @custom:selector    0x0bdc5411
    /// @custom:signature   Unresolved_0bdc5411(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_0bdc5411(uint256 arg0, uint256 arg1) public payable {
        require(!address(this) == 0x1559574710cfb8537f038db7c6669cd5d5530e7d);
        require(!arg1 > 0x0100000000);
        var_d = msg.data[36:36];
        var_a = 0x40 + var_a;
        var_a = (var_a + 0x40) + 0x20;
        require(!0x02);
        require(!var_a.length < (var_k));
        require(!0 < 0x0a);
        require(!0 == (uint0(var_l)));
        require(!(bytes1(0 | (0x01 * (var_l)))) > 0x05);
        require(((0 | (0x01 * (bytes1(var_l)))) / 0x08) < var_a.length);
        require(!(bytes1(0 | (0x01 * (var_l)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_l)))) == 0);
        require(!(bytes1(0 | (0x01 * (var_l)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_l)))) == 0x02);
        require(!(var_p), "Check co-sigs failed");
        var_a = 0x40 + var_a;
        require(var_p - 0x01, "Check co-sigs failed");
        require(!(var_a.length < (var_k)), "Check co-sigs failed");
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        require(0 < (var_aj), "Check co-sigs failed");
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        require(!(var_a.length < (var_k)), "Check co-sigs failed");
        uint256 var_be = var_a.length;
        require(!(bytes1(storage_map_y[var_be]) > 0x04), "Check co-sigs failed");
        require(bytes1(storage_map_y[var_be]) == 0x01, "Check co-sigs failed");
        require(bytes1(storage_map_y[var_be]) == 0x01, "Check co-sigs failed");
        require(!storage_map_ap[var_be], "Check co-sigs failed");
        require(block.number < storage_map_ap[var_be], "Check co-sigs failed");
        require(0 < (var_aj), "Check co-sigs failed");
        require(var_bg < 0x20, "Check co-sigs failed");
        require(0 < (var_aj), "Check co-sigs failed");
        require(!(var_p > 0), "Check co-sigs failed");
        require(0x02 == (var_bj), "Check co-sigs failed");
        var_a = var_a + 0x5c;
        require(!(0 < 0x02), "Check co-sigs failed");
        require(0x01, "Check co-sigs failed");
        var_be = var_be;
        require(!(address(storage_map_z[var_be]) == (address(var_d))), "Nonexist peer");
        require(!(address(storage_map_aa[var_be]) == (address(var_d))), "Nonexist peer");
        require(0x01 < 0x02, "seqNum error");
        require(!(0x01 > 0x04), "seqNum error");
        require(!(bytes1(storage_map_y[var_be]) > 0x04), "seqNum error");
        require(!(bytes1(storage_map_y[var_be]) == 0x01), "seqNum error");
        require(!(var_br < (storage_map_ab[0x08 + (0x04 + keccak256(var_be))])), "seqNum error");
        var_be = var_be;
        storage_map_ab[0x08 + (0x04 + keccak256(var_be))] = var_br;
        storage_map_ac[0x03 + (0x08 + (0x04 + keccak256(var_be)))] = var_bs;
        storage_map_aq[0x03 + (0x08 + (0x04 + keccak256(var_be)))] = var_bt;
        storage_map_ar[0x03 + (0x08 + (0x04 + keccak256(var_be)))] = var_bu;
        var_be = var_a.length;
        var_bf = arg0 + 0x06;
        require(0x01 < 0x02);
        uint256 var_bp = storage_map_as[0x03 + (0x08 + (keccak256(var_be) + 0x04))];
        uint256 var_bo = (0x20 + (0x20 + (0x04 + var_a))) - (0x04 + var_a);
        var_bq = var_bv;
        require(!0 < (0x20 * (var_bv)));
        require(address(store_ak).code.length);
        (bool success, bytes memory ret0) = address(store_ak).Unresolved_19457468(var_bo, var_bp, var_bq); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_a.length > 0x0100000000);
        require(!((var_a + var_a.length) + 0x20) > (var_a + ret0.length));
        require(!(var_bw > 0x0100000000) | (((var_a + var_a.length) + 0x20) + (var_bw * 0x20) > (var_a + ret0.length)));
        require(!0 < (var_bw));
        require(0 < (var_bw));
        require(!(var_bx + 0) < 0);
        require(0x01 < 0x02);
        require(0 < (var_bv));
        require(0 < (var_bw));
        require(0x01 < 0x02);
        require(!(bytes1(storage_map_y[var_be]) > 0x04), "seqNum error");
        require(!(bytes1(storage_map_y[var_be]) == 0x02), "seqNum error");
        require(var_br > (storage_map_ab[0x08 + (0x04 + keccak256(var_be))]), "seqNum error");
        var_be = var_be;
        require(0 < (var_bj));
        require(0x41 == (var_by));
        require(!(var_bz) < 0x1b);
        require(0x1b == (bytes1(var_bz)));
        require(0x1b == (bytes1(var_bz)));
        require(var_bf);
        require(0 < 0x02, "Check co-sigs failed");
        require(address(storage_map_ah[0x04 + keccak256(var_be)]) == (address(var_ci)), "Check co-sigs failed");
        require(0, "Check co-sigs failed");
        var_be = var_be;
        require(var_br, "intendSettle before");
        require(!storage_map_ap[var_be], "intendSettle before");
        require(!0x01 == (var_bj));
        require(0 < (var_bj));
        require(0x01 == (var_bj));
        require(!0 == (var_cn - 0x01));
        require(!0 < (var_cn - 0x01));
        require(0x01 < (var_aj));
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        require(!var_a.length < (var_k));
        require(!0 < 0x0a);
        require(!0 == (uint0(var_l)));
        require(!(bytes1(0 | (0x01 * (var_l)))) > 0x05);
        require(!0x01 == ((0 | (0x01 * (bytes1(var_l)))) / 0x08));
        require(!0x02 == ((0 | (0x01 * (bytes1(var_l)))) / 0x08));
        require(!0x03 == ((0 | (0x01 * (bytes1(var_l)))) / 0x08));
        require(!0x04 == ((0 | (0x01 * (bytes1(var_l)))) / 0x08));
        require(!0x05 == ((0 | (0x01 * (bytes1(var_l)))) / 0x08));
        require(!0x06 == ((0 | (0x01 * (bytes1(var_l)))) / 0x08));
        require(!0x07 == ((0 | (0x01 * (bytes1(var_l)))) / 0x08));
        require(!(bytes1(0 | (0x01 * (var_l)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_l)))) == 0);
        require(!(bytes1(0 | (0x01 * (var_l)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_l)))) == 0x02);
        require(!(var_a.length > var_a.length), "Non-ascending channelIds");
        if (!var_a.length < var_a.length) {
        }
        require(!storage_map_ap[var_be], "Settle has already finalized");
        var_be = var_be;
        require(!(bytes1(storage_map_y[var_be])) > 0x04);
    }
    
    /// @custom:selector    0xeb4de337
    /// @custom:signature   Unresolved_eb4de337(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_eb4de337(uint256 arg0, uint256 arg1) public payable {
        require(!address(this) == 0x1559574710cfb8537f038db7c6669cd5d5530e7d);
        uint256 var_a = arg1;
        require(!(bytes1(storage_map_b[var_a]) > 0x04), "msg.sender is not peer");
        require(bytes1(storage_map_b[var_a]) == 0x01, "msg.sender is not peer");
        require(address(storage_map_c[var_a]), "msg.sender is not peer");
        require(address(storage_map_h[var_a]) == (address(msg.sender)), "msg.sender is not peer");
        require(address(msg.sender) == (address(storage_map_i[var_a])), "msg.sender is not peer");
        storage_map_c[var_a] = uint96(storage_map_c[var_a]);
        storage_map_f[var_a] = 0;
        storage_map_e[var_a] = 0;
        storage_map_g[var_a] = 0;
        emit Event_9a8a5493(arg1);
        var_a = var_a;
    }
    
    /// @custom:selector    0x594db6e3
    /// @custom:signature   Unresolved_594db6e3(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_594db6e3(uint256 arg0, uint256 arg1) public {
        require(!address(this) == 0x1559574710cfb8537f038db7c6669cd5d5530e7d);
        require(!arg1 > 0x0100000000);
        var_e = msg.data[36:36];
        var_f = 0x60;
        var_a = 0x40 + var_a;
        var_a = (var_a + 0x60) + 0x20;
        require(!0x03);
        require(!var_a.length < (var_m));
        require(!0 < 0x0a);
        require(!0 == (uint0(var_n)));
        require(!(bytes1(0 | (0x01 * (var_n)))) > 0x05);
        require(((0 | (0x01 * (bytes1(var_n)))) / 0x08) < var_a.length);
        require(!(bytes1(0 | (0x01 * (var_n)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_n)))) == 0);
        require(!(bytes1(0 | (0x01 * (var_n)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_n)))) == 0x02);
        require(0x02 < var_a.length);
        var_a = var_a + (0x20 + (0x20 * (var_s)));
        require(!var_r);
        require(var_r - 0x01);
        require(0x02 < var_a.length);
        require(!var_a.length < (var_m));
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        require(!var_a.length < (var_m));
        require(0x02 == (var_ao));
        require(!block.number > (var_e));
        uint256 var_ap = 0;
        uint256 var_aq = 0;
        require(0 < (var_as));
        require(0x01 < (var_as));
        var_ar = this.code[23095:23159];
        var_a = 0x40 + var_a;
        require(0 < (var_as));
        require(0x01 < (var_as));
        require(address(var_a.length) < (address(var_bb)));
        require(var_bc < 0x20);
        require((var_bc + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_a = var_a + 0x60;
        var_bh = this.code[23095:23159];
        require(var_a.length);
        var_bm = 0x60;
        require(!0 < (0x20 * var_a.length));
        require(address(store_p).code.length);
        (bool success, bytes memory ret0) = address(store_p).{ value: var_ap ether }Unresolved_0d63a1fd(var_bm); // call
        require(!(ret0.length < 0x20), "channelId gets 0");
        require(var_a.length, "channelId gets 0");
        uint256 var_bo = var_a.length;
        require(!(bytes1(storage_map_at[var_bo]) > 0x04), "Occupied channelId");
        require(bytes1(storage_map_at[var_bo]) == 0, "Occupied channelId");
        storage_map_au[var_bo] = var_bq;
        require(!0x01 > 0x04);
        require(!(bytes1(storage_map_at[var_bo])) > 0x04);
        require(!(bytes1(storage_map_at[var_bo])) == 0x01);
        var_a = 0x40 + var_a;
        require(!var_bs > 0x02);
        require(!var_bs == 0x01);
        require(!address(var_bt));
        require(!(var_bs > 0x02), "Check co-sigs failed");
        storage_map_av[var_bo] = (var_bs * 0x01) | (uint248(storage_map_av[var_bo]));
        storage_map_av[var_bo] = (address(var_bu) * 0x0100) | (uint96(storage_map_av[var_bo]));
        storage_map_aw[var_bo] = (uint96(storage_map_aw[var_bo])) | (address(var_a.length));
        storage_map_ax[var_bo] = var_a.length;
        storage_map_ay[var_bo] = (address(var_e)) | (uint96(storage_map_ay[var_bo]));
        storage_map_az[var_bo] = var_e;
        require(0x02 == (var_bv), "Check co-sigs failed");
        var_a = var_a + 0x5c;
        require(!(0 < 0x02), "Check co-sigs failed");
        require(0x01, "Check co-sigs failed");
        var_bo = var_bo;
        require(!(var_cd) > 0x02);
        require(!0 < 0x40);
        require(!0 < 0x40);
        emit Event_9d9f6622(var_a.length, address(var_ce), var_cf);
        require(!(var_bh + var_a.length) < var_a.length);
        require(var_bh + var_a.length, "msg.value is not 0");
        require(!bytes1(store_o));
        var_bo = address(var_bt);
        var_bp = arg0 + 0x04;
        require(!(var_bh + var_a.length) > storage_map_ba[var_bo]);
        require(!var_bs > 0x02);
        require(!var_bs == 0x01);
        require(var_cg < 0x02);
        require(msg.value == (var_ch));
        require(var_cg < 0x02);
        require(!(var_ch) > 0);
        require(!(var_cg) > 0x01);
        require((0x01 - (var_cg)) < 0x02);
        require(!(var_ci) > 0);
        require((0x01 - (var_cg)) < 0x02);
        require((0x01 - (var_cg)) < 0x02);
        address var_ca = address(var_ci);
        require(address(store_bb).code.length);
        (bool success, bytes memory ret0) = address(store_bb).{ value: var_aq ether }Unresolved_7e1cd431(var_ca); // call
        require(!ret0.length < 0x20);
        require(var_cg < 0x02);
        var_ca = var_a.length;
        require(address(store_p).code.length);
        (bool success, bytes memory ret0) = address(store_p).{ value: var_ch }Unresolved_d68d9d4e(var_ca); // call
        require(!(var_bs > 0x02), "msg.value is not 0");
        require(!(var_bs == 0x02), "msg.value is not 0");
        require(!0 < 0x02);
        require(0 < 0x02);
        require(!(var_ck) > 0);
        require(0 < 0x02);
        require(0 < 0x02);
        var_ca = var_a.length;
        require(address(store_p).code.length);
        (bool success, bytes memory ret0) = address(store_p).{ value: var_aq ether }Unresolved_f4371f63(var_ca); // call
        require(0 < (var_bv));
        require(0x41 == (var_cl));
        require(!(var_cm) < 0x1b);
        require(0x1b == (bytes1(var_cm)));
        require(0x1b == (bytes1(var_cm)));
        require(var_bp);
        require(0 < 0x02, "Check co-sigs failed");
        require(address(storage_map_bc[0x04 + keccak256(var_bo)]) == (address(var_cx)), "Check co-sigs failed");
        require(0, "Check co-sigs failed");
        var_bo = var_bo;
        require(0x1b == (bytes1(0x1b + (var_cm))));
        require(0x1b == (bytes1(0x1b + (var_cm))));
        require(var_bp);
        require(!var_bs > 0x02);
        require(!var_bs == 0x02);
        require(address(var_bt));
        require(address(var_bu).code.length);
        require(!(bytes1(storage_map_at[var_bo])) > 0x04);
        require(bytes1(storage_map_at[var_bo]) == 0);
        require(!(bytes1(storage_map_at[var_bo])) > 0x04);
        var_bo = bytes1(storage_map_at[var_bo]);
        require(!0x01 > storage_map_ba[var_bo]);
        require(!(bytes1(storage_map_at[var_bo])) > 0x04);
        var_bo = bytes1(storage_map_at[var_bo]);
        storage_map_ba[var_bo] = storage_map_ba[var_bo] - 0x01;
        require(!0x01 > 0x04);
        var_bo = 0x01;
        require(!(0x01 + storage_map_ba[var_bo]) < storage_map_ba[var_bo]);
        require(!0x01 > 0x04);
        var_bo = 0x01;
        storage_map_ba[var_bo] = 0x01 + storage_map_ba[var_bo];
        require(!0x01 > 0x04);
    }
    
    /// @custom:selector    0xc98c9251
    /// @custom:signature   Unresolved_c98c9251(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c98c9251(uint256 arg0) public view returns (address) {
        return address(store_bd);
    }
    
    /// @custom:selector    0xbd9d3157
    /// @custom:signature   Unresolved_bd9d3157(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_bd9d3157(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable {
        require(!address(this) == 0x1559574710cfb8537f038db7c6669cd5d5530e7d);
        require(!(msg.value + arg3) < arg3);
        uint256 var_a = arg1;
        require(!(bytes1(storage_map_b[var_a]) > 0x04), "Nonexist peer");
        require(bytes1(storage_map_b[var_a]) == 0x01, "Nonexist peer");
        require(!(address(storage_map_h[var_a]) == (address(arg2))), "Nonexist peer");
        require(!(address(storage_map_i[var_a]) == (address(arg2))), "Nonexist peer");
        require(!bytes1(store_o));
        var_a = address(storage_map_n[var_a] / 0x0100);
        uint256 var_d = keccak256(var_a);
        require(address(0x964f338bf3a7c08986caef06fc7be464d98dcc35).code.length);
        (bool success, bytes memory ret0) = address(0x964f338bf3a7c08986caef06fc7be464d98dcc35).Unresolved_d6b89e3a(var_d); // delegatecall
        require(!ret0.length < 0x20);
        require(!(var_g.length + (msg.value + arg3)) < (msg.value + arg3));
        require(!((var_g.length + (msg.value + arg3)) > storage_map_a[var_a]), "Balance exceeds limit");
        require(0x01 < 0x02, "Balance exceeds limit");
        var_a = var_a;
    }
    
    /// @custom:selector    0x742fb507
    /// @custom:signature   Unresolved_742fb507(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_742fb507(uint256 arg0, uint256 arg1) public payable {
        require(!address(this) == 0x1559574710cfb8537f038db7c6669cd5d5530e7d);
        require(!arg1 > 0x0100000000);
        var_e = msg.data[36:36];
        var_a = 0x40 + var_a;
        var_a = (var_a + 0x60) + 0x20;
        require(!0x03);
        require(!var_a.length < (var_m));
        require(!0 < 0x0a);
        require(!0 == (uint0(var_n)));
        require(!(bytes1(0 | (0x01 * (var_n)))) > 0x05);
        require(((0 | (0x01 * (bytes1(var_n)))) / 0x08) < var_a.length);
        require(!(bytes1(0 | (0x01 * (var_n)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_n)))) == 0);
        require(!(bytes1(0 | (0x01 * (var_n)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_n)))) == 0x02);
        require(0x02 < var_a.length, "Check co-sigs failed");
        var_a = var_a + (0x20 + (0x20 * (var_s)));
        require(!(var_r), "Check co-sigs failed");
        require(var_r - 0x01, "Check co-sigs failed");
        require(0x02 < var_a.length, "Check co-sigs failed");
        require(!(var_a.length < (var_m)), "Check co-sigs failed");
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        uint256 var_ad = 0;
        var_a = 0x40 + var_a;
        require(!(var_a.length < (var_m)), "Check co-sigs failed");
        uint256 var_am = var_a.length;
        require(!(bytes1(storage_map_be[var_am]) > 0x04), "Check co-sigs failed");
        require(bytes1(storage_map_be[var_am]) == 0x01, "Check co-sigs failed");
        require(var_ao < 0x20, "Check co-sigs failed");
        require((var_ao + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Check co-sigs failed");
        require(0x02 == (var_at), "Check co-sigs failed");
        require(!(0 < 0x02), "Check co-sigs failed");
        require(0x01, "Check co-sigs failed");
        var_am = var_am;
        require(!(storage_map_bf[var_am]) > (var_ba));
        require(0x01 == (var_ba - (storage_map_bf[var_am])), "Nonexist peer");
        require(!(block.number > (var_r)), "Nonexist peer");
        storage_map_bf[var_am] = var_ba;
        require(!(address(storage_map_bg[var_am]) == (address(var_bb))), "Nonexist peer");
        require(!(address(storage_map_bh[var_am]) == (address(var_bb))), "Nonexist peer");
        require(0x01 < 0x02);
        require(!(var_bc + (storage_map_bi[0x08 + (0x04 + keccak256(var_am))])) < (storage_map_bi[0x08 + (0x04 + keccak256(var_am))]));
        require(0x01 < 0x02);
        storage_map_bi[0x08 + (0x04 + keccak256(var_am))] = (var_bc) + (storage_map_bi[0x08 + (0x04 + keccak256(var_am))]);
        require(!0x01);
        uint256 var_be = keccak256(var_am);
        require(address(0x964f338bf3a7c08986caef06fc7be464d98dcc35).code.length);
        (bool success, bytes memory ret0) = address(0x964f338bf3a7c08986caef06fc7be464d98dcc35).Unresolved_c8ed149e(var_be); // delegatecall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!(ret0.length < 0xc0), "Token mismatch of recipient channel");
        require(!(0 < 0x40), "Token mismatch of recipient channel");
        require(!(0 < 0x40), "Token mismatch of recipient channel");
        emit Event_1b87d077(var_a.length, address(var_bh), var_bi, var_bj, var_bk);
        require(var_bc, "Token mismatch of recipient channel");
        require(var_bl, "Token mismatch of recipient channel");
        var_am = var_bl;
        require(!(bytes1(storage_map_bj[var_am]) > 0x02), "Token mismatch of recipient channel");
        require(!(bytes1(storage_map_bj[var_am]) > 0x02), "Token mismatch of recipient channel");
        require(!(bytes1(storage_map_bj[var_am]) == (bytes1(storage_map_bj[var_am]))), "Token mismatch of recipient channel");
        require(bytes1(storage_map_bj[var_am]) == (bytes1(storage_map_bj[var_am])), "Token mismatch of recipient channel");
        var_am = var_bl;
        require(!(bytes1(storage_map_be[var_am]) > 0x04), "Nonexist peer");
        require(bytes1(storage_map_be[var_am]) == 0x01, "Nonexist peer");
        require(!(address(storage_map_bg[var_am]) == (address(var_bb))), "Nonexist peer");
        require(!(address(storage_map_bh[var_am]) == (address(var_bb))), "Nonexist peer");
        require(!bytes1(store_o));
        var_am = address(storage_map_bj[var_am] / 0x0100);
        var_an = 0x04 + arg0;
        var_bm = keccak256(var_am);
        require(address(0x964f338bf3a7c08986caef06fc7be464d98dcc35).code.length);
        (bool success, bytes memory ret0) = address(0x964f338bf3a7c08986caef06fc7be464d98dcc35).Unresolved_d6b89e3a(var_bm); // delegatecall
        require(!ret0.length < 0x20);
        require(!(var_a.length + (var_bj)) < (var_bj));
        require(!((var_a.length + (var_bj)) > storage_map_bk[var_am]), "Balance exceeds limit");
        require(0x01 < 0x02, "Balance exceeds limit");
        var_am = var_am;
        var_bm = var_a.length;
        require(address(store_p).code.length);
        (bool success, bytes memory ret0) = address(store_p).{ value: var_ad ether }Unresolved_8e0cc176(var_bm); // call
        var_am = var_am;
        require(0 < (var_at));
        require(0x41 == (var_br));
        require(!(var_bs) < 0x1b);
        require(0x1b == (bytes1(var_bs)));
        require(0x1b == (bytes1(var_bs)));
        require(var_an);
        require(0 < 0x02, "Check co-sigs failed");
        require(address(storage_map_bl[0x04 + keccak256(var_am)]) == (address(var_cc)), "Check co-sigs failed");
        require(0, "Check co-sigs failed");
        var_am = var_am;
        require(0x1b == (bytes1(0x1b + (var_bs))));
        require(0x1b == (bytes1(0x1b + (var_bs))));
        require(var_an);
        var_am = var_am;
    }
    
    /// @custom:selector    0xbb3d0f2b
    /// @custom:signature   Unresolved_bb3d0f2b(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_bb3d0f2b(uint256 arg0, uint256 arg1) public view {
        require(!address(this) == 0x1559574710cfb8537f038db7c6669cd5d5530e7d);
        uint256 var_a = arg1;
        require(!(bytes1(storage_map_b[var_a]) > 0x04), "Settle is not finalized");
        require(bytes1(storage_map_b[var_a]) == 0x02, "Settle is not finalized");
        require(!(block.number < storage_map_a[var_a]), "Settle is not finalized");
        require(!(storage_map_bm[keccak256(var_a) + 0x04]), "Payments are not finalized");
        require(!(block.number > (storage_map_bn[keccak256(var_a) + 0x04])), "Payments are not finalized");
        require(block.number > (storage_map_bn[keccak256(var_a) + 0x04]), "Payments are not finalized");
        var_g = 0xa0 + var_g;
        require(0x01);
        require(!0 < 0x02);
        require(!(var_s + (var_t)) < (var_t));
        var_g = 0xa0 + var_g;
        if (0) {
        }
        if (!storage_map_bo[keccak256(var_a) + 0x04]) {
        }
        var_a = var_a;
    }
    
    /// @custom:selector    0x44e58d51
    /// @custom:signature   Unresolved_44e58d51(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_44e58d51(uint256 arg0) public view returns (address) {
        return address(store_ak);
    }
}