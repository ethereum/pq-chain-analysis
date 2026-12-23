// heimdall 0.9.2 (decompile), runtime code of 0x02e34964ed54f4116ee0d4d72d023043bfbc5059, read at block 26,680,000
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
    bytes32 store_n;
    uint256 public unresolved_ec386d98;
    mapping(bytes32 => bytes32) storage_map_q;
    bytes32 store_z;
    bytes32 store_s;
    bytes32 store_r;
    bytes32 store_ac;
    bytes32 store_d;
    bytes32 store_c;
    bytes32 store_u;
    mapping(bytes32 => bytes32) storage_map_f;
    uint256 public unresolved_9ee06bd2;
    bytes32 store_m;
    bytes32 store_k;
    uint256 public unresolved_433c8371;
    bytes32 store_y;
    bytes32 store_a;
    bool public unresolved_04d3fa94;
    bytes32 store_i;
    uint256 public unresolved_1e4503d6;
    bytes32 store_l;
    bytes32 store_t;
    
    error BondActive();
    
    /// @custom:selector    0xf6d92231
    /// @custom:signature   Unresolved_f6d92231(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f6d92231(uint256 arg0) public pure returns (uint256) {
        require(0xf6 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x02588b3376f6e34a5ea43bef2c1019be8321125315cdba951cf4e7a197dfaa3f;
    }
    
    /// @custom:selector    0x70bd07e1
    /// @custom:signature   Unresolved_70bd07e1(uint64 arg0) public view
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_70bd07e1(uint64 arg0) public view {
        require(!store_c);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(0x0104 > msg.data.length);
        require(0x0144 > msg.data.length);
        require(arg10 - (uint64(arg10)));
        require(!(bytes1(unresolved_04d3fa94 >> 0x30)), CustomError_ded7c80c());
        require(address(store_d) == msg.sender, CustomError_ded7c80c());
        require(!(address(store_d) == msg.sender), CustomError_ded7c80c());
        require(!(uint64(arg10) < block.number), CustomError_7c54da14());
        require((block.number - (uint64(arg10))) > block.number, CustomError_bd929db1());
        require((block.number - (uint64(arg10))) > 0x80, CustomError_bd929db1());
        require(!(uint64(arg10) > unresolved_433c8371), CustomError_2ab5333f());
        require(!(blockhash(uint64(arg10))), CustomError_2ab5333f());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        uint256 var_c = var_c + 0x40;
        uint256 var_a = 0;
        require(0 == (storage_map_f[var_a] > 0x01967c15), CustomError_2ab5333f());
        require(unresolved_1e4503d6 > (unresolved_1e4503d6 + unresolved_ec386d98), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x01c0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        require(unresolved_1e4503d6 > (unresolved_1e4503d6 + unresolved_ec386d98), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        require(store_i, CustomError_ded7c80c());
        require(unresolved_433c8371 > (unresolved_433c8371 + 0x96), CustomError_ded7c80c());
        require(!store_i, CustomError_ded7c80c());
    }
    
    /// @custom:selector    0x52442b53
    /// @custom:signature   Unresolved_52442b53(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_52442b53(uint256 arg0) public payable {
        require(0x2b == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        unresolved_04d3fa94 = (uint248(unresolved_04d3fa94)) | 0x010000000000;
        require(!(bytes1((uint248(unresolved_04d3fa94) | 0x010000000000) >> 0x30)), CustomError_5274afe7());
        require(msg.sender - 0xf579a21c77499e454c83b07202ad73023fc89192, CustomError_5274afe7());
        require(store_i, CustomError_5274afe7());
        require(unresolved_433c8371 > (unresolved_433c8371 + 0x96), CustomError_5274afe7());
        require(!(block.number > (unresolved_433c8371 + 0x96)), CustomError_5274afe7());
        require(store_i > store_j, CustomError_5274afe7());
        store_j = store_i;
        store_d = uint96(store_d);
        store_i = 0;
        unresolved_433c8371 = 0;
        require(unresolved_ec386d98 > (unresolved_ec386d98 + unresolved_1e4503d6), CustomError_5274afe7());
        unresolved_04d3fa94 = uint248(unresolved_04d3fa94);
        unresolved_ec386d98 = 0;
        unresolved_1e4503d6 = 0;
        unresolved_433c8371 = 0;
        require(!(unresolved_ec386d98 + unresolved_1e4503d6), CustomError_5274afe7());
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_b = address(msg.sender);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).many_msg_babbage(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        require(store_i, CustomError_9cbc1de1());
    }
    
    /// @custom:selector    0xec711357
    /// @custom:signature   Unresolved_ec711357() public payable
    function Unresolved_ec711357() public payable {
        require(!store_l);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0xf579a21c77499e454c83b07202ad73023fc89192, CustomError_618bbdd5());
        unresolved_04d3fa94 = 0x010000000000 | (uint248(unresolved_04d3fa94));
    }
    
    /// @custom:selector    0x100f52f8
    /// @custom:signature   Unresolved_100f52f8(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_100f52f8(uint256 arg0) public pure returns (uint256) {
        require(0x52 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48;
    }
    
    /// @custom:selector    0x4d720501
    /// @custom:signature   Unresolved_4d720501(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4d720501(uint256 arg0) public pure returns (uint256) {
        require(0x05 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x1c213392
    /// @custom:signature   Unresolved_1c213392(uint256 arg0) public view returns (uint64)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1c213392(uint256 arg0) public view returns (uint64) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        require(0 == (storage_map_f[var_a] > 0x01967c15));
        return uint64(storage_map_f[var_a]);
        return 0x01967c15;
    }
    
    /// @custom:selector    0x02bd90b4
    /// @custom:signature   Unresolved_02bd90b4(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_02bd90b4(uint256 arg0, uint256 arg1) public payable {
        require(!store_m);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_85871744());
        require(store_i, CustomError_85871744());
        require(store_i, CustomError_85871744());
        require(unresolved_433c8371 > (unresolved_433c8371 + 0x96), CustomError_85871744());
        require(!(!block.number > (unresolved_433c8371 + 0x96)), CustomError_85871744());
        require(store_i, CustomError_85871744());
        require(unresolved_433c8371 > (unresolved_433c8371 + 0x96), CustomError_85871744());
        require(!(block.number > (unresolved_433c8371 + 0x96)), CustomError_85871744());
        require(store_i > store_j, CustomError_85871744());
        store_j = store_i;
        store_d = uint96(store_d);
        store_i = 0;
        unresolved_433c8371 = 0;
        require(!(bytes1(unresolved_04d3fa94 >> 0x30)), CustomError_85871744());
        require(bytes1(unresolved_04d3fa94 >> 0x28), CustomError_85871744());
        require(store_i, CustomError_85871744());
        require(unresolved_433c8371 > (unresolved_433c8371 + 0x96), CustomError_85871744());
        require(!(block.number > (unresolved_433c8371 + 0x96)), CustomError_85871744());
        require(arg0, CustomError_85871744());
        require(bytes1(unresolved_04d3fa94 >> 0x20), CustomError_85871744());
        require(bytes1(unresolved_04d3fa94 >> 0x20), CustomError_c6a6aaef());
        require(arg0 > 0, CustomError_c6a6aaef());
        if (((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h)) {
            require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h), CustomError_253ef1d2());
        }
        require(store_i, CustomError_253ef1d2());
        require(store_i, CustomError_9cbc1de1());
        if (!store_i) {
        }
    }
    
    /// @custom:selector    0xca2d8253
    /// @custom:signature   Unresolved_ca2d8253(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ca2d8253(uint256 arg0) public payable {
        require(!store_n);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_5adf6387());
        require(msg.sender - 0xf579a21c77499e454c83b07202ad73023fc89192, CustomError_5adf6387());
        require(bytes1(unresolved_04d3fa94 >> 0x30), CustomError_5adf6387());
        require(!arg0, CustomError_5274afe7());
        require(0x07d829 > arg0, CustomError_5274afe7());
        unresolved_1e4503d6 = arg0;
        unresolved_9ee06bd2 = arg0;
        unresolved_ec386d98 = 0x17d78400;
        unresolved_04d3fa94 = uint248(unresolved_04d3fa94);
        require(arg0 > (arg0 + 0x17d78400), CustomError_5274afe7());
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_b = msg.sender;
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_23b872dd(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        unresolved_04d3fa94 = 0x01000000000000 | (uint248(unresolved_04d3fa94));
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        unresolved_04d3fa94 = 0x01000000000000 | (uint248(unresolved_04d3fa94));
    }
    
    /// @custom:selector    0x4e12c47c
    /// @custom:signature   Unresolved_4e12c47c(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4e12c47c(uint256 arg0) public pure returns (uint256) {
        require(0xc4 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x80;
    }
    
    /// @custom:selector    0x1b623dcf
    /// @custom:signature   Unresolved_1b623dcf() public view returns (uint256)
    function Unresolved_1b623dcf() public view returns (uint256) {
        require(!store_p);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x17d78400;
    }
    
    /// @custom:selector    0x8277dc70
    /// @custom:signature   Unresolved_8277dc70(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8277dc70(uint256 arg0) public pure returns (uint256) {
        require(0xdc == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x01967c15;
    }
    
    /// @custom:selector    0xdb0617ca
    /// @custom:signature   Unresolved_db0617ca(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_db0617ca(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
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
        var_b = var_b;
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        if (((var_a.length * var_a.length) % var_b) - ((((0x03140d4002a82aa481940808196020c2a4b044a15940a9a220268098042038c4 | (0xf56baa6185730ebf362d073649d56afd + (0x28109840ceb8820e012e189913a04a4240291b62bc68e0424fb62450c044818b - var_b))) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * ((0x03140d4002a82aa481940808196020c2a4b044a15940a9a220268098042038c4 | (0xf56baa6185730ebf362d073649d56afd + (0x28109840ceb8820e012e189913a04a4240291b62bc68e0424fb62450c044818b - var_b))) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - (((0xc69b7457 + (0xec1d + (var_b ^ 0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf0f8c1d6e2b))) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - (((0xc69b7457 + (0xec1d + (var_b ^ 0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf0f8c1d6e2b))) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b)) {
            require(((var_a.length * var_a.length) % var_b) - ((((0x03140d4002a82aa481940808196020c2a4b044a15940a9a220268098042038c4 | (0xf56baa6185730ebf362d073649d56afd + (0x28109840ceb8820e012e189913a04a4240291b62bc68e0424fb62450c044818b - var_b))) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * ((0x03140d4002a82aa481940808196020c2a4b044a15940a9a220268098042038c4 | (0xf56baa6185730ebf362d073649d56afd + (0x28109840ceb8820e012e189913a04a4240291b62bc68e0424fb62450c044818b - var_b))) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - (((0xc69b7457 + (0xec1d + (var_b ^ 0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf0f8c1d6e2b))) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - (((0xc69b7457 + (0xec1d + (var_b ^ 0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf0f8c1d6e2b))) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        }
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[13340:13372];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = 0xa54f8e2700000000000000000000000000000000000000000000000000000000;
        var_b = this.code[13372:13404];
        var_b = this.code[13404:13436];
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
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[13340:13372];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        if (!arg2) {
            require(!arg2);
            require(!arg2);
        }
    }
    
    /// @custom:selector    0x810e13f2
    /// @custom:signature   Unresolved_810e13f2(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_810e13f2(uint256 arg0) public pure returns (uint256) {
        require(0x81 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x07d829;
    }
    
    /// @custom:selector    0x2217f278
    /// @custom:signature   Unresolved_2217f278(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2217f278(uint256 arg0) public pure returns (uint256) {
        require(0xf2 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x4e8f3ac1
    /// @custom:signature   Unresolved_4e8f3ac1(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4e8f3ac1(uint256 arg0) public pure returns (uint256) {
        require(0x4e == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x2f17059cd88ddaa81e49c36c70b037ca402b6f28d8939fdaf63199f5e9b6ffaf;
    }
    
    /// @custom:selector    0xcbc132ab
    /// @custom:signature   Unresolved_cbc132ab(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cbc132ab(uint256 arg0) public view returns (bool) {
        require(0xcb == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (store_i) {
            if (unresolved_433c8371 > (unresolved_433c8371 + 0x96)) {
                return !(block.number > (unresolved_433c8371 + 0x96));
                return store_i;
            }
        }
    }
    
    /// @custom:selector    0xc505755d
    /// @custom:signature   Unresolved_c505755d(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c505755d(uint256 arg0) public view {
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
        require(0 == (storage_map_q[var_b] > 0x01967c15));
        require(unresolved_1e4503d6 > (unresolved_1e4503d6 + unresolved_ec386d98));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x01c0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        require(unresolved_1e4503d6 > (unresolved_1e4503d6 + unresolved_ec386d98));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
    }
    
    /// @custom:selector    0x1f4c9c7b
    /// @custom:signature   Unresolved_1f4c9c7b(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1f4c9c7b(uint256 arg0) public view returns (uint256) {
        require(0x9c == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (unresolved_04d3fa94 >> 0x20) {
            return 0;
            if (0 == (0x07d829 < unresolved_1e4503d6)) {
                return 0x07d829;
                return unresolved_1e4503d6;
            }
        }
    }
    
    /// @custom:selector    0x4913aeb4
    /// @custom:signature   Unresolved_4913aeb4() public view returns (uint256)
    function Unresolved_4913aeb4() public view returns (uint256) {
        require(!store_t);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xf579a21c77499e454c83b07202ad73023fc89192;
    }
    
    /// @custom:selector    0x668e60b0
    /// @custom:signature   Unresolved_668e60b0() public view returns (uint256)
    function Unresolved_668e60b0() public view returns (uint256) {
        require(!store_u);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x43635a185ca25a581ca8a3610e089261644641f0ebbe06f79f9bdcda0a615495;
    }
    
    /// @custom:selector    0x9744c0a2
    /// @custom:signature   Unresolved_9744c0a2(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9744c0a2(uint256 arg0) public view returns (uint32) {
        require(0x97 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return uint32(unresolved_04d3fa94);
    }
    
    /// @custom:selector    0x47d6ab5d
    /// @custom:signature   Unresolved_47d6ab5d(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_47d6ab5d(uint256 arg0) public pure returns (uint256) {
        require(0xab == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0xb549d6f2
    /// @custom:signature   Unresolved_b549d6f2() public view returns (uint256)
    function Unresolved_b549d6f2() public view returns (uint256) {
        require(!store_v);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x2dc30c3240c35175c5a080debb84791e5b9237db;
    }
    
    /// @custom:selector    0xed152880
    /// @custom:signature   Unresolved_ed152880(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ed152880(uint256 arg0) public pure returns (uint256) {
        require(0xed == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x3abb3bc43b32da5c262687fe24bf09671d3af7fe88bbb3645d2fd2beeb7a8ed8;
    }
    
    /// @custom:selector    0x5f7ef1e6
    /// @custom:signature   Unresolved_5f7ef1e6(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_5f7ef1e6(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0x5f == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140, CustomError_a54f8e27());
        require(0x0104 > msg.data.length, CustomError_a54f8e27());
        require(0x0144 > msg.data.length, CustomError_a54f8e27());
        var_b = this.code[13436:13468];
        var_b = this.code[13500:13532];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
        require(!(success & (bytes1((arg9 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg8 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = this.code[13532:13564];
        var_b = this.code[13564:13596];
        var_b = this.code[13628:13660];
        var_b = this.code[13692:13724];
        var_b = this.code[13724:13756];
        var_b = this.code[13756:13788];
        (bool success, bytes memory ret0) = address(0x08).Unresolved_097276ab(var_j, var_k, var_g, var_h, var_i, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
        require(!(var_x.length & (success)), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x13977873
    /// @custom:signature   Unresolved_13977873() public payable
    function Unresolved_13977873() public payable {
        require(!store_z);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0xf579a21c77499e454c83b07202ad73023fc89192, CustomError_618bbdd5());
        unresolved_04d3fa94 = uint248(unresolved_04d3fa94);
    }
    
    /// @custom:selector    0x204b4e39
    /// @custom:signature   Unresolved_204b4e39() public view returns (uint256)
    function Unresolved_204b4e39() public view returns (uint256) {
        require(!store_aa);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4b;
    }
    
    /// @custom:selector    0xf43974da
    /// @custom:signature   Unresolved_f43974da(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_f43974da(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(!store_ab);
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
        require(((var_a.length * var_a.length) % var_b) - (((((var_b + 0x2b149d40ceb8aaae81be18991be06ac306311bb1cba9e97e2f5f48a3e10b79b5) - 0x4302cd86) + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) * (((var_b + 0x2b149d40ceb8aaae81be18991be06ac306311bb1cba9e97e2f5f48a3e10b79b5) - 0x4302cd86) + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        var_b = var_b;
        require(0 == (((var_b - (var_a.length % var_b)) % var_b) == arg1), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x33187cfc
    /// @custom:signature   Unresolved_33187cfc(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_33187cfc(uint256 arg0) public view returns (uint256) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_i;
    }
    
    /// @custom:selector    0xa2f7ae6d
    /// @custom:signature   Unresolved_a2f7ae6d() public view returns (uint256)
    function Unresolved_a2f7ae6d() public view returns (uint256) {
        require(!store_ac);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0100;
    }
    
    /// @custom:selector    0x6b04be77
    /// @custom:signature   Unresolved_6b04be77() public view returns (uint256)
    function Unresolved_6b04be77() public view returns (uint256) {
        require(!store_ad);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x96;
    }
    
    /// @custom:selector    0x1af99884
    /// @custom:signature   Unresolved_1af99884(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1af99884(uint256 arg0) public view returns (address) {
        require(0x1a == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_d);
    }
}