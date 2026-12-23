// heimdall 0.9.2 (decompile), runtime code of 0xe8e53328d9e62ddcca42e8ff0d9df206e5976c78, read at block 26,680,000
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
    bytes32 store_aa;
    bytes32 store_p;
    bytes32 store_ad;
    bytes32 store_v;
    bytes32 store_x;
    bytes32 store_j;
    mapping(bytes32 => bytes32) storage_map_e;
    bytes32 store_n;
    bytes32 store_h;
    bytes32 store_s;
    bytes32 store_z;
    bytes32 store_ae;
    mapping(bytes32 => bytes32) storage_map_d;
    bytes32 store_r;
    bytes32 store_ac;
    bool public unresolved_598231ef;
    bytes32 store_u;
    uint256 public unresolved_e390d82d;
    bytes32 store_o;
    uint256 public unresolved_7ad46ab6;
    bytes32 store_k;
    bytes32 store_a;
    bytes32 store_y;
    bytes32 store_b;
    bytes32 store_l;
    bytes32 store_i;
    uint256 public unresolved_7ff1791e;
    bytes32 store_q;
    uint256 public unresolved_50166237;
    
    error BondActive();
    
    /// @custom:selector    0x5cd9b721
    /// @custom:signature   Unresolved_5cd9b721() public view returns (uint256)
    function Unresolved_5cd9b721() public view returns (uint256) {
        require(!store_a);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x669e426999d22062614a48ee41708be44b2b37ff;
    }
    
    /// @custom:selector    0x7c82c2dd
    /// @custom:signature   Unresolved_7c82c2dd() public payable
    function Unresolved_7c82c2dd() public payable {
        require(!store_b);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x3463349140bb9846e737e654bd2fb69f96cd0c45, CustomError_618bbdd5());
        unresolved_598231ef = 0x010000000000 | (uint248(unresolved_598231ef));
    }
    
    /// @custom:selector    0x97e54a68
    /// @custom:signature   Unresolved_97e54a68(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_97e54a68(uint256 arg0) public view returns (uint32) {
        require(0x97 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return uint32(unresolved_598231ef);
    }
    
    /// @custom:selector    0x15e13393
    /// @custom:signature   Unresolved_15e13393(uint256 arg0) public view returns (uint64)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_15e13393(uint256 arg0) public view returns (uint64) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        require(0 == (storage_map_d[var_a] > 0x01969629));
        return uint64(storage_map_d[var_a]);
        return 0x01969629;
    }
    
    /// @custom:selector    0xc5a26b7b
    /// @custom:signature   Unresolved_c5a26b7b(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c5a26b7b(uint256 arg0) public view {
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
        require(0 == (storage_map_e[var_b] > 0x01969629));
        require(unresolved_e390d82d > (unresolved_e390d82d + unresolved_7ff1791e));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x01c0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        require(unresolved_e390d82d > (unresolved_e390d82d + unresolved_7ff1791e));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
    }
    
    /// @custom:selector    0xdf7bdc68
    /// @custom:signature   Unresolved_df7bdc68(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_df7bdc68(uint256 arg0) public pure returns (uint256) {
        require(0xdc == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x01969629;
    }
    
    /// @custom:selector    0xfadfab60
    /// @custom:signature   Unresolved_fadfab60(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_fadfab60(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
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
        var_b = this.code[14323:14355];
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
        var_b = this.code[14195:14227];
        var_b = this.code[14323:14355];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        require(((var_a.length * var_a.length) % var_b) - ((((0x8877141f ^ (var_b + (0xf462d42cea5b3a44e8aab7fb8e96ee1b4b9a2a9446d4cec4e9c8a0f7b4410b4a - var_b))) + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) * ((0x8877141f ^ (var_b + (0xf462d42cea5b3a44e8aab7fb8e96ee1b4b9a2a9446d4cec4e9c8a0f7b4410b4a - var_b))) + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        var_b = var_b;
        require(0 == (((var_b - (var_a.length % var_b)) % var_b) == arg1), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x16ce7cfb
    /// @custom:signature   Unresolved_16ce7cfb(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_16ce7cfb(uint256 arg0) public payable {
        require(!store_l);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_5adf6387());
        require(msg.sender - 0x3463349140bb9846e737e654bd2fb69f96cd0c45, CustomError_5adf6387());
        require(bytes1(unresolved_598231ef >> 0x30), CustomError_5adf6387());
        require(!arg0, CustomError_5274afe7());
        require(0x0a149d > arg0, CustomError_5274afe7());
        unresolved_e390d82d = arg0;
        unresolved_7ad46ab6 = arg0;
        unresolved_7ff1791e = 0x017d7840;
        unresolved_598231ef = uint248(unresolved_598231ef);
        require(arg0 > (arg0 + 0x017d7840), CustomError_5274afe7());
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_b = msg.sender;
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_23b872dd(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        unresolved_598231ef = 0x01000000000000 | (uint248(unresolved_598231ef));
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        unresolved_598231ef = 0x01000000000000 | (uint248(unresolved_598231ef));
    }
    
    /// @custom:selector    0x815bd086
    /// @custom:signature   Unresolved_815bd086(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_815bd086(uint256 arg0) public pure returns (uint256) {
        require(0x81 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0a149d;
    }
    
    /// @custom:selector    0x3895faed
    /// @custom:signature   Unresolved_3895faed() public payable
    function Unresolved_3895faed() public payable {
        require(!store_o);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x3463349140bb9846e737e654bd2fb69f96cd0c45, CustomError_618bbdd5());
        unresolved_598231ef = uint248(unresolved_598231ef);
    }
    
    /// @custom:selector    0x4003ab0c
    /// @custom:signature   Unresolved_4003ab0c(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4003ab0c(uint256 arg0) public pure returns (uint256) {
        require(0xab == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x5091b04a
    /// @custom:signature   Unresolved_5091b04a() public view returns (uint256)
    function Unresolved_5091b04a() public view returns (uint256) {
        require(!store_p);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x96;
    }
    
    /// @custom:selector    0xadfadfce
    /// @custom:signature   Unresolved_adfadfce() public view returns (uint256)
    function Unresolved_adfadfce() public view returns (uint256) {
        require(!store_q);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x017d7840;
    }
    
    /// @custom:selector    0x4933ccbc
    /// @custom:signature   Unresolved_4933ccbc() public view returns (uint256)
    function Unresolved_4933ccbc() public view returns (uint256) {
        require(!store_r);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4b;
    }
    
    /// @custom:selector    0x5cf8eb1d
    /// @custom:signature   Unresolved_5cf8eb1d(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_5cf8eb1d(uint256 arg0, uint256 arg1) public payable {
        require(!store_s);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_24793289());
        require(store_h, CustomError_24793289());
        require(store_h, CustomError_24793289());
        require(unresolved_50166237 > (unresolved_50166237 + 0x96), CustomError_24793289());
        require(!(!block.number > (unresolved_50166237 + 0x96)), CustomError_24793289());
        require(store_h, CustomError_24793289());
        require(unresolved_50166237 > (unresolved_50166237 + 0x96), CustomError_24793289());
        require(!(block.number > (unresolved_50166237 + 0x96)), CustomError_24793289());
        require(store_h > store_u, CustomError_24793289());
        store_v = store_h;
        store_i = uint96(store_i);
        store_h = 0;
        unresolved_50166237 = 0;
        require(!(bytes1(unresolved_598231ef >> 0x30)), CustomError_24793289());
        require(bytes1(unresolved_598231ef >> 0x28), CustomError_24793289());
        require(store_h, CustomError_85871744());
        require(unresolved_50166237 > (unresolved_50166237 + 0x96), CustomError_85871744());
        require(!(block.number > (unresolved_50166237 + 0x96)), CustomError_85871744());
        require(arg0, CustomError_85871744());
        require(bytes1(unresolved_598231ef >> 0x20), CustomError_85871744());
        require(bytes1(unresolved_598231ef >> 0x20), CustomError_c6a6aaef());
        require(arg0 > 0, CustomError_c6a6aaef());
        if (((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h)) {
            require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h), CustomError_253ef1d2());
        }
        require(store_h, CustomError_253ef1d2());
        require(store_h, CustomError_9cbc1de1());
        if (!store_h) {
        }
    }
    
    /// @custom:selector    0xcb194b2e
    /// @custom:signature   Unresolved_cb194b2e(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cb194b2e(uint256 arg0) public view returns (bool) {
        require(0xcb == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (store_h) {
            if (unresolved_50166237 > (unresolved_50166237 + 0x96)) {
                return !(block.number > (unresolved_50166237 + 0x96));
                return store_h;
            }
        }
    }
    
    /// @custom:selector    0xe27a834b
    /// @custom:signature   Unresolved_e27a834b() public view returns (uint256)
    function Unresolved_e27a834b() public view returns (uint256) {
        require(!store_w);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0100;
    }
    
    /// @custom:selector    0xf610009f
    /// @custom:signature   Unresolved_f610009f(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f610009f(uint256 arg0) public pure returns (uint256) {
        require(0xf6 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x651954a0d46b5b6b3f0aa2fc64f78691efd046697b081c29ee6d1a9002ffa1c4;
    }
    
    /// @custom:selector    0xb97052ed
    /// @custom:signature   Unresolved_b97052ed(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b97052ed(uint256 arg0) public pure returns (uint256) {
        require(0x52 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48;
    }
    
    /// @custom:selector    0x0ac42638
    /// @custom:signature   Unresolved_0ac42638() public view returns (uint256)
    function Unresolved_0ac42638() public view returns (uint256) {
        require(!store_x);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xe83bed7ffff8b95969d10bf93da2b8171f3179ce2d0b223c7885087ae03ce734;
    }
    
    /// @custom:selector    0x90fb9e0b
    /// @custom:signature   Unresolved_90fb9e0b(uint64 arg0) public view
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_90fb9e0b(uint64 arg0) public view {
        require(!store_y);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(0x0104 > msg.data.length);
        require(0x0144 > msg.data.length);
        require(arg10 - (uint64(arg10)));
        require(!(bytes1(unresolved_598231ef >> 0x30)), CustomError_ded7c80c());
        require(address(store_i) == msg.sender, CustomError_ded7c80c());
        require(!(address(store_i) == msg.sender), CustomError_ded7c80c());
        require(!(uint64(arg10) < block.number), CustomError_7c54da14());
        require((block.number - (uint64(arg10))) > block.number, CustomError_bd929db1());
        require((block.number - (uint64(arg10))) > 0x80, CustomError_bd929db1());
        require(!(uint64(arg10) > unresolved_50166237), CustomError_2ab5333f());
        require(!(blockhash(uint64(arg10))), CustomError_2ab5333f());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        uint256 var_c = var_c + 0x40;
        uint256 var_a = 0;
        require(0 == (storage_map_d[var_a] > 0x01969629), CustomError_2ab5333f());
        require(unresolved_e390d82d > (unresolved_e390d82d + unresolved_7ff1791e), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x01c0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        require(unresolved_e390d82d > (unresolved_e390d82d + unresolved_7ff1791e), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        require(store_h, CustomError_ded7c80c());
        require(unresolved_50166237 > (unresolved_50166237 + 0x96), CustomError_ded7c80c());
        require(!store_h, CustomError_ded7c80c());
    }
    
    /// @custom:selector    0x453d2bf2
    /// @custom:signature   Unresolved_453d2bf2(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_453d2bf2(uint256 arg0) public payable {
        require(0x2b == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        unresolved_598231ef = (uint248(unresolved_598231ef)) | 0x010000000000;
        require(!(bytes1((uint248(unresolved_598231ef) | 0x010000000000) >> 0x30)), CustomError_5274afe7());
        require(msg.sender - 0x3463349140bb9846e737e654bd2fb69f96cd0c45, CustomError_5274afe7());
        require(store_h, CustomError_5274afe7());
        require(unresolved_50166237 > (unresolved_50166237 + 0x96), CustomError_5274afe7());
        require(!(block.number > (unresolved_50166237 + 0x96)), CustomError_5274afe7());
        require(store_h > store_u, CustomError_5274afe7());
        store_v = store_h;
        store_i = uint96(store_i);
        store_h = 0;
        unresolved_50166237 = 0;
        require(unresolved_7ff1791e > (unresolved_7ff1791e + unresolved_e390d82d), CustomError_5274afe7());
        unresolved_598231ef = uint248(unresolved_598231ef);
        unresolved_7ff1791e = 0;
        unresolved_e390d82d = 0;
        unresolved_50166237 = 0;
        require(!(unresolved_7ff1791e + unresolved_e390d82d), CustomError_5274afe7());
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_b = address(msg.sender);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).many_msg_babbage(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        require(store_h, CustomError_9cbc1de1());
    }
    
    /// @custom:selector    0x6df71719
    /// @custom:signature   Unresolved_6df71719(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_6df71719(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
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
        var_b = this.code[14323:14355];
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
        var_b = var_b;
        var_b = this.code[14323:14355];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        if (((var_a.length * var_a.length) % var_b) - ((((0x2763 ^ (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a14b74 - var_b)) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * ((0x2763 ^ (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a14b74 - var_b)) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((((0x03 * (0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052ba8751 - var_b)) / 0x03) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((((0x03 * (0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052ba8751 - var_b)) / 0x03) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b)) {
            require(((var_a.length * var_a.length) % var_b) - ((((0x2763 ^ (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a14b74 - var_b)) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * ((0x2763 ^ (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a14b74 - var_b)) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((((0x03 * (0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052ba8751 - var_b)) / 0x03) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((((0x03 * (0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052ba8751 - var_b)) / 0x03) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        }
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[13779:13811];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < (0x6d3436c4480f18d19717ff8f4a971430 + (0x2a298f49a9e5e0d6 ^ (0x30204a12803120013050002080810814aaae3004208014980040410d0c890b03 | (0xb73e4d7c + (var_b - 0x86216094)))))) & (success & ((arg4 < (0x6d3436c4480f18d19717ff8f4a971430 + (0x2a298f49a9e5e0d6 ^ (0x30204a12803120013050002080810814aaae3004208014980040410d0c890b03 | (0xb73e4d7c + (var_b - 0x86216094)))))) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = 0xa54f8e2700000000000000000000000000000000000000000000000000000000;
        var_b = this.code[13811:13843];
        var_b = this.code[13843:13875];
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a), CustomError_7fcdd1f4());
        var_a = var_a + 0x20;
        (bool success, bytes memory ret0) = address(0x08).AaANwg8(var_ao); // staticcall
        require(!(var_a.length == 0x01), CustomError_7fcdd1f4());
        require(!arg2, CustomError_7fcdd1f4());
        require(!arg2, CustomError_7fcdd1f4());
        var_b = var_b;
        require((arg2 >> 0x02) < var_b, CustomError_7fcdd1f4());
        require(!((arg2 >> 0x02) < var_b), CustomError_7fcdd1f4());
        var_b = var_b;
        var_b = this.code[14323:14355];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[13779:13811];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < (0x6d3436c4480f18d19717ff8f4a971430 + (0x2a298f49a9e5e0d6 ^ (0x30204a12803120013050002080810814aaae3004208014980040410d0c890b03 | (0xb73e4d7c + (var_b - 0x86216094)))))) & (success & ((arg4 < (0x6d3436c4480f18d19717ff8f4a971430 + (0x2a298f49a9e5e0d6 ^ (0x30204a12803120013050002080810814aaae3004208014980040410d0c890b03 | (0xb73e4d7c + (var_b - 0x86216094)))))) & (success)))) & (success))), CustomError_a54f8e27());
        if (!arg2) {
            require(!arg2);
            require(!arg2);
        }
    }
    
    /// @custom:selector    0xea810548
    /// @custom:signature   Unresolved_ea810548(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ea810548(uint256 arg0) public pure returns (uint256) {
        require(0x05 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x1a559b66
    /// @custom:signature   Unresolved_1a559b66(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1a559b66(uint256 arg0) public view returns (address) {
        require(0x1a == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_i);
    }
    
    /// @custom:selector    0x3305ef6b
    /// @custom:signature   Unresolved_3305ef6b(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3305ef6b(uint256 arg0) public view returns (uint256) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_h;
    }
    
    /// @custom:selector    0x4e024419
    /// @custom:signature   Unresolved_4e024419(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4e024419(uint256 arg0) public pure returns (uint256) {
        require(0x4e == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x561551c2e25c982f7b4cd45d7982269f1a8b0ec5455fe1150a513a2f4cb6b130;
    }
    
    /// @custom:selector    0xf1e69cd5
    /// @custom:signature   Unresolved_f1e69cd5(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f1e69cd5(uint256 arg0) public view returns (uint256) {
        require(0x9c == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (unresolved_598231ef >> 0x20) {
            return 0;
            if (0 == (0x0a149d < unresolved_e390d82d)) {
                return 0x0a149d;
                return unresolved_e390d82d;
            }
        }
    }
    
    /// @custom:selector    0xee8dc48e
    /// @custom:signature   Unresolved_ee8dc48e(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ee8dc48e(uint256 arg0) public pure returns (uint256) {
        require(0xc4 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x80;
    }
    
    /// @custom:selector    0x5fc68a27
    /// @custom:signature   Unresolved_5fc68a27(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_5fc68a27(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0x5f == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140, CustomError_a54f8e27());
        require(0x0104 > msg.data.length, CustomError_a54f8e27());
        require(0x0144 > msg.data.length, CustomError_a54f8e27());
        var_b = this.code[13875:13907];
        var_b = this.code[13907:13939];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
        require(!(success & (bytes1((arg9 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg8 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = this.code[13939:13971];
        var_b = this.code[13971:14003];
        var_b = this.code[14035:14067];
        var_b = this.code[14099:14131];
        (bool success, bytes memory ret0) = address(0x08).Unresolved_097276ab(var_j, var_k, var_g, var_h, var_i, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
        require(!(var_x.length & (success)), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0xedc7495b
    /// @custom:signature   Unresolved_edc7495b(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_edc7495b(uint256 arg0) public pure returns (uint256) {
        require(0xed == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x96adce557387d18cb67309d75f726b5fa4a1f27d99bbd80dfa17cb0361ed0684;
    }
    
    /// @custom:selector    0x92d40e0e
    /// @custom:signature   Unresolved_92d40e0e() public view returns (uint256)
    function Unresolved_92d40e0e() public view returns (uint256) {
        require(!store_ab);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x3463349140bb9846e737e654bd2fb69f96cd0c45;
    }
    
    /// @custom:selector    0x7c9ef2a4
    /// @custom:signature   Unresolved_7c9ef2a4(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7c9ef2a4(uint256 arg0) public pure returns (uint256) {
        require(0xf2 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
}