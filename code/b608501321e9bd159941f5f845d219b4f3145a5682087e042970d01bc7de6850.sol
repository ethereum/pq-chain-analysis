// heimdall 0.9.2 (decompile), runtime code of 0xce22e83f4181d6b4ae9acdc961f2ff68ff446ca2, read at block 26,680,000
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
    bytes32 store_v;
    bytes32 store_j;
    bytes32 store_x;
    bytes32 store_n;
    bytes32 store_h;
    bytes32 store_s;
    bytes32 store_z;
    uint256 public unresolved_34fe7c60;
    bytes32 store_ac;
    uint256 public unresolved_b7b5d2a7;
    bytes32 store_c;
    bytes32 store_u;
    bytes32 store_f;
    bytes32 store_o;
    bytes32 store_m;
    bytes32 store_k;
    bytes32 store_a;
    bytes32 store_y;
    uint256 public unresolved_2bb17c5c;
    bool public unresolved_49bd30e5;
    bytes32 store_i;
    uint256 public unresolved_e9c6898f;
    bytes32 store_l;
    bytes32 store_q;
    bytes32 store_t;
    mapping(bytes32 => bytes32) storage_map_ad;
    
    error ETHTransferFailed();
    
    /// @custom:selector    0x338dc093
    /// @custom:signature   Unresolved_338dc093(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_338dc093(uint256 arg0) public view returns (uint256) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_a;
    }
    
    /// @custom:selector    0x2134dc86
    /// @custom:signature   Unresolved_2134dc86(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2134dc86(uint256 arg0) public pure returns (uint256) {
        require(0xdc == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0196a850;
    }
    
    /// @custom:selector    0x429b0567
    /// @custom:signature   Unresolved_429b0567(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_429b0567(uint256 arg0) public pure returns (uint256) {
        require(0x05 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x978b7eb6
    /// @custom:signature   Unresolved_978b7eb6(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_978b7eb6(uint256 arg0) public view returns (uint32) {
        require(0x97 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return uint32(unresolved_49bd30e5);
    }
    
    /// @custom:selector    0x1cc5abd4
    /// @custom:signature   Unresolved_1cc5abd4(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1cc5abd4(uint256 arg0) public pure returns (uint256) {
        require(0xab == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x47d09cbd
    /// @custom:signature   Unresolved_47d09cbd(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_47d09cbd(uint256 arg0) public view returns (uint256) {
        require(0x9c == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (unresolved_49bd30e5 >> 0x20) {
            return 0;
            if (0 == (0x01d7c50a9e5c4a < unresolved_2bb17c5c)) {
                return 0x01d7c50a9e5c4a;
                return unresolved_2bb17c5c;
            }
        }
    }
    
    /// @custom:selector    0x81c54d6d
    /// @custom:signature   Unresolved_81c54d6d(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_81c54d6d(uint256 arg0) public pure returns (uint256) {
        require(0x81 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x01d7c50a9e5c4a;
    }
    
    /// @custom:selector    0x4efb5ba8
    /// @custom:signature   Unresolved_4efb5ba8(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4efb5ba8(uint256 arg0) public pure returns (uint256) {
        require(0x4e == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xf223a93799a050be88c16f3e81cc0eb75e1db0c684fe533cbbcba3112806ba3f;
    }
    
    /// @custom:selector    0xf3a16bb9
    /// @custom:signature   Unresolved_f3a16bb9(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f3a16bb9(uint256 arg0, uint256 arg1) public payable {
        require(!store_h);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_24793289());
        require(store_a, CustomError_24793289());
        require(store_a, CustomError_24793289());
        require(unresolved_b7b5d2a7 > (unresolved_b7b5d2a7 + 0x96), CustomError_24793289());
        require(!(!block.number > (unresolved_b7b5d2a7 + 0x96)), CustomError_24793289());
        require(store_a, CustomError_24793289());
        require(unresolved_b7b5d2a7 > (unresolved_b7b5d2a7 + 0x96), CustomError_24793289());
        require(!(block.number > (unresolved_b7b5d2a7 + 0x96)), CustomError_24793289());
        require(store_a > store_i, CustomError_24793289());
        store_j = store_a;
        store_k = uint96(store_k);
        store_a = 0;
        unresolved_b7b5d2a7 = 0;
        require(!(bytes1(unresolved_49bd30e5 >> 0x30)), CustomError_24793289());
        require(bytes1(unresolved_49bd30e5 >> 0x28), CustomError_24793289());
        require(store_a, CustomError_85871744());
        require(unresolved_b7b5d2a7 > (unresolved_b7b5d2a7 + 0x96), CustomError_85871744());
        require(!(block.number > (unresolved_b7b5d2a7 + 0x96)), CustomError_85871744());
        require(arg0, CustomError_85871744());
        require(bytes1(unresolved_49bd30e5 >> 0x20), CustomError_85871744());
        require(bytes1(unresolved_49bd30e5 >> 0x20), CustomError_c6a6aaef());
        require(arg0 > 0, CustomError_c6a6aaef());
        if (((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h)) {
            require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h), CustomError_253ef1d2());
        }
        require(store_a, CustomError_253ef1d2());
        require(store_a, CustomError_9cbc1de1());
        if (!store_a) {
        }
    }
    
    /// @custom:selector    0xa4ad1202
    /// @custom:signature   Unresolved_a4ad1202(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_a4ad1202(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(!store_m);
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
        var_b = this.code[13878:13910];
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
        var_b = this.code[13878:13910];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        require(((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + (((((arg3 * arg3) % var_b) * arg3) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg2) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + ((((((arg3 * arg2) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        var_b = var_b;
        require(0 == (((var_b - (var_a.length % var_b)) % var_b) == arg1), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0xbb14c409
    /// @custom:signature   Unresolved_bb14c409(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_bb14c409(uint256 arg0) public pure returns (uint256) {
        require(0xc4 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x80;
    }
    
    /// @custom:selector    0x1a3c142b
    /// @custom:signature   Unresolved_1a3c142b(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1a3c142b(uint256 arg0) public view returns (address) {
        require(0x1a == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_k);
    }
    
    /// @custom:selector    0x2263578d
    /// @custom:signature   Unresolved_2263578d() public view returns (uint256)
    function Unresolved_2263578d() public view returns (uint256) {
        require(!store_n);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x96;
    }
    
    /// @custom:selector    0x9caecc95
    /// @custom:signature   Unresolved_9caecc95() public view returns (uint256)
    function Unresolved_9caecc95() public view returns (uint256) {
        require(!store_o);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0278cc93b20400;
    }
    
    /// @custom:selector    0x2cad335b
    /// @custom:signature   Unresolved_2cad335b(uint256 arg0) public view returns (uint64)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2cad335b(uint256 arg0) public view returns (uint64) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        require(0 == (storage_map_p[var_a] > 0x0196a850));
        return uint64(storage_map_p[var_a]);
        return 0x0196a850;
    }
    
    /// @custom:selector    0x30838eb5
    /// @custom:signature   Unresolved_30838eb5(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_30838eb5(uint256 arg0) public payable returns (uint256) {
        require(!store_q, CustomError_5adf6387());
        require(0 == 0x01, CustomError_5adf6387());
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_5adf6387());
        require(msg.sender - 0xba03b05569561f20be0c1738910a84e0132e640c, CustomError_5adf6387());
        require(bytes1(unresolved_49bd30e5 >> 0x30), CustomError_5adf6387());
        require(!arg0, CustomError_201c04ab());
        require(0x01d7c50a9e5c4a > arg0, CustomError_201c04ab());
        require(arg0 > (arg0 + 0x0278cc93b20400), CustomError_201c04ab());
        require(msg.value - (arg0 + 0x0278cc93b20400), CustomError_201c04ab());
        unresolved_2bb17c5c = arg0;
        unresolved_e9c6898f = arg0;
        unresolved_34fe7c60 = 0x0278cc93b20400;
        unresolved_49bd30e5 = (uint240(unresolved_49bd30e5)) | 0x01000000000000;
        return ;
    }
    
    /// @custom:selector    0xed8b4775
    /// @custom:signature   Unresolved_ed8b4775(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ed8b4775(uint256 arg0) public pure returns (uint256) {
        require(0xed == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x9fcdcf81918b734a1d13cd53aed557ec8836a5ded863804fd8afe087984490e2;
    }
    
    /// @custom:selector    0x16ec6321
    /// @custom:signature   Unresolved_16ec6321() public view returns (uint256)
    function Unresolved_16ec6321() public view returns (uint256) {
        require(!store_s);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xba03b05569561f20be0c1738910a84e0132e640c;
    }
    
    /// @custom:selector    0x8fda2b5a
    /// @custom:signature   Unresolved_8fda2b5a(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8fda2b5a(uint256 arg0) public payable {
        require(0x2b == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        unresolved_49bd30e5 = (uint248(unresolved_49bd30e5)) | 0x010000000000;
        require(!(bytes1((uint248(unresolved_49bd30e5) | 0x010000000000) >> 0x30)), CustomError_b12d13eb());
        require(msg.sender - 0xba03b05569561f20be0c1738910a84e0132e640c, CustomError_b12d13eb());
        require(store_a, CustomError_b12d13eb());
        require(unresolved_b7b5d2a7 > (unresolved_b7b5d2a7 + 0x96), CustomError_b12d13eb());
        require(!(block.number > (unresolved_b7b5d2a7 + 0x96)), CustomError_b12d13eb());
        require(store_a > store_i, CustomError_b12d13eb());
        store_j = store_a;
        store_k = uint96(store_k);
        store_a = 0;
        unresolved_b7b5d2a7 = 0;
        require(unresolved_34fe7c60 > (unresolved_34fe7c60 + unresolved_2bb17c5c), CustomError_b12d13eb());
        unresolved_49bd30e5 = uint248(unresolved_49bd30e5);
        unresolved_34fe7c60 = 0;
        unresolved_2bb17c5c = 0;
        unresolved_b7b5d2a7 = 0;
        require(!(unresolved_34fe7c60 + unresolved_2bb17c5c), CustomError_b12d13eb());
        (bool success, bytes memory ret0) = address(msg.sender).transfer(unresolved_34fe7c60 + unresolved_2bb17c5c);
        require(!ret0.length, CustomError_b12d13eb());
        require(ret0.length > 0xffffffffffffffff, CustomError_53cd7f79());
        require(((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_d), CustomError_53cd7f79());
        require(store_a, CustomError_9cbc1de1());
    }
    
    /// @custom:selector    0xcb2bbde1
    /// @custom:signature   Unresolved_cb2bbde1(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cb2bbde1(uint256 arg0) public view returns (bool) {
        require(0xcb == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (store_a) {
            if (unresolved_b7b5d2a7 > (unresolved_b7b5d2a7 + 0x96)) {
                return !(block.number > (unresolved_b7b5d2a7 + 0x96));
                return store_a;
            }
        }
    }
    
    /// @custom:selector    0xa9f1171b
    /// @custom:signature   Unresolved_a9f1171b(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_a9f1171b(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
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
        var_b = this.code[13878:13910];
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
        var_b = this.code[13878:13910];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        if (((var_a.length * var_a.length) % var_b) - ((((0xbfa2 + (0x2b149d40ceb8aaae81be18991be06ac49ce4a346d3035fd7a91d23db50436d33 - var_b)) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * ((0xbfa2 + (0x2b149d40ceb8aaae81be18991be06ac49ce4a346d3035fd7a91d23db50436d33 - var_b)) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b)) {
            require(((var_a.length * var_a.length) % var_b) - ((((0xbfa2 + (0x2b149d40ceb8aaae81be18991be06ac49ce4a346d3035fd7a91d23db50436d33 - var_b)) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) * ((0xbfa2 + (0x2b149d40ceb8aaae81be18991be06ac49ce4a346d3035fd7a91d23db50436d33 - var_b)) + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + (((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        }
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[13078:13110];
        var_b = this.code[13110:13142];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[13174:13206];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_227840e3(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = 0xa54f8e2700000000000000000000000000000000000000000000000000000000;
        var_b = this.code[13206:13238];
        var_b = this.code[13302:13334];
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
        var_b = this.code[13878:13910];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[13078:13110];
        var_b = this.code[13110:13142];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[13174:13206];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_227840e3(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        if (!arg2) {
            require(!arg2);
            require(!arg2);
        }
    }
    
    /// @custom:selector    0xef045087
    /// @custom:signature   Unresolved_ef045087() public view returns (uint256)
    function Unresolved_ef045087() public view returns (uint256) {
        require(!store_t);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0100;
    }
    
    /// @custom:selector    0x81f4f258
    /// @custom:signature   Unresolved_81f4f258(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_81f4f258(uint256 arg0) public pure returns (uint256) {
        require(0xf2 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x5fb8cef8
    /// @custom:signature   Unresolved_5fb8cef8(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_5fb8cef8(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0x5f == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140, CustomError_a54f8e27());
        require(0x0104 > msg.data.length, CustomError_a54f8e27());
        require(0x0144 > msg.data.length, CustomError_a54f8e27());
        var_a = this.code[13366:13398];
        var_a = this.code[13462:13494];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_j, var_k, var_g, var_h); // staticcall
        var_a = this.code[13494:13526];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_227840e3(var_g, var_h, var_i); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_j, var_k, var_g, var_h); // staticcall
        require(!(success & (bytes1((arg9 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg8 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_a = this.code[13526:13558];
        var_a = this.code[13558:13590];
        var_a = this.code[13622:13654];
        var_a = this.code[13654:13686];
        var_a = this.code[13750:13782];
        (bool success, bytes memory ret0) = address(0x08).Unresolved_0a045a59(var_j, var_k, var_g, var_h, var_i, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
        require(!(var_x.length & (success)), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x7371d9b2
    /// @custom:signature   Unresolved_7371d9b2() public view returns (uint256)
    function Unresolved_7371d9b2() public view returns (uint256) {
        require(!store_v);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x23a719a4662101e259a4787cb28b0d68b088a92cf270c90a505863cd385a51d1;
    }
    
    /// @custom:selector    0x5b8852a1
    /// @custom:signature   Unresolved_5b8852a1(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5b8852a1(uint256 arg0) public pure returns (uint256) {
        require(0x52 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0xf646071d
    /// @custom:signature   Unresolved_f646071d(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f646071d(uint256 arg0) public pure returns (uint256) {
        require(0xf6 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x7ba992444ea8e91e1f661ecdac450838eeaa173ce58c8001b3b2a79a5e92b3cd;
    }
    
    /// @custom:selector    0xc3aeef15
    /// @custom:signature   Unresolved_c3aeef15(uint64 arg0) public view
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_c3aeef15(uint64 arg0) public view {
        require(!store_w);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(0x0104 > msg.data.length);
        require(0x0144 > msg.data.length);
        require(arg10 - (uint64(arg10)));
        require(!(bytes1(unresolved_49bd30e5 >> 0x30)), CustomError_ded7c80c());
        require(address(store_k) == msg.sender, CustomError_ded7c80c());
        require(!(address(store_k) == msg.sender), CustomError_ded7c80c());
        require(!(uint64(arg10) < block.number), CustomError_7c54da14());
        require((block.number - (uint64(arg10))) > block.number, CustomError_bd929db1());
        require((block.number - (uint64(arg10))) > 0x80, CustomError_bd929db1());
        require(!(uint64(arg10) > unresolved_b7b5d2a7), CustomError_2ab5333f());
        require(!(blockhash(uint64(arg10))), CustomError_2ab5333f());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        uint256 var_c = var_c + 0x40;
        uint256 var_a = 0;
        require(0 == (storage_map_p[var_a] > 0x0196a850), CustomError_2ab5333f());
        require(unresolved_2bb17c5c > (unresolved_2bb17c5c + unresolved_34fe7c60), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x01c0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        require(unresolved_2bb17c5c > (unresolved_2bb17c5c + unresolved_34fe7c60), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        require(store_a, CustomError_ded7c80c());
        require(unresolved_b7b5d2a7 > (unresolved_b7b5d2a7 + 0x96), CustomError_ded7c80c());
        require(!store_a, CustomError_ded7c80c());
    }
    
    /// @custom:selector    0xa89bab4d
    /// @custom:signature   Unresolved_a89bab4d() public payable
    function Unresolved_a89bab4d() public payable {
        require(!store_z);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0xba03b05569561f20be0c1738910a84e0132e640c, CustomError_618bbdd5());
        unresolved_49bd30e5 = uint248(unresolved_49bd30e5);
    }
    
    /// @custom:selector    0x04d60c16
    /// @custom:signature   Unresolved_04d60c16() public view returns (uint256)
    function Unresolved_04d60c16() public view returns (uint256) {
        require(!store_aa);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4b;
    }
    
    /// @custom:selector    0xe99f6bc1
    /// @custom:signature   Unresolved_e99f6bc1() public view returns (uint256)
    function Unresolved_e99f6bc1() public view returns (uint256) {
        require(!store_ab);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x86e15d97bce40b7e0d5568409b5c64482d5a53dd;
    }
    
    /// @custom:selector    0xd9994936
    /// @custom:signature   Unresolved_d9994936() public payable
    function Unresolved_d9994936() public payable {
        require(!store_ac);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0xba03b05569561f20be0c1738910a84e0132e640c, CustomError_618bbdd5());
        unresolved_49bd30e5 = 0x010000000000 | (uint248(unresolved_49bd30e5));
    }
    
    /// @custom:selector    0xc5170434
    /// @custom:signature   Unresolved_c5170434(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c5170434(uint256 arg0) public view {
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
        require(0 == (storage_map_ad[var_b] > 0x0196a850));
        require(unresolved_2bb17c5c > (unresolved_2bb17c5c + unresolved_34fe7c60));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x01c0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        require(unresolved_2bb17c5c > (unresolved_2bb17c5c + unresolved_34fe7c60));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
    }
}