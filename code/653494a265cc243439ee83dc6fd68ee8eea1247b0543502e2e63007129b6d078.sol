// heimdall 0.9.2 (decompile), runtime code of 0x89df760bd428687c8b9548ba18f4c25b5d3bf15e, read at block 26,660,000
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
    mapping(bytes32 => bytes32) storage_map_bd;
    mapping(bytes32 => bytes32) storage_map_am;
    mapping(bytes32 => bytes32) storage_map_ao;
    mapping(bytes32 => bytes32) storage_map_aj;
    mapping(bytes32 => bytes32) storage_map_as;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_bl;
    uint256 public unresolved_09b62d8b;
    mapping(bytes32 => bytes32) storage_map_au;
    mapping(bytes32 => bytes32) storage_map_bv;
    mapping(bytes32 => bytes32) storage_map_bo;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_ak;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_at;
    mapping(bytes32 => bytes32) storage_map_ba;
    mapping(bytes32 => bytes32) storage_map_x;
    address public unresolved_f16673a4;
    mapping(bytes32 => bytes32) storage_map_bj;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_bz;
    mapping(bytes32 => bytes32) storage_map_bq;
    mapping(bytes32 => bytes32) storage_map_k;
    mapping(bytes32 => bytes32) storage_map_br;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_bb;
    mapping(bytes32 => bytes32) storage_map_bh;
    mapping(bytes32 => bytes32) storage_map_az;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    address public unresolved_53fc513f;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_av;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_n;
    mapping(bytes32 => bytes32) storage_map_be;
    mapping(bytes32 => bytes32) storage_map_ar;
    mapping(bytes32 => bytes32) storage_map_ai;
    mapping(bytes32 => bytes32) storage_map_bn;
    mapping(bytes32 => bytes32) storage_map_ah;
    mapping(bytes32 => bytes32) storage_map_bm;
    mapping(bytes32 => bytes32) storage_map_bs;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_w;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_ay;
    mapping(bytes32 => bytes32) storage_map_ac;
    mapping(bytes32 => bytes32) storage_map_bp;
    mapping(bytes32 => bytes32) storage_map_bt;
    mapping(bytes32 => bytes32) storage_map_bw;
    mapping(bytes32 => bytes32) storage_map_by;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_ax;
    mapping(bytes32 => bytes32) storage_map_y;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_ae;
    mapping(bytes32 => bytes32) storage_map_bk;
    mapping(bytes32 => bytes32) storage_map_bi;
    mapping(bytes32 => bytes32) storage_map_v;
    mapping(bytes32 => bytes32) storage_map_an;
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_bx;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_af;
    mapping(bytes32 => bytes32) storage_map_ab;
    mapping(bytes32 => bytes32) storage_map_bu;
    mapping(bytes32 => bytes32) storage_map_al;
    mapping(bytes32 => bytes32) storage_map_bf;
    mapping(bytes32 => bytes32) storage_map_ag;
    bool public unresolved_8f32d59b;
    mapping(bytes32 => bytes32) storage_map_aw;
    bool public unresolved_9126eea3;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_aq;
    mapping(bytes32 => bytes32) storage_map_bg;
    mapping(bytes32 => bytes32) storage_map_ad;
    
    event Event_690c9e46();
    event Event_babf6f1a();
    event Event_6997464d();
    event Event_785072bf();
    event Event_8be0079c();
    
    /// @custom:selector    0xf897e2dd
    /// @custom:signature   Unresolved_f897e2dd() public
    function Unresolved_f897e2dd() public {
        require(msg.sender == (address(unresolved_8f32d59b)));
        unresolved_9126eea3 = uint248(unresolved_9126eea3);
    }
    
    /// @custom:selector    0x78cb361e
    /// @custom:signature   Unresolved_78cb361e(uint64 arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_78cb361e(uint64 arg0, address arg1) public view returns (uint256) {
        uint64 var_a = uint64(arg0);
        require(!(address(storage_map_c[var_a]) == (address(arg1))), "Nonexist peer");
        require(!(address(storage_map_d[var_a]) == (address(arg1))), "Nonexist peer");
        require(0x01 < 0x02);
        return storage_map_e[0x07 + (0x04 + keccak256(var_a))];
    }
    
    /// @custom:selector    0x521a9a74
    /// @custom:signature   Unresolved_521a9a74() public
    function Unresolved_521a9a74() public {
        require(msg.sender == (address(unresolved_8f32d59b)));
        unresolved_9126eea3 = 0x01 | (uint248(unresolved_9126eea3));
    }
    
    /// @custom:selector    0xf90a2f3e
    /// @custom:signature   Unresolved_f90a2f3e(uint64 arg0) public view returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_f90a2f3e(uint64 arg0) public view returns (uint256) {
        uint64 var_a = uint64(arg0);
        return storage_map_f[var_a];
    }
    
    /// @custom:selector    0xaec2eb1e
    /// @custom:signature   Unresolved_aec2eb1e(uint64 arg0) public view returns (address)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_aec2eb1e(uint64 arg0) public view returns (address) {
        uint64 var_a = uint64(arg0);
        return address(storage_map_g[var_a] / 0x0100);
    }
    
    /// @custom:selector    0x1fe2bcf3
    /// @custom:signature   Unresolved_1fe2bcf3(uint64 arg0) public view
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_1fe2bcf3(uint64 arg0) public view {
        uint64 var_a = uint64(arg0);
        require(!(bytes1(storage_map_h[var_a]) > 0x03), "Settle is not finalized");
        require(bytes1(storage_map_h[var_a]) == 0x02, "Settle is not finalized");
        require(!(block.number < storage_map_f[var_a]), "Settle is not finalized");
        require(!(storage_map_i[var_a]), "Payments are not finalized");
        require(!(block.number > (storage_map_j[var_a])), "Payments are not finalized");
        require(block.number > (storage_map_j[var_a]), "Payments are not finalized");
        var_g = 0x80 + var_g;
        require(0x01);
        require(!0 < 0x02);
        require(!(var_r + (var_s)) < (var_s));
        var_g = 0x80 + var_g;
        if (0) {
        }
        if (!storage_map_k[var_a]) {
        }
        var_a = var_a;
    }
    
    /// @custom:selector    0x0caa1a3d
    /// @custom:signature   Unresolved_0caa1a3d(uint64 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_0caa1a3d(uint64 arg0) public view returns (bytes memory) {
        uint64 var_c = uint64(arg0);
        require(!0 < 0x40);
        require(!0 < 0x40);
        return ;
    }
    
    /// @custom:selector    0x1707e055
    /// @custom:signature   Unresolved_1707e055(uint64 arg0, uint256 arg1, uint64 arg2) public view
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    function Unresolved_1707e055(uint64 arg0, uint256 arg1, uint64 arg2) public view {
        uint64 var_a = uint64(arg0);
        require(!(bytes1(storage_map_h[var_a]) > 0x03), "Pending withdraw intent exists");
        require(bytes1(storage_map_h[var_a]) == 0x01, "Pending withdraw intent exists");
        require(!(address(storage_map_q[var_a])), "Pending withdraw intent exists");
        require(!(address(storage_map_c[var_a]) == (address(msg.sender))), "Nonexist peer");
        require(!(address(storage_map_d[var_a]) == (address(msg.sender))), "Nonexist peer");
        require(!0x01 > 0x01);
        require(0x01 < 0x02);
        require(0x01 < 0x02);
        require(0 < 0x02);
        require(0 < 0x02);
        require(0x01 < 0x02);
        require(!(storage_map_r[0x03 + (0 + (0x04 + keccak256(var_a)))] + (storage_map_e[0x07 + (0x04 + keccak256(var_a))])) < (storage_map_e[0x07 + (0x04 + keccak256(var_a))]));
        var_a = var_a;
    }
    
    /// @custom:selector    0x81740d8f
    /// @custom:signature   Unresolved_81740d8f(uint64 arg0) public
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_81740d8f(uint64 arg0) public {
        uint64 var_a = uint64(arg0);
        require(!(bytes1(storage_map_h[var_a])) > 0x03);
        require(bytes1(storage_map_h[var_a]) == 0x01);
        require(address(storage_map_q[var_a]));
        require(!(storage_map_s[var_a] + (storage_map_t[var_a])) < (storage_map_t[var_a]));
        require(!(block.number < (storage_map_s[var_a] + (storage_map_t[var_a]))), "Dispute not timeout");
        storage_map_q[var_a] = uint96(storage_map_q[var_a]);
        storage_map_u[var_a] = 0;
        storage_map_t[var_a] = 0;
        storage_map_v[var_a] = uint192(storage_map_v[var_a]);
        require(!(address(storage_map_c[var_a]) == (address(storage_map_q[var_a]))), "Nonexist peer");
        require(!(address(storage_map_d[var_a]) == (address(storage_map_q[var_a]))), "Nonexist peer");
        require(0x01 < 0x02);
        require(storage_map_e[0x07 + (0x04 + keccak256(var_a))] < (storage_map_u[var_a]));
        require(0x01 < 0x02);
        require(!(storage_map_e[0x07 + (0x04 + keccak256(var_a))]) > (storage_map_u[var_a]));
        require(0x01 < 0x02);
        require(0x01 < 0x02);
        require(0x01 < 0x02);
        storage_map_w[0x07 + (keccak256(var_a) + 0x04)] = 0;
        require(0x01 < 0x02);
        require(!(storage_map_u[var_a] - (storage_map_e[0x07 + (0x04 + keccak256(var_a))]) + (storage_map_x[0x07 + (0x04 + keccak256(var_a))])) < (storage_map_x[0x07 + (0x04 + keccak256(var_a))]));
        require(0x01 < 0x02);
        storage_map_x[0x07 + (0x04 + keccak256(var_a))] = (storage_map_u[var_a] - (storage_map_e[0x07 + (0x04 + keccak256(var_a))])) + (storage_map_x[0x07 + (0x04 + keccak256(var_a))]);
        require(!0x01 > 0x01);
        require(0 < 0x02, "Withdraw receiver is 0");
        require(0 < 0x02, "Withdraw receiver is 0");
        require(0x01 < 0x02, "Withdraw receiver is 0");
        require(0x01 < 0x02, "Withdraw receiver is 0");
        var_a = var_a;
    }
    
    /// @custom:selector    0xd757abd2
    /// @custom:signature   Unresolved_d757abd2(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d757abd2(uint256 arg0) public {
        require(!arg0 > 0x0100000000);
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
        var_a = 0x40 + var_a;
        require(!(var_a.length < (var_m)), "Check co-sigs failed");
        uint256 var_am = uint64(var_a.length);
        uint256 var_an = 0x06;
        require(!(bytes1(storage_map_y[var_am]) > 0x03), "Check co-sigs failed");
        require(bytes1(storage_map_y[var_am]) == 0x01, "Check co-sigs failed");
        require(var_ao < 0x20, "Check co-sigs failed");
        require((var_ao + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Check co-sigs failed");
        require(var_at == 0x02, "Check co-sigs failed");
        require(!(0 < 0x02), "Check co-sigs failed");
        require(0x01, "Check co-sigs failed");
        var_am = var_am;
        require(!(storage_map_z[var_am]) > (var_ba));
        require(0x01 == (var_ba - (storage_map_z[var_am])), "Nonexist peer");
        require(!(block.number > (var_r)), "Nonexist peer");
        storage_map_z[var_am] = var_ba;
        require(!(address(storage_map_aa[var_am]) == (address(var_bb))), "Nonexist peer");
        require(!(address(storage_map_ab[var_am]) == (address(var_bb))), "Nonexist peer");
        require(0x01 < 0x02);
        require(storage_map_ac[0x07 + (0x04 + keccak256(var_am))] < (var_bg));
        require(0x01 < 0x02);
        require(!(storage_map_ac[0x07 + (0x04 + keccak256(var_am))]) > (var_bg));
        require(0x01 < 0x02);
        require(0x01 < 0x02);
        require(0x01 < 0x02);
        storage_map_ad[0x07 + (keccak256(var_am) + 0x04)] = 0;
        require(0x01 < 0x02);
        require(!(var_bg - (storage_map_ac[0x07 + (0x04 + keccak256(var_am))]) + (storage_map_ae[0x07 + (0x04 + keccak256(var_am))])) < (storage_map_ae[0x07 + (0x04 + keccak256(var_am))]));
        require(0x01 < 0x02);
        storage_map_ae[0x07 + (0x04 + keccak256(var_am))] = (var_bg - (storage_map_ac[0x07 + (0x04 + keccak256(var_am))])) + (storage_map_ae[0x07 + (0x04 + keccak256(var_am))]);
        require(!0x01 > 0x01);
        require(0 < 0x02, "Withdraw deadline passed");
        require(0 < 0x02, "Withdraw deadline passed");
        require(0x01 < 0x02, "Withdraw deadline passed");
        require(0x01 < 0x02, "Withdraw deadline passed");
        var_am = var_am;
        require(0 < (var_at));
        require(0x41 == (var_bi));
        require(!(var_bj) < 0x1b);
        require(0x1b == (bytes1(var_bj)));
        require(0x1b == (bytes1(var_bj)));
        require(var_an);
        require(0 < 0x02, "Check co-sigs failed");
        require(address(storage_map_af[0x04 + keccak256(var_am)]) == (address(var_bq)), "Check co-sigs failed");
        require(0, "Check co-sigs failed");
        var_am = var_am;
        require(0x1b == (bytes1(0x1b + (var_bj))));
        require(0x1b == (bytes1(0x1b + (var_bj))));
        require(var_an);
        var_am = var_am;
    }
    
    /// @custom:selector    0x130d33fe
    /// @custom:signature   Unresolved_130d33fe(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_130d33fe(uint256 arg0) public {
        require(!arg0 > 0x0100000000);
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
        require(0 < (var_ai), "Check co-sigs failed");
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        require(!(var_a.length < (var_k)), "Check co-sigs failed");
        uint256 var_bc = uint64(var_a.length);
        require(!(bytes1(storage_map_ag[var_bc]) > 0x03), "Check co-sigs failed");
        require(bytes1(storage_map_ag[var_bc]) == 0x01, "Check co-sigs failed");
        require(bytes1(storage_map_ag[var_bc]) == 0x01, "Check co-sigs failed");
        require(!storage_map_ah[var_bc], "Check co-sigs failed");
        require(block.number < storage_map_ah[var_bc], "Check co-sigs failed");
        require(0 < (var_ai), "Check co-sigs failed");
        require(var_be < 0x20, "Check co-sigs failed");
        require(0 < (var_ai), "Check co-sigs failed");
        require(!(var_p > 0), "Check co-sigs failed");
        require(var_bh == 0x02, "Check co-sigs failed");
        var_a = var_a + 0x5c;
        require(!(0 < 0x02), "Check co-sigs failed");
        require(0x01, "Check co-sigs failed");
        var_bc = var_bc;
        require(!(address(storage_map_ai[var_bc]) == (address(var_d))), "Nonexist peer");
        require(!(address(storage_map_aj[var_bc]) == (address(var_d))), "Nonexist peer");
        require(!(bytes1(storage_map_ag[var_bc]) > 0x03), "seqNum error");
        require(!(bytes1(storage_map_ag[var_bc]) == 0x01), "seqNum error");
        require(0x01 < 0x02, "seqNum error");
        require(!(var_p < (storage_map_ak[0x03 + (0x07 + (0x04 + keccak256(var_bc)))])), "seqNum error");
        var_bc = var_bc;
        require(0x01 < 0x02);
        storage_map_ak[0x03 + (0x07 + (0x04 + keccak256(var_bc)))] = var_p;
        require(0x01 < 0x02);
        storage_map_al[0x03 + (0x07 + (0x04 + keccak256(var_bc)))] = var_bp;
        require(0x01 < 0x02);
        storage_map_am[0x03 + (0x07 + (0x04 + keccak256(var_bc)))] = var_bq;
        require(0x01 < 0x02);
        storage_map_an[0x03 + (0x07 + (0x04 + keccak256(var_bc)))] = var_br;
        var_bc = uint64(var_a.length);
        var_bd = 0x06;
        require(0x01 < 0x02);
        uint256 var_bm = (0x20 + (0x20 + (0x04 + var_a))) - (0x04 + var_a);
        require(!0 < (0x20 * (var_bs)));
        require(address(unresolved_8f32d59bp).code.length);
        (bool success, bytes memory ret0) = address(unresolved_8f32d59bp).Unresolved_7cac39cf(var_bm); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_a.length > 0x0100000000);
        require(!((var_a + var_a.length) + 0x20) > (var_a + ret0.length));
        require(!(var_bt > 0x0100000000) | (((var_a + var_a.length) + 0x20) + (var_bt * 0x20) > (var_a + ret0.length)));
        require(!0 < (var_bt));
        require(0 < (var_bt));
        require(!(var_bu + 0) < 0);
        require(0 < (var_bs));
        require(0x01 < 0x02);
        require(0 < (var_bt));
        require(0x01 < 0x02);
        require(!(bytes1(storage_map_ag[var_bc]) > 0x03), "seqNum error");
        require(!(bytes1(storage_map_ag[var_bc]) == 0x02), "seqNum error");
        require(0x01 < 0x02, "seqNum error");
        require(var_p > (storage_map_ak[0x03 + (0x07 + (0x04 + keccak256(var_bc)))]), "seqNum error");
        var_bc = var_bc;
        require(0 < (var_bh));
        require(0x41 == (var_bv));
        require(!(var_bw) < 0x1b);
        require(0x1b == (bytes1(var_bw)));
        require(0x1b == (bytes1(var_bw)));
        require(var_bd);
        require(0 < 0x02, "Check co-sigs failed");
        require(address(storage_map_aq[0x04 + keccak256(var_bc)]) == (address(var_cf)), "Check co-sigs failed");
        require(0, "Check co-sigs failed");
        var_bc = var_bc;
        require(var_ch, "intendSettle before");
        require(!storage_map_ah[var_bc], "intendSettle before");
        require(!0x01 == (var_bh));
        require(0 < (var_bh));
        require(0x01 == (var_bh));
        require(!0 == (var_cl - 0x01));
        require(!0 < (var_cl - 0x01));
        require(0x01 < (var_ai));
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
        require(!(bytes1(0 | (0x01 * (var_l)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_l)))) == 0);
        require(!(bytes1(0 | (0x01 * (var_l)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_l)))) == 0x02);
        require(!(uint64(var_a.length) > (uint64(var_da))), "Non-ascending channelIds");
        if (!(uint64(var_a.length)) < (uint64(var_da))) {
        }
        require(!storage_map_ah[var_bc], "Settle has already finalized");
        var_bc = var_bc;
        require(!(bytes1(storage_map_ag[var_bc])) > 0x03);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(msg.sender == (address(unresolved_8f32d59b)));
        require(address(arg0));
        emit Event_8be0079c(address(unresolved_8f32d59b), address(arg0));
        unresolved_8f32d59b = (address(arg0)) | (uint96(unresolved_8f32d59b));
    }
    
    /// @custom:selector    0x41a3094d
    /// @custom:signature   Unresolved_41a3094d(uint64 arg0) public
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_41a3094d(uint64 arg0) public {
        uint64 var_a = uint64(arg0);
        require(!(bytes1(storage_map_h[var_a]) > 0x03), "msg.sender is not peer");
        require(bytes1(storage_map_h[var_a]) == 0x01, "msg.sender is not peer");
        require(address(storage_map_q[var_a]), "msg.sender is not peer");
        require(address(storage_map_c[var_a]) == (address(msg.sender)), "msg.sender is not peer");
        require(address(msg.sender) == (address(storage_map_d[var_a])), "msg.sender is not peer");
        storage_map_q[var_a] = uint96(storage_map_q[var_a]);
        storage_map_u[var_a] = 0;
        storage_map_t[var_a] = 0;
        storage_map_v[var_a] = uint192(storage_map_v[var_a]);
        emit Event_690c9e46(uint64(arg0));
        var_a = var_a;
    }
    
    /// @custom:selector    0x2fcaf13e
    /// @custom:signature   Unresolved_2fcaf13e(uint64 arg0, address arg1, uint256 arg2) public
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_2fcaf13e(uint64 arg0, address arg1, uint256 arg2) public {
        require(!arg2 > 0x0100000000);
        uint64 var_a = uint64(arg0);
        require(!(bytes1(storage_map_h[var_a]) > 0x03), "Nonexist peer");
        require(bytes1(storage_map_h[var_a]) == 0x02, "Nonexist peer");
        require(!(address(storage_map_c[var_a]) == (address(arg1))), "Nonexist peer");
        require(!(address(storage_map_d[var_a]) == (address(arg1))), "Nonexist peer");
        var_g = msg.data[36:36];
        require(0x01 < 0x02);
        require(storage_map_ar[0x03 + (0x07 + (keccak256(var_a) + 0x04))] == keccak256(var_g));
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
        var_k = this.code[24078:24078];
        require(!var_h.length < (var_s));
        require(0x01 < 0x02);
        storage_map_as[0x03 + (0x07 + (0x04 + keccak256(var_a)))] = var_k;
        var_a = uint64(arg0);
        require(0x01 < 0x02);
        uint256 var_ac = (0x20 + (0x20 + (0x04 + var_h))) - (0x04 + var_h);
        require(!0 < (0x20 * (var_ae)));
        require(address(unresolved_8f32d59bp).code.length);
        (bool success, bytes memory ret0) = address(unresolved_8f32d59bp).Unresolved_7cac39cf(var_ac); // staticcall
        var_h = var_h + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_h.length > 0x0100000000);
        require(!((var_h + var_h.length) + 0x20) > (var_h + ret0.length));
        require(!(var_af > 0x0100000000) | (((var_h + var_h.length) + 0x20) + (var_af * 0x20) > (var_h + ret0.length)));
        require(!0 < (var_af));
        require(0 < (var_af));
        require(!(var_ag + 0) < 0);
        require(0 < (var_ae));
        require(0x01 < 0x02);
        require(0 < (var_af));
        require(0x01 < 0x02);
        var_a = var_a;
    }
    
    /// @custom:selector    0xe4098a82
    /// @custom:signature   Unresolved_e4098a82(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e4098a82(uint256 arg0, uint256 arg1) public view {
        require(!arg0 > 0x0100000000);
        require(!arg1 > 0x0100000000);
        require(msg.sender == (address(unresolved_8f32d59b)));
        require(arg1 == (arg0));
        require(!0 < (arg0));
        require(0 < (arg1));
        require(0 < (arg0));
    }
    
    /// @custom:selector    0x357ed0e1
    /// @custom:signature   Unresolved_357ed0e1(uint64 arg0) public view returns (bool)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_357ed0e1(uint64 arg0) public view returns (bool) {
        uint64 var_a = uint64(arg0);
        require(!(bytes1(storage_map_au[var_a])) > 0x03);
        return bytes1(storage_map_au[var_a]);
    }
    
    /// @custom:selector    0x93b7b3ce
    /// @custom:signature   Unresolved_93b7b3ce(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_93b7b3ce(uint256 arg0) public {
        require(!arg0 > 0x0100000000);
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
        require(0x02 < var_a.length, "channelId gets 0");
        var_a = var_a + (0x20 + (0x20 * (var_s)));
        require(!(var_r), "channelId gets 0");
        require(var_r - 0x01, "channelId gets 0");
        require(0x02 < var_a.length, "channelId gets 0");
        require(!(var_a.length < (var_m)), "channelId gets 0");
        require(var_v < 0x20, "channelId gets 0");
        require((var_v + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "channelId gets 0");
        require(uint64(keccak256(var_e)), "channelId gets 0");
        uint256 var_ag = uint64(keccak256(var_e));
        uint256 var_ah = 0x06;
        require(!(bytes1(storage_map_av[var_ag]) > 0x03), "Occupied channelId");
        require(bytes1(storage_map_av[var_ag]) == 0, "Occupied channelId");
        var_a = 0x40 + var_a;
        uint256 var_al = 0x60;
        uint256 var_an = 0;
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        require(!var_a.length < (var_m));
        require(0x02 == (var_bb));
        require(!block.number > (var_e));
        var_a = 0x40 + var_a;
        require(0 < (var_bf));
        require(0x01 < (var_bf));
        require(address(var_a.length) < (address(var_bk)));
        storage_map_aw[var_ag] = var_bl;
        storage_map_av[var_ag] = 0x01 | (uint248(storage_map_av[var_ag]));
        require(!var_bo > 0x02);
        require(!var_bo == 0x01);
        require(!address(var_bp));
        require(!var_bo > 0x02);
        storage_map_ax[var_ag] = (var_bo * 0x01) | (uint248(storage_map_ax[var_ag]));
        storage_map_ax[var_ag] = (uint96(storage_map_ax[var_ag])) | (0x0100 * (address(var_bq)));
        var_be = this.code[24078:24142];
        var_a = 0x40 + var_a;
        require(0 < (var_bf));
        require(0x01 < (var_bf));
        require(0 < 0x02);
        storage_map_ay[var_ag] = (uint96(storage_map_ay[var_ag])) | (address(var_bv));
        storage_map_az[var_ag] = var_a.length;
        storage_map_ba[var_ag] = (uint96(storage_map_ba[var_ag])) | (address(var_e));
        storage_map_bb[var_ag] = var_bw;
        require(!(0x01 + unresolved_09b62d8b) < unresolved_09b62d8b);
        unresolved_09b62d8b = 0x01 + unresolved_09b62d8b;
        require(!(var_bo > 0x02), "msg.value is not 0");
        require(!(0 < 0x40), "msg.value is not 0");
        require(!(0 < 0x40), "msg.value is not 0");
        emit Event_785072bf(uint64(keccak256(var_e)), var_bo, address(var_bq));
        require(var_a.length, "msg.value is not 0");
        require(!(!var_bw), "msg.value is not 0");
        require(!(bytes1(unresolved_9126eea3)), "Check co-sigs failed");
        require(var_v < 0x20, "Check co-sigs failed");
        require((var_v + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Check co-sigs failed");
        require(var_cd == 0x02, "Check co-sigs failed");
        var_a = var_a + 0x5c;
        require(!(0 < 0x02), "Check co-sigs failed");
        require(0x01, "Check co-sigs failed");
        var_ag = var_ag;
        require(!var_bo > 0x02);
        require(!var_bo == 0x01);
        require(var_r < 0x02);
        require(msg.value == (var_cj));
        require(!(var_r) > 0x01);
        require((0x01 - (var_r)) < 0x02);
        require(!(var_ck) > 0);
        require((0x01 - (var_r)) < 0x02);
        require((0x01 - (var_r)) < 0x02);
        address var_cg = address(var_ck);
        require(address(unresolved_9126eea3c).code.length);
        (bool success, bytes memory ret0) = address(unresolved_9126eea3c).{ value: var_an ether }Unresolved_23b872dd(var_cg); // call
        require(!(ret0.length < 0x20), "transferFrom EthPool failed");
        require(var_a.length, "transferFrom EthPool failed");
        require(!(var_bo > 0x02), "msg.value is not 0");
        require(!(var_bo == 0x02), "msg.value is not 0");
        require(!0 < 0x02);
        require(0 < 0x02);
        require(!(var_bv) > 0);
        require(0 < 0x02);
        require(0 < 0x02);
        var_cg = address(var_bv);
        require(address(var_bq).code.length);
        (bool success, bytes memory ret0) = address(var_bq).{ value: var_an ether }Unresolved_23b872dd(var_cg); // call
        require(!ret0.length < 0x20);
        require(var_a.length);
        require(0 < (var_cd));
        require(0x41 == (var_cl));
        require(!(var_cm) < 0x1b);
        require(0x1b == (bytes1(var_cm)));
        require(0x1b == (bytes1(var_cm)));
        require(var_ah);
        require(0 < 0x02, "Check co-sigs failed");
        require(address(storage_map_bd[0x04 + keccak256(var_ag)]) == (address(var_cu)), "Check co-sigs failed");
        require(0, "Check co-sigs failed");
        var_ag = var_ag;
        require(0x1b == (bytes1(0x1b + (var_cm))));
        require(0x1b == (bytes1(0x1b + (var_cm))));
        var_a = var_a + 0x20;
        require(var_ah);
        var_ag = address(var_bq);
        require(!(var_bw + var_a.length) < var_a.length);
        require(!((var_bw + var_a.length) > storage_map_be[var_ag]), "Deposits exceed limit");
        require(!var_bo > 0x02);
        require(!var_bo == 0x02);
        require(address(var_bp));
        require(address(var_bq).code.length);
    }
    
    /// @custom:selector    0x367e3e4b
    /// @custom:signature   Unresolved_367e3e4b(uint64 arg0) public view returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_367e3e4b(uint64 arg0) public view returns (uint256) {
        uint64 var_a = uint64(arg0);
        return storage_map_bf[var_a];
    }
    
    /// @custom:selector    0x1335a7a3
    /// @custom:signature   Unresolved_1335a7a3(uint64 arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1335a7a3(uint64 arg0, address arg1) public view returns (uint256) {
        uint64 var_a = uint64(arg0);
        require(!(address(storage_map_c[var_a]) == (address(arg1))), "Nonexist peer");
        require(!(address(storage_map_d[var_a]) == (address(arg1))), "Nonexist peer");
        require(0x01 < 0x02);
        return storage_map_x[0x07 + (0x04 + keccak256(var_a))];
    }
    
    /// @custom:selector    0xd810e6f8
    /// @custom:signature   Unresolved_d810e6f8(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d810e6f8(address arg0) public view returns (uint256) {
        address var_b = address(arg0);
        return storage_map_bg[var_b];
    }
    
    /// @custom:selector    0x09683c03
    /// @custom:signature   Unresolved_09683c03(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_09683c03(uint256 arg0) public {
        require(!arg0 > 0x0100000000);
        var_e = msg.data[36:36];
        var_a = 0x40 + var_a;
        var_l = 0x03;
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
        uint256 var_u = 0;
        require(!var_a.length < (var_m));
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
        uint256 var_ao = uint64(var_a.length);
        uint256 var_ap = 0x06;
        require(!(bytes1(storage_map_bh[var_ao]) > 0x03), "Check co-sigs failed");
        require(bytes1(storage_map_bh[var_ao]) == 0x01, "Check co-sigs failed");
        require(bytes1(storage_map_bh[var_ao]) == 0x01, "Check co-sigs failed");
        require(var_aq < 0x20, "Check co-sigs failed");
        require((var_aq + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Check co-sigs failed");
        require(var_av == 0x02, "Check co-sigs failed");
        require(!(0 < 0x02), "Check co-sigs failed");
        require(0x01, "Check co-sigs failed");
        var_ao = var_ao;
        require(!(var_be > (storage_map_bk[var_ao])), "Settle accounts mismatch");
        require(var_be > (storage_map_bl[var_ao]), "Settle accounts mismatch");
        require(!(var_r < block.number), "Settle accounts mismatch");
        require(0 < (var_bf), "Settle accounts mismatch");
        require(!(address(var_bg) == (address(var_bh))), "Settle accounts mismatch");
        require(0x01 < (var_bf), "Settle accounts mismatch");
        require(address(var_bi) == (address(var_e)), "Settle accounts mismatch");
        var_a = 0x40 + var_a;
        require(0 < (var_bf));
        require(0x01 < (var_bf));
        require(0x01 < 0x02);
        require(0 < 0x02);
        require(0x01 < 0x02);
        require((var_a.length + (var_br)) == (storage_map_bm[0 + (0x04 + keccak256(var_ao))] + (storage_map_bn[0x07 + (0x04 + keccak256(var_ao))])));
        storage_map_bo[var_ao] = var_l | (uint248(storage_map_bo[var_ao]));
        require(!0 < 0x40);
        emit Event_babf6f1a(uint64(var_a.length));
        require(address(var_a.length));
        require(var_bh);
        require(!(bytes1(storage_map_bp[var_ao])) > 0x02);
        require(!(bytes1(storage_map_bp[var_ao])) == 0x01);
        (bool success, bytes memory ret0) = address(var_a.length).transfer(var_bt);
        require(!(bytes1(storage_map_bq[var_ao])) > 0x02);
        require(!(bytes1(storage_map_bq[var_ao])) == 0x02);
        uint256 var_bu = address(var_a.length);
        require(address(storage_map_bp[var_ao] / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(storage_map_bp[var_ao] / 0x0100).{ value: var_u ether }Unresolved_a9059cbb(var_bu); // call
        require(!ret0.length < 0x20);
        require(var_a.length);
        require(address(var_bg) == (address(var_bh)), "Settle accounts mismatch");
        var_ao = var_ao;
        require(0 < (var_av));
        require(0x41 == (var_bx));
        require(!(var_by) < 0x1b);
        require(0x1b == (bytes1(var_by)));
        require(0x1b == (bytes1(var_by)));
        require(var_ap);
        require(0 < 0x02, "Check co-sigs failed");
        require(address(storage_map_br[0x04 + keccak256(var_ao)]) == (address(var_cd)), "Check co-sigs failed");
        require(0, "Check co-sigs failed");
        var_ao = var_ao;
        require(0x1b == (bytes1(0x1b + (var_by))));
        require(0x1b == (bytes1(0x1b + (var_by))));
        require(var_ap);
        var_ao = var_ao;
        require(!(bytes1(storage_map_bh[var_ao])) > 0x03);
    }
    
    /// @custom:selector    0x8eed39bd
    /// @custom:signature   Unresolved_8eed39bd(uint64 arg0, address arg1, uint256 arg2) public
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_8eed39bd(uint64 arg0, address arg1, uint256 arg2) public {
        require(!(msg.value + arg2) < arg2);
        uint64 var_a = uint64(arg0);
        require(!(bytes1(storage_map_h[var_a]) > 0x03), "Nonexist peer");
        require(bytes1(storage_map_h[var_a]) == 0x01, "Nonexist peer");
        require(bytes1(storage_map_h[var_a]) == 0x01, "Nonexist peer");
        require(!(address(storage_map_c[var_a]) == (address(arg1))), "Nonexist peer");
        require(!(address(storage_map_d[var_a]) == (address(arg1))), "Nonexist peer");
        require(!bytes1(unresolved_9126eea3));
        require(0x01 < 0x02);
        require(!((msg.value + arg2) + (storage_map_e[0x07 + (0x04 + keccak256(var_a))])) < (storage_map_e[0x07 + (0x04 + keccak256(var_a))]));
        require(0x01 < 0x02);
        storage_map_e[0x07 + (0x04 + keccak256(var_a))] = (msg.value + arg2) + (storage_map_e[0x07 + (0x04 + keccak256(var_a))]);
        var_a = uint64(arg0);
        var_g = 0x40 + var_g;
        require(!0 < 0x40);
        require(!0 < 0x40);
        emit Event_6997464d(uint64(arg0));
        var_a = uint64(arg0);
        require(!arg2);
        require(!(bytes1(storage_map_bu[var_a])) > 0x02);
        require(!(bytes1(storage_map_bu[var_a])) == 0x01);
        address var_n = msg.sender;
        require(address(unresolved_9126eea3c).code.length);
        (bool success, bytes memory ret0) = address(unresolved_9126eea3c).{ value: 0 ether }Unresolved_23b872dd(var_n); // call
        require(!(ret0.length < 0x20), "transferFrom EthPool failed");
        require(var_g.length, "transferFrom EthPool failed");
        require(!(bytes1(storage_map_g[var_a]) > 0x02), "msg.value is not 0");
        require(!(bytes1(storage_map_g[var_a]) == 0x02), "msg.value is not 0");
        var_n = address(msg.sender);
        require(address(storage_map_bu[var_a] / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(storage_map_bu[var_a] / 0x0100).{ value: 0 ether }Unresolved_23b872dd(var_n); // call
        require(!ret0.length < 0x20);
        require(var_g.length);
        require(!0x01 > 0x01);
        require(0 < 0x02);
        require(0x01 < 0x02);
        require(!(storage_map_bv[0 + (keccak256(var_a) + 0x04)] + (storage_map_e[0x07 + (0x04 + keccak256(var_a))])) < (storage_map_e[0x07 + (0x04 + keccak256(var_a))]));
        var_a = address(storage_map_bu[var_a] / 0x0100);
        require(!(storage_map_bv[0 + (keccak256(var_a) + 0x04)] + (storage_map_e[0x07 + (0x04 + keccak256(var_a))]) + (msg.value + arg2)) < (msg.value + arg2));
        require(!(storage_map_bv[0 + (keccak256(var_a) + 0x04)] + (storage_map_e[0x07 + (0x04 + keccak256(var_a))]) + (msg.value + arg2) > storage_map_f[var_a]), "Deposits exceed limit");
        var_a = var_a;
        require(!(bytes1(storage_map_h[var_a])) > 0x03);
    }
    
    /// @custom:selector    0x87afab64
    /// @custom:signature   Unresolved_87afab64(uint64 arg0) public view returns (bool)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_87afab64(uint64 arg0) public view returns (bool) {
        uint64 var_a = uint64(arg0);
        require(!(bytes1(storage_map_g[var_a])) > 0x02);
        return bytes1(storage_map_g[var_a]);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == (address(unresolved_8f32d59b)));
        emit Event_8be0079c(address(unresolved_8f32d59b), 0);
        unresolved_8f32d59b = uint96(unresolved_8f32d59b);
    }
    
    /// @custom:selector    0x4102b9a8
    /// @custom:signature   Unresolved_4102b9a8(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4102b9a8(uint256 arg0) public {
        require(!arg0 > 0x0100000000);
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
        require(0 < (var_ai), "Check co-sigs failed");
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        var_a = 0x40 + var_a;
        require(!(var_a.length < (var_k)), "Check co-sigs failed");
        uint256 var_bc = uint64(var_a.length);
        var_bd = 0x06;
        require(!(bytes1(storage_map_ag[var_bc]) > 0x03), "Check co-sigs failed");
        require(bytes1(storage_map_ag[var_bc]) == 0x01, "Check co-sigs failed");
        require(0 < (var_ai), "Check co-sigs failed");
        require(var_be < 0x20, "Check co-sigs failed");
        require(0 < (var_ai), "Check co-sigs failed");
        require(var_bh == 0x02, "Check co-sigs failed");
        require(!(0 < 0x02), "Check co-sigs failed");
        require(0x01, "Check co-sigs failed");
        var_bc = var_bc;
        require(!(address(storage_map_ai[var_bc]) == (address(var_d))), "Nonexist peer");
        require(!(address(storage_map_aj[var_bc]) == (address(var_d))), "Nonexist peer");
        if (0x01 < 0x02) {
            require(0x01 < 0x02);
            require(var_p > (storage_map_ak[0x03 + (0x07 + (0x04 + keccak256(var_bc)))]));
            storage_map_ak[0x03 + (0x07 + (0x04 + keccak256(var_bc)))] = var_p;
            require(0x01 < 0x02);
            storage_map_al[0x03 + (0x07 + (0x04 + keccak256(var_bc)))] = var_bp;
            require(0x01 < 0x02);
            var_a = 0x40 + var_a;
            require(!0 == (var_bt - 0x01));
        }
        require(!0 < (var_bt - 0x01));
        require(0x01 < (var_ai));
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
        require(!(bytes1(0 | (0x01 * (var_l)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_l)))) == 0);
        require(!(bytes1(0 | (0x01 * (var_l)))) > 0x05);
        require(!(bytes1(0 | (0x01 * (var_l)))) == 0x02);
        require(!(uint64(var_a.length) > (uint64(var_cj))), "Non-ascending channelIds");
        if (!(uint64(var_a.length)) < (uint64(var_cj))) {
        }
        var_bc = var_bc;
        require(0 < (var_bh));
        require(0x41 == (var_co));
        require(!(var_cp) < 0x1b);
        require(0x1b == (bytes1(var_cp)));
        require(0x1b == (bytes1(var_cp)));
        require(var_bd);
        require(0 < 0x02, "Check co-sigs failed");
        require(address(storage_map_aq[0x04 + keccak256(var_bc)]) == (address(var_cu)), "Check co-sigs failed");
        require(0, "Check co-sigs failed");
        var_bc = var_bc;
        var_bc = var_bc;
    }
    
    /// @custom:selector    0xba324e64
    /// @custom:signature   Unresolved_ba324e64(uint64 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_ba324e64(uint64 arg0) public view returns (bytes memory) {
        uint64 var_c = uint64(arg0);
        require(!0 < 0x40);
        require(!0 < 0x40);
        return ;
    }
}