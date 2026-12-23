// heimdall 0.9.2 (decompile), runtime code of 0x76453317eae089e0d1a30ac45927e59fe12a3d09, read at block 26,680,000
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
    bytes32 store_p;
    bytes32 store_j;
    bytes32 store_k;
    bytes32 store_v;
    address public unresolved_bc921b83;
    bytes32 store_a;
    uint256 store_h;
    bytes32 store_b;
    bytes32 store_i;
    uint256 public unresolved_a29e7191;
    bytes32 store_l;
    bytes32 store_n;
    uint256 store_q;
    bytes32 store_r;
    bytes32 store_s;
    bytes32 store_t;
    bool public unresolved_97d96a40;
    
    error CustomError_00000000();
    
    /// @custom:selector    0x37422e39
    /// @custom:signature   Unresolved_37422e39() public view returns (uint256)
    function Unresolved_37422e39() public view returns (uint256) {
        require(!store_a);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48;
    }
    
    /// @custom:selector    0x2710de22
    /// @custom:signature   Unresolved_2710de22() public payable
    function Unresolved_2710de22() public payable {
        require(!store_b);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        store_c = (uint248(store_c)) | 0x010000000000;
        require(!(bytes1((uint248(store_c) | 0x010000000000) >> 0x30)), CustomError_9cbc1de1());
        require(msg.sender - 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee, CustomError_9cbc1de1());
        require(unresolved_97d96a40, CustomError_9cbc1de1());
        require(!(block.number > unresolved_97d96a40), CustomError_9cbc1de1());
        unresolved_bc921b83 = uint96(unresolved_bc921b83);
        unresolved_97d96a40 = 0;
        store_f = 0;
        require(unresolved_a29e7191 > (unresolved_a29e7191 + store_h), CustomError_5274afe7());
        store_c = uint248(store_c);
        unresolved_a29e7191 = 0;
        store_h = 0;
        store_f = 0;
        require(!(unresolved_a29e7191 + store_h), CustomError_5274afe7());
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_b = address(msg.sender);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_a9059cbb(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
    }
    
    /// @custom:selector    0xdee7150b
    /// @custom:signature   Unresolved_dee7150b() public view returns (uint256)
    function Unresolved_dee7150b() public view returns (uint256) {
        require(!store_i);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xdeadbb28e28e7b881255a84ff865ea08a207917a;
    }
    
    /// @custom:selector    0x47f96ec0
    /// @custom:signature   Unresolved_47f96ec0(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_47f96ec0(uint256 arg0) public pure returns (uint256) {
        require(0x6e == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4b;
    }
    
    /// @custom:selector    0x5a5fd678
    /// @custom:signature   Unresolved_5a5fd678(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5a5fd678(uint256 arg0) public view returns (uint256) {
        require(0x5a == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_h;
    }
    
    /// @custom:selector    0xb8535894
    /// @custom:signature   Unresolved_b8535894(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b8535894(uint256 arg0) public view returns (uint256) {
        require(0xb8 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_f;
    }
    
    /// @custom:selector    0xee43d5f1
    /// @custom:signature   Unresolved_ee43d5f1() public view returns (uint256)
    function Unresolved_ee43d5f1() public view returns (uint256) {
        require(!store_k);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x3c3de90d752224d4604ffd68182b4be616f5cf0d55e4625cc5cd77cac9402e55;
    }
    
    /// @custom:selector    0x8d45579f
    /// @custom:signature   Unresolved_8d45579f(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8d45579f(uint256 arg0) public view returns (bool) {
        require(0x57 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_c >> 0x28));
    }
    
    /// @custom:selector    0xdd6ab751
    /// @custom:signature   Unresolved_dd6ab751(uint256 arg0, uint64 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_dd6ab751(uint256 arg0, uint64 arg1) public view {
        require(0xdd == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(0x0104 > msg.data.length);
        require(0x0144 > msg.data.length);
        require(arg10 - (uint64(arg10)));
        require(!(bytes1(store_c >> 0x30)), CustomError_ded7c80c());
        require(address(unresolved_bc921b83) == msg.sender, CustomError_ded7c80c());
        require(!(address(unresolved_bc921b83) == msg.sender), CustomError_ded7c80c());
        require(!(uint64(arg10) < block.number), CustomError_7c54da14());
        require((block.number - (uint64(arg10))) > block.number, CustomError_bd929db1());
        require((block.number - (uint64(arg10))) > 0x80, CustomError_bd929db1());
        require(!(uint64(arg10) > store_f), CustomError_2ab5333f());
        require(!(blockhash(uint64(arg10))), CustomError_2ab5333f());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        uint256 var_c = var_c + 0x40;
        require(store_h > (store_h + unresolved_a29e7191), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        var_c = var_c + 0x01c0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        require(unresolved_97d96a40, CustomError_ded7c80c());
        require(!(!block.number > unresolved_97d96a40), CustomError_ded7c80c());
    }
    
    /// @custom:selector    0xcc3d87e2
    /// @custom:signature   Unresolved_cc3d87e2(uint0 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint0", "bytes0", "int0"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_cc3d87e2(uint0 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(!store_l);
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
        if (((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b)) {
            require(((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        }
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[12803:12835];
        var_b = this.code[12867:12899];
        var_b = this.code[12931:12963];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < ((0x100400302000202010400400810018542811e0483120108140c07110800084e2 | (0xfae7ba ^ (0x7be15d2b + (var_b + 0x30604e62e1318009b81041b68081501d0033a8486899609003e1d582a3e716b5)))) - 0x84ed)) & (success & ((arg4 < ((0x100400302000202010400400810018542811e0483120108140c07110800084e2 | (0xfae7ba ^ (0x7be15d2b + (var_b + 0x30604e62e1318009b81041b68081501d0033a8486899609003e1d582a3e716b5)))) - 0x84ed)) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = 0xa54f8e2700000000000000000000000000000000000000000000000000000000;
        var_b = this.code[12995:13027];
        var_b = this.code[13027:13059];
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
        var_b = this.code[12803:12835];
        var_b = this.code[12867:12899];
        var_b = this.code[12931:12963];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < ((0x100400302000202010400400810018542811e0483120108140c07110800084e2 | (0xfae7ba ^ (0x7be15d2b + (var_b + 0x30604e62e1318009b81041b68081501d0033a8486899609003e1d582a3e716b5)))) - 0x84ed)) & (success & ((arg4 < ((0x100400302000202010400400810018542811e0483120108140c07110800084e2 | (0xfae7ba ^ (0x7be15d2b + (var_b + 0x30604e62e1318009b81041b68081501d0033a8486899609003e1d582a3e716b5)))) - 0x84ed)) & (success)))) & (success))), CustomError_a54f8e27());
        if (!arg2) {
            require(!arg2);
            require(!arg2);
        }
    }
    
    /// @custom:selector    0xcefb2b14
    /// @custom:signature   Unresolved_cefb2b14(uint256 arg0, uint256 arg1) public payable
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_cefb2b14(uint256 arg0, uint256 arg1) public payable {
        require(!store_m);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140, CustomError_a54f8e27());
        require(0x0104 > msg.data.length, CustomError_a54f8e27());
        require(0x0144 > msg.data.length, CustomError_a54f8e27());
        var_b = this.code[13059:13091];
        var_b = this.code[13091:13123];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
        require(!(success & (bytes1((arg9 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg8 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = this.code[13187:13219];
        var_b = this.code[13219:13251];
        var_b = this.code[13251:13283];
        (bool success, bytes memory ret0) = address(0x08).Unresolved_097276ab(var_j, var_k, var_g, var_h, var_i, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
        require(!(var_x.length & (success)), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x6bbecda5
    /// @custom:signature   Unresolved_6bbecda5(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6bbecda5(uint256 arg0) public pure returns (uint256) {
        require(0x6b == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xa3e9ab80;
    }
    
    /// @custom:selector    0x13ce2e0e
    /// @custom:signature   Unresolved_13ce2e0e() public view returns (uint256)
    function Unresolved_13ce2e0e() public view returns (uint256) {
        require(!store_n);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x2572eee9e798066a78639cfb8623bb60fde23595b95bfccf70f3c86fc5fa0edd;
    }
    
    /// @custom:selector    0xf30bbb79
    /// @custom:signature   Unresolved_f30bbb79(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f30bbb79(uint256 arg0) public view returns (bool) {
        require(0xf3 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_c >> 0x30));
    }
    
    /// @custom:selector    0x0cd8a1f4
    /// @custom:signature   Unresolved_0cd8a1f4(uint64 arg0) public view
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_0cd8a1f4(uint64 arg0) public view {
        require(!store_p);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint64(arg0)));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        uint256 var_a = var_a + 0x40;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(store_h > (store_h + unresolved_a29e7191));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
        var_a = var_a + 0x01c0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0xca40f893
    /// @custom:signature   Unresolved_ca40f893(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ca40f893(uint256 arg0) public payable {
        require(0xca == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_5adf6387());
        require(msg.sender - 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee, CustomError_5adf6387());
        require(bytes1(store_c >> 0x30), CustomError_5adf6387());
        require(!arg0, CustomError_5274afe7());
        require(0x150e5d > arg0, CustomError_5274afe7());
        store_h = arg0;
        store_q = arg0;
        unresolved_a29e7191 = 0xa3e9ab80;
        store_c = uint248(store_c);
        require(arg0 > (arg0 + 0xa3e9ab80), CustomError_5274afe7());
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_b = msg.sender;
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_23b872dd(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        store_c = 0x01000000000000 | (uint248(store_c));
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        store_c = 0x01000000000000 | (uint248(store_c));
    }
    
    /// @custom:selector    0xa361a56c
    /// @custom:signature   Unresolved_a361a56c(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a361a56c(uint256 arg0) public view returns (uint32) {
        require(0xa5 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return uint32(store_c);
    }
    
    /// @custom:selector    0x25be008e
    /// @custom:signature   Unresolved_25be008e(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_25be008e(uint256 arg0) public view returns (bool) {
        require(0x25 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_c >> 0x20));
    }
    
    /// @custom:selector    0xf9b1bad1
    /// @custom:signature   Unresolved_f9b1bad1() public view returns (uint256)
    function Unresolved_f9b1bad1() public view returns (uint256) {
        require(!store_r);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x577af909
    /// @custom:signature   Unresolved_577af909() public view returns (uint256)
    function Unresolved_577af909() public view returns (uint256) {
        require(!store_s);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (store_c >> 0x20) {
            return 0;
            if (0 == (0x150e5d < store_h)) {
                return 0x150e5d;
                return store_h;
            }
        }
    }
    
    /// @custom:selector    0x926db9ff
    /// @custom:signature   Unresolved_926db9ff(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_926db9ff(uint256 arg0) public pure returns (uint256) {
        require(0xb9 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xc124c3c0e70646a5bede9b5596579c046a6498a896d5fd926fb08a2750d16b67;
    }
    
    /// @custom:selector    0x86333248
    /// @custom:signature   Unresolved_86333248(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_86333248(uint256 arg0) public pure returns (uint256) {
        require(0x86 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x549756c8
    /// @custom:signature   Unresolved_549756c8() public view returns (uint256)
    function Unresolved_549756c8() public view returns (uint256) {
        require(!store_t);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xf76722d5cdb794a6a4c17e8607802b450b1cf46ac0dae7ffb3960473a4dd9221;
    }
    
    /// @custom:selector    0x622ee93a
    /// @custom:signature   Unresolved_622ee93a(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_622ee93a(uint256 arg0) public pure returns (uint256) {
        require(0xe9 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee;
    }
    
    /// @custom:selector    0x3d1d2eca
    /// @custom:signature   Unresolved_3d1d2eca(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3d1d2eca(uint256 arg0) public pure returns (uint256) {
        require(0x3d == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0100;
    }
    
    /// @custom:selector    0x10da2db5
    /// @custom:signature   Unresolved_10da2db5(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_10da2db5(uint256 arg0) public payable {
        require(0x2d == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee, CustomError_618bbdd5());
        store_c = 0x010000000000 | (uint248(store_c));
    }
    
    /// @custom:selector    0x49aab309
    /// @custom:signature   Unresolved_49aab309(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_49aab309(uint256 arg0) public view returns (uint256) {
        require(0xb3 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_q;
    }
    
    /// @custom:selector    0xfce1316b
    /// @custom:signature   Unresolved_fce1316b() public view returns (uint256)
    function Unresolved_fce1316b() public view returns (uint256) {
        require(!store_u);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x80;
    }
    
    /// @custom:selector    0x87d99368
    /// @custom:signature   Unresolved_87d99368() public payable
    function Unresolved_87d99368() public payable {
        require(!store_v);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee, CustomError_618bbdd5());
        store_c = uint248(store_c);
    }
    
    /// @custom:selector    0x0a8736e5
    /// @custom:signature   Unresolved_0a8736e5(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_0a8736e5(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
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
        if (!((arg3 | arg2) | arg5) | arg4) {
        }
        var_b = var_b;
        require(0 == (((var_b - (var_a.length % var_b)) % var_b) == arg1), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x7d8b512d
    /// @custom:signature   Unresolved_7d8b512d() public view returns (uint256)
    function Unresolved_7d8b512d() public view returns (uint256) {
        require(!store_x);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x5a6a74f2
    /// @custom:signature   Unresolved_5a6a74f2() public view returns (uint256)
    function Unresolved_5a6a74f2() public view returns (uint256) {
        require(!store_y);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x150e5d;
    }
    
    /// @custom:selector    0xac9b84dc
    /// @custom:signature   Unresolved_ac9b84dc(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ac9b84dc(uint256 arg0, uint256 arg1) public view {
        require(0x84 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_253ef1d2());
        require(unresolved_97d96a40, CustomError_253ef1d2());
        require(block.number > unresolved_97d96a40, CustomError_253ef1d2());
        require(!(bytes1(store_c >> 0x30)), CustomError_253ef1d2());
        require(bytes1(store_c >> 0x28), CustomError_253ef1d2());
        require(unresolved_97d96a40, CustomError_253ef1d2());
        require(!(block.number > unresolved_97d96a40), CustomError_253ef1d2());
        require(arg0, CustomError_85871744());
        require(bytes1(store_c >> 0x20), CustomError_85871744());
        require(bytes1(store_c >> 0x20), CustomError_c6a6aaef());
        require(arg0 > 0, CustomError_c6a6aaef());
        if (((var_f + 0x80) > 0xffffffffffffffff) | ((var_f + 0x80) < var_f)) {
            require(((var_f + 0x80) > 0xffffffffffffffff) | ((var_f + 0x80) < var_f), CustomError_24793289());
        }
        require(unresolved_97d96a40, CustomError_9cbc1de1());
        require(!(block.number > unresolved_97d96a40), CustomError_9cbc1de1());
        if (unresolved_97d96a40) {
        }
    }
}