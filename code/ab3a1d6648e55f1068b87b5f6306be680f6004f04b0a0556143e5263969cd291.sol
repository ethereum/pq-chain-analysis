// heimdall 0.9.2 (decompile), runtime code of 0x081b7c54443fc0272cfe483ca6c865a422292251, read at block 26,680,000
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
    bytes32 unresolved_adba0a0fb;
    bytes32 unresolved_adba0a0fa;
    bytes32 store_p;
    bytes32 unresolved_adba0a0fd;
    bytes32 store_v;
    bytes32 store_x;
    bytes32 store_j;
    bytes32 unresolved_adba0a0fe;
    bytes32 store_s;
    bytes32 store_h;
    bytes32 store_z;
    bytes32 store_r;
    bytes32 unresolved_adba0a0fc;
    mapping(bytes32 => bytes32) storage_map_k;
    bytes32 store_d;
    bytes32 store_c;
    bytes32 store_u;
    bytes32 store_f;
    uint256 public unresolved_3532d703;
    uint256 public unresolved_ed1ecbba;
    mapping(bytes32 => bytes32) storage_map_n;
    bool public unresolved_adba0a0f;
    bytes32 store_y;
    uint256 public unresolved_7bd2869f;
    bytes32 store_b;
    bytes32 store_i;
    uint256 public unresolved_56def21e;
    bytes32 store_l;
    bytes32 store_q;
    bytes32 store_t;
    
    error BondActive();
    
    /// @custom:selector    0xad6eab7b
    /// @custom:signature   Unresolved_ad6eab7b(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ad6eab7b(uint256 arg0) public pure returns (uint256) {
        require(0xab == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x97a39463
    /// @custom:signature   Unresolved_97a39463(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_97a39463(uint256 arg0) public view returns (uint32) {
        require(0x97 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return uint32(unresolved_adba0a0f);
    }
    
    /// @custom:selector    0x4e5e5610
    /// @custom:signature   Unresolved_4e5e5610(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4e5e5610(uint256 arg0) public pure returns (uint256) {
        require(0x4e == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xe35ea6f7b4fd463477725e734acf77cc40c8724df2cefa132e749988f54b95c0;
    }
    
    /// @custom:selector    0xb48f7b71
    /// @custom:signature   Unresolved_b48f7b71() public view returns (uint256)
    function Unresolved_b48f7b71() public view returns (uint256) {
        require(!store_b);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x1e8480;
    }
    
    /// @custom:selector    0x53795342
    /// @custom:signature   Unresolved_53795342() public view returns (uint256)
    function Unresolved_53795342() public view returns (uint256) {
        require(!store_c);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4b;
    }
    
    /// @custom:selector    0x7f3b0551
    /// @custom:signature   Unresolved_7f3b0551(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7f3b0551(uint256 arg0) public pure returns (uint256) {
        require(0x05 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x6f8231d0
    /// @custom:signature   Unresolved_6f8231d0() public payable
    function Unresolved_6f8231d0() public payable {
        require(!store_h);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x0f5a5994774544504d2dba88870a20d8cd37d21d, CustomError_618bbdd5());
        unresolved_adba0a0f = uint248(unresolved_adba0a0f);
    }
    
    /// @custom:selector    0xab5617e5
    /// @custom:signature   Unresolved_ab5617e5(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_ab5617e5(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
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
        var_b = this.code[15204:15236];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        if (((var_a.length * var_a.length) % var_b) - ((((((0x03061200091b4540083228d10b62154004060170c109842b7401820427242072 | (0x8f8493e5 ^ var_b)) - 0x04fa) / 0x05) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * ((((0x03061200091b4540083228d10b62154004060170c109842b7401820427242072 | (0x8f8493e5 ^ var_b)) - 0x04fa) / 0x05) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b)) {
            require(((var_a.length * var_a.length) % var_b) - ((((((0x03061200091b4540083228d10b62154004060170c109842b7401820427242072 | (0x8f8493e5 ^ var_b)) - 0x04fa) / 0x05) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * ((((0x03061200091b4540083228d10b62154004060170c109842b7401820427242072 | (0x8f8493e5 ^ var_b)) - 0x04fa) / 0x05) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        }
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[14244:14276];
        var_b = this.code[14308:14340];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[14340:14372];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < (0x6ecf ^ (0x3eadd39fd5cb2395 + (0x98e35894 + (0x7be47ba4 ^ (0xc005 ^ (uint248(0x5bbc095ebcd4f5d38fa2488c75eb5f19 + var_b)))))))) & (success & ((arg4 < (0x6ecf ^ (0x3eadd39fd5cb2395 + (0x98e35894 + (0x7be47ba4 ^ (0xc005 ^ (uint248(0x5bbc095ebcd4f5d38fa2488c75eb5f19 + var_b)))))))) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = 0xa54f8e2700000000000000000000000000000000000000000000000000000000;
        var_b = this.code[14404:14436];
        var_b = this.code[14436:14468];
        var_b = this.code[14500:14532];
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a), CustomError_7fcdd1f4());
        var_a = var_a + 0x20;
        (bool success, bytes memory ret0) = address(0x08).AaANwg8(var_ao); // staticcall
        require(!(var_a.length == 0x01), CustomError_7fcdd1f4());
        require(!arg2, CustomError_7fcdd1f4());
        require(!arg2, CustomError_7fcdd1f4());
        var_b = var_b;
        require((arg2 >> 0x02) < var_b, CustomError_7fcdd1f4());
        require(!((arg2 >> 0x02) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[15204:15236];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[14244:14276];
        var_b = this.code[14308:14340];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[14340:14372];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < (0x6ecf ^ (0x3eadd39fd5cb2395 + (0x98e35894 + (0x7be47ba4 ^ (0xc005 ^ (uint248(0x5bbc095ebcd4f5d38fa2488c75eb5f19 + var_b)))))))) & (success & ((arg4 < (0x6ecf ^ (0x3eadd39fd5cb2395 + (0x98e35894 + (0x7be47ba4 ^ (0xc005 ^ (uint248(0x5bbc095ebcd4f5d38fa2488c75eb5f19 + var_b)))))))) & (success)))) & (success))), CustomError_a54f8e27());
        if (!arg2) {
            require(!arg2);
            require(!arg2);
        }
    }
    
    /// @custom:selector    0xf6af57b6
    /// @custom:signature   Unresolved_f6af57b6(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f6af57b6(uint256 arg0) public pure returns (uint256) {
        require(0xf6 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xae709a6d398c790db149d1acc129261549687f8fb2a4f0f5f9a6e4fdf5c144de;
    }
    
    /// @custom:selector    0xf6964d11
    /// @custom:signature   Unresolved_f6964d11() public view returns (uint256)
    function Unresolved_f6964d11() public view returns (uint256) {
        require(!store_i);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x96;
    }
    
    /// @custom:selector    0x0b55d738
    /// @custom:signature   Unresolved_0b55d738() public view returns (uint256)
    function Unresolved_0b55d738() public view returns (uint256) {
        require(!store_j);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0100;
    }
    
    /// @custom:selector    0x02cf334a
    /// @custom:signature   Unresolved_02cf334a(uint256 arg0) public view returns (uint64)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_02cf334a(uint256 arg0) public view returns (uint64) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        require(0 == (storage_map_k[var_a] > 0x019541ca));
        return uint64(storage_map_k[var_a]);
        return 0x019541ca;
    }
    
    /// @custom:selector    0xc555cae1
    /// @custom:signature   Unresolved_c555cae1(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c555cae1(uint256 arg0) public view {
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
        require(0 == (storage_map_n[var_b] > 0x019541ca));
        require(unresolved_7bd2869f > (unresolved_7bd2869f + unresolved_3532d703));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x01c0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        require(unresolved_7bd2869f > (unresolved_7bd2869f + unresolved_3532d703));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
    }
    
    /// @custom:selector    0x811ad0d8
    /// @custom:signature   Unresolved_811ad0d8(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_811ad0d8(uint256 arg0) public pure returns (uint256) {
        require(0x81 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x51036e;
    }
    
    /// @custom:selector    0xed15628a
    /// @custom:signature   Unresolved_ed15628a(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ed15628a(uint256 arg0) public pure returns (uint256) {
        require(0xed == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xa5f9c45d519f76da00d05ae6eb97940724c68d262c8a93a14d207b5cdf8f952b;
    }
    
    /// @custom:selector    0xa4acf58e
    /// @custom:signature   Unresolved_a4acf58e(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a4acf58e(uint256 arg0, uint256 arg1) public payable {
        require(!store_r);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_24793289());
        require(store_p, CustomError_24793289());
        require(store_p, CustomError_24793289());
        require(unresolved_ed1ecbba > (unresolved_ed1ecbba + 0x96), CustomError_24793289());
        require(!(!block.number > (unresolved_ed1ecbba + 0x96)), CustomError_24793289());
        require(store_p, CustomError_24793289());
        require(unresolved_ed1ecbba > (unresolved_ed1ecbba + 0x96), CustomError_24793289());
        require(!(block.number > (unresolved_ed1ecbba + 0x96)), CustomError_24793289());
        require(store_p > (store_s), CustomError_24793289());
        store_t = store_p;
        store_q = uint96(store_q);
        store_p = 0;
        unresolved_ed1ecbba = 0;
        require(!(bytes1(unresolved_adba0a0f >> 0x30)), CustomError_24793289());
        require(bytes1(unresolved_adba0a0f >> 0x28), CustomError_24793289());
        require(store_p, CustomError_85871744());
        require(unresolved_ed1ecbba > (unresolved_ed1ecbba + 0x96), CustomError_85871744());
        require(!(block.number > (unresolved_ed1ecbba + 0x96)), CustomError_85871744());
        require(arg0, CustomError_85871744());
        require(bytes1(unresolved_adba0a0f >> 0x20), CustomError_85871744());
        require(bytes1(unresolved_adba0a0f >> 0x20), CustomError_c6a6aaef());
        require(arg0 > 0, CustomError_c6a6aaef());
        var_a = this.code[14532:14564];
        if (((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h)) {
            require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h), CustomError_253ef1d2());
        }
        require(store_p, CustomError_253ef1d2());
        require(store_p, CustomError_9cbc1de1());
        if (!store_p) {
        }
    }
    
    /// @custom:selector    0x16a29c92
    /// @custom:signature   Unresolved_16a29c92(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_16a29c92(uint256 arg0) public view returns (uint256) {
        require(0x9c == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (unresolved_adba0a0f >> 0x20) {
            return 0;
            if (0 == (0x51036e < unresolved_7bd2869f)) {
                return 0x51036e;
                return unresolved_7bd2869f;
            }
        }
    }
    
    /// @custom:selector    0xe344c40f
    /// @custom:signature   Unresolved_e344c40f(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e344c40f(uint256 arg0) public pure returns (uint256) {
        require(0xc4 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x80;
    }
    
    /// @custom:selector    0xd39c1982
    /// @custom:signature   Unresolved_d39c1982() public payable
    function Unresolved_d39c1982() public payable {
        require(!store_u);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x0f5a5994774544504d2dba88870a20d8cd37d21d, CustomError_618bbdd5());
        unresolved_adba0a0f = 0x010000000000 | (uint248(unresolved_adba0a0f));
    }
    
    /// @custom:selector    0x366e28a8
    /// @custom:signature   Unresolved_366e28a8() public view returns (uint256)
    function Unresolved_366e28a8() public view returns (uint256) {
        require(!store_v);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0f5a5994774544504d2dba88870a20d8cd37d21d;
    }
    
    /// @custom:selector    0xfb869973
    /// @custom:signature   Unresolved_fb869973(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fb869973(uint256 arg0) public payable {
        require(!store_w);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_5adf6387());
        require(msg.sender - 0x0f5a5994774544504d2dba88870a20d8cd37d21d, CustomError_5adf6387());
        require(bytes1(unresolved_adba0a0f >> 0x30), CustomError_5adf6387());
        require(!arg0, CustomError_5274afe7());
        require(0x51036e > arg0, CustomError_5274afe7());
        unresolved_7bd2869f = arg0;
        unresolved_56def21e = arg0;
        unresolved_3532d703 = 0x1e8480;
        unresolved_adba0a0f = uint248(unresolved_adba0a0f);
        require(arg0 > (arg0 + 0x1e8480), CustomError_5274afe7());
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_b = msg.sender;
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_23b872dd(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        unresolved_adba0a0f = 0x01000000000000 | (uint248(unresolved_adba0a0f));
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        unresolved_adba0a0f = 0x01000000000000 | (uint248(unresolved_adba0a0f));
    }
    
    /// @custom:selector    0x5797f218
    /// @custom:signature   Unresolved_5797f218(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5797f218(uint256 arg0) public pure returns (uint256) {
        require(0xf2 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x3eda2b1b
    /// @custom:signature   Unresolved_3eda2b1b(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3eda2b1b(uint256 arg0) public payable {
        require(0x2b == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        unresolved_adba0a0f = (uint248(unresolved_adba0a0f)) | 0x010000000000;
        require(!(bytes1((uint248(unresolved_adba0a0f) | 0x010000000000) >> 0x30)), CustomError_5274afe7());
        require(msg.sender - 0x0f5a5994774544504d2dba88870a20d8cd37d21d, CustomError_5274afe7());
        require(store_p, CustomError_5274afe7());
        require(unresolved_ed1ecbba > (unresolved_ed1ecbba + 0x96), CustomError_5274afe7());
        require(!(block.number > (unresolved_ed1ecbba + 0x96)), CustomError_5274afe7());
        require(store_p > (store_s), CustomError_5274afe7());
        store_t = store_p;
        store_q = uint96(store_q);
        store_p = 0;
        unresolved_ed1ecbba = 0;
        require(unresolved_3532d703 > (unresolved_3532d703 + unresolved_7bd2869f), CustomError_5274afe7());
        unresolved_adba0a0f = uint248(unresolved_adba0a0f);
        unresolved_3532d703 = 0;
        unresolved_7bd2869f = 0;
        unresolved_ed1ecbba = 0;
        require(!(unresolved_3532d703 + unresolved_7bd2869f), CustomError_5274afe7());
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_b = address(msg.sender);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).many_msg_babbage(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        require(store_p, CustomError_9cbc1de1());
    }
    
    /// @custom:selector    0x5f524d27
    /// @custom:signature   Unresolved_5f524d27(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_5f524d27(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0x5f == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140, CustomError_a54f8e27());
        require(0x0104 > msg.data.length, CustomError_a54f8e27());
        require(0x0144 > msg.data.length, CustomError_a54f8e27());
        var_a = this.code[14596:14628];
        var_a = this.code[14660:14692];
        var_a = this.code[14692:14724];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
        require(!(success & (bytes1((arg9 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg8 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_a = this.code[14724:14756];
        var_a = this.code[14756:14788];
        var_a = this.code[14820:14852];
        var_a = this.code[14884:14916];
        var_a = this.code[14980:15012];
        var_a = this.code[15012:15044];
        (bool success, bytes memory ret0) = address(0x08).Unresolved_097276ab(var_j, var_k, var_g, var_h, var_i, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
        require(!(var_x.length & (success)), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x332260d2
    /// @custom:signature   Unresolved_332260d2(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_332260d2(uint256 arg0) public view returns (uint256) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_p;
    }
    
    /// @custom:selector    0x0ab8a0bd
    /// @custom:signature   Unresolved_0ab8a0bd(uint64 arg0) public view
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_0ab8a0bd(uint64 arg0) public view {
        require(!store_y);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(0x0104 > msg.data.length);
        require(0x0144 > msg.data.length);
        require(arg10 - (uint64(arg10)));
        require(!(bytes1(unresolved_adba0a0f >> 0x30)), CustomError_ded7c80c());
        require(address(store_q) == msg.sender, CustomError_ded7c80c());
        require(!(address(store_q) == msg.sender), CustomError_ded7c80c());
        require(!(uint64(arg10) < block.number), CustomError_7c54da14());
        require((block.number - (uint64(arg10))) > block.number, CustomError_bd929db1());
        require((block.number - (uint64(arg10))) > 0x80, CustomError_bd929db1());
        require(!(uint64(arg10) > unresolved_ed1ecbba), CustomError_2ab5333f());
        require(!(blockhash(uint64(arg10))), CustomError_2ab5333f());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        uint256 var_c = var_c + 0x40;
        uint256 var_a = 0;
        require(0 == (storage_map_k[var_a] > 0x019541ca), CustomError_2ab5333f());
        require(unresolved_7bd2869f > (unresolved_7bd2869f + unresolved_3532d703), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x01c0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        require(unresolved_7bd2869f > (unresolved_7bd2869f + unresolved_3532d703), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        require(store_p, CustomError_ded7c80c());
        require(unresolved_ed1ecbba > (unresolved_ed1ecbba + 0x96), CustomError_ded7c80c());
        require(!store_p, CustomError_ded7c80c());
    }
    
    /// @custom:selector    0xc54af610
    /// @custom:signature   Unresolved_c54af610(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_c54af610(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(!store_z);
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
    
    /// @custom:selector    0x672852cd
    /// @custom:signature   Unresolved_672852cd(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_672852cd(uint256 arg0) public pure returns (uint256) {
        require(0x52 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48;
    }
    
    /// @custom:selector    0xcbd33df5
    /// @custom:signature   Unresolved_cbd33df5(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cbd33df5(uint256 arg0) public view returns (bool) {
        require(0xcb == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (store_p) {
            if (unresolved_ed1ecbba > (unresolved_ed1ecbba + 0x96)) {
                return !(block.number > (unresolved_ed1ecbba + 0x96));
                return store_p;
            }
        }
    }
    
    /// @custom:selector    0x4cbadca1
    /// @custom:signature   Unresolved_4cbadca1(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4cbadca1(uint256 arg0) public pure returns (uint256) {
        require(0xdc == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x019541ca;
    }
    
    /// @custom:selector    0xacee9ea4
    /// @custom:signature   Unresolved_acee9ea4() public view returns (uint256)
    function Unresolved_acee9ea4() public view returns (uint256) {
        require(!unresolved_adba0a0fc);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x8fb30170c15542eafbd457f093207b8f43ce80f4;
    }
    
    /// @custom:selector    0x1a707dc2
    /// @custom:signature   Unresolved_1a707dc2(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1a707dc2(uint256 arg0) public view returns (address) {
        require(0x1a == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_q);
    }
    
    /// @custom:selector    0xe6b349f5
    /// @custom:signature   Unresolved_e6b349f5() public view returns (uint256)
    function Unresolved_e6b349f5() public view returns (uint256) {
        require(!unresolved_adba0a0fd);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x8c9ec80bae0543f3e99ff8a75f9bfa186f4d10778dc1dabe12db1f31227f7006;
    }
}