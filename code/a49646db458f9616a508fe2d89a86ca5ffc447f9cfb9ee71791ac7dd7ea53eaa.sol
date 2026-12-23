// heimdall 0.9.2 (decompile), runtime code of 0xc1c15ee1b49bb1290c73fc37475615929314ec7d, read at block 26,680,000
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
    bytes32 store_ab;
    mapping(bytes32 => bytes32) storage_map_w;
    bytes32 store_aa;
    bytes32 store_p;
    bytes32 store_ad;
    bytes32 store_v;
    bytes32 store_x;
    bytes32 store_j;
    mapping(bytes32 => bytes32) storage_map_m;
    bytes32 store_n;
    bytes32 store_h;
    bytes32 store_s;
    bytes32 store_z;
    bytes32 store_r;
    bytes32 store_ac;
    bool public unresolved_cb608a34;
    bytes32 store_c;
    bytes32 store_u;
    uint256 public unresolved_d7d4bcb6;
    bytes32 store_o;
    bytes32 store_k;
    bytes32 store_a;
    bytes32 store_y;
    uint256 public unresolved_98aef27e;
    bytes32 store_e;
    uint256 public unresolved_ac836333;
    bytes32 store_g;
    bytes32 store_l;
    uint256 public unresolved_13c0253a;
    bytes32 store_t;
    
    error ETHTransferFailed();
    
    /// @custom:selector    0xeae17935
    /// @custom:signature   Unresolved_eae17935() public payable
    function Unresolved_eae17935() public payable {
        require(!store_c);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x3d5ca9afb232493fc1e97daf4328857062b0133e, CustomError_618bbdd5());
        unresolved_cb608a34 = uint248(unresolved_cb608a34);
    }
    
    /// @custom:selector    0x8d5a2b67
    /// @custom:signature   Unresolved_8d5a2b67(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8d5a2b67(uint256 arg0) public payable {
        require(0x2b == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        unresolved_cb608a34 = (uint248(unresolved_cb608a34)) | 0x010000000000;
        require(!(bytes1((uint248(unresolved_cb608a34) | 0x010000000000) >> 0x30)), CustomError_b12d13eb());
        require(msg.sender - 0x3d5ca9afb232493fc1e97daf4328857062b0133e, CustomError_b12d13eb());
        require(store_e, CustomError_b12d13eb());
        require(unresolved_d7d4bcb6 > (unresolved_d7d4bcb6 + 0x96), CustomError_b12d13eb());
        require(!(block.number > (unresolved_d7d4bcb6 + 0x96)), CustomError_b12d13eb());
        require(store_e > store_g, CustomError_b12d13eb());
        store_g = store_e;
        store_h = uint96(store_h);
        store_e = 0;
        unresolved_d7d4bcb6 = 0;
        require(unresolved_98aef27e > (unresolved_98aef27e + unresolved_ac836333), CustomError_b12d13eb());
        unresolved_cb608a34 = uint248(unresolved_cb608a34);
        unresolved_98aef27e = 0;
        unresolved_ac836333 = 0;
        unresolved_d7d4bcb6 = 0;
        require(!(unresolved_98aef27e + unresolved_ac836333), CustomError_b12d13eb());
        (bool success, bytes memory ret0) = address(msg.sender).transfer(unresolved_98aef27e + unresolved_ac836333);
        require(!ret0.length, CustomError_b12d13eb());
        require(ret0.length > 0xffffffffffffffff, CustomError_53cd7f79());
        require(((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_d), CustomError_53cd7f79());
        require(store_e, CustomError_9cbc1de1());
    }
    
    /// @custom:selector    0x81e2b81c
    /// @custom:signature   Unresolved_81e2b81c(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_81e2b81c(uint256 arg0) public pure returns (uint256) {
        require(0x81 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0437d781452125;
    }
    
    /// @custom:selector    0xcb57fa82
    /// @custom:signature   Unresolved_cb57fa82(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cb57fa82(uint256 arg0) public view returns (bool) {
        require(0xcb == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (store_e) {
            if (unresolved_d7d4bcb6 > (unresolved_d7d4bcb6 + 0x96)) {
                return !(block.number > (unresolved_d7d4bcb6 + 0x96));
                return store_e;
            }
        }
    }
    
    /// @custom:selector    0x680ef2fc
    /// @custom:signature   Unresolved_680ef2fc(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_680ef2fc(uint256 arg0) public pure returns (uint256) {
        require(0xf2 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x727a9a26
    /// @custom:signature   Unresolved_727a9a26() public view returns (uint256)
    function Unresolved_727a9a26() public view returns (uint256) {
        require(!store_j);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x9c7d10ea7a874c0040ab99cb8ae058a2f8292195a9b9b7415f4e37a544bc0e01;
    }
    
    /// @custom:selector    0x935d23a5
    /// @custom:signature   Unresolved_935d23a5(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_935d23a5(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(!store_k);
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
        var_b = this.code[14108:14140];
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
        var_b = this.code[13820:13852];
        var_b = this.code[14108:14140];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        require(((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        var_b = var_b;
        require(0 == (((var_b - (var_a.length % var_b)) % var_b) == arg1), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0xb48c4061
    /// @custom:signature   Unresolved_b48c4061() public view returns (uint256)
    function Unresolved_b48c4061() public view returns (uint256) {
        require(!store_l);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x187ae7803c1b76477c1d4db3459ab37c9f321e1d;
    }
    
    /// @custom:selector    0xd4e93381
    /// @custom:signature   Unresolved_d4e93381(uint256 arg0) public view returns (uint64)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d4e93381(uint256 arg0) public view returns (uint64) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        require(0 == (storage_map_m[var_a] > 0x0195ccea));
        return uint64(storage_map_m[var_a]);
        return 0x0195ccea;
    }
    
    /// @custom:selector    0xf6cf269b
    /// @custom:signature   Unresolved_f6cf269b(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f6cf269b(uint256 arg0) public pure returns (uint256) {
        require(0xf6 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x5b798f650858240446eb50858785b8dfd912c11d265c6b08bb5b471c34de2b4b;
    }
    
    /// @custom:selector    0x0ab94425
    /// @custom:signature   Unresolved_0ab94425(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0ab94425(uint256 arg0) public payable returns (uint256) {
        require(!store_p, CustomError_5adf6387());
        require(0 == 0x01, CustomError_5adf6387());
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_5adf6387());
        require(msg.sender - 0x3d5ca9afb232493fc1e97daf4328857062b0133e, CustomError_5adf6387());
        require(bytes1(unresolved_cb608a34 >> 0x30), CustomError_5adf6387());
        require(!arg0, CustomError_201c04ab());
        require(0x0437d781452125 > arg0, CustomError_201c04ab());
        require(arg0 > (arg0 + 0x025c70eadf0c00), CustomError_201c04ab());
        require(msg.value - (arg0 + 0x025c70eadf0c00), CustomError_201c04ab());
        unresolved_ac836333 = arg0;
        unresolved_13c0253a = arg0;
        unresolved_98aef27e = 0x025c70eadf0c00;
        unresolved_cb608a34 = (uint240(unresolved_cb608a34)) | 0x01000000000000;
        return ;
    }
    
    /// @custom:selector    0x1ad18ff7
    /// @custom:signature   Unresolved_1ad18ff7(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1ad18ff7(uint256 arg0) public view returns (address) {
        require(0x1a == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_h);
    }
    
    /// @custom:selector    0xef465ea2
    /// @custom:signature   Unresolved_ef465ea2(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ef465ea2(uint256 arg0, uint256 arg1) public payable {
        require(!store_s);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_85871744());
        require(store_e, CustomError_85871744());
        require(store_e, CustomError_85871744());
        require(unresolved_d7d4bcb6 > (unresolved_d7d4bcb6 + 0x96), CustomError_85871744());
        require(!(!block.number > (unresolved_d7d4bcb6 + 0x96)), CustomError_85871744());
        require(store_e, CustomError_85871744());
        require(unresolved_d7d4bcb6 > (unresolved_d7d4bcb6 + 0x96), CustomError_85871744());
        require(!(block.number > (unresolved_d7d4bcb6 + 0x96)), CustomError_85871744());
        require(store_e > store_g, CustomError_85871744());
        store_g = store_e;
        store_h = uint96(store_h);
        store_e = 0;
        unresolved_d7d4bcb6 = 0;
        require(!(bytes1(unresolved_cb608a34 >> 0x30)), CustomError_85871744());
        require(bytes1(unresolved_cb608a34 >> 0x28), CustomError_85871744());
        require(store_e, CustomError_85871744());
        require(unresolved_d7d4bcb6 > (unresolved_d7d4bcb6 + 0x96), CustomError_85871744());
        require(!(block.number > (unresolved_d7d4bcb6 + 0x96)), CustomError_85871744());
        require(arg0, CustomError_85871744());
        require(bytes1(unresolved_cb608a34 >> 0x20), CustomError_85871744());
        require(bytes1(unresolved_cb608a34 >> 0x20), CustomError_c6a6aaef());
        require(arg0 > 0, CustomError_c6a6aaef());
        if (((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h)) {
            require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h), CustomError_253ef1d2());
        }
        require(store_e, CustomError_253ef1d2());
        require(store_e, CustomError_9cbc1de1());
        if (!store_e) {
        }
    }
    
    /// @custom:selector    0xd84f0599
    /// @custom:signature   Unresolved_d84f0599(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d84f0599(uint256 arg0) public pure returns (uint256) {
        require(0x05 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x25f89c5a
    /// @custom:signature   Unresolved_25f89c5a(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_25f89c5a(uint256 arg0) public view returns (uint256) {
        require(0x9c == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (unresolved_cb608a34 >> 0x20) {
            return 0;
            if (0 == (0x0437d781452125 < unresolved_ac836333)) {
                return 0x0437d781452125;
                return unresolved_ac836333;
            }
        }
    }
    
    /// @custom:selector    0x9b4b922d
    /// @custom:signature   Unresolved_9b4b922d() public view returns (uint256)
    function Unresolved_9b4b922d() public view returns (uint256) {
        require(!store_t);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x3d5ca9afb232493fc1e97daf4328857062b0133e;
    }
    
    /// @custom:selector    0x8aa16c43
    /// @custom:signature   Unresolved_8aa16c43() public payable
    function Unresolved_8aa16c43() public payable {
        require(!store_u);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x3d5ca9afb232493fc1e97daf4328857062b0133e, CustomError_618bbdd5());
        unresolved_cb608a34 = 0x010000000000 | (uint248(unresolved_cb608a34));
    }
    
    /// @custom:selector    0xc5c763d1
    /// @custom:signature   Unresolved_c5c763d1(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c5c763d1(uint256 arg0) public view {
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
        require(0 == (storage_map_w[var_b] > 0x0195ccea));
        require(unresolved_ac836333 > (unresolved_ac836333 + unresolved_98aef27e));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x01c0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        require(unresolved_ac836333 > (unresolved_ac836333 + unresolved_98aef27e));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
    }
    
    /// @custom:selector    0xe2b7523b
    /// @custom:signature   Unresolved_e2b7523b(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e2b7523b(uint256 arg0) public pure returns (uint256) {
        require(0x52 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x5fe94bfc
    /// @custom:signature   Unresolved_5fe94bfc(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_5fe94bfc(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0x5f == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140, CustomError_a54f8e27());
        require(0x0104 > msg.data.length, CustomError_a54f8e27());
        require(0x0144 > msg.data.length, CustomError_a54f8e27());
        var_c = this.code[13660:13692];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_j, var_k, var_g, var_h); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_227840e3(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_j, var_k, var_g, var_h); // staticcall
        require(!(success & (bytes1((arg9 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg8 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_c = this.code[13692:13724];
        var_c = this.code[13724:13756];
        var_c = this.code[13756:13788];
        (bool success, bytes memory ret0) = address(0x08).Unresolved_0a045a59(var_j, var_k, var_g, var_h, var_i, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
        require(!(var_x.length & (success)), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x36fcabfc
    /// @custom:signature   Unresolved_36fcabfc(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_36fcabfc(uint256 arg0) public pure returns (uint256) {
        require(0xab == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0xf6548409
    /// @custom:signature   Unresolved_f6548409() public view returns (uint256)
    function Unresolved_f6548409() public view returns (uint256) {
        require(!store_y);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x96;
    }
    
    /// @custom:selector    0xa08e912b
    /// @custom:signature   Unresolved_a08e912b() public view returns (uint256)
    function Unresolved_a08e912b() public view returns (uint256) {
        require(!store_z);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x025c70eadf0c00;
    }
    
    /// @custom:selector    0x351bdcef
    /// @custom:signature   Unresolved_351bdcef(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_351bdcef(uint256 arg0) public pure returns (uint256) {
        require(0xdc == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0195ccea;
    }
    
    /// @custom:selector    0x33573f43
    /// @custom:signature   Unresolved_33573f43(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_33573f43(uint256 arg0) public view returns (uint256) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_e;
    }
    
    /// @custom:selector    0x9703da47
    /// @custom:signature   Unresolved_9703da47(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9703da47(uint256 arg0) public view returns (uint32) {
        require(0x97 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return uint32(unresolved_cb608a34);
    }
    
    /// @custom:selector    0x4e35b209
    /// @custom:signature   Unresolved_4e35b209(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4e35b209(uint256 arg0) public pure returns (uint256) {
        require(0x4e == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x567fc60abfc7f176080c8c5dbc21a395c67cfbe49baf638b7be830320a8c8bb9;
    }
    
    /// @custom:selector    0x3193792d
    /// @custom:signature   Unresolved_3193792d() public view returns (uint256)
    function Unresolved_3193792d() public view returns (uint256) {
        require(!store_ab);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0100;
    }
    
    /// @custom:selector    0xb71953b5
    /// @custom:signature   Unresolved_b71953b5(uint64 arg0) public view
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_b71953b5(uint64 arg0) public view {
        require(!store_ac);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(0x0104 > msg.data.length);
        require(0x0144 > msg.data.length);
        require(arg10 - (uint64(arg10)));
        require(!(bytes1(unresolved_cb608a34 >> 0x30)), CustomError_ded7c80c());
        require(address(store_h) == msg.sender, CustomError_ded7c80c());
        require(!(address(store_h) == msg.sender), CustomError_ded7c80c());
        require(!(uint64(arg10) < block.number), CustomError_7c54da14());
        require((block.number - (uint64(arg10))) > block.number, CustomError_bd929db1());
        require((block.number - (uint64(arg10))) > 0x80, CustomError_bd929db1());
        require(!(uint64(arg10) > unresolved_d7d4bcb6), CustomError_2ab5333f());
        require(!(blockhash(uint64(arg10))), CustomError_2ab5333f());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        uint256 var_c = var_c + 0x40;
        uint256 var_a = 0;
        require(0 == (storage_map_m[var_a] > 0x0195ccea), CustomError_2ab5333f());
        require(unresolved_ac836333 > (unresolved_ac836333 + unresolved_98aef27e), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x01c0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        require(unresolved_ac836333 > (unresolved_ac836333 + unresolved_98aef27e), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        require(store_e, CustomError_ded7c80c());
        require(unresolved_d7d4bcb6 > (unresolved_d7d4bcb6 + 0x96), CustomError_ded7c80c());
        require(!store_e, CustomError_ded7c80c());
    }
    
    /// @custom:selector    0xed71ab33
    /// @custom:signature   Unresolved_ed71ab33(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ed71ab33(uint256 arg0) public pure returns (uint256) {
        require(0xed == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xc68e79caff0507e257510955a618fdf678c268bd167f5af7bfd376c21b1f1157;
    }
    
    /// @custom:selector    0x9edcc359
    /// @custom:signature   Unresolved_9edcc359() public view returns (uint256)
    function Unresolved_9edcc359() public view returns (uint256) {
        require(!store_ad);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4b;
    }
    
    /// @custom:selector    0x904b1778
    /// @custom:signature   Unresolved_904b1778(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_904b1778(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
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
        var_b = this.code[14108:14140];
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
        var_b = this.code[14012:14044];
        var_b = this.code[14108:14140];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        if (((var_a.length * var_a.length) % var_b) - ((((0xc023 + (var_b ^ (0x8991be14f4e5721b4aa905005845b567efa17104bcb8274394fff48ed01adafa + (var_b ^ (var_b * 0x50c16f95ece99c499b8a89cc61cd5aade309aa704e91e42fceb3f926d74ed5b9))))) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * (0x036e414ccd46716250e29e2d8dc56eab ^ (uint256(var_b))) % var_b) * arg1) % var_b) % var_b) % var_b) * ((0xc023 + (var_b ^ (0x8991be14f4e5721b4aa905005845b567efa17104bcb8274394fff48ed01adafa + (var_b ^ (var_b * 0x50c16f95ece99c499b8a89cc61cd5aade309aa704e91e42fceb3f926d74ed5b9))))) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * (0x036e414ccd46716250e29e2d8dc56eab ^ (uint256(var_b))) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + (((((arg2 >> 0x02) * arg1) % var_b) * (0x036e414ccd46716250e29e2d8dc56eab ^ (uint256(var_b))) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + (((((arg2 >> 0x02) * arg1) % var_b) * (0x036e414ccd46716250e29e2d8dc56eab ^ (uint256(var_b))) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b)) {
            require(((var_a.length * var_a.length) % var_b) - ((((0xc023 + (var_b ^ (0x8991be14f4e5721b4aa905005845b567efa17104bcb8274394fff48ed01adafa + (var_b ^ (var_b * 0x50c16f95ece99c499b8a89cc61cd5aade309aa704e91e42fceb3f926d74ed5b9))))) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * (0x036e414ccd46716250e29e2d8dc56eab ^ (uint256(var_b))) % var_b) * arg1) % var_b) % var_b) % var_b) * ((0xc023 + (var_b ^ (0x8991be14f4e5721b4aa905005845b567efa17104bcb8274394fff48ed01adafa + (var_b ^ (var_b * 0x50c16f95ece99c499b8a89cc61cd5aade309aa704e91e42fceb3f926d74ed5b9))))) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * (0x036e414ccd46716250e29e2d8dc56eab ^ (uint256(var_b))) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + (((((arg2 >> 0x02) * arg1) % var_b) * (0x036e414ccd46716250e29e2d8dc56eab ^ (uint256(var_b))) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + (((((arg2 >> 0x02) * arg1) % var_b) * (0x036e414ccd46716250e29e2d8dc56eab ^ (uint256(var_b))) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        }
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[13372:13404];
        var_b = this.code[13436:13468];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[13500:13532];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_227840e3(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = 0xa54f8e2700000000000000000000000000000000000000000000000000000000;
        var_b = this.code[13564:13596];
        var_b = this.code[13596:13628];
        var_b = this.code[13628:13660];
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a), CustomError_7fcdd1f4());
        var_a = var_a + 0x20;
        (bool success, bytes memory ret0) = address(0x08).AaANwg8(var_ao); // staticcall
        require(!(var_a.length == 0x01), CustomError_7fcdd1f4());
        require(!arg2, CustomError_7fcdd1f4());
        require(!arg2, CustomError_7fcdd1f4());
        var_b = var_b;
        require((arg2 >> 0x02) < var_b, CustomError_7fcdd1f4());
        require(!((arg2 >> 0x02) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[14012:14044];
        var_b = this.code[14108:14140];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[13372:13404];
        var_b = this.code[13436:13468];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[13500:13532];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_227840e3(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        if (!arg2) {
            require(!arg2);
            require(!arg2);
        }
    }
    
    /// @custom:selector    0x4257c4e8
    /// @custom:signature   Unresolved_4257c4e8(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4257c4e8(uint256 arg0) public pure returns (uint256) {
        require(0xc4 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x80;
    }
}