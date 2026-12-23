// heimdall 0.9.2 (decompile), runtime code of 0x0c45b0bac27f61f44c779f42da499040d8398aa1, read at block 26,680,000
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
    bytes32 store_w;
    bytes32 unresolved_e8f2e406b;
    bytes32 unresolved_e8f2e406a;
    bytes32 store_p;
    bytes32 store_v;
    bytes32 store_x;
    bytes32 store_j;
    bytes32 store_s;
    mapping(bytes32 => bytes32) storage_map_y;
    uint256 public unresolved_49ab49a2;
    bytes32 store_z;
    bytes32 store_r;
    bytes32 store_d;
    bytes32 store_c;
    bytes32 store_u;
    bytes32 store_f;
    bytes32 store_o;
    bytes32 store_m;
    bytes32 store_k;
    mapping(bytes32 => bytes32) storage_map_n;
    bool public unresolved_e8f2e406;
    bytes32 store_e;
    uint256 public unresolved_15cc297d;
    uint256 public unresolved_d28dce6d;
    bytes32 store_i;
    bytes32 store_g;
    bytes32 store_q;
    bytes32 store_t;
    
    error ETHTransferFailed();
    
    /// @custom:selector    0xd26c9c3d
    /// @custom:signature   Unresolved_d26c9c3d(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d26c9c3d(uint256 arg0) public view returns (uint256) {
        require(0x9c == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (unresolved_e8f2e406 >> 0x20) {
            return 0;
            if (0 == (0xa3ce246b9e1c < unresolved_15cc297d)) {
                return 0xa3ce246b9e1c;
                return unresolved_15cc297d;
            }
        }
    }
    
    /// @custom:selector    0x795dab00
    /// @custom:signature   Unresolved_795dab00(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_795dab00(uint256 arg0) public pure returns (uint256) {
        require(0xab == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x270c1592
    /// @custom:signature   Unresolved_270c1592() public view returns (uint256)
    function Unresolved_270c1592() public view returns (uint256) {
        require(!store_d);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4b;
    }
    
    /// @custom:selector    0xb2c30b80
    /// @custom:signature   Unresolved_b2c30b80() public payable
    function Unresolved_b2c30b80() public payable {
        require(!store_e);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x3d5ca9afb232493fc1e97daf4328857062b0133e, CustomError_618bbdd5());
        unresolved_e8f2e406 = uint248(unresolved_e8f2e406);
    }
    
    /// @custom:selector    0x318bbb03
    /// @custom:signature   Unresolved_318bbb03(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_318bbb03(uint256 arg0, uint256 arg1) public payable {
        require(!store_f);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_24793289());
        require(store_g, CustomError_24793289());
        require(store_g, CustomError_24793289());
        require(unresolved_49ab49a2 > (unresolved_49ab49a2 + 0x96), CustomError_24793289());
        require(!(!block.number > (unresolved_49ab49a2 + 0x96)), CustomError_24793289());
        require(store_g, CustomError_24793289());
        require(unresolved_49ab49a2 > (unresolved_49ab49a2 + 0x96), CustomError_24793289());
        require(!(block.number > (unresolved_49ab49a2 + 0x96)), CustomError_24793289());
        require(store_g > store_i, CustomError_24793289());
        store_i = store_g;
        store_j = uint96(store_j);
        store_g = 0;
        unresolved_49ab49a2 = 0;
        require(!(bytes1(unresolved_e8f2e406 >> 0x30)), CustomError_24793289());
        require(bytes1(unresolved_e8f2e406 >> 0x28), CustomError_24793289());
        require(store_g, CustomError_85871744());
        require(unresolved_49ab49a2 > (unresolved_49ab49a2 + 0x96), CustomError_85871744());
        require(!(block.number > (unresolved_49ab49a2 + 0x96)), CustomError_85871744());
        require(arg0, CustomError_85871744());
        require(bytes1(unresolved_e8f2e406 >> 0x20), CustomError_85871744());
        require(bytes1(unresolved_e8f2e406 >> 0x20), CustomError_c6a6aaef());
        require(arg0 > 0, CustomError_c6a6aaef());
        var_a = this.code[13564:13596];
        if (((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h)) {
            require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h), CustomError_253ef1d2());
        }
        require(store_g, CustomError_253ef1d2());
        require(store_g, CustomError_9cbc1de1());
        if (!store_g) {
        }
    }
    
    /// @custom:selector    0xcb16de36
    /// @custom:signature   Unresolved_cb16de36(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cb16de36(uint256 arg0) public view returns (bool) {
        require(0xcb == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (store_g) {
            if (unresolved_49ab49a2 > (unresolved_49ab49a2 + 0x96)) {
                return !(block.number > (unresolved_49ab49a2 + 0x96));
                return store_g;
            }
        }
    }
    
    /// @custom:selector    0x974b6bf4
    /// @custom:signature   Unresolved_974b6bf4(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_974b6bf4(uint256 arg0) public view returns (uint32) {
        require(0x97 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return uint32(unresolved_e8f2e406);
    }
    
    /// @custom:selector    0x6afa3336
    /// @custom:signature   Unresolved_6afa3336(uint256 arg0) public view returns (uint64)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6afa3336(uint256 arg0) public view returns (uint64) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        require(0 == (storage_map_n[var_a] > 0x01960e30));
        return uint64(storage_map_n[var_a]);
        return 0x01960e30;
    }
    
    /// @custom:selector    0x719277a6
    /// @custom:signature   Unresolved_719277a6() public payable
    function Unresolved_719277a6() public payable {
        require(!store_o);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x3d5ca9afb232493fc1e97daf4328857062b0133e, CustomError_618bbdd5());
        unresolved_e8f2e406 = 0x010000000000 | (uint248(unresolved_e8f2e406));
    }
    
    /// @custom:selector    0x901383db
    /// @custom:signature   Unresolved_901383db() public view returns (uint256)
    function Unresolved_901383db() public view returns (uint256) {
        require(!store_p);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0100;
    }
    
    /// @custom:selector    0x4e3b5015
    /// @custom:signature   Unresolved_4e3b5015(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4e3b5015(uint256 arg0) public pure returns (uint256) {
        require(0x4e == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x5702ed3ae630f36b62dc1db04364e745bd27f7b71f07c67d80a82e5f75d974dc;
    }
    
    /// @custom:selector    0x12d8f29f
    /// @custom:signature   Unresolved_12d8f29f(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_12d8f29f(uint256 arg0) public pure returns (uint256) {
        require(0xf2 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x27112b0e
    /// @custom:signature   Unresolved_27112b0e(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_27112b0e(uint256 arg0) public payable {
        require(0x2b == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        unresolved_e8f2e406 = (uint248(unresolved_e8f2e406)) | 0x010000000000;
        require(!(bytes1((uint248(unresolved_e8f2e406) | 0x010000000000) >> 0x30)), CustomError_b12d13eb());
        require(msg.sender - 0x3d5ca9afb232493fc1e97daf4328857062b0133e, CustomError_b12d13eb());
        require(store_g, CustomError_b12d13eb());
        require(unresolved_49ab49a2 > (unresolved_49ab49a2 + 0x96), CustomError_b12d13eb());
        require(!(block.number > (unresolved_49ab49a2 + 0x96)), CustomError_b12d13eb());
        require(store_g > store_i, CustomError_b12d13eb());
        store_i = store_g;
        store_j = uint96(store_j);
        store_g = 0;
        unresolved_49ab49a2 = 0;
        require(store_s > (store_s + unresolved_15cc297d), CustomError_b12d13eb());
        unresolved_e8f2e406 = uint248(unresolved_e8f2e406);
        store_s = 0;
        unresolved_15cc297d = 0;
        unresolved_49ab49a2 = 0;
        require(!(store_s + unresolved_15cc297d), CustomError_b12d13eb());
        (bool success, bytes memory ret0) = address(msg.sender).transfer(store_s + unresolved_15cc297d);
        require(!ret0.length, CustomError_b12d13eb());
        require(ret0.length > 0xffffffffffffffff, CustomError_53cd7f79());
        require(((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_d), CustomError_53cd7f79());
        require(store_g, CustomError_9cbc1de1());
    }
    
    /// @custom:selector    0x6083dcbd
    /// @custom:signature   Unresolved_6083dcbd(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6083dcbd(uint256 arg0) public pure returns (uint256) {
        require(0xdc == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x01960e30;
    }
    
    /// @custom:selector    0x5fefa0fc
    /// @custom:signature   Unresolved_5fefa0fc(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_5fefa0fc(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0x5f == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140, CustomError_a54f8e27());
        require(0x0104 > msg.data.length, CustomError_a54f8e27());
        require(0x0144 > msg.data.length, CustomError_a54f8e27());
        var_d = this.code[13628:13660];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_j, var_k, var_g, var_h); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_227840e3(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_j, var_k, var_g, var_h); // staticcall
        require(!(success & (bytes1((arg9 < (uint248(var_d))) & (success & ((arg8 < (uint248(var_d))) & (success)))) & (success))), CustomError_a54f8e27());
        var_d = this.code[13660:13692];
        var_d = this.code[13724:13756];
        var_d = this.code[13756:13788];
        var_d = this.code[13788:13820];
        (bool success, bytes memory ret0) = address(0x08).Unresolved_0a045a59(var_j, var_k, var_g, var_h, var_i, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
        require(!(var_x.length & (success)), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x281a1013
    /// @custom:signature   Unresolved_281a1013() public view returns (uint256)
    function Unresolved_281a1013() public view returns (uint256) {
        require(!store_t);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x04e45d77cf2c00;
    }
    
    /// @custom:selector    0xf6627e53
    /// @custom:signature   Unresolved_f6627e53(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f6627e53(uint256 arg0) public pure returns (uint256) {
        require(0xf6 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0e35991b7d9cd878ef690f43ff96c05964e2545ed693b037ca7042c63f717597;
    }
    
    /// @custom:selector    0x022a1048
    /// @custom:signature   Unresolved_022a1048(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_022a1048(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(!store_u);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0100, CustomError_7fcdd1f4());
        require(0x0104 > msg.data.length, CustomError_7fcdd1f4());
        require(((var_a + 0x80) > 0xffffffffffffffff) | ((var_a + 0x80) < var_a), CustomError_7fcdd1f4());
        uint256 var_a = var_a + 0x80;
        var_b = var_b;
        require(arg0 < var_b, CustomError_7fcdd1f4());
        require(!(arg0 < var_b), CustomError_7fcdd1f4());
        require(!arg0, CustomError_7fcdd1f4());
        require(!arg0, CustomError_7fcdd1f4());
        var_b = var_b;
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        require(((var_a.length * var_a.length) % var_b) - (((((arg0 * arg0) % var_b) * arg0) % var_b) + 0x03 % var_b), CustomError_7fcdd1f4());
        require(var_a.length - arg1, CustomError_7fcdd1f4());
        var_b = var_b;
        require(arg3 < var_b, CustomError_7fcdd1f4());
        require(!(!arg3 < var_b), CustomError_7fcdd1f4());
        require(!(!arg3 < var_b), CustomError_7fcdd1f4());
        require(!(arg3 < var_b), CustomError_7fcdd1f4());
        require(!(((arg3 | arg2) | arg5) | arg4), CustomError_7fcdd1f4());
        var_b = var_b;
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        require(((var_a.length * var_a.length) % var_b) - (((((var_b ^ 0x2b149d40ceb8aaae81be18991be06ac3c986f384090a1c5d45b66cacc9d1a9e6) - 0x2b0d) + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) * (((var_b ^ 0x2b149d40ceb8aaae81be18991be06ac3c986f384090a1c5d45b66cacc9d1a9e6) - 0x2b0d) + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        var_b = var_b;
        require(0 == (((var_b - (var_a.length % var_b)) % var_b) == arg1), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x0768d99a
    /// @custom:signature   Unresolved_0768d99a() public view returns (uint256)
    function Unresolved_0768d99a() public view returns (uint256) {
        require(!store_v);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x96;
    }
    
    /// @custom:selector    0x0966ee81
    /// @custom:signature   Unresolved_0966ee81() public view returns (uint256)
    function Unresolved_0966ee81() public view returns (uint256) {
        require(!store_w);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xf678883f627cfd12dba2ffaa3c56baf83f7023b65d36e73ea2f831d66a16d436;
    }
    
    /// @custom:selector    0xbcfea821
    /// @custom:signature   Unresolved_bcfea821(uint64 arg0) public view
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_bcfea821(uint64 arg0) public view {
        require(!store_x);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(0x0104 > msg.data.length);
        require(0x0144 > msg.data.length);
        require(arg10 - (uint64(arg10)));
        require(!(bytes1(unresolved_e8f2e406 >> 0x30)), CustomError_ded7c80c());
        require(address(store_j) == msg.sender, CustomError_ded7c80c());
        require(!(address(store_j) == msg.sender), CustomError_ded7c80c());
        require(!(uint64(arg10) < block.number), CustomError_7c54da14());
        require((block.number - (uint64(arg10))) > block.number, CustomError_bd929db1());
        require((block.number - (uint64(arg10))) > 0x80, CustomError_bd929db1());
        require(!(uint64(arg10) > unresolved_49ab49a2), CustomError_2ab5333f());
        require(!(blockhash(uint64(arg10))), CustomError_2ab5333f());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        uint256 var_c = var_c + 0x40;
        uint256 var_a = 0;
        require(0 == (storage_map_n[var_a] > 0x01960e30), CustomError_2ab5333f());
        require(unresolved_15cc297d > (unresolved_15cc297d + store_s), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x01c0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        require(unresolved_15cc297d > (unresolved_15cc297d + store_s), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        require(store_g, CustomError_ded7c80c());
        require(unresolved_49ab49a2 > (unresolved_49ab49a2 + 0x96), CustomError_ded7c80c());
        require(!store_g, CustomError_ded7c80c());
    }
    
    /// @custom:selector    0xc5f0ed28
    /// @custom:signature   Unresolved_c5f0ed28(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c5f0ed28(uint256 arg0) public view {
        require(0xc5 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint64(arg0)));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        uint256 var_a = var_a + 0x40;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        uint256 var_b = 0;
        require(0 == (storage_map_y[var_b] > 0x01960e30));
        require(unresolved_15cc297d > (unresolved_15cc297d + store_s));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x01c0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        require(unresolved_15cc297d > (unresolved_15cc297d + store_s));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
    }
    
    /// @custom:selector    0x812744cc
    /// @custom:signature   Unresolved_812744cc(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_812744cc(uint256 arg0) public pure returns (uint256) {
        require(0x81 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xa3ce246b9e1c;
    }
    
    /// @custom:selector    0xfa39521e
    /// @custom:signature   Unresolved_fa39521e(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fa39521e(uint256 arg0) public pure returns (uint256) {
        require(0x52 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0xae191744
    /// @custom:signature   Unresolved_ae191744(uint256 arg0, uint256 arg1, uint256 arg2, uint0 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint0", "bytes0", "int0"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_ae191744(uint256 arg0, uint256 arg1, uint256 arg2, uint0 arg3, uint256 arg4, uint256 arg5) public payable {
        require(0x17 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0, CustomError_7fcdd1f4());
        require(0x84 > msg.data.length, CustomError_7fcdd1f4());
        require(0xc4 > msg.data.length, CustomError_7fcdd1f4());
        require(((var_a + 0x0300) > 0xffffffffffffffff) | ((var_a + 0x0300) < var_a), CustomError_7fcdd1f4());
        uint256 var_a = var_a + 0x0300;
        require(!arg0, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg0 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = var_b;
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        require(((var_a.length * var_a.length) % var_b) - ((((arg0 >> 0x01) * (arg0 >> 0x01) % var_b) * (arg0 >> 0x01) % var_b) + 0x03 % var_b), CustomError_7fcdd1f4());
        require(bytes1(arg0) == 0x01, CustomError_7fcdd1f4());
        require(!arg2, CustomError_7fcdd1f4());
        require(!arg2, CustomError_7fcdd1f4());
        var_b = var_b;
        require((arg2 >> 0x02) < var_b, CustomError_7fcdd1f4());
        require(!((arg2 >> 0x02) < var_b), CustomError_7fcdd1f4());
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = var_b;
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        require(((var_a.length * var_a.length) % var_b) - ((((arg3 >> 0x01) * (arg3 >> 0x01) % var_b) * (arg3 >> 0x01) % var_b) + 0x03 % var_b), CustomError_a54f8e27());
        require(bytes1(arg3) == 0x01, CustomError_a54f8e27());
        var_b = this.code[13244:13276];
        var_b = this.code[13276:13308];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_227840e3(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = 0xa54f8e2700000000000000000000000000000000000000000000000000000000;
        var_b = this.code[13308:13340];
        var_b = this.code[13340:13372];
        var_b = this.code[13372:13404];
        var_b = this.code[13436:13468];
        var_b = this.code[13468:13500];
        var_b = this.code[13500:13532];
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a), CustomError_7fcdd1f4());
        var_a = var_a + 0x20;
        (bool success, bytes memory ret0) = address(0x08).AaANwg8(var_ao); // staticcall
        require(!(var_a.length == 0x01), CustomError_7fcdd1f4());
        var_b = this.code[13244:13276];
        var_b = this.code[13276:13308];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_227840e3(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        require(!arg2, CustomError_7fcdd1f4());
        require(!arg2, CustomError_7fcdd1f4());
        var_b = var_b;
        require((arg2 >> 0x02) < var_b, CustomError_7fcdd1f4());
        require(!((arg2 >> 0x02) < var_b), CustomError_7fcdd1f4());
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = var_b;
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        if (!arg2) {
            require(!arg2);
            require(!arg2);
        }
    }
    
    /// @custom:selector    0x33a6e33b
    /// @custom:signature   Unresolved_33a6e33b(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_33a6e33b(uint256 arg0) public view returns (uint256) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_g;
    }
    
    /// @custom:selector    0x6a5505ce
    /// @custom:signature   Unresolved_6a5505ce(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6a5505ce(uint256 arg0) public pure returns (uint256) {
        require(0x05 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x9cec4c6e
    /// @custom:signature   Unresolved_9cec4c6e(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9cec4c6e(uint256 arg0) public payable returns (uint256) {
        require(!store_z, CustomError_5adf6387());
        require(0 == 0x01, CustomError_5adf6387());
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_5adf6387());
        require(msg.sender - 0x3d5ca9afb232493fc1e97daf4328857062b0133e, CustomError_5adf6387());
        require(bytes1(unresolved_e8f2e406 >> 0x30), CustomError_5adf6387());
        require(!arg0, CustomError_201c04ab());
        require(0xa3ce246b9e1c > arg0, CustomError_201c04ab());
        require(arg0 > (arg0 + 0x04e45d77cf2c00), CustomError_201c04ab());
        require(msg.value - (arg0 + 0x04e45d77cf2c00), CustomError_201c04ab());
        unresolved_15cc297d = arg0;
        unresolved_d28dce6d = arg0;
        store_s = 0x04e45d77cf2c00;
        unresolved_e8f2e406 = (uint240(unresolved_e8f2e406)) | 0x01000000000000;
        return ;
    }
    
    /// @custom:selector    0x1a981d37
    /// @custom:signature   Unresolved_1a981d37(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1a981d37(uint256 arg0) public view returns (address) {
        require(0x1a == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_j);
    }
    
    /// @custom:selector    0x05d5c46a
    /// @custom:signature   Unresolved_05d5c46a(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_05d5c46a(uint256 arg0) public pure returns (uint256) {
        require(0xc4 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x80;
    }
    
    /// @custom:selector    0x24a81689
    /// @custom:signature   Unresolved_24a81689() public view returns (uint256)
    function Unresolved_24a81689() public view returns (uint256) {
        require(!unresolved_e8f2e406a);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xb48d8f043c567c10d7d35b50f4b60017d3e95109;
    }
    
    /// @custom:selector    0xed2d5d04
    /// @custom:signature   Unresolved_ed2d5d04(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ed2d5d04(uint256 arg0) public pure returns (uint256) {
        require(0xed == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4b210819606dcddd9a7707d1fa77ef28e5ab63d330d650ae4617d07d48583aa4;
    }
}