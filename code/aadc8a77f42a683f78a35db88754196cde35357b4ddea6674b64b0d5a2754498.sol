// heimdall 0.9.2 (decompile), runtime code of 0xc1574fe0c36ebd7787e75302634917fd24e7ea90, read at block 26,660,000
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
    bytes public constant unresolved_54fd4d50 = 0xBytes([49, 46, 48, 46, 48]);
    
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_h;
    address public unresolved_6c9102a3;
    address public unresolved_5b695f81;
    uint32 public unresolved_0a00840c;
    address public unresolved_fc0c546a;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_k;
    
    event Event_7fb158c5();
    event Event_283bcbed();
    event Event_986876e6();
    event Event_960e55a8();
    
    /// @custom:selector    0x6c68c837
    /// @custom:signature   Unresolved_6c68c837(address arg0, uint32 arg1, uint192 arg2, uint256 arg3) public returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint192", "bytes24", "int192"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_6c68c837(address arg0, uint32 arg1, uint192 arg2, uint256 arg3) public returns (address) {
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg3)) / 0x20) * 0x20));
        uint256 var_d = 0;
        address var_f = address(arg0);
        uint32 var_g = uint32(arg1);
        require(address(unresolved_6c9102a3 / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_6c9102a3 / 0x01).{ gas: gasleft() - 0x02c6, value: var_d ether }Unresolved_b36b45ba(var_f, var_g); // call
        require(var_a.length == 0x41);
        require(!(bytes1(var_j)) < 0x1b);
        require(bytes1(var_j) == 0x1b);
        require(bytes1(var_j) == 0x1b);
        var_a = 0x20 + var_a;
        address var_p = ecrecover(uint256(var_a.length), bytes1(var_q), uint256(var_r), uint256(var_s));
        require(var_p);
        require(!(address(var_p)) == 0);
        return address(var_p);
        require(bytes1(var_j + 0x1b) == 0x1b);
        require(bytes1(var_j + 0x1b) == 0x1b);
    }
    
    /// @custom:selector    0x803c8383
    /// @custom:signature   Unresolved_803c8383(address arg0, address arg1, uint32 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    function Unresolved_803c8383(address arg0, address arg1, uint32 arg2) public pure returns (uint256) {
        return uint256(keccak256(var_d));
    }
    
    /// @custom:selector    0x355f49c8
    /// @custom:signature   Unresolved_355f49c8(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_355f49c8(address arg0) public {
        require(address(msg.sender) == (address(unresolved_0a00840c / 0x01)));
        require(address(arg0).code.length > 0);
        unresolved_5b695f81 = (address(arg0) * 0x01) | (uint96(unresolved_5b695f81));
    }
    
    /// @custom:selector    0xce90bafa
    /// @custom:signature   Unresolved_ce90bafa(address arg0, uint32 arg1, uint192 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint192", "bytes24", "int192"]
    function Unresolved_ce90bafa(address arg0, uint32 arg1, uint192 arg2) public {
        require(uint192(arg2) > 0);
        require(uint32(arg1) > 0);
        uint256 var_d = uint256(keccak256(var_e));
        require(uint192(storage_map_d[var_d] / 0x01) > 0);
        var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_d[var_d] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_d = uint256(keccak256(var_e));
        storage_map_d[var_d] = (uint192((storage_map_d[var_d] / 0x01) + (arg2)) * 0x01) | (uint64(storage_map_d[var_d]));
        var_d = uint256(keccak256(var_e));
        require(uint192(storage_map_d[var_d] / 0x01) > (uint192(arg2)));
        emit Event_283bcbed(address(msg.sender), address(arg0), uint32(arg1), uint192(arg2));
        uint256 var_g = 0;
        address var_h = address(msg.sender);
        address var_i = address(this);
        require(address(unresolved_fc0c546a / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_fc0c546a / 0x01).{ gas: gasleft() - 0x02c6, value: var_g ether }Unresolved_23b872dd(var_h, var_i); // call
        require(var_k.length);
    }
    
    /// @custom:selector    0xc0ee0b8a
    /// @custom:signature   Unresolved_c0ee0b8a(address arg0, uint192 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint192", "bytes24", "int192"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_c0ee0b8a(address arg0, uint192 arg1, uint256 arg2) public {
        require(address(msg.sender) == (address(unresolved_fc0c546a / 0x01)));
        require(uint192(arg1) == arg1);
        require(arg2 == 0x14);
        require(arg2 == 0x14);
        require(!(arg2) == 0x14);
        uint256 var_h = uint256(keccak256(var_i));
        require(uint192(storage_map_f[var_h] / 0x01) == 0);
        var_h = uint256(keccak256(var_i));
        require(uint32(storage_map_f[var_h] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_h = uint256(keccak256(var_i));
        require(uint32(storage_map_f[var_h] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_h = uint256(keccak256(var_i));
        storage_map_f[var_h] = (uint192(var_l) * 0x01) | (uint64(storage_map_f[var_h]));
        storage_map_f[var_h] = (uint32(var_f) * 0x01000000000000000000000000000000000000000000000000) | (uint224(storage_map_f[var_h]));
        emit Event_986876e6(address(arg0), address(var_f / 0x01000000000000000000000000), uint192(arg1));
        require(uint192(arg1) > 0);
        require(uint32(var_n / 0x0100000000000000000000000000000000000000000000000000000000) > 0);
        var_h = uint256(keccak256(var_i));
        require(uint192(storage_map_f[var_h] / 0x01) > 0);
        var_h = uint256(keccak256(var_i));
        require(uint32(storage_map_f[var_h] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_h = uint256(keccak256(var_i));
        storage_map_f[var_h] = (uint192((storage_map_f[var_h] / 0x01) + arg1) * 0x01) | (uint64(storage_map_f[var_h]));
        var_h = uint256(keccak256(var_i));
        require(uint192(storage_map_f[var_h] / 0x01) > (uint192(arg1)));
        emit Event_283bcbed(address(arg0), address(var_f / 0x01000000000000000000000000), uint32(var_n / 0x0100000000000000000000000000000000000000000000000000000000), uint192(arg1));
    }
    
    /// @custom:selector    0x7a7ebd7b
    /// @custom:signature   Unresolved_7a7ebd7b(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7a7ebd7b(uint256 arg0) public view returns (bytes memory) {
        uint256 var_b = uint256(arg0);
        return abi.encodePacked(uint192(storage_map_g[var_b] / 0x01), uint32(storage_map_g[var_b] / 0x01000000000000000000000000000000000000000000000000));
    }
    
    /// @custom:selector    0x8df48935
    /// @custom:signature   Unresolved_8df48935(address arg0, uint32 arg1, uint192 arg2, uint256 arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint192", "bytes24", "int192"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_8df48935(address arg0, uint32 arg1, uint192 arg2, uint256 arg3) public {
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg3)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        uint256 var_d = 0;
        address var_f = address(arg0);
        uint32 var_g = uint32(arg1);
        require(address(unresolved_6c9102a3 / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_6c9102a3 / 0x01).{ gas: gasleft() - 0x02c6, value: var_d ether }Unresolved_b36b45ba(var_f, var_g); // call
        require(var_a.length == 0x41);
        require(!(bytes1(var_j)) < 0x1b);
        require(bytes1(var_j) == 0x1b);
        require(bytes1(var_j) == 0x1b);
        var_a = 0x20 + var_a;
        address var_p = ecrecover(uint256(var_a.length), bytes1(var_q), uint256(var_r), uint256(var_s));
        require(var_p);
        require(!(address(var_p)) == 0);
        require(!(address(msg.sender)) == (address(arg0)));
        require(address(msg.sender) == (address(var_p)));
        uint256 var_v = uint256(keccak256(var_w));
        require(uint32(storage_map_h[var_v] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_v = uint256(keccak256(var_w));
        require(!(uint192(arg2)) > (uint192(storage_map_h[var_v] / 0x01)));
        var_v = uint256(keccak256(var_w));
        storage_map_h[var_v] = (uint32(block.number + (unresolved_0a00840c / 0x010000000000000000000000000000000000000000)) * 0x01000000000000000000000000000000000000000000000000) | (uint224(storage_map_h[var_v]));
        var_v = uint256(keccak256(var_w));
        storage_map_h[var_v] = (uint192(arg2) * 0x01) | (uint64(storage_map_h[var_v]));
        emit Event_960e55a8(address(msg.sender), address(arg0), uint32(arg1), uint192(arg2));
        var_v = uint256(keccak256(var_w));
        var_a = var_a + 0x40;
        require(uint32(var_c) > 0);
        require(!(uint192(arg2)) > (uint192(var_aa)));
        var_v = uint256(keccak256(var_w));
        storage_map_i[var_v] = uint64(storage_map_i[var_v]);
        storage_map_i[var_v] = uint224(storage_map_i[var_v]);
        var_v = uint256(keccak256(var_w));
        storage_map_i[var_v] = uint64(storage_map_i[var_v]);
        storage_map_i[var_v] = uint224(storage_map_i[var_v]);
        uint256 var_ab = 0;
        uint256 var_ad = address(arg0);
        uint192 var_ae = uint192(arg2);
        require(address(unresolved_fc0c546a / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_fc0c546a / 0x01).{ gas: gasleft() - 0x02c6, value: var_ab ether }Unresolved_a9059cbb(var_ad, var_ae); // call
        require(var_a.length);
        var_ab = 0;
        var_ad = address(var_p);
        var_ae = uint192(var_aa - (arg2));
        require(address(unresolved_fc0c546a / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_fc0c546a / 0x01).{ gas: gasleft() - 0x02c6, value: var_ab ether }Unresolved_a9059cbb(var_ad, var_ae); // call
        require(var_a.length);
        emit Event_7fb158c5(address(var_p), address(arg0), uint32(arg1), uint192(arg2));
        require(bytes1(var_j + 0x1b) == 0x1b);
        require(bytes1(var_j + 0x1b) == 0x1b);
    }
    
    /// @custom:selector    0x5a8e9d66
    /// @custom:signature   Unresolved_5a8e9d66(address arg0, uint32 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function Unresolved_5a8e9d66(address arg0, uint32 arg1) public {
        uint256 var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_d[var_d] / 0x01000000000000000000000000000000000000000000000000) > 0);
        var_d = uint256(keccak256(var_e));
        require(block.number > (uint32(storage_map_d[var_d] / 0x01000000000000000000000000000000000000000000000000)));
        var_d = uint256(keccak256(var_e));
        var_g = var_g + 0x40;
        require(uint32(var_m) > 0);
        require(!(uint192(storage_map_d[var_d] / 0x01)) > (uint192(var_n)));
        var_d = uint256(keccak256(var_e));
        storage_map_j[var_d] = uint64(storage_map_j[var_d]);
        storage_map_j[var_d] = uint224(storage_map_j[var_d]);
        var_d = uint256(keccak256(var_e));
        storage_map_j[var_d] = uint64(storage_map_j[var_d]);
        storage_map_j[var_d] = uint224(storage_map_j[var_d]);
        uint256 var_o = 0;
        address var_q = address(arg0);
        uint256 var_r = uint192(storage_map_d[var_d] / 0x01);
        require(address(unresolved_fc0c546a / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_fc0c546a / 0x01).{ gas: gasleft() - 0x02c6, value: var_o ether }Unresolved_a9059cbb(var_q, var_r); // call
        require(var_g.length);
        var_o = 0;
        var_q = address(msg.sender);
        var_r = uint192(var_n - (storage_map_d[var_d] / 0x01));
        require(address(unresolved_fc0c546a / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_fc0c546a / 0x01).{ gas: gasleft() - 0x02c6, value: var_o ether }Unresolved_a9059cbb(var_q, var_r); // call
        require(var_g.length);
        emit Event_7fb158c5(address(msg.sender), address(arg0), uint32(arg1), uint192(storage_map_d[var_d] / 0x01));
    }
    
    /// @custom:selector    0x77c13323
    /// @custom:signature   Unresolved_77c13323(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_77c13323(uint256 arg0) public view returns (bytes memory) {
        uint256 var_b = uint256(arg0);
        return abi.encodePacked(uint192(storage_map_g[var_b] / 0x01), uint32(storage_map_g[var_b] / 0x01000000000000000000000000000000000000000000000000));
    }
    
    /// @custom:selector    0x5989c283
    /// @custom:signature   Unresolved_5989c283(address arg0, uint192 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint192", "bytes24", "int192"]
    function Unresolved_5989c283(address arg0, uint192 arg1) public {
        uint256 var_d = uint256(keccak256(var_e));
        require(uint192(storage_map_d[var_d] / 0x01) == 0);
        var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_d[var_d] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_d[var_d] / 0x01000000000000000000000000000000000000000000000000) == 0);
        uint256 var_g = var_g + 0x40;
        var_d = uint256(keccak256(var_e));
        storage_map_d[var_d] = (uint192(var_i) * 0x01) | (uint64(storage_map_d[var_d]));
        storage_map_d[var_d] = (uint32(var_j) * 0x01000000000000000000000000000000000000000000000000) | (uint224(storage_map_d[var_d]));
        emit Event_986876e6(address(msg.sender), address(arg0), uint192(arg1));
        uint256 var_l = 0;
        address var_m = address(msg.sender);
        address var_n = address(this);
        require(address(unresolved_fc0c546a / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_fc0c546a / 0x01).{ gas: gasleft() - 0x02c6, value: var_l ether }Unresolved_23b872dd(var_m, var_n); // call
        require(var_g.length);
    }
    
    /// @custom:selector    0x1c6f609b
    /// @custom:signature   Unresolved_1c6f609b(address arg0, uint32 arg1, uint192 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint192", "bytes24", "int192"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_1c6f609b(address arg0, uint32 arg1, uint192 arg2, uint256 arg3, uint256 arg4) public {
        var_a = msg.data[36:36];
        uint256 var_b = var_b + (0x20 + (((0x1f + (arg4)) / 0x20) * 0x20));
        require(var_b.length == 0x41);
        require(!(bytes1(var_e)) < 0x1b);
        require(bytes1(var_e) == 0x1b);
        require(bytes1(var_e) == 0x1b);
        uint256 var_f = 0;
        address var_m = ecrecover(uint256(keccak256(var_a)), bytes1(var_e), uint256(var_j), uint256(var_l));
        require(var_m);
        require(!(address(var_m)) == 0);
        require(address(var_m) == (address(arg0)));
        var_b = var_b + (0x20 + (((0x1f + (arg3)) / 0x20) * 0x20));
        var_d = msg.data[36:36];
        address var_n = address(arg0);
        uint32 var_o = uint32(arg1);
        uint192 var_p = uint192(arg2);
        require(address(unresolved_6c9102a3 / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_6c9102a3 / 0x01).{ gas: gasleft() - 0x02c6, value: var_f ether }Unresolved_b36b45ba(var_n, var_o, var_p); // call
        require(var_b.length == 0x41);
        require(!(bytes1(var_e)) < 0x1b);
        require(bytes1(var_e) == 0x1b);
        require(bytes1(var_e) == 0x1b);
        var_b = 0x20 + var_b;
        address var_m = ecrecover(uint256(var_b.length), bytes1(var_t), uint256(var_u), uint256(var_v));
        require(var_m);
        require(!(address(var_m)) == 0);
        require(address(msg.sender) == (address(var_m)));
        uint256 var_y = uint256(keccak256(var_a));
        var_b = var_b + 0x40;
        require(uint32(var_d) > 0);
        require(!(uint192(arg2)) > (uint192(var_aa)));
        var_y = uint256(keccak256(var_a));
        storage_map_k[var_y] = uint64(storage_map_k[var_y]);
        storage_map_k[var_y] = uint224(storage_map_k[var_y]);
        var_y = uint256(keccak256(var_a));
        storage_map_k[var_y] = uint64(storage_map_k[var_y]);
        storage_map_k[var_y] = uint224(storage_map_k[var_y]);
        address var_ad = address(var_m);
        uint192 var_ae = uint192(arg2);
        require(address(unresolved_fc0c546a / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_fc0c546a / 0x01).{ gas: gasleft() - 0x02c6, value: var_f ether }Unresolved_a9059cbb(var_ad, var_ae); // call
        require(var_b.length);
        var_ad = address(var_m);
        var_ae = uint192(var_aa - (arg2));
        require(address(unresolved_fc0c546a / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_fc0c546a / 0x01).{ gas: gasleft() - 0x02c6, value: var_f ether }Unresolved_a9059cbb(var_ad, var_ae); // call
        require(var_b.length);
        emit Event_7fb158c5(address(var_m), address(var_m), uint32(arg1), uint192(arg2));
        require(bytes1(var_e + 0x1b) == 0x1b);
        require(bytes1(var_e + 0x1b) == 0x1b);
    }
    
    /// @custom:selector    0x0eba6b06
    /// @custom:signature   Unresolved_0eba6b06(address arg0, address arg1, uint32 arg2) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    function Unresolved_0eba6b06(address arg0, address arg1, uint32 arg2) public view returns (bytes memory) {
        uint256 var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_d[var_d] / 0x01000000000000000000000000000000000000000000000000) > 0);
        var_d = uint256(keccak256(var_e));
        return abi.encodePacked(uint256(keccak256(var_e)), uint192(storage_map_d[var_d] / 0x01), uint32(storage_map_d[var_d] / 0x01000000000000000000000000000000000000000000000000), uint192(storage_map_d[var_d] / 0x01));
    }
    
    /// @custom:selector    0x2d8cae0a
    /// @custom:signature   Unresolved_2d8cae0a(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2d8cae0a(address arg0) public {
        require(address(msg.sender) == (address(unresolved_0a00840c / 0x01)));
        require(address(arg0).code.length > 0);
        unresolved_6c9102a3 = (address(arg0) * 0x01) | (uint96(unresolved_6c9102a3));
    }
}