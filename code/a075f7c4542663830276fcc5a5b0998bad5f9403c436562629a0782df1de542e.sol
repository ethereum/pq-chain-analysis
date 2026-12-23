// heimdall 0.9.2 (decompile), runtime code of 0x9e84f5ae2cae54e3f58328a8b74b118ce24880f5, read at block 26,680,000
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
    uint256 store_m;
    bytes32 store_p;
    bytes32 store_j;
    bytes32 store_k;
    bytes32 store_v;
    bytes32 store_a;
    bytes32 store_e;
    bytes32 store_b;
    bool public unresolved_c641ef9a;
    bytes32 store_i;
    bytes32 store_g;
    bytes32 store_l;
    uint256 public unresolved_e6ff3478;
    bytes32 store_q;
    bytes32 store_r;
    bytes32 store_s;
    address public unresolved_9ed996d9;
    bytes32 store_d;
    
    error BondActive();
    
    /// @custom:selector    0x8687e67d
    /// @custom:signature   Unresolved_8687e67d(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8687e67d(uint256 arg0) public pure returns (uint256) {
        require(0x86 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x24d82884
    /// @custom:signature   Unresolved_24d82884() public view returns (uint256)
    function Unresolved_24d82884() public view returns (uint256) {
        require(!store_a);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x80;
    }
    
    /// @custom:selector    0x03c861c5
    /// @custom:signature   Unresolved_03c861c5() public view returns (uint256)
    function Unresolved_03c861c5() public view returns (uint256) {
        require(!store_b);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x11bd1d;
    }
    
    /// @custom:selector    0xf37e4427
    /// @custom:signature   Unresolved_f37e4427(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f37e4427(uint256 arg0) public view returns (bool) {
        require(0xf3 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_c >> 0x30));
    }
    
    /// @custom:selector    0x9f440516
    /// @custom:signature   Unresolved_9f440516() public view returns (uint256)
    function Unresolved_9f440516() public view returns (uint256) {
        require(!store_d);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x1fb274ab671bdacc7dd0163cba207084ee30b2d310a450a462a5a958dc73e062;
    }
    
    /// @custom:selector    0xbe90e495
    /// @custom:signature   Unresolved_be90e495() public view returns (uint256)
    function Unresolved_be90e495() public view returns (uint256) {
        require(!store_e);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x3bb1a9d2
    /// @custom:signature   Unresolved_3bb1a9d2() public view returns (uint256)
    function Unresolved_3bb1a9d2() public view returns (uint256) {
        require(!store_f);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48;
    }
    
    /// @custom:selector    0x5a5d8268
    /// @custom:signature   Unresolved_5a5d8268(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5a5d8268(uint256 arg0) public view returns (uint256) {
        require(0x5a == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_g;
    }
    
    /// @custom:selector    0xc2a85799
    /// @custom:signature   Unresolved_c2a85799(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c2a85799(uint256 arg0) public view returns (bool) {
        require(0x57 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_c >> 0x28));
    }
    
    /// @custom:selector    0xdd3b846f
    /// @custom:signature   Unresolved_dd3b846f(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_dd3b846f(uint256 arg0, uint256 arg1) public view {
        require(0x84 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_24793289());
        require(unresolved_c641ef9a, CustomError_24793289());
        require(block.number > unresolved_c641ef9a, CustomError_24793289());
        require(!(bytes1(store_c >> 0x30)), CustomError_24793289());
        require(bytes1(store_c >> 0x28), CustomError_24793289());
        require(unresolved_c641ef9a, CustomError_253ef1d2());
        require(!(block.number > unresolved_c641ef9a), CustomError_253ef1d2());
        require(arg0, CustomError_85871744());
        require(bytes1(store_c >> 0x20), CustomError_85871744());
        require(bytes1(store_c >> 0x20), CustomError_c6a6aaef());
        require(arg0 > 0, CustomError_c6a6aaef());
        if (((var_f + 0x80) > 0xffffffffffffffff) | ((var_f + 0x80) < var_f)) {
            require(((var_f + 0x80) > 0xffffffffffffffff) | ((var_f + 0x80) < var_f), CustomError_d5ef09ba());
        }
        require(unresolved_c641ef9a, CustomError_9cbc1de1());
        require(!(block.number > unresolved_c641ef9a), CustomError_9cbc1de1());
        if (unresolved_c641ef9a) {
        }
    }
    
    /// @custom:selector    0x383bf7d3
    /// @custom:signature   Unresolved_383bf7d3(uint256 arg0, uint256 arg1) public payable
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_383bf7d3(uint256 arg0, uint256 arg1) public payable {
        require(!store_j);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140, CustomError_a54f8e27());
        require(0x0104 > msg.data.length, CustomError_a54f8e27());
        require(0x0144 > msg.data.length, CustomError_a54f8e27());
        var_d = this.code[13191:13223];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
        require(!(success & (bytes1((arg9 < (((0x81e6 ^ (0x8fab36cbc9c00820a1dbb426e447e56024367e491135efd7b0f925a5c2cdb069 ^ (0x800b0cce7b601508c289984422255b0c4e2424401640424a45b0801010112401 | (var_d / 0x02)))) - 0x4e9c4ba2d4ef36debb0626b50529660141df60b8ae400ff8791ae6c5dd251778) - 0x4208c544034eefc9)) & (success & ((arg8 < (((0x81e6 ^ (0x8fab36cbc9c00820a1dbb426e447e56024367e491135efd7b0f925a5c2cdb069 ^ (0x800b0cce7b601508c289984422255b0c4e2424401640424a45b0801010112401 | (var_d / 0x02)))) - 0x4e9c4ba2d4ef36debb0626b50529660141df60b8ae400ff8791ae6c5dd251778) - 0x4208c544034eefc9)) & (success)))) & (success))), CustomError_a54f8e27());
        var_d = this.code[13223:13255];
        var_d = this.code[13255:13287];
        var_d = this.code[13287:13319];
        (bool success, bytes memory ret0) = address(0x08).Unresolved_097276ab(var_j, var_k, var_g, var_h, var_i, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
        require(!(var_x.length & (success)), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x6be09303
    /// @custom:signature   Unresolved_6be09303(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6be09303(uint256 arg0) public pure returns (uint256) {
        require(0x6b == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x01f0af7d40;
    }
    
    /// @custom:selector    0xb85e448b
    /// @custom:signature   Unresolved_b85e448b(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b85e448b(uint256 arg0) public view returns (uint256) {
        require(0xb8 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_k;
    }
    
    /// @custom:selector    0x8d363375
    /// @custom:signature   Unresolved_8d363375() public view returns (uint256)
    function Unresolved_8d363375() public view returns (uint256) {
        require(!store_l);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0xca785126
    /// @custom:signature   Unresolved_ca785126(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ca785126(uint256 arg0) public payable {
        require(0xca == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_5adf6387());
        require(msg.sender - 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee, CustomError_5adf6387());
        require(bytes1(store_c >> 0x30), CustomError_5adf6387());
        require(!arg0, CustomError_5274afe7());
        require(0x11bd1d > arg0, CustomError_5274afe7());
        store_g = arg0;
        store_m = arg0;
        unresolved_e6ff3478 = 0x01f0af7d40;
        store_c = uint248(store_c);
        require(arg0 > (arg0 + 0x01f0af7d40), CustomError_5274afe7());
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_b = msg.sender;
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_23b872dd(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        store_c = 0x01000000000000 | (uint248(store_c));
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        store_c = 0x01000000000000 | (uint248(store_c));
    }
    
    /// @custom:selector    0x31fdef03
    /// @custom:signature   Unresolved_31fdef03(uint0 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint0", "bytes0", "int0"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_31fdef03(uint0 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(!store_o);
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
        if (((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * ((0xc8509fecb9562bf5a64bb48a3d5c1aa4 + (var_b + 0x2465f738124bc0b31f99828eb261711c29e36a1dceba17ac9a5bee5c9896f530)) - 0xf401a8c5311a208967493cd830e018bf5ab29f791f9e7915048716d094cda9ae) % var_b) * arg1) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * ((0xc8509fecb9562bf5a64bb48a3d5c1aa4 + (var_b + 0x2465f738124bc0b31f99828eb261711c29e36a1dceba17ac9a5bee5c9896f530)) - 0xf401a8c5311a208967493cd830e018bf5ab29f791f9e7915048716d094cda9ae) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((((var_b + 0x29d638f64554405c896e042dbc4126e09af56d3bda708acae812fdd4a05e59a9) - 0xfa08fe339f139f079e4a6e252998cc77aac3a32f572bd89090952ec44da55b0e) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + (((((arg2 >> 0x02) * arg1) % var_b) * ((0xc8509fecb9562bf5a64bb48a3d5c1aa4 + (var_b + 0x2465f738124bc0b31f99828eb261711c29e36a1dceba17ac9a5bee5c9896f530)) - 0xf401a8c5311a208967493cd830e018bf5ab29f791f9e7915048716d094cda9ae) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((((var_b + 0x29d638f64554405c896e042dbc4126e09af56d3bda708acae812fdd4a05e59a9) - 0xfa08fe339f139f079e4a6e252998cc77aac3a32f572bd89090952ec44da55b0e) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + (((((arg2 >> 0x02) * arg1) % var_b) * ((0xc8509fecb9562bf5a64bb48a3d5c1aa4 + (var_b + 0x2465f738124bc0b31f99828eb261711c29e36a1dceba17ac9a5bee5c9896f530)) - 0xf401a8c5311a208967493cd830e018bf5ab29f791f9e7915048716d094cda9ae) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b)) {
            require(((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * ((0xc8509fecb9562bf5a64bb48a3d5c1aa4 + (var_b + 0x2465f738124bc0b31f99828eb261711c29e36a1dceba17ac9a5bee5c9896f530)) - 0xf401a8c5311a208967493cd830e018bf5ab29f791f9e7915048716d094cda9ae) % var_b) * arg1) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * ((0xc8509fecb9562bf5a64bb48a3d5c1aa4 + (var_b + 0x2465f738124bc0b31f99828eb261711c29e36a1dceba17ac9a5bee5c9896f530)) - 0xf401a8c5311a208967493cd830e018bf5ab29f791f9e7915048716d094cda9ae) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((((var_b + 0x29d638f64554405c896e042dbc4126e09af56d3bda708acae812fdd4a05e59a9) - 0xfa08fe339f139f079e4a6e252998cc77aac3a32f572bd89090952ec44da55b0e) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + (((((arg2 >> 0x02) * arg1) % var_b) * ((0xc8509fecb9562bf5a64bb48a3d5c1aa4 + (var_b + 0x2465f738124bc0b31f99828eb261711c29e36a1dceba17ac9a5bee5c9896f530)) - 0xf401a8c5311a208967493cd830e018bf5ab29f791f9e7915048716d094cda9ae) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((((var_b + 0x29d638f64554405c896e042dbc4126e09af56d3bda708acae812fdd4a05e59a9) - 0xfa08fe339f139f079e4a6e252998cc77aac3a32f572bd89090952ec44da55b0e) + (((((arg1 * arg1) % var_b) * arg1) % var_b) + (((((arg2 >> 0x02) * arg1) % var_b) * ((0xc8509fecb9562bf5a64bb48a3d5c1aa4 + (var_b + 0x2465f738124bc0b31f99828eb261711c29e36a1dceba17ac9a5bee5c9896f530)) - 0xf401a8c5311a208967493cd830e018bf5ab29f791f9e7915048716d094cda9ae) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        }
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[12775:12807];
        var_b = this.code[12871:12903];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[12935:12967];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < (var_b ^ (0x44c13ca8 + (0x2260308001184005240000501d0833684800a0200100a00107318b5060 | (0x30644e72a1012028b01041b2818108482830804879b9509050d63a86fc373ef4 - var_b))))) & (success & ((arg4 < (var_b ^ (0x44c13ca8 + (0x2260308001184005240000501d0833684800a0200100a00107318b5060 | (0x30644e72a1012028b01041b2818108482830804879b9509050d63a86fc373ef4 - var_b))))) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = 0xa54f8e2700000000000000000000000000000000000000000000000000000000;
        var_b = this.code[12967:12999];
        var_b = this.code[13031:13063];
        var_b = this.code[13063:13095];
        var_b = this.code[13127:13159];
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
        var_b = this.code[12775:12807];
        var_b = this.code[12871:12903];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[12935:12967];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < (var_b ^ (0x44c13ca8 + (0x2260308001184005240000501d0833684800a0200100a00107318b5060 | (0x30644e72a1012028b01041b2818108482830804879b9509050d63a86fc373ef4 - var_b))))) & (success & ((arg4 < (var_b ^ (0x44c13ca8 + (0x2260308001184005240000501d0833684800a0200100a00107318b5060 | (0x30644e72a1012028b01041b2818108482830804879b9509050d63a86fc373ef4 - var_b))))) & (success)))) & (success))), CustomError_a54f8e27());
        if (!arg2) {
            require(!arg2);
            require(!arg2);
        }
    }
    
    /// @custom:selector    0x73d18b34
    /// @custom:signature   Unresolved_73d18b34() public view returns (uint256)
    function Unresolved_73d18b34() public view returns (uint256) {
        require(!store_p);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x685e79ef71eac7ca35bd494d6779ff8994056c096d2b9618ac8b774631fd8443;
    }
    
    /// @custom:selector    0x3fea2dde
    /// @custom:signature   Unresolved_3fea2dde(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3fea2dde(uint256 arg0) public payable {
        require(0x2d == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee, CustomError_618bbdd5());
        store_c = 0x010000000000 | (uint248(store_c));
    }
    
    /// @custom:selector    0x25dee810
    /// @custom:signature   Unresolved_25dee810(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_25dee810(uint256 arg0) public view returns (bool) {
        require(0x25 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_c >> 0x20));
    }
    
    /// @custom:selector    0x5603a54d
    /// @custom:signature   Unresolved_5603a54d(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5603a54d(uint256 arg0) public view returns (uint32) {
        require(0xa5 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return uint32(store_c);
    }
    
    /// @custom:selector    0x44b21c50
    /// @custom:signature   Unresolved_44b21c50() public view returns (uint256)
    function Unresolved_44b21c50() public view returns (uint256) {
        require(!store_q);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x58cb02f8ddf4de6b4b2a2ab7216087e7355f0a31;
    }
    
    /// @custom:selector    0x5babb9a1
    /// @custom:signature   Unresolved_5babb9a1(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5babb9a1(uint256 arg0) public pure returns (uint256) {
        require(0xb9 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xc744248888d3e483052aac9a24b18e97de8468d5f11ad07f84eccc89bc87c3d3;
    }
    
    /// @custom:selector    0xaa7fb351
    /// @custom:signature   Unresolved_aa7fb351(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_aa7fb351(uint256 arg0) public view returns (uint256) {
        require(0xb3 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_m;
    }
    
    /// @custom:selector    0xb731a037
    /// @custom:signature   Unresolved_b731a037() public view returns (uint256)
    function Unresolved_b731a037() public view returns (uint256) {
        require(!store_r);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4514d809879fccf7d5997fc65d2fab218a0d9ee5e9b3f7186254d43a3fbe60a7;
    }
    
    /// @custom:selector    0x74d4e825
    /// @custom:signature   Unresolved_74d4e825() public payable
    function Unresolved_74d4e825() public payable {
        require(!store_s);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee, CustomError_618bbdd5());
        store_c = uint248(store_c);
    }
    
    /// @custom:selector    0xdd921bd5
    /// @custom:signature   Unresolved_dd921bd5(uint256 arg0, uint64 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_dd921bd5(uint256 arg0, uint64 arg1) public view {
        require(0xdd == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(0x0104 > msg.data.length);
        require(0x0144 > msg.data.length);
        require(arg10 - (uint64(arg10)));
        require(!(bytes1(store_c >> 0x30)), CustomError_ded7c80c());
        require(address(unresolved_9ed996d9) == msg.sender, CustomError_ded7c80c());
        require(!(address(unresolved_9ed996d9) == msg.sender), CustomError_ded7c80c());
        require(!(uint64(arg10) < block.number), CustomError_7c54da14());
        require((block.number - (uint64(arg10))) > block.number, CustomError_bd929db1());
        require((block.number - (uint64(arg10))) > 0x80, CustomError_bd929db1());
        require(!(uint64(arg10) > store_k), CustomError_2ab5333f());
        require(!(blockhash(uint64(arg10))), CustomError_2ab5333f());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        uint256 var_c = var_c + 0x40;
        require(store_g > (store_g + unresolved_e6ff3478), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        var_c = var_c + 0x01c0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        require(unresolved_c641ef9a, CustomError_ded7c80c());
        require(!(!block.number > unresolved_c641ef9a), CustomError_ded7c80c());
    }
    
    /// @custom:selector    0x8b316eb1
    /// @custom:signature   Unresolved_8b316eb1(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8b316eb1(uint256 arg0) public pure returns (uint256) {
        require(0x6e == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4b;
    }
    
    /// @custom:selector    0xe58f9b54
    /// @custom:signature   Unresolved_e58f9b54() public payable
    function Unresolved_e58f9b54() public payable {
        require(!store_v);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        store_c = (uint248(store_c)) | 0x010000000000;
        require(!(bytes1((uint248(store_c) | 0x010000000000) >> 0x30)), CustomError_9cbc1de1());
        require(msg.sender - 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee, CustomError_9cbc1de1());
        require(unresolved_c641ef9a, CustomError_9cbc1de1());
        require(!(block.number > unresolved_c641ef9a), CustomError_9cbc1de1());
        unresolved_9ed996d9 = uint96(unresolved_9ed996d9);
        unresolved_c641ef9a = 0;
        store_k = 0;
        require(unresolved_e6ff3478 > (unresolved_e6ff3478 + store_g), CustomError_5274afe7());
        store_c = uint248(store_c);
        unresolved_e6ff3478 = 0;
        store_g = 0;
        store_k = 0;
        require(!(unresolved_e6ff3478 + store_g), CustomError_5274afe7());
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_b = address(msg.sender);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_a9059cbb(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
    }
    
    /// @custom:selector    0x8306360e
    /// @custom:signature   Unresolved_8306360e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_8306360e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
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
        var_b = this.code[13351:13383];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        require(((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        var_b = var_b;
        require(0 == (((var_b - (var_a.length % var_b)) % var_b) == arg1), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0xa7c9a5ab
    /// @custom:signature   Unresolved_a7c9a5ab() public view returns (uint256)
    function Unresolved_a7c9a5ab() public view returns (uint256) {
        require(!store_w);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (store_c >> 0x20) {
            return 0;
            if (0 == (0x11bd1d < store_g)) {
                return 0x11bd1d;
                return store_g;
            }
        }
    }
    
    /// @custom:selector    0x0a81e907
    /// @custom:signature   Unresolved_0a81e907(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0a81e907(uint256 arg0) public pure returns (uint256) {
        require(0xe9 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee;
    }
    
    /// @custom:selector    0x3d93dbcd
    /// @custom:signature   Unresolved_3d93dbcd(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3d93dbcd(uint256 arg0) public pure returns (uint256) {
        require(0x3d == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0100;
    }
    
    /// @custom:selector    0xa7d293e5
    /// @custom:signature   Unresolved_a7d293e5(uint64 arg0) public view
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_a7d293e5(uint64 arg0) public view {
        require(!store_z);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint64(arg0)));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        uint256 var_a = var_a + 0x40;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(store_g > (store_g + unresolved_e6ff3478));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
        var_a = var_a + 0x01c0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
}