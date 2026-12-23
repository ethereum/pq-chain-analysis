// heimdall 0.9.2 (decompile), runtime code of 0x0c79f913e05fa33bd090e342fac8032ef90722fc, read at block 26,680,000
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
    uint256 store_c;
    bytes32 store_u;
    uint256 public unresolved_5ea1de94;
    bytes32 store_o;
    bytes32 store_m;
    bytes32 store_p;
    bytes32 store_j;
    bytes32 store_k;
    bytes32 store_v;
    bytes32 store_a;
    address public unresolved_27ede5a4;
    bytes32 store_b;
    bytes32 store_e;
    bytes32 store_i;
    bytes32 store_g;
    bytes32 store_l;
    bytes32 store_n;
    bytes32 store_q;
    bytes32 store_r;
    bytes32 store_s;
    bytes32 store_t;
    uint256 public unresolved_e0fb4c7e;
    
    error BondActive();
    
    /// @custom:selector    0xca3883fc
    /// @custom:signature   Unresolved_ca3883fc(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ca3883fc(uint256 arg0) public payable {
        require(0xca == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_5adf6387());
        require(msg.sender - 0x0f5a5994774544504d2dba88870a20d8cd37d21d, CustomError_5adf6387());
        require(bytes1(store_a >> 0x30), CustomError_5adf6387());
        require(!arg0, CustomError_5274afe7());
        require(0x2209b1 > arg0, CustomError_5274afe7());
        store_b = arg0;
        store_c = arg0;
        unresolved_e0fb4c7e = 0x0f4240;
        store_a = uint248(store_a);
        require(arg0 > (arg0 + 0x0f4240), CustomError_5274afe7());
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_b = msg.sender;
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_23b872dd(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        store_a = 0x01000000000000 | (uint248(store_a));
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        store_a = 0x01000000000000 | (uint248(store_a));
    }
    
    /// @custom:selector    0x25b31d9a
    /// @custom:signature   Unresolved_25b31d9a(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_25b31d9a(uint256 arg0) public view returns (bool) {
        require(0x25 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_a >> 0x20));
    }
    
    /// @custom:selector    0xf61ca9ea
    /// @custom:signature   Unresolved_f61ca9ea() public payable
    function Unresolved_f61ca9ea() public payable {
        require(!store_g);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        store_a = (uint248(store_a)) | 0x010000000000;
        require(!(bytes1((uint248(store_a) | 0x010000000000) >> 0x30)), CustomError_9cbc1de1());
        require(msg.sender - 0x0f5a5994774544504d2dba88870a20d8cd37d21d, CustomError_9cbc1de1());
        require(unresolved_5ea1de94, CustomError_9cbc1de1());
        require(!(block.number > unresolved_5ea1de94), CustomError_9cbc1de1());
        unresolved_27ede5a4 = uint96(unresolved_27ede5a4);
        unresolved_5ea1de94 = 0;
        store_i = 0;
        require(unresolved_e0fb4c7e > (unresolved_e0fb4c7e + store_b), CustomError_5274afe7());
        store_a = uint248(store_a);
        unresolved_e0fb4c7e = 0;
        store_b = 0;
        store_i = 0;
        require(!(unresolved_e0fb4c7e + store_b), CustomError_5274afe7());
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_b = address(msg.sender);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_a9059cbb(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
    }
    
    /// @custom:selector    0x867a52cc
    /// @custom:signature   Unresolved_867a52cc(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_867a52cc(uint256 arg0) public pure returns (uint256) {
        require(0x86 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x935136d3
    /// @custom:signature   Unresolved_935136d3(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_935136d3(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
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
        var_b = this.code[13487:13519];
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
        var_b = this.code[13487:13519];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        require(((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) % var_b) + (((var_b - (((0x53199bb317aff78e25d6d93b16af6c74b5fe16eddffa5d39d36584627f708106 + (0x07 * ((var_b | 0x1f875dd5a0a6e20e2e702540ec20078428e2d0700300c10014e2288a15b0ab1b) - 0x4a17527248ae2f02))) + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - (((0x53199bb317aff78e25d6d93b16af6c74b5fe16eddffa5d39d36584627f708106 + (0x07 * ((var_b | 0x1f875dd5a0a6e20e2e702540ec20078428e2d0700300c10014e2288a15b0ab1b) - 0x4a17527248ae2f02))) + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        var_b = var_b;
        require(0 == (((var_b - (var_a.length % var_b)) % var_b) == arg1), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x3e6389f9
    /// @custom:signature   Unresolved_3e6389f9() public view returns (uint256)
    function Unresolved_3e6389f9() public view returns (uint256) {
        require(!store_j);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0xa62084cf
    /// @custom:signature   Unresolved_a62084cf(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a62084cf(uint256 arg0, uint256 arg1) public view {
        require(0x84 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_253ef1d2());
        require(unresolved_5ea1de94, CustomError_253ef1d2());
        require(block.number > unresolved_5ea1de94, CustomError_253ef1d2());
        require(!(bytes1(store_a >> 0x30)), CustomError_253ef1d2());
        require(bytes1(store_a >> 0x28), CustomError_253ef1d2());
        require(unresolved_5ea1de94, CustomError_253ef1d2());
        require(!(block.number > unresolved_5ea1de94), CustomError_253ef1d2());
        require(arg0, CustomError_85871744());
        require(bytes1(store_a >> 0x20), CustomError_85871744());
        require(bytes1(store_a >> 0x20), CustomError_c6a6aaef());
        require(arg0 > 0, CustomError_c6a6aaef());
        if (((var_f + 0x80) > 0xffffffffffffffff) | ((var_f + 0x80) < var_f)) {
            require(((var_f + 0x80) > 0xffffffffffffffff) | ((var_f + 0x80) < var_f), CustomError_24793289());
        }
        require(unresolved_5ea1de94, CustomError_9cbc1de1());
        require(!(block.number > unresolved_5ea1de94), CustomError_9cbc1de1());
        if (unresolved_5ea1de94) {
        }
    }
    
    /// @custom:selector    0xe869d1b6
    /// @custom:signature   Unresolved_e869d1b6() public view returns (uint256)
    function Unresolved_e869d1b6() public view returns (uint256) {
        require(!store_k);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (store_a >> 0x20) {
            return 0;
            if (0 == (0x2209b1 < store_b)) {
                return 0x2209b1;
                return store_b;
            }
        }
    }
    
    /// @custom:selector    0x487e578e
    /// @custom:signature   Unresolved_487e578e(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_487e578e(uint256 arg0) public view returns (bool) {
        require(0x57 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_a >> 0x28));
    }
    
    /// @custom:selector    0xab97e528
    /// @custom:signature   Unresolved_ab97e528() public payable
    function Unresolved_ab97e528() public payable {
        require(!store_l);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x0f5a5994774544504d2dba88870a20d8cd37d21d, CustomError_618bbdd5());
        store_a = uint248(store_a);
    }
    
    /// @custom:selector    0xf3e20d40
    /// @custom:signature   Unresolved_f3e20d40(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f3e20d40(uint256 arg0) public view returns (bool) {
        require(0xf3 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_a >> 0x30));
    }
    
    /// @custom:selector    0x3d591012
    /// @custom:signature   Unresolved_3d591012(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3d591012(uint256 arg0) public pure returns (uint256) {
        require(0x3d == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0100;
    }
    
    /// @custom:selector    0x8e2d2d92
    /// @custom:signature   Unresolved_8e2d2d92(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8e2d2d92(uint256 arg0) public payable {
        require(0x2d == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x0f5a5994774544504d2dba88870a20d8cd37d21d, CustomError_618bbdd5());
        store_a = 0x010000000000 | (uint248(store_a));
    }
    
    /// @custom:selector    0xddbc96c9
    /// @custom:signature   Unresolved_ddbc96c9(uint256 arg0, uint64 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_ddbc96c9(uint256 arg0, uint64 arg1) public view {
        require(0xdd == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(0x0104 > msg.data.length);
        require(0x0144 > msg.data.length);
        require(arg10 - (uint64(arg10)));
        require(!(bytes1(store_a >> 0x30)), CustomError_ded7c80c());
        require(address(unresolved_27ede5a4) == msg.sender, CustomError_ded7c80c());
        require(!(address(unresolved_27ede5a4) == msg.sender), CustomError_ded7c80c());
        require(!(uint64(arg10) < block.number), CustomError_7c54da14());
        require((block.number - (uint64(arg10))) > block.number, CustomError_bd929db1());
        require((block.number - (uint64(arg10))) > 0x80, CustomError_bd929db1());
        require(!(uint64(arg10) > store_i), CustomError_2ab5333f());
        require(!(blockhash(uint64(arg10))), CustomError_2ab5333f());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        uint256 var_c = var_c + 0x40;
        require(store_b > (store_b + unresolved_e0fb4c7e), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        var_c = var_c + 0x01c0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        require(unresolved_5ea1de94, CustomError_ded7c80c());
        require(!(!block.number > unresolved_5ea1de94), CustomError_ded7c80c());
    }
    
    /// @custom:selector    0x79a1deef
    /// @custom:signature   Unresolved_79a1deef() public view returns (uint256)
    function Unresolved_79a1deef() public view returns (uint256) {
        require(!store_o);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48;
    }
    
    /// @custom:selector    0x64f1e663
    /// @custom:signature   Unresolved_64f1e663(uint256 arg0, uint256 arg1) public payable
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_64f1e663(uint256 arg0, uint256 arg1) public payable {
        require(!store_p);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140, CustomError_a54f8e27());
        require(0x0104 > msg.data.length, CustomError_a54f8e27());
        require(0x0144 > msg.data.length, CustomError_a54f8e27());
        var_a = this.code[13103:13135];
        var_a = this.code[13167:13199];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2688df35(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_2178551a(var_j, var_k, var_g, var_h); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_097d91d7(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_2178551a(var_j, var_k, var_g, var_h); // staticcall
        require(!(success & (bytes1((arg9 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg8 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_a = this.code[13199:13231];
        var_a = this.code[13263:13295];
        var_a = this.code[13295:13327];
        var_a = this.code[13327:13359];
        var_a = this.code[13359:13391];
        (bool success, bytes memory ret0) = address(0x08).Unresolved_2178551a(var_j, var_k, var_g, var_h, var_i, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
        require(!(var_x.length & (success)), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x1480aa9a
    /// @custom:signature   Unresolved_1480aa9a() public view returns (uint256)
    function Unresolved_1480aa9a() public view returns (uint256) {
        require(!store_q);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x84ecbee4e4c0b7ebbd44d58044256cbafe485e1854ec553890dcfcadcae2eff9;
    }
    
    /// @custom:selector    0xfced6e01
    /// @custom:signature   Unresolved_fced6e01(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fced6e01(uint256 arg0) public pure returns (uint256) {
        require(0x6e == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x19;
    }
    
    /// @custom:selector    0x70d6f809
    /// @custom:signature   Unresolved_70d6f809(uint64 arg0) public view
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_70d6f809(uint64 arg0) public view {
        require(!store_r);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint64(arg0)));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        uint256 var_a = var_a + 0x40;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(store_b > (store_b + unresolved_e0fb4c7e));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
        var_a = var_a + 0x01c0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0x3f96c001
    /// @custom:signature   Unresolved_3f96c001(uint0 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint0", "bytes0", "int0"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_3f96c001(uint0 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(!store_s);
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
        var_b = this.code[13487:13519];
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
        var_b = this.code[13487:13519];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        if (((var_a.length * var_a.length) % var_b) - ((((var_b + 0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa2800553f6c2e81e2c) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * ((var_b + 0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa2800553f6c2e81e2c) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b)) {
            require(((var_a.length * var_a.length) % var_b) - ((((var_b + 0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa2800553f6c2e81e2c) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * ((var_b + 0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa2800553f6c2e81e2c) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        }
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[12719:12751];
        var_b = this.code[12751:12783];
        var_b = this.code[12783:12815];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2688df35(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_2178551a(var_k, var_l, var_m, var_n); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_097d91d7(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_2178551a(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = 0xa54f8e2700000000000000000000000000000000000000000000000000000000;
        var_b = this.code[12815:12847];
        var_b = this.code[12847:12879];
        var_b = this.code[12879:12911];
        var_b = this.code[13039:13071];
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
        var_b = this.code[13487:13519];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[12719:12751];
        var_b = this.code[12751:12783];
        var_b = this.code[12783:12815];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2688df35(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_2178551a(var_k, var_l, var_m, var_n); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_097d91d7(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_2178551a(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        if (!arg2) {
            require(!arg2);
            require(!arg2);
        }
    }
    
    /// @custom:selector    0x9e7d47f1
    /// @custom:signature   Unresolved_9e7d47f1() public view returns (uint256)
    function Unresolved_9e7d47f1() public view returns (uint256) {
        require(!store_t);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x470269f80115f2df13a0900269f7594b0a82cca80a3910c9a245cc97bd630a32;
    }
    
    /// @custom:selector    0x0974e9db
    /// @custom:signature   Unresolved_0974e9db(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0974e9db(uint256 arg0) public pure returns (uint256) {
        require(0xe9 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0f5a5994774544504d2dba88870a20d8cd37d21d;
    }
    
    /// @custom:selector    0x13bc1e4e
    /// @custom:signature   Unresolved_13bc1e4e() public view returns (uint256)
    function Unresolved_13bc1e4e() public view returns (uint256) {
        require(!store_u);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x80;
    }
    
    /// @custom:selector    0x2fa8b359
    /// @custom:signature   Unresolved_2fa8b359(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2fa8b359(uint256 arg0) public view returns (uint256) {
        require(0xb3 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_c;
    }
    
    /// @custom:selector    0x6b690f8a
    /// @custom:signature   Unresolved_6b690f8a(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6b690f8a(uint256 arg0) public pure returns (uint256) {
        require(0x6b == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0f4240;
    }
    
    /// @custom:selector    0xb8a38ce8
    /// @custom:signature   Unresolved_b8a38ce8(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b8a38ce8(uint256 arg0) public view returns (uint256) {
        require(0xb8 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_i;
    }
    
    /// @custom:selector    0xd2eeb959
    /// @custom:signature   Unresolved_d2eeb959(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d2eeb959(uint256 arg0) public pure returns (uint256) {
        require(0xb9 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x6a80072541d089c257236a8eabb3b6bf123ddaf79f1c0f142c97567eb54eb94a;
    }
    
    /// @custom:selector    0x5a05b8e8
    /// @custom:signature   Unresolved_5a05b8e8(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5a05b8e8(uint256 arg0) public view returns (uint256) {
        require(0x5a == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_b;
    }
    
    /// @custom:selector    0xa033946b
    /// @custom:signature   Unresolved_a033946b() public view returns (uint256)
    function Unresolved_a033946b() public view returns (uint256) {
        require(!store_w);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x2209b1;
    }
    
    /// @custom:selector    0x5c32ad6c
    /// @custom:signature   Unresolved_5c32ad6c() public view returns (uint256)
    function Unresolved_5c32ad6c() public view returns (uint256) {
        require(!store_x);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x111308fffffb259485c5790a3161f5d81e56c537;
    }
    
    /// @custom:selector    0x4d468998
    /// @custom:signature   Unresolved_4d468998() public view returns (uint256)
    function Unresolved_4d468998() public view returns (uint256) {
        require(!store_y);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0xd952a5ef
    /// @custom:signature   Unresolved_d952a5ef(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d952a5ef(uint256 arg0) public view returns (uint32) {
        require(0xa5 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return uint32(store_a);
    }
    
    /// @custom:selector    0x1d3c0b1b
    /// @custom:signature   Unresolved_1d3c0b1b() public view returns (uint256)
    function Unresolved_1d3c0b1b() public view returns (uint256) {
        require(!store_z);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x6187cf6ddb993e36f064caa6b9e88910a962265212f1a81d8e7387e508b83d23;
    }
}