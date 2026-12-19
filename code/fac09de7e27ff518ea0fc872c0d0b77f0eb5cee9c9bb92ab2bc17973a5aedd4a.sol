// heimdall 0.9.2 (decompile), runtime code of 0xa6acf7cc5e51e6e339eff656c092ba13339e4262, read at block 26,660,000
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
    uint256 public constant unresolved_6108b5ff = 100000000000000000000;
    bytes public constant unresolved_54fd4d50 = 0xBytes([48, 46, 49, 46, 48]);
    
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_h;
    uint32 public unresolved_0a00840c;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_f;
    
    event Event_7fb158c5();
    event Event_283bcbed();
    event Event_986876e6();
    event Event_960e55a8();
    
    /// @custom:selector    0x803c8383
    /// @custom:signature   Unresolved_803c8383(address arg0, address arg1, uint32 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    function Unresolved_803c8383(address arg0, address arg1, uint32 arg2) public pure returns (uint256) {
        return uint256(keccak256(var_d));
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
        require(uint192(storage_map_a[var_d] / 0x01) > 0);
        var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_a[var_d] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_d = uint256(keccak256(var_e));
        require(!(uint192((storage_map_a[var_d] / 0x01) + (arg2))) > 0x056bc75e2d63100000);
        var_d = uint256(keccak256(var_e));
        storage_map_a[var_d] = (uint192((storage_map_a[var_d] / 0x01) + (arg2)) * 0x01) | (uint64(storage_map_a[var_d]));
        var_d = uint256(keccak256(var_e));
        require(uint192(storage_map_a[var_d] / 0x01) > (uint192(arg2)));
        emit Event_283bcbed(address(msg.sender), address(arg0), uint32(arg1), uint192(arg2));
        uint256 var_g = 0;
        address var_h = address(msg.sender);
        address var_i = address(this);
        require(address(unresolved_0a00840c / 0x0100000000).code.length);
        (bool success, bytes memory ret0) = address(unresolved_0a00840c / 0x0100000000).{ gas: gasleft() - 0x02c6, value: var_g ether }Unresolved_23b872dd(var_h, var_i); // call
        require(var_k.length);
    }
    
    /// @custom:selector    0x7a7ebd7b
    /// @custom:signature   Unresolved_7a7ebd7b(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7a7ebd7b(uint256 arg0) public view returns (bytes memory) {
        uint256 var_b = uint256(arg0);
        return abi.encodePacked(uint192(storage_map_c[var_b] / 0x01), uint32(storage_map_c[var_b] / 0x01000000000000000000000000000000000000000000000000));
    }
    
    /// @custom:selector    0xc0ee0b8a
    /// @custom:signature   Unresolved_c0ee0b8a(address arg0, uint192 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint192", "bytes24", "int192"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_c0ee0b8a(address arg0, uint192 arg1, uint256 arg2) public {
        require(address(msg.sender) == (address(unresolved_0a00840c / 0x0100000000)));
        require(uint192(arg1) == arg1);
        require(arg2 == 0x14);
        require(arg2 == 0x14);
        require(!(arg2) == 0x14);
        require(!(uint192(arg1)) > 0x056bc75e2d63100000);
        uint256 var_h = uint256(keccak256(var_i));
        require(uint192(storage_map_d[var_h] / 0x01) == 0);
        var_h = uint256(keccak256(var_i));
        require(uint32(storage_map_d[var_h] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_h = uint256(keccak256(var_i));
        require(uint32(storage_map_d[var_h] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_h = uint256(keccak256(var_i));
        storage_map_d[var_h] = (uint192(var_l) * 0x01) | (uint64(storage_map_d[var_h]));
        storage_map_d[var_h] = (uint32(var_f) * 0x01000000000000000000000000000000000000000000000000) | (uint224(storage_map_d[var_h]));
        emit Event_986876e6(address(arg0), address(var_f / 0x01000000000000000000000000), uint192(arg1));
        require(uint192(arg1) > 0);
        require(uint32(var_n / 0x0100000000000000000000000000000000000000000000000000000000) > 0);
        var_h = uint256(keccak256(var_i));
        require(uint192(storage_map_d[var_h] / 0x01) > 0);
        var_h = uint256(keccak256(var_i));
        require(uint32(storage_map_d[var_h] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_h = uint256(keccak256(var_i));
        require(!(uint192((storage_map_d[var_h] / 0x01) + arg1)) > 0x056bc75e2d63100000);
        var_h = uint256(keccak256(var_i));
        storage_map_d[var_h] = (uint192((storage_map_d[var_h] / 0x01) + arg1) * 0x01) | (uint64(storage_map_d[var_h]));
        var_h = uint256(keccak256(var_i));
        require(uint192(storage_map_d[var_h] / 0x01) > (uint192(arg1)));
        emit Event_283bcbed(address(arg0), address(var_f / 0x01000000000000000000000000), uint32(var_n / 0x0100000000000000000000000000000000000000000000000000000000), uint192(arg1));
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
        require(var_a.length == 0x41);
        require(!(bytes1(var_m)) < 0x1b);
        require(bytes1(var_m) == 0x1b);
        require(bytes1(var_m) == 0x1b);
        address var_s = ecrecover(uint256(keccak256(var_k)), bytes1(var_m), uint256(var_p), uint256(var_r));
        require(var_s);
        require(!(address(var_s)) == 0);
        require(!(address(msg.sender)) == (address(arg0)));
        require(address(msg.sender) == (address(var_s)));
        uint256 var_v = uint256(keccak256(var_k));
        require(uint32(storage_map_e[var_v] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_v = uint256(keccak256(var_k));
        require(!(uint192(arg2)) > (uint192(storage_map_e[var_v] / 0x01)));
        var_v = uint256(keccak256(var_k));
        storage_map_e[var_v] = (uint32(block.number + (unresolved_0a00840c / 0x01)) * 0x01000000000000000000000000000000000000000000000000) | (uint224(storage_map_e[var_v]));
        var_v = uint256(keccak256(var_k));
        storage_map_e[var_v] = (uint192(arg2) * 0x01) | (uint64(storage_map_e[var_v]));
        emit Event_960e55a8(address(msg.sender), address(arg0), uint32(arg1), uint192(arg2));
        var_v = uint256(keccak256(var_k));
        var_a = var_a + 0x40;
        require(uint32(var_c) > 0);
        require(!(uint192(arg2)) > (uint192(var_z)));
        var_v = uint256(keccak256(var_k));
        storage_map_f[var_v] = uint64(storage_map_f[var_v]);
        storage_map_f[var_v] = uint224(storage_map_f[var_v]);
        var_v = uint256(keccak256(var_k));
        storage_map_f[var_v] = uint64(storage_map_f[var_v]);
        storage_map_f[var_v] = uint224(storage_map_f[var_v]);
        uint256 var_aa = 0;
        uint256 var_ac = address(arg0);
        uint192 var_ad = uint192(arg2);
        require(address(unresolved_0a00840c / 0x0100000000).code.length);
        (bool success, bytes memory ret0) = address(unresolved_0a00840c / 0x0100000000).{ gas: gasleft() - 0x02c6, value: var_aa ether }Unresolved_a9059cbb(var_ac, var_ad); // call
        require(var_a.length);
        var_aa = 0;
        var_ac = address(var_s);
        var_ad = uint192(var_z - (arg2));
        require(address(unresolved_0a00840c / 0x0100000000).code.length);
        (bool success, bytes memory ret0) = address(unresolved_0a00840c / 0x0100000000).{ gas: gasleft() - 0x02c6, value: var_aa ether }Unresolved_a9059cbb(var_ac, var_ad); // call
        require(var_a.length);
        emit Event_7fb158c5(address(var_s), address(arg0), uint32(arg1), uint192(arg2));
        require(bytes1(var_m + 0x1b) == 0x1b);
        require(bytes1(var_m + 0x1b) == 0x1b);
    }
    
    /// @custom:selector    0x5a8e9d66
    /// @custom:signature   Unresolved_5a8e9d66(address arg0, uint32 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function Unresolved_5a8e9d66(address arg0, uint32 arg1) public {
        uint256 var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_a[var_d] / 0x01000000000000000000000000000000000000000000000000) > 0);
        var_d = uint256(keccak256(var_e));
        require(block.number > (uint32(storage_map_a[var_d] / 0x01000000000000000000000000000000000000000000000000)));
        var_d = uint256(keccak256(var_e));
        var_g = var_g + 0x40;
        require(uint32(var_m) > 0);
        require(!(uint192(storage_map_a[var_d] / 0x01)) > (uint192(var_n)));
        var_d = uint256(keccak256(var_e));
        storage_map_g[var_d] = uint64(storage_map_g[var_d]);
        storage_map_g[var_d] = uint224(storage_map_g[var_d]);
        var_d = uint256(keccak256(var_e));
        storage_map_g[var_d] = uint64(storage_map_g[var_d]);
        storage_map_g[var_d] = uint224(storage_map_g[var_d]);
        uint256 var_o = 0;
        address var_q = address(arg0);
        uint256 var_r = uint192(storage_map_a[var_d] / 0x01);
        require(address(unresolved_0a00840c / 0x0100000000).code.length);
        (bool success, bytes memory ret0) = address(unresolved_0a00840c / 0x0100000000).{ gas: gasleft() - 0x02c6, value: var_o ether }Unresolved_a9059cbb(var_q, var_r); // call
        require(var_g.length);
        var_o = 0;
        var_q = address(msg.sender);
        var_r = uint192(var_n - (storage_map_a[var_d] / 0x01));
        require(address(unresolved_0a00840c / 0x0100000000).code.length);
        (bool success, bytes memory ret0) = address(unresolved_0a00840c / 0x0100000000).{ gas: gasleft() - 0x02c6, value: var_o ether }Unresolved_a9059cbb(var_q, var_r); // call
        require(var_g.length);
        emit Event_7fb158c5(address(msg.sender), address(arg0), uint32(arg1), uint192(storage_map_a[var_d] / 0x01));
    }
    
    /// @custom:selector    0x77c13323
    /// @custom:signature   Unresolved_77c13323(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_77c13323(uint256 arg0) public view returns (bytes memory) {
        uint256 var_b = uint256(arg0);
        return abi.encodePacked(uint192(storage_map_c[var_b] / 0x01), uint32(storage_map_c[var_b] / 0x01000000000000000000000000000000000000000000000000));
    }
    
    /// @custom:selector    0x5989c283
    /// @custom:signature   Unresolved_5989c283(address arg0, uint192 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint192", "bytes24", "int192"]
    function Unresolved_5989c283(address arg0, uint192 arg1) public {
        require(!(uint192(arg1)) > 0x056bc75e2d63100000);
        uint256 var_d = uint256(keccak256(var_e));
        require(uint192(storage_map_a[var_d] / 0x01) == 0);
        var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_a[var_d] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_a[var_d] / 0x01000000000000000000000000000000000000000000000000) == 0);
        uint256 var_g = var_g + 0x40;
        var_d = uint256(keccak256(var_e));
        storage_map_a[var_d] = (uint192(var_i) * 0x01) | (uint64(storage_map_a[var_d]));
        storage_map_a[var_d] = (uint32(var_j) * 0x01000000000000000000000000000000000000000000000000) | (uint224(storage_map_a[var_d]));
        emit Event_986876e6(address(msg.sender), address(arg0), uint192(arg1));
        uint256 var_l = 0;
        address var_m = address(msg.sender);
        address var_n = address(this);
        require(address(unresolved_0a00840c / 0x0100000000).code.length);
        (bool success, bytes memory ret0) = address(unresolved_0a00840c / 0x0100000000).{ gas: gasleft() - 0x02c6, value: var_l ether }Unresolved_23b872dd(var_m, var_n); // call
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
        require(var_b.length == 0x41);
        require(!(bytes1(var_e)) < 0x1b);
        require(bytes1(var_e) == 0x1b);
        require(bytes1(var_e) == 0x1b);
        address var_m = ecrecover(uint256(keccak256(var_a)), bytes1(var_e), uint256(var_j), uint256(var_l));
        require(var_m);
        require(!(address(var_m)) == 0);
        require(address(msg.sender) == (address(var_m)));
        uint256 var_x = uint256(keccak256(var_a));
        var_b = var_b + 0x40;
        require(uint32(var_d) > 0);
        require(!(uint192(arg2)) > (uint192(var_z)));
        var_x = uint256(keccak256(var_a));
        storage_map_h[var_x] = uint64(storage_map_h[var_x]);
        storage_map_h[var_x] = uint224(storage_map_h[var_x]);
        var_x = uint256(keccak256(var_a));
        storage_map_h[var_x] = uint64(storage_map_h[var_x]);
        storage_map_h[var_x] = uint224(storage_map_h[var_x]);
        address var_ac = address(var_m);
        uint192 var_ad = uint192(arg2);
        require(address(unresolved_0a00840c / 0x0100000000).code.length);
        (bool success, bytes memory ret0) = address(unresolved_0a00840c / 0x0100000000).{ gas: gasleft() - 0x02c6, value: var_f ether }Unresolved_a9059cbb(var_ac, var_ad); // call
        require(var_b.length);
        var_ac = address(var_m);
        var_ad = uint192(var_z - (arg2));
        require(address(unresolved_0a00840c / 0x0100000000).code.length);
        (bool success, bytes memory ret0) = address(unresolved_0a00840c / 0x0100000000).{ gas: gasleft() - 0x02c6, value: var_f ether }Unresolved_a9059cbb(var_ac, var_ad); // call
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
        require(uint32(storage_map_a[var_d] / 0x01000000000000000000000000000000000000000000000000) > 0);
        var_d = uint256(keccak256(var_e));
        return abi.encodePacked(uint256(keccak256(var_e)), uint192(storage_map_a[var_d] / 0x01), uint32(storage_map_a[var_d] / 0x01000000000000000000000000000000000000000000000000), uint192(storage_map_a[var_d] / 0x01));
    }
    
    /// @custom:selector    0x6c68c837
    /// @custom:signature   Unresolved_6c68c837(address arg0, uint32 arg1, uint192 arg2, uint256 arg3) public returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint192", "bytes24", "int192"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_6c68c837(address arg0, uint32 arg1, uint192 arg2, uint256 arg3) public returns (address) {
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg3)) / 0x20) * 0x20));
        require(var_a.length == 0x41);
        require(!(bytes1(var_m)) < 0x1b);
        require(bytes1(var_m) == 0x1b);
        require(bytes1(var_m) == 0x1b);
        address var_s = ecrecover(uint256(keccak256(var_k)), bytes1(var_m), uint256(var_p), uint256(var_r));
        require(var_s);
        require(!(address(var_s)) == 0);
        return address(var_s);
        require(bytes1(var_m + 0x1b) == 0x1b);
        require(bytes1(var_m + 0x1b) == 0x1b);
    }
}