// heimdall 0.9.2 (decompile), runtime code of 0x64fdd8b7280c1a965cf457688bf354b202dbbb43, read at block 26,680,000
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
    bytes32 store_x;
    bytes32 store_y;
    bytes32 store_z;
    bytes32 store_c;
    bytes32 store_u;
    bytes32 store_f;
    bytes32 store_o;
    bytes32 store_m;
    uint256 store_p;
    bytes32 store_j;
    uint256 public unresolved_6508e0ae;
    bytes32 store_v;
    bytes32 store_a;
    bytes32 store_e;
    bytes32 store_b;
    bytes32 store_h;
    bytes32 store_i;
    address public unresolved_70cdf136;
    bool public unresolved_ba76f5cc;
    bytes32 store_n;
    bytes32 store_q;
    bytes32 store_r;
    bytes32 store_s;
    bytes32 store_t;
    bytes32 store_d;
    
    error BondActive();
    
    /// @custom:selector    0x5a273bf0
    /// @custom:signature   Unresolved_5a273bf0(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5a273bf0(uint256 arg0) public view returns (uint256) {
        require(0x5a == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_a;
    }
    
    /// @custom:selector    0x8a0d7d87
    /// @custom:signature   Unresolved_8a0d7d87() public view returns (uint256)
    function Unresolved_8a0d7d87() public view returns (uint256) {
        require(!store_b);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x110fb9ea
    /// @custom:signature   Unresolved_110fb9ea(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_110fb9ea(uint256 arg0) public pure returns (uint256) {
        require(0xb9 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xf270eb9ff8ae274cd5e0525322ac2a6d3de0e516dcff1dcf91ae1f7ab5932c9e;
    }
    
    /// @custom:selector    0xe07e5e8d
    /// @custom:signature   Unresolved_e07e5e8d() public view returns (uint256)
    function Unresolved_e07e5e8d() public view returns (uint256) {
        require(!store_c);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xe28ba675df96ba355c6ef191c80fd78798957ec873a95446aa085091d71c3cfa;
    }
    
    /// @custom:selector    0xaeba6eb2
    /// @custom:signature   Unresolved_aeba6eb2(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_aeba6eb2(uint256 arg0) public pure returns (uint256) {
        require(0x6e == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4b;
    }
    
    /// @custom:selector    0x25dc818c
    /// @custom:signature   Unresolved_25dc818c(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_25dc818c(uint256 arg0) public view returns (bool) {
        require(0x25 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_d >> 0x20));
    }
    
    /// @custom:selector    0x2249c480
    /// @custom:signature   Unresolved_2249c480(uint256 arg0, uint256 arg1) public payable
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_2249c480(uint256 arg0, uint256 arg1) public payable {
        require(!store_e);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140, CustomError_a54f8e27());
        require(0x0104 > msg.data.length, CustomError_a54f8e27());
        require(0x0144 > msg.data.length, CustomError_a54f8e27());
        var_c = this.code[12752:12784];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
        require(!(success & (bytes1((arg9 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg8 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_c = this.code[12848:12880];
        var_c = this.code[12912:12944];
        var_c = this.code[12944:12976];
        var_c = this.code[12976:13008];
        (bool success, bytes memory ret0) = address(0x08).Unresolved_097276ab(var_j, var_k, var_g, var_h, var_i, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
        require(!(var_x.length & (success)), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x86c84e04
    /// @custom:signature   Unresolved_86c84e04(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_86c84e04(uint256 arg0) public pure returns (uint256) {
        require(0x86 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x2eec84b8
    /// @custom:signature   Unresolved_2eec84b8() public view returns (uint256)
    function Unresolved_2eec84b8() public view returns (uint256) {
        require(!store_h);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xd100ecf178147938a54b851afd5cd584209fced0;
    }
    
    /// @custom:selector    0x81e8ce57
    /// @custom:signature   Unresolved_81e8ce57() public view returns (uint256)
    function Unresolved_81e8ce57() public view returns (uint256) {
        require(!store_i);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x80;
    }
    
    /// @custom:selector    0xdd9a2afb
    /// @custom:signature   Unresolved_dd9a2afb(uint256 arg0, uint64 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_dd9a2afb(uint256 arg0, uint64 arg1) public view {
        require(0xdd == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(0x0104 > msg.data.length);
        require(0x0144 > msg.data.length);
        require(arg10 - (uint64(arg10)));
        require(!(bytes1(store_d >> 0x30)), CustomError_ded7c80c());
        require(address(unresolved_70cdf136) == msg.sender, CustomError_ded7c80c());
        require(!(address(unresolved_70cdf136) == msg.sender), CustomError_ded7c80c());
        require(!(uint64(arg10) < block.number), CustomError_7c54da14());
        require((block.number - (uint64(arg10))) > block.number, CustomError_bd929db1());
        require((block.number - (uint64(arg10))) > 0x80, CustomError_bd929db1());
        require(!(uint64(arg10) > store_j), CustomError_2ab5333f());
        require(!(blockhash(uint64(arg10))), CustomError_2ab5333f());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        uint256 var_c = var_c + 0x40;
        require(store_a > (store_a + unresolved_6508e0ae), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        var_c = var_c + 0x01c0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        require(unresolved_ba76f5cc, CustomError_ded7c80c());
        require(!(!block.number > unresolved_ba76f5cc), CustomError_ded7c80c());
    }
    
    /// @custom:selector    0x985319d8
    /// @custom:signature   Unresolved_985319d8() public view returns (uint256)
    function Unresolved_985319d8() public view returns (uint256) {
        require(!store_m);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48;
    }
    
    /// @custom:selector    0x618384f7
    /// @custom:signature   Unresolved_618384f7(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_618384f7(uint256 arg0, uint256 arg1) public view {
        require(0x84 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_24793289());
        require(unresolved_ba76f5cc, CustomError_24793289());
        require(block.number > unresolved_ba76f5cc, CustomError_24793289());
        require(!(bytes1(store_d >> 0x30)), CustomError_24793289());
        require(bytes1(store_d >> 0x28), CustomError_24793289());
        require(unresolved_ba76f5cc, CustomError_253ef1d2());
        require(!(block.number > unresolved_ba76f5cc), CustomError_253ef1d2());
        require(arg0, CustomError_85871744());
        require(bytes1(store_d >> 0x20), CustomError_85871744());
        require(bytes1(store_d >> 0x20), CustomError_c6a6aaef());
        require(arg0 > 0, CustomError_c6a6aaef());
        if (((var_f + 0x80) > 0xffffffffffffffff) | ((var_f + 0x80) < var_f)) {
            require(((var_f + 0x80) > 0xffffffffffffffff) | ((var_f + 0x80) < var_f), CustomError_d5ef09ba());
        }
        require(unresolved_ba76f5cc, CustomError_9cbc1de1());
        require(!(block.number > unresolved_ba76f5cc), CustomError_9cbc1de1());
        if (unresolved_ba76f5cc) {
        }
    }
    
    /// @custom:selector    0x6b3edef2
    /// @custom:signature   Unresolved_6b3edef2(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6b3edef2(uint256 arg0) public pure returns (uint256) {
        require(0x6b == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xa3e9ab80;
    }
    
    /// @custom:selector    0xbcd7e9a2
    /// @custom:signature   Unresolved_bcd7e9a2(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_bcd7e9a2(uint256 arg0) public pure returns (uint256) {
        require(0xe9 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x3463349140bb9846e737e654bd2fb69f96cd0c45;
    }
    
    /// @custom:selector    0x955c2312
    /// @custom:signature   Unresolved_955c2312() public view returns (uint256)
    function Unresolved_955c2312() public view returns (uint256) {
        require(!store_o);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x52892a147c99f59570749fe8e94a1487b1792b5e392b584149da9e4df5d6ecd3;
    }
    
    /// @custom:selector    0x1a612db6
    /// @custom:signature   Unresolved_1a612db6(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1a612db6(uint256 arg0) public payable {
        require(0x2d == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x3463349140bb9846e737e654bd2fb69f96cd0c45, CustomError_618bbdd5());
        store_d = 0x010000000000 | (uint248(store_d));
    }
    
    /// @custom:selector    0x43d6a572
    /// @custom:signature   Unresolved_43d6a572(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_43d6a572(uint256 arg0) public view returns (uint32) {
        require(0xa5 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return uint32(store_d);
    }
    
    /// @custom:selector    0xcaffadc5
    /// @custom:signature   Unresolved_caffadc5(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_caffadc5(uint256 arg0) public payable {
        require(0xca == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_5adf6387());
        require(msg.sender - 0x3463349140bb9846e737e654bd2fb69f96cd0c45, CustomError_5adf6387());
        require(bytes1(store_d >> 0x30), CustomError_5adf6387());
        require(!arg0, CustomError_5274afe7());
        require(0x0937bf > arg0, CustomError_5274afe7());
        store_a = arg0;
        store_p = arg0;
        unresolved_6508e0ae = 0xa3e9ab80;
        store_d = uint248(store_d);
        require(arg0 > (arg0 + 0xa3e9ab80), CustomError_5274afe7());
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_b = msg.sender;
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_23b872dd(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        store_d = 0x01000000000000 | (uint248(store_d));
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        store_d = 0x01000000000000 | (uint248(store_d));
    }
    
    /// @custom:selector    0x2926d73c
    /// @custom:signature   Unresolved_2926d73c() public payable
    function Unresolved_2926d73c() public payable {
        require(!store_q);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x3463349140bb9846e737e654bd2fb69f96cd0c45, CustomError_618bbdd5());
        store_d = uint248(store_d);
    }
    
    /// @custom:selector    0xf3122961
    /// @custom:signature   Unresolved_f3122961(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f3122961(uint256 arg0) public view returns (bool) {
        require(0xf3 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_d >> 0x30));
    }
    
    /// @custom:selector    0xc97f5722
    /// @custom:signature   Unresolved_c97f5722(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c97f5722(uint256 arg0) public view returns (bool) {
        require(0x57 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_d >> 0x28));
    }
    
    /// @custom:selector    0x3d52fa3a
    /// @custom:signature   Unresolved_3d52fa3a(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3d52fa3a(uint256 arg0) public pure returns (uint256) {
        require(0x3d == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0100;
    }
    
    /// @custom:selector    0xe92f3658
    /// @custom:signature   Unresolved_e92f3658(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_e92f3658(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(0x36 == msg.data[0]);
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
        require(((var_a.length * var_a.length) % var_b) - ((((var_b ^ (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a1f33c - var_b)) + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) * ((var_b ^ (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a1f33c - var_b)) + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        var_b = var_b;
        require(0 == (((var_b - (var_a.length % var_b)) % var_b) == arg1), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x05151b38
    /// @custom:signature   Unresolved_05151b38() public view returns (uint256)
    function Unresolved_05151b38() public view returns (uint256) {
        require(!store_r);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0xb7f4ac9e
    /// @custom:signature   Unresolved_b7f4ac9e(uint64 arg0) public view
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_b7f4ac9e(uint64 arg0) public view {
        require(!store_s);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint64(arg0)));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        uint256 var_a = var_a + 0x40;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(store_a > (store_a + unresolved_6508e0ae));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
        var_a = var_a + 0x01c0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0x652fb942
    /// @custom:signature   Unresolved_652fb942() public payable
    function Unresolved_652fb942() public payable {
        require(!store_t);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        store_d = (uint248(store_d)) | 0x010000000000;
        require(!(bytes1((uint248(store_d) | 0x010000000000) >> 0x30)), CustomError_9cbc1de1());
        require(msg.sender - 0x3463349140bb9846e737e654bd2fb69f96cd0c45, CustomError_9cbc1de1());
        require(unresolved_ba76f5cc, CustomError_9cbc1de1());
        require(!(block.number > unresolved_ba76f5cc), CustomError_9cbc1de1());
        unresolved_70cdf136 = uint96(unresolved_70cdf136);
        unresolved_ba76f5cc = 0;
        store_j = 0;
        require(unresolved_6508e0ae > (unresolved_6508e0ae + store_a), CustomError_5274afe7());
        store_d = uint248(store_d);
        unresolved_6508e0ae = 0;
        store_a = 0;
        store_j = 0;
        require(!(unresolved_6508e0ae + store_a), CustomError_5274afe7());
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_b = address(msg.sender);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_a9059cbb(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
    }
    
    /// @custom:selector    0xbc50b342
    /// @custom:signature   Unresolved_bc50b342(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_bc50b342(uint256 arg0) public view returns (uint256) {
        require(0xb3 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_p;
    }
    
    /// @custom:selector    0xcafe3c14
    /// @custom:signature   Unresolved_cafe3c14() public view returns (uint256)
    function Unresolved_cafe3c14() public view returns (uint256) {
        require(!store_w);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (store_d >> 0x20) {
            return 0;
            if (0 == (0x0937bf < store_a)) {
                return 0x0937bf;
                return store_a;
            }
        }
    }
    
    /// @custom:selector    0xe314c9c9
    /// @custom:signature   Unresolved_e314c9c9() public view returns (uint256)
    function Unresolved_e314c9c9() public view returns (uint256) {
        require(!store_x);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xa4bfeeb277fde24423c919b78d89ec6774ef183d476ef2d23f4d338041401dc6;
    }
    
    /// @custom:selector    0xbac06ac0
    /// @custom:signature   Unresolved_bac06ac0(uint0 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint0", "bytes0", "int0"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_bac06ac0(uint0 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(!store_y);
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
        if (((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - (((0x69a66f088ae7a253ffd377a61e484560 ^ (((var_b + 0x796be75d719d5fadefb53d9e39fdf99f5c418787bac26131983371e2fe2d5970) - 0x19ba0868) - var_b)) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - (((0x69a66f088ae7a253ffd377a61e484560 ^ (((var_b + 0x796be75d719d5fadefb53d9e39fdf99f5c418787bac26131983371e2fe2d5970) - 0x19ba0868) - var_b)) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b)) {
            require(((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - (((0x69a66f088ae7a253ffd377a61e484560 ^ (((var_b + 0x796be75d719d5fadefb53d9e39fdf99f5c418787bac26131983371e2fe2d5970) - 0x19ba0868) - var_b)) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - (((0x69a66f088ae7a253ffd377a61e484560 ^ (((var_b + 0x796be75d719d5fadefb53d9e39fdf99f5c418787bac26131983371e2fe2d5970) - 0x19ba0868) - var_b)) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        }
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[12560:12592];
        var_b = this.code[12592:12624];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = 0xa54f8e2700000000000000000000000000000000000000000000000000000000;
        var_b = this.code[12624:12656];
        var_b = this.code[12656:12688];
        var_b = this.code[12688:12720];
        var_b = this.code[12720:12752];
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
        var_b = this.code[12560:12592];
        var_b = this.code[12592:12624];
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
    
    /// @custom:selector    0x84cf95b5
    /// @custom:signature   Unresolved_84cf95b5() public view returns (uint256)
    function Unresolved_84cf95b5() public view returns (uint256) {
        require(!store_z);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0937bf;
    }
    
    /// @custom:selector    0xb82e577a
    /// @custom:signature   Unresolved_b82e577a(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b82e577a(uint256 arg0) public view returns (uint256) {
        require(0xb8 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_j;
    }
}