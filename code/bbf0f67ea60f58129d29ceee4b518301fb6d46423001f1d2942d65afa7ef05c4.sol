// heimdall 0.9.2 (decompile), runtime code of 0x72ff2a261ed1288113ffabc381352aedf35509e4, read at block 26,680,000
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
    mapping(bytes32 => bytes32) storage_map_p;
    bytes32 store_ab;
    bytes32 store_aa;
    bytes32 store_ad;
    bytes32 store_v;
    uint256 public unresolved_64db443c;
    bytes32 store_x;
    bytes32 store_n;
    bytes32 store_h;
    bytes32 store_s;
    bytes32 store_z;
    bytes32 store_r;
    bytes32 store_ac;
    mapping(bytes32 => bytes32) storage_map_k;
    uint256 public unresolved_a8632fe3;
    uint256 public unresolved_f8f6cad9;
    bytes32 store_u;
    bytes32 store_f;
    bytes32 store_o;
    bytes32 store_m;
    uint256 public unresolved_d315ff22;
    bytes32 store_y;
    bytes32 store_a;
    bool public unresolved_d553b42a;
    bytes32 store_l;
    bytes32 store_g;
    bytes32 store_t;
    bytes32 store_i;
    bytes32 store_q;
    
    error ETHTransferFailed();
    
    /// @custom:selector    0xb8d68fba
    /// @custom:signature   Unresolved_b8d68fba(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b8d68fba(uint256 arg0) public payable returns (uint256) {
        require(!store_a, CustomError_5adf6387());
        require(0 == 0x01, CustomError_5adf6387());
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_5adf6387());
        require(msg.sender - 0xf579a21c77499e454c83b07202ad73023fc89192, CustomError_5adf6387());
        require(bytes1(unresolved_d553b42a >> 0x30), CustomError_5adf6387());
        require(!arg0, CustomError_201c04ab());
        require(0xf5dd89b10d6f > arg0, CustomError_201c04ab());
        require(arg0 > (arg0 + 0x2e2f6e5e148000), CustomError_201c04ab());
        require(msg.value - (arg0 + 0x2e2f6e5e148000), CustomError_201c04ab());
        unresolved_f8f6cad9 = arg0;
        unresolved_a8632fe3 = arg0;
        unresolved_d315ff22 = 0x2e2f6e5e148000;
        unresolved_d553b42a = (uint240(unresolved_d553b42a)) | 0x01000000000000;
        return ;
    }
    
    /// @custom:selector    0xe7d97ed9
    /// @custom:signature   Unresolved_e7d97ed9() public view returns (uint256)
    function Unresolved_e7d97ed9() public view returns (uint256) {
        require(!store_g);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x96;
    }
    
    /// @custom:selector    0xfe409a9e
    /// @custom:signature   Unresolved_fe409a9e(uint64 arg0) public view
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_fe409a9e(uint64 arg0) public view {
        require(!store_h);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(0x0104 > msg.data.length);
        require(0x0144 > msg.data.length);
        require(arg10 - (uint64(arg10)));
        require(!(bytes1(unresolved_d553b42a >> 0x30)), CustomError_ded7c80c());
        require(address(store_i) == msg.sender, CustomError_ded7c80c());
        require(!(address(store_i) == msg.sender), CustomError_ded7c80c());
        require(!(uint64(arg10) < block.number), CustomError_7c54da14());
        require((block.number - (uint64(arg10))) > block.number, CustomError_bd929db1());
        require((block.number - (uint64(arg10))) > 0x80, CustomError_bd929db1());
        require(!(uint64(arg10) > unresolved_64db443c), CustomError_2ab5333f());
        require(!(blockhash(uint64(arg10))), CustomError_2ab5333f());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        uint256 var_c = var_c + 0x40;
        uint256 var_a = 0;
        require(0 == (storage_map_k[var_a] > 0x019693f2), CustomError_2ab5333f());
        require(unresolved_f8f6cad9 > (unresolved_f8f6cad9 + unresolved_d315ff22), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x01c0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        require(unresolved_f8f6cad9 > (unresolved_f8f6cad9 + unresolved_d315ff22), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        require(store_l, CustomError_ded7c80c());
        require(unresolved_64db443c > (unresolved_64db443c + 0x96), CustomError_ded7c80c());
        require(!store_l, CustomError_ded7c80c());
    }
    
    /// @custom:selector    0xb5d22bb5
    /// @custom:signature   Unresolved_b5d22bb5(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b5d22bb5(uint256 arg0) public payable {
        require(0x2b == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        unresolved_d553b42a = (uint248(unresolved_d553b42a)) | 0x010000000000;
        require(!(bytes1((uint248(unresolved_d553b42a) | 0x010000000000) >> 0x30)), CustomError_b12d13eb());
        require(msg.sender - 0xf579a21c77499e454c83b07202ad73023fc89192, CustomError_b12d13eb());
        require(store_l, CustomError_b12d13eb());
        require(unresolved_64db443c > (unresolved_64db443c + 0x96), CustomError_b12d13eb());
        require(!(block.number > (unresolved_64db443c + 0x96)), CustomError_b12d13eb());
        require(store_l > store_m, CustomError_b12d13eb());
        store_m = store_l;
        store_i = uint96(store_i);
        store_l = 0;
        unresolved_64db443c = 0;
        require(unresolved_d315ff22 > (unresolved_d315ff22 + unresolved_f8f6cad9), CustomError_b12d13eb());
        unresolved_d553b42a = uint248(unresolved_d553b42a);
        unresolved_d315ff22 = 0;
        unresolved_f8f6cad9 = 0;
        unresolved_64db443c = 0;
        require(!(unresolved_d315ff22 + unresolved_f8f6cad9), CustomError_b12d13eb());
        (bool success, bytes memory ret0) = address(msg.sender).transfer(unresolved_d315ff22 + unresolved_f8f6cad9);
        require(!ret0.length, CustomError_b12d13eb());
        require(ret0.length > 0xffffffffffffffff, CustomError_53cd7f79());
        require(((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_d), CustomError_53cd7f79());
        require(store_l, CustomError_9cbc1de1());
    }
    
    /// @custom:selector    0xead052ea
    /// @custom:signature   Unresolved_ead052ea(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ead052ea(uint256 arg0) public pure returns (uint256) {
        require(0x52 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0xe6bcf240
    /// @custom:signature   Unresolved_e6bcf240(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e6bcf240(uint256 arg0) public pure returns (uint256) {
        require(0xf2 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x09db21e8
    /// @custom:signature   Unresolved_09db21e8() public view returns (uint256)
    function Unresolved_09db21e8() public view returns (uint256) {
        require(!store_n);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4b;
    }
    
    /// @custom:selector    0x817605d4
    /// @custom:signature   Unresolved_817605d4(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_817605d4(uint256 arg0) public pure returns (uint256) {
        require(0x81 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xf5dd89b10d6f;
    }
    
    /// @custom:selector    0xc539dbaf
    /// @custom:signature   Unresolved_c539dbaf(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c539dbaf(uint256 arg0) public view {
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
        require(0 == (storage_map_p[var_b] > 0x019693f2));
        require(unresolved_f8f6cad9 > (unresolved_f8f6cad9 + unresolved_d315ff22));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x01c0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        require(unresolved_f8f6cad9 > (unresolved_f8f6cad9 + unresolved_d315ff22));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
    }
    
    /// @custom:selector    0x582d2820
    /// @custom:signature   Unresolved_582d2820() public view returns (uint256)
    function Unresolved_582d2820() public view returns (uint256) {
        require(!store_q);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4a59cf93bdbd43d83bcac1c57c1c2d380e92e464;
    }
    
    /// @custom:selector    0x194415a6
    /// @custom:signature   Unresolved_194415a6() public view returns (uint256)
    function Unresolved_194415a6() public view returns (uint256) {
        require(!store_r);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xf579a21c77499e454c83b07202ad73023fc89192;
    }
    
    /// @custom:selector    0xd9dba190
    /// @custom:signature   Unresolved_d9dba190() public view returns (uint256)
    function Unresolved_d9dba190() public view returns (uint256) {
        require(!store_s);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x9fe926e0e65da4908df39316b4fadbbb2920e77a9680af311f3cde30b70631e7;
    }
    
    /// @custom:selector    0xf6cfd9f0
    /// @custom:signature   Unresolved_f6cfd9f0(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f6cfd9f0(uint256 arg0) public pure returns (uint256) {
        require(0xf6 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xfa7b3120ba7b1f8338683bc1b885993a535b67639c3ff277a1a501d47c18916e;
    }
    
    /// @custom:selector    0xac8632f5
    /// @custom:signature   Unresolved_ac8632f5(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_ac8632f5(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(!store_v);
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
        var_b = this.code[13657:13689];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        require(((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + (((((arg3 * arg3) % var_b) * arg3) % var_b) + (((((arg3 * arg2) % var_b) * (uint248(0xd63ea28783a97ca03a798c8c7a0fe76f ^ (var_b + 0x3664efffe531ecbbba5045b6a1f15c7d19c8117df67fa854e9f694338dcc13cb)) - 0x367549510d5e89e706ea8c8d1f068419) % var_b) * arg2) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + (((((arg3 * arg3) % var_b) * arg3) % var_b) + (((((arg3 * arg2) % var_b) * (uint248(0xd63ea28783a97ca03a798c8c7a0fe76f ^ (var_b + 0x3664efffe531ecbbba5045b6a1f15c7d19c8117df67fa854e9f694338dcc13cb)) - 0x367549510d5e89e706ea8c8d1f068419) % var_b) * arg2) % var_b) % var_b) % var_b) % var_b) + (((var_b - (((0x02c40a022440a0004303820080080a08602100080104120843358d0012186315 | (0x21c13002844001108021800010880a400031080c8340822a53090a0010a98760 | (0x0f4902c0060001442822960892285a289010c2048040b0320778c210501a1567 - var_b))) + (((((arg2 * arg2) % var_b) * arg2) % var_b) + (((((arg3 * arg2) % var_b) * (uint248(0xd63ea28783a97ca03a798c8c7a0fe76f ^ (var_b + 0x3664efffe531ecbbba5045b6a1f15c7d19c8117df67fa854e9f694338dcc13cb)) - 0x367549510d5e89e706ea8c8d1f068419) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - (((0x02c40a022440a0004303820080080a08602100080104120843358d0012186315 | (0x21c13002844001108021800010880a400031080c8340822a53090a0010a98760 | (0x0f4902c0060001442822960892285a289010c2048040b0320778c210501a1567 - var_b))) + (((((arg2 * arg2) % var_b) * arg2) % var_b) + (((((arg3 * arg2) % var_b) * (uint248(0xd63ea28783a97ca03a798c8c7a0fe76f ^ (var_b + 0x3664efffe531ecbbba5045b6a1f15c7d19c8117df67fa854e9f694338dcc13cb)) - 0x367549510d5e89e706ea8c8d1f068419) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        var_b = var_b;
        require(0 == (((var_b - (var_a.length % var_b)) % var_b) == arg1), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x4eabd9c5
    /// @custom:signature   Unresolved_4eabd9c5(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4eabd9c5(uint256 arg0) public pure returns (uint256) {
        require(0x4e == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x1d359ffcf65f3a0970aa4e81fcb92f763f8200edb248b8b609396f0d3306bb5d;
    }
    
    /// @custom:selector    0xd0f51788
    /// @custom:signature   Unresolved_d0f51788(uint256 arg0, uint256 arg1, uint256 arg2, uint0 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint0", "bytes0", "int0"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_d0f51788(uint256 arg0, uint256 arg1, uint256 arg2, uint0 arg3, uint256 arg4, uint256 arg5) public payable {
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
        var_b = this.code[12953:12985];
        var_b = this.code[12985:13017];
        var_b = this.code[13049:13081];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[13081:13113];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_227840e3(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = 0xa54f8e2700000000000000000000000000000000000000000000000000000000;
        var_b = this.code[13113:13145];
        var_b = this.code[13177:13209];
        var_b = this.code[13209:13241];
        var_b = this.code[13241:13273];
        var_b = this.code[13305:13337];
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a), CustomError_7fcdd1f4());
        var_a = var_a + 0x20;
        (bool success, bytes memory ret0) = address(0x08).AaANwg8(var_ao); // staticcall
        require(!(var_a.length == 0x01), CustomError_7fcdd1f4());
        var_b = this.code[12953:12985];
        var_b = this.code[12985:13017];
        var_b = this.code[13049:13081];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[13081:13113];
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
    
    /// @custom:selector    0xba6b33b9
    /// @custom:signature   Unresolved_ba6b33b9(uint256 arg0) public view returns (uint64)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ba6b33b9(uint256 arg0) public view returns (uint64) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        require(0 == (storage_map_k[var_a] > 0x019693f2));
        return uint64(storage_map_k[var_a]);
        return 0x019693f2;
    }
    
    /// @custom:selector    0xcb85610c
    /// @custom:signature   Unresolved_cb85610c(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cb85610c(uint256 arg0) public view returns (bool) {
        require(0xcb == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (store_l) {
            if (unresolved_64db443c > (unresolved_64db443c + 0x96)) {
                return !(block.number > (unresolved_64db443c + 0x96));
                return store_l;
            }
        }
    }
    
    /// @custom:selector    0xed5e5247
    /// @custom:signature   Unresolved_ed5e5247(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ed5e5247(uint256 arg0) public pure returns (uint256) {
        require(0xed == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xcc00eeb750965c64e332ae5ff0fcae95a560e47f169cf90a07ec0c0da16e2cc5;
    }
    
    /// @custom:selector    0x29179c84
    /// @custom:signature   Unresolved_29179c84(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_29179c84(uint256 arg0) public view returns (uint256) {
        require(0x9c == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (unresolved_d553b42a >> 0x20) {
            return 0;
            if (0 == (0xf5dd89b10d6f < unresolved_f8f6cad9)) {
                return 0xf5dd89b10d6f;
                return unresolved_f8f6cad9;
            }
        }
    }
    
    /// @custom:selector    0x33dff7b4
    /// @custom:signature   Unresolved_33dff7b4(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_33dff7b4(uint256 arg0) public view returns (uint256) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_l;
    }
    
    /// @custom:selector    0x5f856166
    /// @custom:signature   Unresolved_5f856166(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_5f856166(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0x5f == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140, CustomError_a54f8e27());
        require(0x0104 > msg.data.length, CustomError_a54f8e27());
        require(0x0144 > msg.data.length, CustomError_a54f8e27());
        var_d = this.code[13401:13433];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_j, var_k, var_g, var_h); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_227840e3(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_j, var_k, var_g, var_h); // staticcall
        require(!(success & (bytes1((arg9 < (((var_d + 0x30644e72e131a029b85045b68181585d2833e84879b97091714aec5a713f65f1) - var_d) - var_d)) & (success & ((arg8 < (((var_d + 0x30644e72e131a029b85045b68181585d2833e84879b97091714aec5a713f65f1) - var_d) - var_d)) & (success)))) & (success))), CustomError_a54f8e27());
        var_d = this.code[13433:13465];
        var_d = this.code[13497:13529];
        var_d = this.code[13529:13561];
        (bool success, bytes memory ret0) = address(0x08).Unresolved_0a045a59(var_j, var_k, var_g, var_h, var_i, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
        require(!(var_x.length & (success)), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x5982dc41
    /// @custom:signature   Unresolved_5982dc41(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5982dc41(uint256 arg0) public pure returns (uint256) {
        require(0xdc == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x019693f2;
    }
    
    /// @custom:selector    0x9b5053f1
    /// @custom:signature   Unresolved_9b5053f1() public view returns (uint256)
    function Unresolved_9b5053f1() public view returns (uint256) {
        require(!store_z);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x2e2f6e5e148000;
    }
    
    /// @custom:selector    0xc42b0586
    /// @custom:signature   Unresolved_c42b0586(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c42b0586(uint256 arg0) public pure returns (uint256) {
        require(0x05 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x97789101
    /// @custom:signature   Unresolved_97789101(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_97789101(uint256 arg0) public view returns (uint32) {
        require(0x97 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return uint32(unresolved_d553b42a);
    }
    
    /// @custom:selector    0x134640b4
    /// @custom:signature   Unresolved_134640b4(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_134640b4(uint256 arg0, uint256 arg1) public payable {
        require(!store_aa);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_85871744());
        require(store_l, CustomError_85871744());
        require(store_l, CustomError_85871744());
        require(unresolved_64db443c > (unresolved_64db443c + 0x96), CustomError_85871744());
        require(!(!block.number > (unresolved_64db443c + 0x96)), CustomError_85871744());
        require(store_l, CustomError_85871744());
        require(unresolved_64db443c > (unresolved_64db443c + 0x96), CustomError_85871744());
        require(!(block.number > (unresolved_64db443c + 0x96)), CustomError_85871744());
        require(store_l > store_m, CustomError_85871744());
        store_m = store_l;
        store_i = uint96(store_i);
        store_l = 0;
        unresolved_64db443c = 0;
        require(!(bytes1(unresolved_d553b42a >> 0x30)), CustomError_85871744());
        require(bytes1(unresolved_d553b42a >> 0x28), CustomError_85871744());
        require(store_l, CustomError_85871744());
        require(unresolved_64db443c > (unresolved_64db443c + 0x96), CustomError_85871744());
        require(!(block.number > (unresolved_64db443c + 0x96)), CustomError_85871744());
        require(arg0, CustomError_85871744());
        require(bytes1(unresolved_d553b42a >> 0x20), CustomError_85871744());
        require(bytes1(unresolved_d553b42a >> 0x20), CustomError_c6a6aaef());
        require(arg0 > 0, CustomError_c6a6aaef());
        if (((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h)) {
            require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h), CustomError_253ef1d2());
        }
        require(store_l, CustomError_253ef1d2());
        require(store_l, CustomError_9cbc1de1());
        if (!store_l) {
        }
    }
    
    /// @custom:selector    0x1ae447a3
    /// @custom:signature   Unresolved_1ae447a3(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1ae447a3(uint256 arg0) public view returns (address) {
        require(0x1a == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_i);
    }
    
    /// @custom:selector    0xfd78edff
    /// @custom:signature   Unresolved_fd78edff() public payable
    function Unresolved_fd78edff() public payable {
        require(!store_ab);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0xf579a21c77499e454c83b07202ad73023fc89192, CustomError_618bbdd5());
        unresolved_d553b42a = uint248(unresolved_d553b42a);
    }
    
    /// @custom:selector    0xf825b3d9
    /// @custom:signature   Unresolved_f825b3d9() public view returns (uint256)
    function Unresolved_f825b3d9() public view returns (uint256) {
        require(!store_ac);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0100;
    }
    
    /// @custom:selector    0xb8d5ab18
    /// @custom:signature   Unresolved_b8d5ab18(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b8d5ab18(uint256 arg0) public pure returns (uint256) {
        require(0xab == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0xa7c3c4fe
    /// @custom:signature   Unresolved_a7c3c4fe(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a7c3c4fe(uint256 arg0) public pure returns (uint256) {
        require(0xc4 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x80;
    }
    
    /// @custom:selector    0x47db1646
    /// @custom:signature   Unresolved_47db1646() public payable
    function Unresolved_47db1646() public payable {
        require(!store_ad);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0xf579a21c77499e454c83b07202ad73023fc89192, CustomError_618bbdd5());
        unresolved_d553b42a = 0x010000000000 | (uint248(unresolved_d553b42a));
    }
}