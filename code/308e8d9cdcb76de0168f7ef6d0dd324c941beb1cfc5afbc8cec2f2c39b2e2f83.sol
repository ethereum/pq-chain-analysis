// heimdall 0.9.2 (decompile), runtime code of 0x23c24e4ff53079dece4f7efe792c065e2600f258, read at block 26,680,000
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
    uint256 public unresolved_3565a4bd;
    mapping(bytes32 => bytes32) storage_map_p;
    bytes32 unresolved_155a8fccb;
    bytes32 unresolved_155a8fcca;
    bytes32 unresolved_155a8fccd;
    bytes32 unresolved_155a8fcce;
    bytes32 store_v;
    bytes32 store_x;
    bytes32 store_j;
    mapping(bytes32 => bytes32) storage_map_m;
    bytes32 store_n;
    uint256 public unresolved_6870ca52;
    bytes32 store_s;
    bytes32 store_z;
    bytes32 store_r;
    bytes32 unresolved_155a8fccc;
    bytes32 store_d;
    uint256 public unresolved_43116246;
    bytes32 store_u;
    bytes32 store_f;
    bytes32 store_o;
    bytes32 store_k;
    bool public unresolved_155a8fcc;
    bytes32 store_y;
    bytes32 store_e;
    bytes32 store_b;
    bytes32 store_i;
    uint256 public unresolved_9af50117;
    bytes32 store_l;
    bytes32 store_q;
    bytes32 store_t;
    
    error CustomError_00000000();
    
    /// @custom:selector    0x4c112b9c
    /// @custom:signature   Unresolved_4c112b9c(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4c112b9c(uint256 arg0) public payable {
        require(0x2b == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        unresolved_155a8fcc = (uint248(unresolved_155a8fcc)) | 0x010000000000;
        require(!(bytes1((uint248(unresolved_155a8fcc) | 0x010000000000) >> 0x30)), CustomError_5274afe7());
        require(msg.sender - 0x934c3dc3f8ac62bd1964addcb1d8857d20d8ee0e, CustomError_5274afe7());
        require(store_b, CustomError_5274afe7());
        require(unresolved_43116246 > (unresolved_43116246 + 0x96), CustomError_5274afe7());
        require(!(block.number > (unresolved_43116246 + 0x96)), CustomError_5274afe7());
        require(store_b > store_d, CustomError_5274afe7());
        store_e = store_b;
        store_f = uint96(store_f);
        store_b = 0;
        unresolved_43116246 = 0;
        require(unresolved_9af50117 > (unresolved_9af50117 + unresolved_6870ca52), CustomError_5274afe7());
        unresolved_155a8fcc = uint248(unresolved_155a8fcc);
        unresolved_9af50117 = 0;
        unresolved_6870ca52 = 0;
        unresolved_43116246 = 0;
        require(!(unresolved_9af50117 + unresolved_6870ca52), CustomError_5274afe7());
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_b = address(msg.sender);
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).many_msg_babbage(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xdac17f958d2ee523a2206206994597c13d831ec7).code.length) & (success)), CustomError_5274afe7());
        require(store_b, CustomError_9cbc1de1());
    }
    
    /// @custom:selector    0xca724106
    /// @custom:signature   Unresolved_ca724106(uint64 arg0) public view
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_ca724106(uint64 arg0) public view {
        require(!store_l);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(0x0104 > msg.data.length);
        require(0x0144 > msg.data.length);
        require(arg10 - (uint64(arg10)));
        require(!(bytes1(unresolved_155a8fcc >> 0x30)), CustomError_ded7c80c());
        require(address(store_f) == msg.sender, CustomError_ded7c80c());
        require(!(address(store_f) == msg.sender), CustomError_ded7c80c());
        require(!(uint64(arg10) < block.number), CustomError_7c54da14());
        require((block.number - (uint64(arg10))) > block.number, CustomError_bd929db1());
        require((block.number - (uint64(arg10))) > 0x80, CustomError_bd929db1());
        require(!(uint64(arg10) > unresolved_43116246), CustomError_2ab5333f());
        require(!(blockhash(uint64(arg10))), CustomError_2ab5333f());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        uint256 var_c = var_c + 0x40;
        uint256 var_a = 0;
        require(0 == (storage_map_m[var_a] > 0x019710fa), CustomError_2ab5333f());
        require(unresolved_6870ca52 > (unresolved_6870ca52 + unresolved_9af50117), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x01c0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        require(unresolved_6870ca52 > (unresolved_6870ca52 + unresolved_9af50117), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        require(store_b, CustomError_ded7c80c());
        require(unresolved_43116246 > (unresolved_43116246 + 0x96), CustomError_ded7c80c());
        require(!store_b, CustomError_ded7c80c());
    }
    
    /// @custom:selector    0x33bf511d
    /// @custom:signature   Unresolved_33bf511d(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_33bf511d(uint256 arg0) public view returns (uint256) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_b;
    }
    
    /// @custom:selector    0xf0f960b0
    /// @custom:signature   Unresolved_f0f960b0() public view returns (uint256)
    function Unresolved_f0f960b0() public view returns (uint256) {
        require(!store_o);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x32116200;
    }
    
    /// @custom:selector    0xc50c3d63
    /// @custom:signature   Unresolved_c50c3d63(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c50c3d63(uint256 arg0) public view {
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
        require(0 == (storage_map_p[var_b] > 0x019710fa));
        require(unresolved_6870ca52 > (unresolved_6870ca52 + unresolved_9af50117));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x01c0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        require(unresolved_6870ca52 > (unresolved_6870ca52 + unresolved_9af50117));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
    }
    
    /// @custom:selector    0x4ec715d8
    /// @custom:signature   Unresolved_4ec715d8(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4ec715d8(uint256 arg0) public pure returns (uint256) {
        require(0x4e == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xe3f162f80fcc0a97ccb5748bd715aa0e6a8524c1b6e8ef8b45865454f2b3588e;
    }
    
    /// @custom:selector    0x81a6e65c
    /// @custom:signature   Unresolved_81a6e65c(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_81a6e65c(uint256 arg0) public pure returns (uint256) {
        require(0x81 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x07f245;
    }
    
    /// @custom:selector    0x902ac460
    /// @custom:signature   Unresolved_902ac460(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_902ac460(uint256 arg0) public pure returns (uint256) {
        require(0xc4 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x80;
    }
    
    /// @custom:selector    0xabd0bfe1
    /// @custom:signature   Unresolved_abd0bfe1() public payable
    function Unresolved_abd0bfe1() public payable {
        require(!store_q);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x934c3dc3f8ac62bd1964addcb1d8857d20d8ee0e, CustomError_618bbdd5());
        unresolved_155a8fcc = uint248(unresolved_155a8fcc);
    }
    
    /// @custom:selector    0x8055a71c
    /// @custom:signature   Unresolved_8055a71c(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_8055a71c(uint256 arg0, uint256 arg1) public payable {
        require(!store_r);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_85871744());
        require(store_b, CustomError_85871744());
        require(store_b, CustomError_85871744());
        require(unresolved_43116246 > (unresolved_43116246 + 0x96), CustomError_85871744());
        require(!(!block.number > (unresolved_43116246 + 0x96)), CustomError_85871744());
        require(store_b, CustomError_85871744());
        require(unresolved_43116246 > (unresolved_43116246 + 0x96), CustomError_85871744());
        require(!(block.number > (unresolved_43116246 + 0x96)), CustomError_85871744());
        require(store_b > store_d, CustomError_85871744());
        store_e = store_b;
        store_f = uint96(store_f);
        store_b = 0;
        unresolved_43116246 = 0;
        require(!(bytes1(unresolved_155a8fcc >> 0x30)), CustomError_85871744());
        require(bytes1(unresolved_155a8fcc >> 0x28), CustomError_85871744());
        require(store_b, CustomError_85871744());
        require(unresolved_43116246 > (unresolved_43116246 + 0x96), CustomError_85871744());
        require(!(block.number > (unresolved_43116246 + 0x96)), CustomError_85871744());
        require(arg0, CustomError_85871744());
        require(bytes1(unresolved_155a8fcc >> 0x20), CustomError_85871744());
        require(bytes1(unresolved_155a8fcc >> 0x20), CustomError_c6a6aaef());
        require(arg0 > 0, CustomError_c6a6aaef());
        if (((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h)) {
            require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h), CustomError_253ef1d2());
        }
        require(store_b, CustomError_253ef1d2());
        require(store_b, CustomError_9cbc1de1());
        if (!store_b) {
        }
    }
    
    /// @custom:selector    0xed12cc4b
    /// @custom:signature   Unresolved_ed12cc4b(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ed12cc4b(uint256 arg0) public pure returns (uint256) {
        require(0xed == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x487284f7b666ebe8ddeb9480c223fabdc391ccf7cfd90c70bbdc0721fa9421bf;
    }
    
    /// @custom:selector    0xc753d16d
    /// @custom:signature   Unresolved_c753d16d() public view returns (uint256)
    function Unresolved_c753d16d() public view returns (uint256) {
        require(!store_t);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x96;
    }
    
    /// @custom:selector    0xf6133b68
    /// @custom:signature   Unresolved_f6133b68(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f6133b68(uint256 arg0) public pure returns (uint256) {
        require(0xf6 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x67cab612b5f1281a1d54300a1db83e94076054c248600e6e6a0758771e808a60;
    }
    
    /// @custom:selector    0x4d50f6eb
    /// @custom:signature   Unresolved_4d50f6eb() public view returns (uint256)
    function Unresolved_4d50f6eb() public view returns (uint256) {
        require(!store_u);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x7bbf0b67ce0943ab90084cc67fe4408175b4b605;
    }
    
    /// @custom:selector    0xcb0a5aac
    /// @custom:signature   Unresolved_cb0a5aac(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cb0a5aac(uint256 arg0) public view returns (bool) {
        require(0xcb == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (store_b) {
            if (unresolved_43116246 > (unresolved_43116246 + 0x96)) {
                return !(block.number > (unresolved_43116246 + 0x96));
                return store_b;
            }
        }
    }
    
    /// @custom:selector    0x9754a6ee
    /// @custom:signature   Unresolved_9754a6ee(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9754a6ee(uint256 arg0) public view returns (uint32) {
        require(0x97 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return uint32(unresolved_155a8fcc);
    }
    
    /// @custom:selector    0x38ae0bd9
    /// @custom:signature   Unresolved_38ae0bd9(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_38ae0bd9(uint256 arg0) public payable {
        require(!store_v);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_5adf6387());
        require(msg.sender - 0x934c3dc3f8ac62bd1964addcb1d8857d20d8ee0e, CustomError_5adf6387());
        require(bytes1(unresolved_155a8fcc >> 0x30), CustomError_5adf6387());
        require(!arg0, CustomError_5274afe7());
        require(0x07f245 > arg0, CustomError_5274afe7());
        unresolved_6870ca52 = arg0;
        unresolved_3565a4bd = arg0;
        unresolved_9af50117 = 0x32116200;
        unresolved_155a8fcc = uint248(unresolved_155a8fcc);
        require(arg0 > (arg0 + 0x32116200), CustomError_5274afe7());
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_b = msg.sender;
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_23b872dd(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        unresolved_155a8fcc = 0x01000000000000 | (uint248(unresolved_155a8fcc));
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xdac17f958d2ee523a2206206994597c13d831ec7).code.length) & (success)), CustomError_5274afe7());
        unresolved_155a8fcc = 0x01000000000000 | (uint248(unresolved_155a8fcc));
    }
    
    /// @custom:selector    0x2a860537
    /// @custom:signature   Unresolved_2a860537(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2a860537(uint256 arg0) public pure returns (uint256) {
        require(0x05 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x4fdcdc42
    /// @custom:signature   Unresolved_4fdcdc42(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4fdcdc42(uint256 arg0) public pure returns (uint256) {
        require(0xdc == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x019710fa;
    }
    
    /// @custom:selector    0x1a0a3c66
    /// @custom:signature   Unresolved_1a0a3c66(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_1a0a3c66(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(!store_x);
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
        var_b = this.code[13567:13599];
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
        var_b = this.code[13567:13599];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        require(((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        var_b = var_b;
        require(0 == (((var_b - (var_a.length % var_b)) % var_b) == arg1), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x5fd98148
    /// @custom:signature   Unresolved_5fd98148(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_5fd98148(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0x5f == msg.data[0]);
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
        var_k = this.code[13375:13407];
        var_k = this.code[13471:13503];
        var_k = this.code[13503:13535];
        (bool success, bytes memory ret0) = address(0x08).Unresolved_097276ab(var_i, var_j, var_f, var_g, var_h, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
        require(!(var_x.length & (success)), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0xb2aa7248
    /// @custom:signature   Unresolved_b2aa7248() public view returns (uint256)
    function Unresolved_b2aa7248() public view returns (uint256) {
        require(!store_y);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4b;
    }
    
    /// @custom:selector    0xb6a2171d
    /// @custom:signature   Unresolved_b6a2171d(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_b6a2171d(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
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
        var_b = this.code[13567:13599];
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
        var_b = this.code[13567:13599];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        if (((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b)) {
            require(((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        }
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[13247:13279];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[13311:13343];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = 0xa54f8e2700000000000000000000000000000000000000000000000000000000;
        var_b = this.code[13343:13375];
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
        var_b = this.code[13567:13599];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[13247:13279];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[13311:13343];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        if (!arg2) {
            require(!arg2);
            require(!arg2);
        }
    }
    
    /// @custom:selector    0x8ddaab2c
    /// @custom:signature   Unresolved_8ddaab2c(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8ddaab2c(uint256 arg0) public pure returns (uint256) {
        require(0xab == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0xf6e952bb
    /// @custom:signature   Unresolved_f6e952bb(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f6e952bb(uint256 arg0) public pure returns (uint256) {
        require(0x52 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xdac17f958d2ee523a2206206994597c13d831ec7;
    }
    
    /// @custom:selector    0x59c33368
    /// @custom:signature   Unresolved_59c33368(uint256 arg0) public view returns (uint64)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_59c33368(uint256 arg0) public view returns (uint64) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        require(0 == (storage_map_m[var_a] > 0x019710fa));
        return uint64(storage_map_m[var_a]);
        return 0x019710fa;
    }
    
    /// @custom:selector    0x9fa196f1
    /// @custom:signature   Unresolved_9fa196f1() public view returns (uint256)
    function Unresolved_9fa196f1() public view returns (uint256) {
        require(!unresolved_155a8fcca);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x175153e118746f030a1e8eb42a882698070919abff7344533bfe63a466e7fab4;
    }
    
    /// @custom:selector    0x07b0dde3
    /// @custom:signature   Unresolved_07b0dde3() public view returns (uint256)
    function Unresolved_07b0dde3() public view returns (uint256) {
        require(!unresolved_155a8fccb);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0100;
    }
    
    /// @custom:selector    0x1a3d5936
    /// @custom:signature   Unresolved_1a3d5936(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1a3d5936(uint256 arg0) public view returns (address) {
        require(0x1a == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_f);
    }
    
    /// @custom:selector    0x336ef24d
    /// @custom:signature   Unresolved_336ef24d(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_336ef24d(uint256 arg0) public pure returns (uint256) {
        require(0xf2 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x4679455d
    /// @custom:signature   Unresolved_4679455d() public payable
    function Unresolved_4679455d() public payable {
        require(!unresolved_155a8fccd);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0x934c3dc3f8ac62bd1964addcb1d8857d20d8ee0e, CustomError_618bbdd5());
        unresolved_155a8fcc = 0x010000000000 | (uint248(unresolved_155a8fcc));
    }
    
    /// @custom:selector    0x5cd893e4
    /// @custom:signature   Unresolved_5cd893e4() public view returns (uint256)
    function Unresolved_5cd893e4() public view returns (uint256) {
        require(!unresolved_155a8fcce);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x934c3dc3f8ac62bd1964addcb1d8857d20d8ee0e;
    }
    
    /// @custom:selector    0xd9939ccc
    /// @custom:signature   Unresolved_d9939ccc(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d9939ccc(uint256 arg0) public view returns (uint256) {
        require(0x9c == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (unresolved_155a8fcc >> 0x20) {
            return 0;
            if (0 == (0x07f245 < unresolved_6870ca52)) {
                return 0x07f245;
                return unresolved_6870ca52;
            }
        }
    }
}