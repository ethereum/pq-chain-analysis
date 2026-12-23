// heimdall 0.9.2 (decompile), runtime code of 0x31b119e9ea2871abf500d257066d7bc4b287c4c2, read at block 26,680,000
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
    address public unresolved_ccc8cf77;
    bytes32 store_k;
    bytes32 store_v;
    uint256 public unresolved_1e6eeebc;
    uint256 public unresolved_1787cb28;
    bytes32 store_a;
    bytes32 store_b;
    bytes32 store_i;
    bytes32 store_g;
    bytes32 store_l;
    bytes32 store_n;
    bytes32 store_q;
    bytes32 store_r;
    bytes32 store_s;
    bytes32 store_t;
    uint256 store_d;
    
    error CustomError_00000000();
    
    /// @custom:selector    0x196de32c
    /// @custom:signature   Unresolved_196de32c() public view returns (uint256)
    function Unresolved_196de32c() public view returns (uint256) {
        require(!store_a);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xb27a34f9e395e080315b617f70663400e3aaad49d63ebccf0713a19f669d3067;
    }
    
    /// @custom:selector    0xca6423d6
    /// @custom:signature   Unresolved_ca6423d6(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ca6423d6(uint256 arg0) public payable {
        require(0xca == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_5adf6387());
        require(msg.sender - 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee, CustomError_5adf6387());
        require(bytes1(store_b >> 0x30), CustomError_5adf6387());
        require(!arg0, CustomError_5274afe7());
        require(0x10db06 > arg0, CustomError_5274afe7());
        store_c = arg0;
        store_d = arg0;
        unresolved_1e6eeebc = 0xa3e9ab80;
        store_b = uint248(store_b);
        require(arg0 > (arg0 + 0xa3e9ab80), CustomError_5274afe7());
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_b = msg.sender;
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_23b872dd(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        store_b = 0x01000000000000 | (uint248(store_b));
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        store_b = 0x01000000000000 | (uint248(store_b));
    }
    
    /// @custom:selector    0xfb4beb26
    /// @custom:signature   Unresolved_fb4beb26() public view returns (uint256)
    function Unresolved_fb4beb26() public view returns (uint256) {
        require(!store_f);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0xd4316e83
    /// @custom:signature   Unresolved_d4316e83(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d4316e83(uint256 arg0) public pure returns (uint256) {
        require(0x6e == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4b;
    }
    
    /// @custom:selector    0x5c9e908b
    /// @custom:signature   Unresolved_5c9e908b(uint64 arg0) public view
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_5c9e908b(uint64 arg0) public view {
        require(!store_k);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint64(arg0)));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        uint256 var_a = var_a + 0x40;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(store_c > (store_c + unresolved_1e6eeebc));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
        var_a = var_a + 0x01c0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0x9d7ca0a9
    /// @custom:signature   Unresolved_9d7ca0a9(uint0 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint0", "bytes0", "int0"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_9d7ca0a9(uint0 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(!store_m);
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
        if (((var_a.length * var_a.length) % var_b) - ((((0x1b35 + ((0x73b8 ^ (0x46b51b355a61126c19f3693956ccfb91 + ((var_b ^ 0x2b149d40ceb8aaae81be18991be06ac415d17bdf2a28914d020931d182b3a1bd) - 0xa6d1d12f2aadb415e994b42e779de5ea))) - 0xa503cf19)) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * ((0x1b35 + ((0x73b8 ^ (0x46b51b355a61126c19f3693956ccfb91 + ((var_b ^ 0x2b149d40ceb8aaae81be18991be06ac415d17bdf2a28914d020931d182b3a1bd) - 0xa6d1d12f2aadb415e994b42e779de5ea))) - 0xa503cf19)) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - (((((var_b ^ ((0x9c6253bf + (var_b ^ (0x7a6d9c69 ^ var_b))) - 0xab2e)) - 0x4db2) / var_b) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - (((((var_b ^ ((0x9c6253bf + (var_b ^ (0x7a6d9c69 ^ var_b))) - 0xab2e)) - 0x4db2) / var_b) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b)) {
            require(((var_a.length * var_a.length) % var_b) - ((((0x1b35 + ((0x73b8 ^ (0x46b51b355a61126c19f3693956ccfb91 + ((var_b ^ 0x2b149d40ceb8aaae81be18991be06ac415d17bdf2a28914d020931d182b3a1bd) - 0xa6d1d12f2aadb415e994b42e779de5ea))) - 0xa503cf19)) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * ((0x1b35 + ((0x73b8 ^ (0x46b51b355a61126c19f3693956ccfb91 + ((var_b ^ 0x2b149d40ceb8aaae81be18991be06ac415d17bdf2a28914d020931d182b3a1bd) - 0xa6d1d12f2aadb415e994b42e779de5ea))) - 0xa503cf19)) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - (((((var_b ^ ((0x9c6253bf + (var_b ^ (0x7a6d9c69 ^ var_b))) - 0xab2e)) - 0x4db2) / var_b) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - (((((var_b ^ ((0x9c6253bf + (var_b ^ (0x7a6d9c69 ^ var_b))) - 0xab2e)) - 0x4db2) / var_b) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        }
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[12921:12953];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = 0xa54f8e2700000000000000000000000000000000000000000000000000000000;
        var_b = this.code[12953:12985];
        var_b = this.code[12985:13017];
        var_b = this.code[13049:13081];
        var_b = this.code[13081:13113];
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
        var_b = this.code[12921:12953];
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
    
    /// @custom:selector    0xd1cf1f35
    /// @custom:signature   Unresolved_d1cf1f35() public view returns (uint256)
    function Unresolved_d1cf1f35() public view returns (uint256) {
        require(!store_n);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (store_b >> 0x20) {
            return 0;
            if (0 == (0x10db06 < store_c)) {
                return 0x10db06;
                return store_c;
            }
        }
    }
    
    /// @custom:selector    0x1d34a6de
    /// @custom:signature   Unresolved_1d34a6de() public view returns (uint256)
    function Unresolved_1d34a6de() public view returns (uint256) {
        require(!store_o);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x80;
    }
    
    /// @custom:selector    0xb01890bf
    /// @custom:signature   Unresolved_b01890bf() public view returns (uint256)
    function Unresolved_b01890bf() public view returns (uint256) {
        require(!store_p);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0xb8571060
    /// @custom:signature   Unresolved_b8571060(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b8571060(uint256 arg0) public view returns (uint256) {
        require(0xb8 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_l;
    }
    
    /// @custom:selector    0x86a1c202
    /// @custom:signature   Unresolved_86a1c202(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_86a1c202(uint256 arg0) public pure returns (uint256) {
        require(0x86 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x6b204b84
    /// @custom:signature   Unresolved_6b204b84(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6b204b84(uint256 arg0) public pure returns (uint256) {
        require(0x6b == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xa3e9ab80;
    }
    
    /// @custom:selector    0xe8eb464a
    /// @custom:signature   Unresolved_e8eb464a() public payable
    function Unresolved_e8eb464a() public payable {
        require(!store_r);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee, CustomError_618bbdd5());
        store_b = uint248(store_b);
    }
    
    /// @custom:selector    0x5a7c6bb0
    /// @custom:signature   Unresolved_5a7c6bb0(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5a7c6bb0(uint256 arg0) public view returns (uint256) {
        require(0x5a == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_c;
    }
    
    /// @custom:selector    0xf3f26087
    /// @custom:signature   Unresolved_f3f26087(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f3f26087(uint256 arg0) public view returns (bool) {
        require(0xf3 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_b >> 0x30));
    }
    
    /// @custom:selector    0x3dfdf395
    /// @custom:signature   Unresolved_3dfdf395(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3dfdf395(uint256 arg0) public pure returns (uint256) {
        require(0x3d == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0100;
    }
    
    /// @custom:selector    0xee86bc1b
    /// @custom:signature   Unresolved_ee86bc1b() public view returns (uint256)
    function Unresolved_ee86bc1b() public view returns (uint256) {
        require(!store_s);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xc4216b535c7a742c4774fc5680a3b84415523475;
    }
    
    /// @custom:selector    0x93c42d0c
    /// @custom:signature   Unresolved_93c42d0c(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_93c42d0c(uint256 arg0) public payable {
        require(0x2d == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee, CustomError_618bbdd5());
        store_b = 0x010000000000 | (uint248(store_b));
    }
    
    /// @custom:selector    0x81d702fb
    /// @custom:signature   Unresolved_81d702fb() public view returns (uint256)
    function Unresolved_81d702fb() public view returns (uint256) {
        require(!store_t);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x9a135e2218ba0ab594209a4257ebe8664e7c9aef20b3f6232c4d3a33f43419c0;
    }
    
    /// @custom:selector    0xa9cc3239
    /// @custom:signature   Unresolved_a9cc3239(uint256 arg0, uint256 arg1) public payable
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_a9cc3239(uint256 arg0, uint256 arg1) public payable {
        require(!store_u);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140, CustomError_a54f8e27());
        require(0x0104 > msg.data.length, CustomError_a54f8e27());
        require(0x0144 > msg.data.length, CustomError_a54f8e27());
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_f, var_g, var_h); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_i, var_j, var_f, var_g); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_f, var_g, var_h); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_i, var_j, var_f, var_g); // staticcall
        require(!(success & (bytes1((arg9 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg8 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_k = this.code[13145:13177];
        var_k = this.code[13209:13241];
        var_k = this.code[13241:13273];
        var_k = this.code[13273:13305];
        var_k = this.code[13305:13337];
        var_k = this.code[13337:13369];
        var_k = this.code[13369:13401];
        var_k = this.code[13401:13433];
        var_k = this.code[13465:13497];
        (bool success, bytes memory ret0) = address(0x08).Unresolved_097276ab(var_i, var_j, var_f, var_g, var_h, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
        require(!(var_x.length & (success)), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x8e6f576a
    /// @custom:signature   Unresolved_8e6f576a(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8e6f576a(uint256 arg0) public view returns (bool) {
        require(0x57 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_b >> 0x28));
    }
    
    /// @custom:selector    0x354fe43d
    /// @custom:signature   Unresolved_354fe43d() public view returns (uint256)
    function Unresolved_354fe43d() public view returns (uint256) {
        require(!store_v);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xc68a245378a2d0172c16945a7ac620a6b9310c9bf1992a129a904b15496eccfe;
    }
    
    /// @custom:selector    0x4aa8b98e
    /// @custom:signature   Unresolved_4aa8b98e(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4aa8b98e(uint256 arg0) public pure returns (uint256) {
        require(0xb9 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xbc868d5400b9be0bc08cc373b8f21f0ec61d96e922d6fc2231c2379300421a68;
    }
    
    /// @custom:selector    0x25d35d1e
    /// @custom:signature   Unresolved_25d35d1e(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_25d35d1e(uint256 arg0) public view returns (bool) {
        require(0x25 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_b >> 0x20));
    }
    
    /// @custom:selector    0xf5463899
    /// @custom:signature   Unresolved_f5463899() public view returns (uint256)
    function Unresolved_f5463899() public view returns (uint256) {
        require(!store_w);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48;
    }
    
    /// @custom:selector    0xbcc436e7
    /// @custom:signature   Unresolved_bcc436e7(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_bcc436e7(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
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
    
    /// @custom:selector    0xdd83b164
    /// @custom:signature   Unresolved_dd83b164(uint256 arg0, uint64 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_dd83b164(uint256 arg0, uint64 arg1) public view {
        require(0xdd == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(0x0104 > msg.data.length);
        require(0x0144 > msg.data.length);
        require(arg10 - (uint64(arg10)));
        require(!(bytes1(store_b >> 0x30)), CustomError_ded7c80c());
        require(address(unresolved_ccc8cf77) == msg.sender, CustomError_ded7c80c());
        require(!(address(unresolved_ccc8cf77) == msg.sender), CustomError_ded7c80c());
        require(!(uint64(arg10) < block.number), CustomError_7c54da14());
        require((block.number - (uint64(arg10))) > block.number, CustomError_bd929db1());
        require((block.number - (uint64(arg10))) > 0x80, CustomError_bd929db1());
        require(!(uint64(arg10) > store_l), CustomError_2ab5333f());
        require(!(blockhash(uint64(arg10))), CustomError_2ab5333f());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        uint256 var_c = var_c + 0x40;
        require(store_c > (store_c + unresolved_1e6eeebc), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        var_c = var_c + 0x01c0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        require(unresolved_1787cb28, CustomError_ded7c80c());
        require(!(!block.number > unresolved_1787cb28), CustomError_ded7c80c());
    }
    
    /// @custom:selector    0x88b5b32c
    /// @custom:signature   Unresolved_88b5b32c(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_88b5b32c(uint256 arg0) public view returns (uint256) {
        require(0xb3 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_d;
    }
    
    /// @custom:selector    0xbd25a5d9
    /// @custom:signature   Unresolved_bd25a5d9(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_bd25a5d9(uint256 arg0) public view returns (uint32) {
        require(0xa5 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return uint32(store_b);
    }
    
    /// @custom:selector    0xd1c98448
    /// @custom:signature   Unresolved_d1c98448(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d1c98448(uint256 arg0, uint256 arg1) public view {
        require(0x84 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_24793289());
        require(unresolved_1787cb28, CustomError_24793289());
        require(block.number > unresolved_1787cb28, CustomError_24793289());
        require(!(bytes1(store_b >> 0x30)), CustomError_24793289());
        require(bytes1(store_b >> 0x28), CustomError_24793289());
        require(unresolved_1787cb28, CustomError_253ef1d2());
        require(!(block.number > unresolved_1787cb28), CustomError_253ef1d2());
        require(arg0, CustomError_85871744());
        require(bytes1(store_b >> 0x20), CustomError_85871744());
        require(bytes1(store_b >> 0x20), CustomError_c6a6aaef());
        require(arg0 > 0, CustomError_c6a6aaef());
        if (((var_f + 0x80) > 0xffffffffffffffff) | ((var_f + 0x80) < var_f)) {
            require(((var_f + 0x80) > 0xffffffffffffffff) | ((var_f + 0x80) < var_f), CustomError_d5ef09ba());
        }
        require(unresolved_1787cb28, CustomError_9cbc1de1());
        require(!(block.number > unresolved_1787cb28), CustomError_9cbc1de1());
        if (unresolved_1787cb28) {
        }
    }
    
    /// @custom:selector    0x9d486b1b
    /// @custom:signature   Unresolved_9d486b1b() public payable
    function Unresolved_9d486b1b() public payable {
        require(!store_y);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        store_b = (uint248(store_b)) | 0x010000000000;
        require(!(bytes1((uint248(store_b) | 0x010000000000) >> 0x30)), CustomError_9cbc1de1());
        require(msg.sender - 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee, CustomError_9cbc1de1());
        require(unresolved_1787cb28, CustomError_9cbc1de1());
        require(!(block.number > unresolved_1787cb28), CustomError_9cbc1de1());
        unresolved_ccc8cf77 = uint96(unresolved_ccc8cf77);
        unresolved_1787cb28 = 0;
        store_l = 0;
        require(unresolved_1e6eeebc > (unresolved_1e6eeebc + store_c), CustomError_5274afe7());
        store_b = uint248(store_b);
        unresolved_1e6eeebc = 0;
        store_c = 0;
        store_l = 0;
        require(!(unresolved_1e6eeebc + store_c), CustomError_5274afe7());
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_b = address(msg.sender);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_a9059cbb(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
    }
    
    /// @custom:selector    0xb24da8ec
    /// @custom:signature   Unresolved_b24da8ec() public view returns (uint256)
    function Unresolved_b24da8ec() public view returns (uint256) {
        require(!store_z);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x10db06;
    }
    
    /// @custom:selector    0x538be9f0
    /// @custom:signature   Unresolved_538be9f0(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_538be9f0(uint256 arg0) public pure returns (uint256) {
        require(0xe9 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee;
    }
}