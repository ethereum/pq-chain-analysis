// heimdall 0.9.2 (decompile), runtime code of 0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab, read at block 26,680,000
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
    bytes32 store_ab;
    bytes32 store_p;
    bytes32 store_ad;
    bytes32 store_v;
    bytes32 store_x;
    bytes32 store_j;
    bytes32 store_n;
    uint256 public unresolved_11296335;
    bytes32 store_s;
    bytes32 store_z;
    bytes32 store_r;
    bytes32 store_ac;
    bytes32 store_d;
    bytes32 store_c;
    bytes32 store_u;
    mapping(bytes32 => bytes32) storage_map_f;
    bytes32 store_o;
    uint256 public unresolved_818f6435;
    mapping(bytes32 => bytes32) storage_map_aa;
    bytes32 store_k;
    bytes32 store_a;
    bytes32 store_y;
    bool public unresolved_2eed5a3f;
    uint256 public unresolved_82b9a863;
    bytes32 store_i;
    uint256 public unresolved_53a45e4d;
    bytes32 store_l;
    bytes32 store_q;
    bytes32 store_t;
    
    error BondActive();
    
    /// @custom:selector    0xcee7f289
    /// @custom:signature   Unresolved_cee7f289(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cee7f289(uint256 arg0) public pure returns (uint256) {
        require(0xf2 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0xd22abcc8
    /// @custom:signature   Unresolved_d22abcc8(uint64 arg0) public view
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_d22abcc8(uint64 arg0) public view {
        require(!store_c);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(0x0104 > msg.data.length);
        require(0x0144 > msg.data.length);
        require(arg10 - (uint64(arg10)));
        require(!(bytes1(unresolved_2eed5a3f >> 0x30)), CustomError_ded7c80c());
        require(address(store_d) == msg.sender, CustomError_ded7c80c());
        require(!(address(store_d) == msg.sender), CustomError_ded7c80c());
        require(!(uint64(arg10) < block.number), CustomError_7c54da14());
        require((block.number - (uint64(arg10))) > block.number, CustomError_bd929db1());
        require((block.number - (uint64(arg10))) > 0x80, CustomError_bd929db1());
        require(!(uint64(arg10) > unresolved_82b9a863), CustomError_2ab5333f());
        require(!(blockhash(uint64(arg10))), CustomError_2ab5333f());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        uint256 var_c = var_c + 0x40;
        uint256 var_a = 0;
        require(0 == (storage_map_f[var_a] > 0x01967b43), CustomError_2ab5333f());
        require(unresolved_53a45e4d > (unresolved_53a45e4d + unresolved_11296335), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x01c0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        require(unresolved_53a45e4d > (unresolved_53a45e4d + unresolved_11296335), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        require(store_i, CustomError_ded7c80c());
        require(unresolved_82b9a863 > (unresolved_82b9a863 + 0x96), CustomError_ded7c80c());
        require(!store_i, CustomError_ded7c80c());
    }
    
    /// @custom:selector    0x4dba3372
    /// @custom:signature   Unresolved_4dba3372(uint256 arg0) public view returns (uint64)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4dba3372(uint256 arg0) public view returns (uint64) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        require(0 == (storage_map_f[var_a] > 0x01967b43));
        return uint64(storage_map_f[var_a]);
        return 0x01967b43;
    }
    
    /// @custom:selector    0x217f36d0
    /// @custom:signature   Unresolved_217f36d0() public view returns (uint256)
    function Unresolved_217f36d0() public view returns (uint256) {
        require(!store_n);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x3463349140bb9846e737e654bd2fb69f96cd0c45;
    }
    
    /// @custom:selector    0x40a9f731
    /// @custom:signature   Unresolved_40a9f731() public payable
    function Unresolved_40a9f731() public payable {
        require(!store_p);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x3463349140bb9846e737e654bd2fb69f96cd0c45, CustomError_618bbdd5());
        unresolved_2eed5a3f = uint248(unresolved_2eed5a3f);
    }
    
    /// @custom:selector    0xcb3f21be
    /// @custom:signature   Unresolved_cb3f21be(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cb3f21be(uint256 arg0) public view returns (bool) {
        require(0xcb == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (store_i) {
            if (unresolved_82b9a863 > (unresolved_82b9a863 + 0x96)) {
                return !(block.number > (unresolved_82b9a863 + 0x96));
                return store_i;
            }
        }
    }
    
    /// @custom:selector    0x37b7abcf
    /// @custom:signature   Unresolved_37b7abcf(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_37b7abcf(uint256 arg0) public pure returns (uint256) {
        require(0xab == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x61688209
    /// @custom:signature   Unresolved_61688209(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_61688209(uint256 arg0, uint256 arg1) public payable {
        require(!store_q);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_24793289());
        require(store_i, CustomError_24793289());
        require(store_i, CustomError_24793289());
        require(unresolved_82b9a863 > (unresolved_82b9a863 + 0x96), CustomError_24793289());
        require(!(!block.number > (unresolved_82b9a863 + 0x96)), CustomError_24793289());
        require(store_i, CustomError_24793289());
        require(unresolved_82b9a863 > (unresolved_82b9a863 + 0x96), CustomError_24793289());
        require(!(block.number > (unresolved_82b9a863 + 0x96)), CustomError_24793289());
        require(store_i > store_r, CustomError_24793289());
        store_r = store_i;
        store_d = uint96(store_d);
        store_i = 0;
        unresolved_82b9a863 = 0;
        require(!(bytes1(unresolved_2eed5a3f >> 0x30)), CustomError_24793289());
        require(bytes1(unresolved_2eed5a3f >> 0x28), CustomError_24793289());
        require(store_i, CustomError_85871744());
        require(unresolved_82b9a863 > (unresolved_82b9a863 + 0x96), CustomError_85871744());
        require(!(block.number > (unresolved_82b9a863 + 0x96)), CustomError_85871744());
        require(arg0, CustomError_85871744());
        require(bytes1(unresolved_2eed5a3f >> 0x20), CustomError_85871744());
        require(bytes1(unresolved_2eed5a3f >> 0x20), CustomError_c6a6aaef());
        require(arg0 > 0, CustomError_c6a6aaef());
        var_a = this.code[13739:13771];
        if (((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h)) {
            require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h), CustomError_253ef1d2());
        }
        require(store_i, CustomError_253ef1d2());
        require(store_i, CustomError_9cbc1de1());
        if (!store_i) {
        }
    }
    
    /// @custom:selector    0x4a61f553
    /// @custom:signature   Unresolved_4a61f553() public view returns (uint256)
    function Unresolved_4a61f553() public view returns (uint256) {
        require(!store_s);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xa85536e41531d80d04d9b3699a9be0e71b77a3f2d21888b43f2542424c3e49b7;
    }
    
    /// @custom:selector    0x33db562a
    /// @custom:signature   Unresolved_33db562a(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_33db562a(uint256 arg0) public view returns (uint256) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_i;
    }
    
    /// @custom:selector    0xd707dcce
    /// @custom:signature   Unresolved_d707dcce(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d707dcce(uint256 arg0) public pure returns (uint256) {
        require(0xdc == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x01967b43;
    }
    
    /// @custom:selector    0xf7934fd6
    /// @custom:signature   Unresolved_f7934fd6(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f7934fd6(uint256 arg0) public payable {
        require(!store_t);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_5adf6387());
        require(msg.sender - 0x3463349140bb9846e737e654bd2fb69f96cd0c45, CustomError_5adf6387());
        require(bytes1(unresolved_2eed5a3f >> 0x30), CustomError_5adf6387());
        require(!arg0, CustomError_5274afe7());
        require(0x096f39 > arg0, CustomError_5274afe7());
        unresolved_53a45e4d = arg0;
        unresolved_818f6435 = arg0;
        unresolved_11296335 = 0x044aa200;
        unresolved_2eed5a3f = uint248(unresolved_2eed5a3f);
        require(arg0 > (arg0 + 0x044aa200), CustomError_5274afe7());
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_b = msg.sender;
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_23b872dd(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        unresolved_2eed5a3f = 0x01000000000000 | (uint248(unresolved_2eed5a3f));
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        unresolved_2eed5a3f = 0x01000000000000 | (uint248(unresolved_2eed5a3f));
    }
    
    /// @custom:selector    0xae8d29ce
    /// @custom:signature   Unresolved_ae8d29ce(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_ae8d29ce(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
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
        if (!((arg3 | arg2) | arg5) | arg4) {
        }
        var_b = var_b;
        require(0 == (((var_b - (var_a.length % var_b)) % var_b) == arg1), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0xf66566a9
    /// @custom:signature   Unresolved_f66566a9(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f66566a9(uint256 arg0) public pure returns (uint256) {
        require(0xf6 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xea5e475b323f317717de5e0c397b3c3324b28efdee4bea8d771c987feb015016;
    }
    
    /// @custom:selector    0x97320fe8
    /// @custom:signature   Unresolved_97320fe8(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_97320fe8(uint256 arg0) public view returns (uint32) {
        require(0x97 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return uint32(unresolved_2eed5a3f);
    }
    
    /// @custom:selector    0x480c1333
    /// @custom:signature   Unresolved_480c1333() public payable
    function Unresolved_480c1333() public payable {
        require(!store_v);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x3463349140bb9846e737e654bd2fb69f96cd0c45, CustomError_618bbdd5());
        unresolved_2eed5a3f = 0x010000000000 | (uint248(unresolved_2eed5a3f));
    }
    
    /// @custom:selector    0x44ce8e14
    /// @custom:signature   Unresolved_44ce8e14() public view returns (uint256)
    function Unresolved_44ce8e14() public view returns (uint256) {
        require(!store_w);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x96;
    }
    
    /// @custom:selector    0x544d745c
    /// @custom:signature   Unresolved_544d745c() public view returns (uint256)
    function Unresolved_544d745c() public view returns (uint256) {
        require(!store_x);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x044aa200;
    }
    
    /// @custom:selector    0x8dbf522d
    /// @custom:signature   Unresolved_8dbf522d(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8dbf522d(uint256 arg0) public pure returns (uint256) {
        require(0x52 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48;
    }
    
    /// @custom:selector    0x814a64df
    /// @custom:signature   Unresolved_814a64df(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_814a64df(uint256 arg0) public pure returns (uint256) {
        require(0x81 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x096f39;
    }
    
    /// @custom:selector    0xed4d9d31
    /// @custom:signature   Unresolved_ed4d9d31() public view returns (uint256)
    function Unresolved_ed4d9d31() public view returns (uint256) {
        require(!store_y);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4b;
    }
    
    /// @custom:selector    0x1abd52fd
    /// @custom:signature   Unresolved_1abd52fd(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1abd52fd(uint256 arg0) public view returns (address) {
        require(0x1a == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_d);
    }
    
    /// @custom:selector    0x4e7195a2
    /// @custom:signature   Unresolved_4e7195a2(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4e7195a2(uint256 arg0) public pure returns (uint256) {
        require(0x4e == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xa44fdfeab9265d53614c0b2316026a769b5e30b784c557bad04880fa41f36a7c;
    }
    
    /// @custom:selector    0x6d5705e9
    /// @custom:signature   Unresolved_6d5705e9(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6d5705e9(uint256 arg0) public pure returns (uint256) {
        require(0x05 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x5f087a67
    /// @custom:signature   Unresolved_5f087a67(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_5f087a67(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0x5f == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140, CustomError_a54f8e27());
        require(0x0104 > msg.data.length, CustomError_a54f8e27());
        require(0x0144 > msg.data.length, CustomError_a54f8e27());
        var_a = this.code[13771:13803];
        var_a = this.code[13803:13835];
        var_a = this.code[13899:13931];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
        require(!(success & (bytes1((arg9 < (0x01 * ((0xb7cf78443ff4a97d75f6a49c7b9fdbc1 ^ (0x02 * (uint256(uint248(var_a))))) - var_a))) & (success & ((arg8 < (0x01 * ((0xb7cf78443ff4a97d75f6a49c7b9fdbc1 ^ (0x02 * (uint256(uint248(var_a))))) - var_a))) & (success)))) & (success))), CustomError_a54f8e27());
        var_a = this.code[13963:13995];
        var_a = this.code[13995:14027];
        var_a = this.code[14027:14059];
        (bool success, bytes memory ret0) = address(0x08).Unresolved_097276ab(var_j, var_k, var_g, var_h, var_i, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
        require(!(var_x.length & (success)), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0xc59e1a82
    /// @custom:signature   Unresolved_c59e1a82(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c59e1a82(uint256 arg0) public view {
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
        require(0 == (storage_map_aa[var_b] > 0x01967b43));
        require(unresolved_53a45e4d > (unresolved_53a45e4d + unresolved_11296335));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x01c0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        require(unresolved_53a45e4d > (unresolved_53a45e4d + unresolved_11296335));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
    }
    
    /// @custom:selector    0xed42a3a0
    /// @custom:signature   Unresolved_ed42a3a0(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ed42a3a0(uint256 arg0) public pure returns (uint256) {
        require(0xed == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xcad2f959387eaac17a67508987f876e0360166dd2f82be8623e6cc144b91a144;
    }
    
    /// @custom:selector    0x9c092b88
    /// @custom:signature   Unresolved_9c092b88(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9c092b88(uint256 arg0) public payable {
        require(0x2b == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        unresolved_2eed5a3f = (uint248(unresolved_2eed5a3f)) | 0x010000000000;
        require(!(bytes1((uint248(unresolved_2eed5a3f) | 0x010000000000) >> 0x30)), CustomError_5274afe7());
        require(msg.sender - 0x3463349140bb9846e737e654bd2fb69f96cd0c45, CustomError_5274afe7());
        require(store_i, CustomError_5274afe7());
        require(unresolved_82b9a863 > (unresolved_82b9a863 + 0x96), CustomError_5274afe7());
        require(!(block.number > (unresolved_82b9a863 + 0x96)), CustomError_5274afe7());
        require(store_i > store_r, CustomError_5274afe7());
        store_r = store_i;
        store_d = uint96(store_d);
        store_i = 0;
        unresolved_82b9a863 = 0;
        require(unresolved_11296335 > (unresolved_11296335 + unresolved_53a45e4d), CustomError_5274afe7());
        unresolved_2eed5a3f = uint248(unresolved_2eed5a3f);
        unresolved_11296335 = 0;
        unresolved_53a45e4d = 0;
        unresolved_82b9a863 = 0;
        require(!(unresolved_11296335 + unresolved_53a45e4d), CustomError_5274afe7());
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_b = address(msg.sender);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).many_msg_babbage(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        require(store_i, CustomError_9cbc1de1());
    }
    
    /// @custom:selector    0x0d391ac4
    /// @custom:signature   Unresolved_0d391ac4() public view returns (uint256)
    function Unresolved_0d391ac4() public view returns (uint256) {
        require(!store_ab);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xdd93d6118760d3f5be4e187d4d9584c02c13363b;
    }
    
    /// @custom:selector    0x82191726
    /// @custom:signature   Unresolved_82191726(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_82191726(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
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
        var_b = this.code[14123:14155];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        if (((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b)) {
            require(((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        }
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[13483:13515];
        var_b = this.code[13515:13547];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < (0xc9733eaf6cefd1c9 + ((0x5e1875381f0aaad44538ff80b3502f41b01fba6d8c4d91118332248ddba73084 ^ (0x02 * var_b)) - 0x291554e0))) & (success & ((arg4 < (0xc9733eaf6cefd1c9 + ((0x5e1875381f0aaad44538ff80b3502f41b01fba6d8c4d91118332248ddba73084 ^ (0x02 * var_b)) - 0x291554e0))) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = 0xa54f8e2700000000000000000000000000000000000000000000000000000000;
        var_b = this.code[13547:13579];
        var_b = this.code[13579:13611];
        var_b = this.code[13611:13643];
        var_b = this.code[13707:13739];
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a), CustomError_7fcdd1f4());
        var_a = var_a + 0x20;
        (bool success, bytes memory ret0) = address(0x08).AaANwg8(var_ao); // staticcall
        require(!(var_a.length == 0x01), CustomError_7fcdd1f4());
        require(!arg2, CustomError_7fcdd1f4());
        require(!arg2, CustomError_7fcdd1f4());
        var_b = var_b;
        require((arg2 >> 0x02) < var_b, CustomError_7fcdd1f4());
        require(!((arg2 >> 0x02) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[14123:14155];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[13483:13515];
        var_b = this.code[13515:13547];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < (0xc9733eaf6cefd1c9 + ((0x5e1875381f0aaad44538ff80b3502f41b01fba6d8c4d91118332248ddba73084 ^ (0x02 * var_b)) - 0x291554e0))) & (success & ((arg4 < (0xc9733eaf6cefd1c9 + ((0x5e1875381f0aaad44538ff80b3502f41b01fba6d8c4d91118332248ddba73084 ^ (0x02 * var_b)) - 0x291554e0))) & (success)))) & (success))), CustomError_a54f8e27());
        if (!arg2) {
            require(!arg2);
            require(!arg2);
        }
    }
    
    /// @custom:selector    0x9adcc467
    /// @custom:signature   Unresolved_9adcc467(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9adcc467(uint256 arg0) public pure returns (uint256) {
        require(0xc4 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x80;
    }
    
    /// @custom:selector    0x1d3e9c47
    /// @custom:signature   Unresolved_1d3e9c47(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1d3e9c47(uint256 arg0) public view returns (uint256) {
        require(0x9c == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (unresolved_2eed5a3f >> 0x20) {
            return 0;
            if (0 == (0x096f39 < unresolved_53a45e4d)) {
                return 0x096f39;
                return unresolved_53a45e4d;
            }
        }
    }
    
    /// @custom:selector    0x61a4b96f
    /// @custom:signature   Unresolved_61a4b96f() public view returns (uint256)
    function Unresolved_61a4b96f() public view returns (uint256) {
        require(!store_ad);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0100;
    }
}