// heimdall 0.9.2 (decompile), runtime code of 0x555a10976653f95661aec7503a47ef5790f70f07, read at block 26,680,000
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
    bytes32 store_ab;
    bytes32 store_aa;
    bytes32 store_p;
    bytes32 store_ad;
    bytes32 store_v;
    bytes32 store_x;
    bytes32 store_ae;
    mapping(bytes32 => bytes32) storage_map_e;
    bytes32 store_n;
    bytes32 store_h;
    bytes32 store_s;
    bytes32 store_z;
    bytes32 store_r;
    bytes32 store_ac;
    bytes32 store_d;
    uint256 public unresolved_5aac6416;
    uint256 public unresolved_1d50f36e;
    uint256 public unresolved_2dabb51a;
    mapping(bytes32 => bytes32) storage_map_j;
    bytes32 store_m;
    bytes32 store_o;
    bytes32 store_k;
    bytes32 store_a;
    bytes32 store_y;
    bool public unresolved_d9dd3570;
    bytes32 store_l;
    uint256 public unresolved_c59b5063;
    bytes32 store_g;
    bytes32 store_q;
    bytes32 store_t;
    
    error BondActive();
    
    /// @custom:selector    0x1ee684c7
    /// @custom:signature   Unresolved_1ee684c7() public view returns (uint256)
    function Unresolved_1ee684c7() public view returns (uint256) {
        require(!store_a);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xd465fa47204e36681f8181f829e44aebcda15b52;
    }
    
    /// @custom:selector    0xc0fc9cf3
    /// @custom:signature   Unresolved_c0fc9cf3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c0fc9cf3(uint256 arg0) public view returns (uint256) {
        require(0x9c == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (unresolved_d9dd3570 >> 0x20) {
            return 0;
            if (0 == (0x030ece9605c577 < unresolved_5aac6416)) {
                return 0x030ece9605c577;
                return unresolved_5aac6416;
            }
        }
    }
    
    /// @custom:selector    0x3398fc75
    /// @custom:signature   Unresolved_3398fc75(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3398fc75(uint256 arg0) public view returns (uint256) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return store_d;
    }
    
    /// @custom:selector    0xc58ede3c
    /// @custom:signature   Unresolved_c58ede3c(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c58ede3c(uint256 arg0) public view {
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
        require(0 == (storage_map_e[var_b] > 0x0196943a));
        require(unresolved_5aac6416 > (unresolved_5aac6416 + unresolved_2dabb51a));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x01c0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        require(unresolved_5aac6416 > (unresolved_5aac6416 + unresolved_2dabb51a));
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a));
    }
    
    /// @custom:selector    0xadb50862
    /// @custom:signature   Unresolved_adb50862(uint64 arg0) public view
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_adb50862(uint64 arg0) public view {
        require(!store_h);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(0x0104 > msg.data.length);
        require(0x0144 > msg.data.length);
        require(arg10 - (uint64(arg10)));
        require(!(bytes1(unresolved_d9dd3570 >> 0x30)), CustomError_ded7c80c());
        require(address(store_g) == msg.sender, CustomError_ded7c80c());
        require(!(address(store_g) == msg.sender), CustomError_ded7c80c());
        require(!(uint64(arg10) < block.number), CustomError_7c54da14());
        require((block.number - (uint64(arg10))) > block.number, CustomError_bd929db1());
        require((block.number - (uint64(arg10))) > 0x80, CustomError_bd929db1());
        require(!(uint64(arg10) > unresolved_c59b5063), CustomError_2ab5333f());
        require(!(blockhash(uint64(arg10))), CustomError_2ab5333f());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        uint256 var_c = var_c + 0x40;
        uint256 var_a = 0;
        require(0 == (storage_map_j[var_a] > 0x0196943a), CustomError_2ab5333f());
        require(unresolved_5aac6416 > (unresolved_5aac6416 + unresolved_2dabb51a), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x01c0;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_2ab5333f());
        require(unresolved_5aac6416 > (unresolved_5aac6416 + unresolved_2dabb51a), CustomError_2ab5333f());
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c), CustomError_2ab5333f());
        require(store_d, CustomError_ded7c80c());
        require(unresolved_c59b5063 > (unresolved_c59b5063 + 0x96), CustomError_ded7c80c());
        require(!store_d, CustomError_ded7c80c());
    }
    
    /// @custom:selector    0xcc6534f2
    /// @custom:signature   Unresolved_cc6534f2() public view returns (uint256)
    function Unresolved_cc6534f2() public view returns (uint256) {
        require(!store_k);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x4b;
    }
    
    /// @custom:selector    0xbb5a0552
    /// @custom:signature   Unresolved_bb5a0552(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_bb5a0552(uint256 arg0) public pure returns (uint256) {
        require(0x05 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x6efe300e
    /// @custom:signature   Unresolved_6efe300e() public payable
    function Unresolved_6efe300e() public payable {
        require(!store_l);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0xf579a21c77499e454c83b07202ad73023fc89192, CustomError_618bbdd5());
        unresolved_d9dd3570 = 0x010000000000 | (uint248(unresolved_d9dd3570));
    }
    
    /// @custom:selector    0xb47adcca
    /// @custom:signature   Unresolved_b47adcca(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b47adcca(uint256 arg0) public pure returns (uint256) {
        require(0xdc == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0196943a;
    }
    
    /// @custom:selector    0xa51a0a1f
    /// @custom:signature   Unresolved_a51a0a1f() public view returns (uint256)
    function Unresolved_a51a0a1f() public view returns (uint256) {
        require(!store_n);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x414b3e30b5a7267050265ec5054dc2cd54f44cf926a91b4aa8b050ddcea14df7;
    }
    
    /// @custom:selector    0x93fcabad
    /// @custom:signature   Unresolved_93fcabad(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_93fcabad(uint256 arg0) public pure returns (uint256) {
        require(0xab == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x553b7826
    /// @custom:signature   Unresolved_553b7826(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_553b7826(uint256 arg0, uint256 arg1) public payable {
        require(!store_o);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, CustomError_24793289());
        require(store_d, CustomError_24793289());
        require(store_d, CustomError_24793289());
        require(unresolved_c59b5063 > (unresolved_c59b5063 + 0x96), CustomError_24793289());
        require(!(!block.number > (unresolved_c59b5063 + 0x96)), CustomError_24793289());
        require(store_d, CustomError_24793289());
        require(unresolved_c59b5063 > (unresolved_c59b5063 + 0x96), CustomError_24793289());
        require(!(block.number > (unresolved_c59b5063 + 0x96)), CustomError_24793289());
        require(store_d > store_p, CustomError_24793289());
        store_q = store_d;
        store_g = uint96(store_g);
        store_d = 0;
        unresolved_c59b5063 = 0;
        require(!(bytes1(unresolved_d9dd3570 >> 0x30)), CustomError_24793289());
        require(bytes1(unresolved_d9dd3570 >> 0x28), CustomError_24793289());
        require(store_d, CustomError_85871744());
        require(unresolved_c59b5063 > (unresolved_c59b5063 + 0x96), CustomError_85871744());
        require(!(block.number > (unresolved_c59b5063 + 0x96)), CustomError_85871744());
        require(arg0, CustomError_85871744());
        require(bytes1(unresolved_d9dd3570 >> 0x20), CustomError_85871744());
        require(bytes1(unresolved_d9dd3570 >> 0x20), CustomError_c6a6aaef());
        require(arg0 > 0, CustomError_c6a6aaef());
        if (((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h)) {
            require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h), CustomError_253ef1d2());
        }
        require(store_d, CustomError_253ef1d2());
        require(store_d, CustomError_9cbc1de1());
        if (!store_d) {
        }
    }
    
    /// @custom:selector    0x814513f7
    /// @custom:signature   Unresolved_814513f7(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_814513f7(uint256 arg0) public pure returns (uint256) {
        require(0x81 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x030ece9605c577;
    }
    
    /// @custom:selector    0x5f6b495f
    /// @custom:signature   Unresolved_5f6b495f(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_5f6b495f(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0x5f == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140, CustomError_a54f8e27());
        require(0x0104 > msg.data.length, CustomError_a54f8e27());
        require(0x0144 > msg.data.length, CustomError_a54f8e27());
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_f, var_g, var_h); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_i, var_j, var_f, var_g); // staticcall
        (bool success, bytes memory ret0) = address(0x07).Unresolved_227840e3(var_f, var_g, var_h); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_i, var_j, var_f, var_g); // staticcall
        require(!(success & (bytes1((arg9 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg8 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_k = this.code[13024:13056];
        var_k = this.code[13056:13088];
        var_k = this.code[13088:13120];
        var_k = this.code[13120:13152];
        var_k = this.code[13152:13184];
        (bool success, bytes memory ret0) = address(0x08).Unresolved_0a045a59(var_i, var_j, var_f, var_g, var_h, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
        require(!(var_x.length & (success)), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x1462f038
    /// @custom:signature   Unresolved_1462f038() public view returns (uint256)
    function Unresolved_1462f038() public view returns (uint256) {
        require(!store_r);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x0100;
    }
    
    /// @custom:selector    0x3dec527d
    /// @custom:signature   Unresolved_3dec527d(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3dec527d(uint256 arg0) public pure returns (uint256) {
        require(0x52 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0xf6811a57
    /// @custom:signature   Unresolved_f6811a57(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f6811a57(uint256 arg0) public pure returns (uint256) {
        require(0xf6 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x6674641b89d165d083d49da27b3a32dd4b5950cf5279e89d646f5a0b9357d20c;
    }
    
    /// @custom:selector    0x07ca0d8c
    /// @custom:signature   Unresolved_07ca0d8c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_07ca0d8c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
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
        var_b = this.code[13312:13344];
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
        var_b = this.code[13312:13344];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        require(((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + (((((arg3 * arg3) % var_b) * arg3) % var_b) + (((((arg3 * arg2) % var_b) * (0x2fef7a13 ^ (0xebd9 ^ (0x404060a0318020081044b20101504593006a802010480008208402b2120400 | (var_b ^ 0x30244e12c1102029b04001848181085d95816a914861c28d9723054f48256bf8)))) % var_b) * arg2) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + (((((arg3 * arg3) % var_b) * arg3) % var_b) + (((((arg3 * arg2) % var_b) * (0x2fef7a13 ^ (0xebd9 ^ (0x404060a0318020081044b20101504593006a802010480008208402b2120400 | (var_b ^ 0x30244e12c1102029b04001848181085d95816a914861c28d9723054f48256bf8)))) % var_b) * arg2) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + (((((arg3 * arg2) % var_b) * (0x2fef7a13 ^ (0xebd9 ^ (0x404060a0318020081044b20101504593006a802010480008208402b2120400 | (var_b ^ 0x30244e12c1102029b04001848181085d95816a914861c28d9723054f48256bf8)))) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg2 * arg2) % var_b) * arg2) % var_b) + (((((arg3 * arg2) % var_b) * (0x2fef7a13 ^ (0xebd9 ^ (0x404060a0318020081044b20101504593006a802010480008208402b2120400 | (var_b ^ 0x30244e12c1102029b04001848181085d95816a914861c28d9723054f48256bf8)))) % var_b) * arg3) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        var_b = var_b;
        require(0 == (((var_b - (var_a.length % var_b)) % var_b) == arg1), CustomError_7fcdd1f4());
    }
    
    /// @custom:selector    0x9724ae11
    /// @custom:signature   Unresolved_9724ae11(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9724ae11(uint256 arg0) public view returns (uint32) {
        require(0x97 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return uint32(unresolved_d9dd3570);
    }
    
    /// @custom:selector    0x1ad7788e
    /// @custom:signature   Unresolved_1ad7788e(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1ad7788e(uint256 arg0) public view returns (address) {
        require(0x1a == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_g);
    }
    
    /// @custom:selector    0x619ab0fb
    /// @custom:signature   Unresolved_619ab0fb() public view returns (uint256)
    function Unresolved_619ab0fb() public view returns (uint256) {
        require(!store_x);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x2aa1efb94e0000;
    }
    
    /// @custom:selector    0x570a3397
    /// @custom:signature   Unresolved_570a3397(uint256 arg0) public view returns (uint64)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_570a3397(uint256 arg0) public view returns (uint64) {
        require(0x33 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        require(0 == (storage_map_j[var_a] > 0x0196943a));
        return uint64(storage_map_j[var_a]);
        return 0x0196943a;
    }
    
    /// @custom:selector    0xed1c67cd
    /// @custom:signature   Unresolved_ed1c67cd(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ed1c67cd(uint256 arg0) public pure returns (uint256) {
        require(0xed == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xd5c2c0c08dd50e52c8816fa174514018b0ad9af88123f6f3e0e94d8dde4cecfe;
    }
    
    /// @custom:selector    0x4172aa64
    /// @custom:signature   Unresolved_4172aa64() public view returns (uint256)
    function Unresolved_4172aa64() public view returns (uint256) {
        require(!store_aa);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0xf579a21c77499e454c83b07202ad73023fc89192;
    }
    
    /// @custom:selector    0xcb5f0327
    /// @custom:signature   Unresolved_cb5f0327(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cb5f0327(uint256 arg0) public view returns (bool) {
        require(0xcb == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (store_d) {
            if (unresolved_c59b5063 > (unresolved_c59b5063 + 0x96)) {
                return !(block.number > (unresolved_c59b5063 + 0x96));
                return store_d;
            }
        }
    }
    
    /// @custom:selector    0xa89bc69c
    /// @custom:signature   Unresolved_a89bc69c(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a89bc69c(uint256 arg0) public payable returns (uint256) {
        require(!store_ab, CustomError_5adf6387());
        require(0 == 0x01, CustomError_5adf6387());
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_5adf6387());
        require(msg.sender - 0xf579a21c77499e454c83b07202ad73023fc89192, CustomError_5adf6387());
        require(bytes1(unresolved_d9dd3570 >> 0x30), CustomError_5adf6387());
        require(!arg0, CustomError_201c04ab());
        require(0x030ece9605c577 > arg0, CustomError_201c04ab());
        require(arg0 > (arg0 + 0x2aa1efb94e0000), CustomError_201c04ab());
        require(msg.value - (arg0 + 0x2aa1efb94e0000), CustomError_201c04ab());
        unresolved_5aac6416 = arg0;
        unresolved_1d50f36e = arg0;
        unresolved_2dabb51a = 0x2aa1efb94e0000;
        unresolved_d9dd3570 = (uint240(unresolved_d9dd3570)) | 0x01000000000000;
        return ;
    }
    
    /// @custom:selector    0x0dd4f281
    /// @custom:signature   Unresolved_0dd4f281(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0dd4f281(uint256 arg0) public pure returns (uint256) {
        require(0xf2 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0;
    }
    
    /// @custom:selector    0x4e61e862
    /// @custom:signature   Unresolved_4e61e862(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4e61e862(uint256 arg0) public pure returns (uint256) {
        require(0x4e == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x3a0c3c4e93942f14aa7833f486ae4922da2a3c5f591ee0e994bbccf940803f00;
    }
    
    /// @custom:selector    0xbf48c40c
    /// @custom:signature   Unresolved_bf48c40c(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_bf48c40c(uint256 arg0) public pure returns (uint256) {
        require(0xc4 == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x80;
    }
    
    /// @custom:selector    0xf6f017ea
    /// @custom:signature   Unresolved_f6f017ea(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_f6f017ea(uint256 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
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
        var_b = this.code[13312:13344];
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
        var_b = this.code[13312:13344];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        var_b = var_b;
        if (((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * (uint256((0x8be0 ^ (0xe8d8ddedfe6f5a7b73e78f7d8717b2bbef83d5e6dff3ddbbf861392fb1f9ed43 - var_b)) / 0x02)) % var_b) * arg1) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * (uint256((0x8be0 ^ (0xe8d8ddedfe6f5a7b73e78f7d8717b2bbef83d5e6dff3ddbbf861392fb1f9ed43 - var_b)) / 0x02)) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + (((((arg2 >> 0x02) * arg1) % var_b) * (uint256((0x8be0 ^ (0xe8d8ddedfe6f5a7b73e78f7d8717b2bbef83d5e6dff3ddbbf861392fb1f9ed43 - var_b)) / 0x02)) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + (((((arg2 >> 0x02) * arg1) % var_b) * (uint256((0x8be0 ^ (0xe8d8ddedfe6f5a7b73e78f7d8717b2bbef83d5e6dff3ddbbf861392fb1f9ed43 - var_b)) / 0x02)) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b)) {
            require(((var_a.length * var_a.length) % var_b) - (((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * (uint256((0x8be0 ^ (0xe8d8ddedfe6f5a7b73e78f7d8717b2bbef83d5e6dff3ddbbf861392fb1f9ed43 - var_b)) / 0x02)) % var_b) * arg1) % var_b) % var_b) % var_b) * (0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((((arg2 >> 0x02) * (arg2 >> 0x02) % var_b) * (arg2 >> 0x02) % var_b) + ((((((arg2 >> 0x02) * arg1) % var_b) * (uint256((0x8be0 ^ (0xe8d8ddedfe6f5a7b73e78f7d8717b2bbef83d5e6dff3ddbbf861392fb1f9ed43 - var_b)) / 0x02)) % var_b) * arg1) % var_b) % var_b) % var_b) % var_b) + (((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + (((((arg2 >> 0x02) * arg1) % var_b) * (uint256((0x8be0 ^ (0xe8d8ddedfe6f5a7b73e78f7d8717b2bbef83d5e6dff3ddbbf861392fb1f9ed43 - var_b)) / 0x02)) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) * ((var_b - ((0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (((((arg1 * arg1) % var_b) * arg1) % var_b) + (((((arg2 >> 0x02) * arg1) % var_b) * (uint256((0x8be0 ^ (0xe8d8ddedfe6f5a7b73e78f7d8717b2bbef83d5e6dff3ddbbf861392fb1f9ed43 - var_b)) / 0x02)) % var_b) * (arg2 >> 0x02) % var_b) % var_b) % var_b) % var_b)) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
        }
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[12928:12960];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[12960:12992];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_227840e3(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        var_b = 0xa54f8e2700000000000000000000000000000000000000000000000000000000;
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
        var_b = this.code[13312:13344];
        var_b = var_b;
        (bool success, bytes memory ret0) = address(0x05).cehbdjakgfi(var_k, var_l, var_m, var_n); // staticcall
        require(!arg3, CustomError_7fcdd1f4());
        var_b = var_b;
        require(!((arg3 >> 0x01) < var_b), CustomError_7fcdd1f4());
        var_b = this.code[12928:12960];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_128ce123(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        var_b = this.code[12960:12992];
        (bool success, bytes memory ret0) = address(0x07).Unresolved_227840e3(var_m, var_n, var_o); // staticcall
        (bool success, bytes memory ret0) = address(0x06).Unresolved_0a045a59(var_k, var_l, var_m, var_n); // staticcall
        require(!(success & (bytes1((arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success & ((arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) & (success)))) & (success))), CustomError_a54f8e27());
        if (!arg2) {
            require(!arg2);
            require(!arg2);
        }
    }
    
    /// @custom:selector    0x9e9e2b1c
    /// @custom:signature   Unresolved_9e9e2b1c(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9e9e2b1c(uint256 arg0) public payable {
        require(0x2b == msg.data[0]);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        unresolved_d9dd3570 = (uint248(unresolved_d9dd3570)) | 0x010000000000;
        require(!(bytes1((uint248(unresolved_d9dd3570) | 0x010000000000) >> 0x30)), CustomError_b12d13eb());
        require(msg.sender - 0xf579a21c77499e454c83b07202ad73023fc89192, CustomError_b12d13eb());
        require(store_d, CustomError_b12d13eb());
        require(unresolved_c59b5063 > (unresolved_c59b5063 + 0x96), CustomError_b12d13eb());
        require(!(block.number > (unresolved_c59b5063 + 0x96)), CustomError_b12d13eb());
        require(store_d > store_p, CustomError_b12d13eb());
        store_q = store_d;
        store_g = uint96(store_g);
        store_d = 0;
        unresolved_c59b5063 = 0;
        require(unresolved_2dabb51a > (unresolved_2dabb51a + unresolved_5aac6416), CustomError_b12d13eb());
        unresolved_d9dd3570 = uint248(unresolved_d9dd3570);
        unresolved_2dabb51a = 0;
        unresolved_5aac6416 = 0;
        unresolved_c59b5063 = 0;
        require(!(unresolved_2dabb51a + unresolved_5aac6416), CustomError_b12d13eb());
        (bool success, bytes memory ret0) = address(msg.sender).transfer(unresolved_2dabb51a + unresolved_5aac6416);
        require(!ret0.length, CustomError_b12d13eb());
        require(ret0.length > 0xffffffffffffffff, CustomError_53cd7f79());
        require(((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_d), CustomError_53cd7f79());
        require(store_d, CustomError_9cbc1de1());
    }
    
    /// @custom:selector    0x122402cd
    /// @custom:signature   Unresolved_122402cd() public view returns (uint256)
    function Unresolved_122402cd() public view returns (uint256) {
        require(!store_ad);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return 0x96;
    }
    
    /// @custom:selector    0x01aa8ca8
    /// @custom:signature   Unresolved_01aa8ca8() public payable
    function Unresolved_01aa8ca8() public payable {
        require(!store_ae);
        require(0 == 0x01);
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - 0xf579a21c77499e454c83b07202ad73023fc89192, CustomError_618bbdd5());
        unresolved_d9dd3570 = uint248(unresolved_d9dd3570);
    }
}