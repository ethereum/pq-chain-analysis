// heimdall 0.9.2 (decompile), runtime code of 0xb07b9f1fea7b9c4d9378967ae5f985af6ed3a668, read at block 26,680,000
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
    uint256 public unresolved_0df7bdc8;
    bytes32 store_ab;
    bytes32 store_aa;
    bytes32 store_p;
    bytes32 store_ad;
    bytes32 store_v;
    bytes32 store_x;
    bytes32 store_j;
    bytes32 store_n;
    uint256 public unresolved_b9ed062f;
    bytes32 store_s;
    bytes32 store_z;
    bytes32 store_r;
    bytes32 store_ac;
    bytes32 store_d;
    bytes32 store_c;
    mapping(bytes32 => bytes32) storage_map_f;
    bytes32 store_o;
    bytes32 store_m;
    bytes32 store_k;
    bytes32 store_a;
    bytes32 store_y;
    uint256 public unresolved_80ffac6b;
    uint256 public unresolved_91334657;
    bytes32 store_i;
    bytes32 store_g;
    bool public unresolved_25e99350;
    bytes32 store_q;
    bytes32 store_t;
    
    error ETHTransferFailed();
    
    /// @custom:selector    0x4e217d15
    /// @custom:signature   Unresolved_4e217d15(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4e217d15(uint256 arg0) public pure returns (uint256) {
        require(0x4e == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x62127879649b915d5889a499cc9d5f47ae936ce8fec4e81638315d0d07893a9f;
    }
    
    /// @custom:selector    0x27c06734
    /// @custom:signature   Unresolved_27c06734() public view returns (uint256)
    function Unresolved_27c06734() public view returns (uint256) {
        require(!store_c);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x1bfcffcf8a6000;
    }
    
    /// @custom:selector    0xe07533c6
    /// @custom:signature   Unresolved_e07533c6(uint256 arg0) public view returns (uint64)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e07533c6(uint256 arg0) public view returns (uint64) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        require(0 == (storage_map_f[var_a] > 0x0196987b));
        return uint64(storage_map_f[var_a]);
        return 0x0196987b;
    }
    
    /// @custom:selector    0x4753767e
    /// @custom:signature   Unresolved_4753767e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_4753767e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(!store_i);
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
        require(((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        var_b = var_b;
        require(0 == (((var_b - (var_a.length % var_b)) % var_b) == arg1), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x52035384
    /// @custom:signature   Unresolved_52035384() public view returns (uint256)
    function Unresolved_52035384() public view returns (uint256) {
        require(!store_j);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xc31de48c79d9a00bb9f93100f1db9c9db6c1e37f;
    }
    
    /// @custom:selector    0x97683b14
    /// @custom:signature   Unresolved_97683b14(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_97683b14(uint256 arg0) public view returns (uint32) {
        require(0x97 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return uint32(unresolved_25e99350);
    }
    
    /// @custom:selector    0xddea2bf6
    /// @custom:signature   Unresolved_ddea2bf6(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ddea2bf6(uint256 arg0) public payable {
        require(0x2b == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        unresolved_25e99350 = (uint248(unresolved_25e99350)) | 0x010000000000;
        require(!(bytes1((uint248(unresolved_25e99350) | 0x010000000000) >> 0x30)), CustomError_b12d13eb());
        require(msg.sender - 0xc31de48c79d9a00bb9f93100f1db9c9db6c1e37f, CustomError_b12d13eb());
        require(store_m, CustomError_b12d13eb());
        require(unresolved_b9ed062f > (unresolved_b9ed062f + 0x96), CustomError_b12d13eb());
        require(!(block.number > (unresolved_b9ed062f + 0x96)), CustomError_b12d13eb());
        require(store_m > store_n, CustomError_b12d13eb());
        store_n = store_m;
        store_o = uint96(store_o);
        store_m = 0;
        unresolved_b9ed062f = 0;
        require(unresolved_91334657 > (unresolved_91334657 + unresolved_80ffac6b), CustomError_b12d13eb());
        unresolved_25e99350 = uint248(unresolved_25e99350);
        unresolved_91334657 = 0;
        unresolved_80ffac6b = 0;
        unresolved_b9ed062f = 0;
        require(!(unresolved_91334657 + unresolved_80ffac6b), CustomError_b12d13eb());
        (bool success, bytes memory ret0) = address(msg.sender).transfer(unresolved_91334657 + unresolved_80ffac6b);
        require(!ret0.length, CustomError_b12d13eb());
        require(ret0.length > 0xffffffffffffffff, CustomError_53cd7f79());
        require(((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_d), CustomError_53cd7f79());
        require(store_m, CustomError_9cbc1de1());
    }
    
    /// @custom:selector    0x81cfdb46
    /// @custom:signature   Unresolved_81cfdb46(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_81cfdb46(uint256 arg0) public pure returns (uint256) {
        require(0x81 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0118fab6da203d;
    }
    
    /// @custom:selector    0xdfa1e4ea
    /// @custom:signature   Unresolved_dfa1e4ea() public view returns (uint256)
    function Unresolved_dfa1e4ea() public view returns (uint256) {
        require(!store_q);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xdc2667e5abf667e05462cf89b9ddeb41784362ebdd92125e3ac564bb88498664;
    }
    
    /// @custom:selector    0xf688a762
    /// @custom:signature   Unresolved_f688a762(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f688a762(uint256 arg0) public pure returns (uint256) {
        require(0xf6 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xda46a8586334f07ba918a6aee00430fa3767f1ecfc90b7600f0528c8fc1f1640;
    }
    
    /// @custom:selector    0xda91dc74
    /// @custom:signature   Unresolved_da91dc74(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_da91dc74(uint256 arg0) public pure returns (uint256) {
        require(0xdc == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0196987b;
    }
    
    /// @custom:selector    0xcd6b96d4
    /// @custom:signature   Unresolved_cd6b96d4() public payable
    function Unresolved_cd6b96d4() public payable {
        require(!store_r);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0xc31de48c79d9a00bb9f93100f1db9c9db6c1e37f, CustomError_618bbdd5());
        unresolved_25e99350 = 0x010000000000 | (uint248(unresolved_25e99350));
    }
    
    /// @custom:selector    0x33eefb2a
    /// @custom:signature   Unresolved_33eefb2a(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_33eefb2a(uint256 arg0) public view returns (uint256) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_m;
    }
    
    /// @custom:selector    0x6badc439
    /// @custom:signature   Unresolved_6badc439(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6badc439(uint256 arg0) public pure returns (uint256) {
        require(0xc4 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x80;
    }
    
    /// @custom:selector    0x4abb8851
    /// @custom:signature   Unresolved_4abb8851(uint64 arg0) public view
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_4abb8851(uint64 arg0) public view {
        require(!store_s);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(0x0104 > msg.data.length);
        require(0x0144 > msg.data.length);
        require(arg10 - (uint64(arg10)));
        require(!(bytes1(unresolved_25e99350 >> 0x30)), CustomError_ded7c80c());
        require(address(store_o) == msg.sender, CustomError_ded7c80c());
        require(!(address(store_o) == msg.sender), CustomError_ded7c80c());
        require(!(uint64(arg10) < block.number), CustomError_7c54da14());
        require((block.number - (uint64(arg10))) > block.number, CustomError_bd929db1());
        require((block.number - (uint64(arg10))) > 0x80, CustomError_bd929db1());
        require(!(uint64(arg10) > unresolved_b9ed062f), CustomError_2ab5333f());
        require(!(blockhash(uint64(arg10))), CustomError_2ab5333f());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        uint256 var_c = var_c + 0x40;
        uint256 var_a = 0;
        require(0 == (storage_map_f[var_a] > 0x0196987b), CustomError_2ab5333f());
        require(unresolved_80ffac6b > (unresolved_80ffac6b + unresolved_91334657), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x01c0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        require(unresolved_80ffac6b > (unresolved_80ffac6b + unresolved_91334657), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        require(store_m, CustomError_ded7c80c());
        require(unresolved_b9ed062f > (unresolved_b9ed062f + 0x96), CustomError_ded7c80c());
        require(!store_m, CustomError_ded7c80c());
    }
    
    /// @custom:selector    0x231252c4
    /// @custom:signature   Unresolved_231252c4(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_231252c4(uint256 arg0) public pure returns (uint256) {
        require(0x52 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x9f304341
    /// @custom:signature   Unresolved_9f304341() public view returns (uint256)
    function Unresolved_9f304341() public view returns (uint256) {
        require(!store_t);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x339b77f0a9af5a66f295ae6e5aa0df147cf52cec;
    }
    
    /// @custom:selector    0xc565c330
    /// @custom:signature   Unresolved_c565c330(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c565c330(uint256 arg0) public view {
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
        require(0 == (storage_map_u[var_b] > 0x0196987b));
        require(unresolved_80ffac6b > (unresolved_80ffac6b + unresolved_91334657));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x01c0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        require(unresolved_80ffac6b > (unresolved_80ffac6b + unresolved_91334657));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
    }
    
    /// @custom:selector    0xed014120
    /// @custom:signature   Unresolved_ed014120(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ed014120(uint256 arg0) public pure returns (uint256) {
        require(0xed == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xaabbe22faf2032fa8ad5e6bef81057e865fc01411897fb657c0e735d20098ed1;
    }
    
    /// @custom:selector    0x6da51d2a
    /// @custom:signature   Unresolved_6da51d2a(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6da51d2a(uint256 arg0) public payable returns (uint256) {
        require(!store_x, CustomError_5adf6387());
        require(0 == 0x01, CustomError_5adf6387());
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_5adf6387());
        require(msg.sender - 0xc31de48c79d9a00bb9f93100f1db9c9db6c1e37f, CustomError_5adf6387());
        require(bytes1(unresolved_25e99350 >> 0x30), CustomError_5adf6387());
        require(!arg0, CustomError_201c04ab());
        require(0x0118fab6da203d > arg0, CustomError_201c04ab());
        require(arg0 > (arg0 + 0x1bfcffcf8a6000), CustomError_201c04ab());
        require(msg.value - (arg0 + 0x1bfcffcf8a6000), CustomError_201c04ab());
        unresolved_80ffac6b = arg0;
        unresolved_0df7bdc8 = arg0;
        unresolved_91334657 = 0x1bfcffcf8a6000;
        unresolved_25e99350 = (uint240(unresolved_25e99350)) | 0x01000000000000;
        return ;
    }
    
    /// @custom:selector    0x5f7c7727
    /// @custom:signature   Unresolved_5f7c7727(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_5f7c7727(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0x5f == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140, CustomError_a54f8e27());
        require(0x0104 > msg.data.length, CustomError_a54f8e27());
        require(0x0144 > msg.data.length, CustomError_a54f8e27());
        var_a = this.code[13382:13414];
        var_a = this.code[13414:13446];
        var_a = this.code[13446:13478];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_j, var_k, var_g, var_h); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_227840e3(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_j, var_k, var_g, var_h); // staticcall
        require(!(success & (bytes1((arg9 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg8 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_a = this.code[13510:13542];
        (bool success, bytes memory ret0) = address(0x08).Unresolved_0a045a59(var_j, var_k, var_g, var_h, var_i, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
        require(!(var_x.length & (success)), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x1ab71548
    /// @custom:signature   Unresolved_1ab71548(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1ab71548(uint256 arg0) public view returns (address) {
        require(0x1a == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_o);
    }
    
    /// @custom:selector    0x74692682
    /// @custom:signature   Unresolved_74692682() public view returns (uint256)
    function Unresolved_74692682() public view returns (uint256) {
        require(!store_y);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x96;
    }
    
    /// @custom:selector    0xcbcae978
    /// @custom:signature   Unresolved_cbcae978(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cbcae978(uint256 arg0) public view returns (bool) {
        require(0xcb == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (store_m) {
            if (unresolved_b9ed062f > (unresolved_b9ed062f + 0x96)) {
                return !(block.number > (unresolved_b9ed062f + 0x96));
                return store_m;
            }
        }
    }
    
    /// @custom:selector    0x34f917ac
    /// @custom:signature   Unresolved_34f917ac(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_34f917ac(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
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
        if (((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * (uint256(0x67047b55 + (var_b ^ 0xb0644e76e1b1a0a9fc7047b6c18159dd9fd16ad56875da9d7e309c5e95792593))) % var_b) * arg1) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * (uint256(0x67047b55 + (var_b ^ 0xb0644e76e1b1a0a9fc7047b6c18159dd9fd16ad56875da9d7e309c5e95792593))) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + (((((arg2 >> 0x02) * arg1) % var_b) * (uint256(0x67047b55 + (var_b ^ 0xb0644e76e1b1a0a9fc7047b6c18159dd9fd16ad56875da9d7e309c5e95792593))) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + (((((arg2 >> 0x02) * arg1) % var_b) * (uint256(0x67047b55 + (var_b ^ 0xb0644e76e1b1a0a9fc7047b6c18159dd9fd16ad56875da9d7e309c5e95792593))) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b)) {
            require(((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * (uint256(0x67047b55 + (var_b ^ 0xb0644e76e1b1a0a9fc7047b6c18159dd9fd16ad56875da9d7e309c5e95792593))) % var_b) * arg1) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * (uint256(0x67047b55 + (var_b ^ 0xb0644e76e1b1a0a9fc7047b6c18159dd9fd16ad56875da9d7e309c5e95792593))) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + (((((arg2 >> 0x02) * arg1) % var_b) * (uint256(0x67047b55 + (var_b ^ 0xb0644e76e1b1a0a9fc7047b6c18159dd9fd16ad56875da9d7e309c5e95792593))) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + (((((arg2 >> 0x02) * arg1) % var_b) * (uint256(0x67047b55 + (var_b ^ 0xb0644e76e1b1a0a9fc7047b6c18159dd9fd16ad56875da9d7e309c5e95792593))) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        }
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[13158:13190];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[13190:13222];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_227840e3(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = 0xa54f8e2700000000000000000000000000000000000000000000000000000000;
        var_b = this.code[13254:13286];
        var_b = this.code[13286:13318];
        var_b = this.code[13318:13350];
        var_b = this.code[13350:13382];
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
        var_b = this.code[13158:13190];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[13190:13222];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_227840e3(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        if (!arg2) {
            require(!arg2);
            require(!arg2);
        }
    }
    
    /// @custom:selector    0xfd110528
    /// @custom:signature   Unresolved_fd110528(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fd110528(uint256 arg0) public pure returns (uint256) {
        require(0x05 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x549908d8
    /// @custom:signature   Unresolved_549908d8() public payable
    function Unresolved_549908d8() public payable {
        require(!store_z);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0xc31de48c79d9a00bb9f93100f1db9c9db6c1e37f, CustomError_618bbdd5());
        unresolved_25e99350 = uint248(unresolved_25e99350);
    }
    
    /// @custom:selector    0x5effab9c
    /// @custom:signature   Unresolved_5effab9c(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5effab9c(uint256 arg0) public pure returns (uint256) {
        require(0xab == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x5d692bb9
    /// @custom:signature   Unresolved_5d692bb9() public view returns (uint256)
    function Unresolved_5d692bb9() public view returns (uint256) {
        require(!store_ab);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0100;
    }
    
    /// @custom:selector    0xd5369cfc
    /// @custom:signature   Unresolved_d5369cfc(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d5369cfc(uint256 arg0) public view returns (uint256) {
        require(0x9c == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (unresolved_25e99350 >> 0x20) {
            return 0;
            if (0 == (0x0118fab6da203d < unresolved_80ffac6b)) {
                return 0x0118fab6da203d;
                return unresolved_80ffac6b;
            }
        }
    }
    
    /// @custom:selector    0xf829ac58
    /// @custom:signature   Unresolved_f829ac58(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f829ac58(uint256 arg0, uint256 arg1) public payable {
        require(!store_ac);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_85871744());
        require(store_m, CustomError_85871744());
        require(store_m, CustomError_85871744());
        require(unresolved_b9ed062f > (unresolved_b9ed062f + 0x96), CustomError_85871744());
        require(!(!block.number > (unresolved_b9ed062f + 0x96)), CustomError_85871744());
        require(store_m, CustomError_85871744());
        require(unresolved_b9ed062f > (unresolved_b9ed062f + 0x96), CustomError_85871744());
        require(!(block.number > (unresolved_b9ed062f + 0x96)), CustomError_85871744());
        require(store_m > store_n, CustomError_85871744());
        store_n = store_m;
        store_o = uint96(store_o);
        store_m = 0;
        unresolved_b9ed062f = 0;
        require(!(bytes1(unresolved_25e99350 >> 0x30)), CustomError_85871744());
        require(bytes1(unresolved_25e99350 >> 0x28), CustomError_85871744());
        require(store_m, CustomError_85871744());
        require(unresolved_b9ed062f > (unresolved_b9ed062f + 0x96), CustomError_85871744());
        require(!(block.number > (unresolved_b9ed062f + 0x96)), CustomError_85871744());
        require(arg0, CustomError_85871744());
        require(bytes1(unresolved_25e99350 >> 0x20), CustomError_85871744());
        require(bytes1(unresolved_25e99350 >> 0x20), CustomError_c6a6aaef());
        require(arg0 > 0, CustomError_c6a6aaef());
        if (((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h)) {
            require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h), CustomError_253ef1d2());
        }
        require(store_m, CustomError_253ef1d2());
        require(store_m, CustomError_9cbc1de1());
        if (!store_m) {
        }
    }
    
    /// @custom:selector    0xad6ff2db
    /// @custom:signature   Unresolved_ad6ff2db(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ad6ff2db(uint256 arg0) public pure returns (uint256) {
        require(0xf2 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0xabc1a8b3
    /// @custom:signature   Unresolved_abc1a8b3() public view returns (uint256)
    function Unresolved_abc1a8b3() public view returns (uint256) {
        require(!store_ad);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4b;
    }
}