// heimdall 0.9.2 (decompile), runtime code of 0xe095fb63a37f06db4d7d4ca63f2449efa405e412, read at block 26,660,000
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
    bytes public constant unresolved_54fd4d50 = 0xBytes([48, 46, 50, 46, 48]);
    
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_e;
    address public unresolved_fc0c546a;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_k;
    uint32 public unresolved_0a00840c;
    
    event Event_283bcbed();
    event Event_986876e6();
    event Event_5f32714d();
    event Event_e588a2bb();
    event Event_960e55a8();
    
    /// @custom:selector    0xfcff5ed6
    /// @custom:signature   Unresolved_fcff5ed6(address arg0, address arg1, uint192 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint192", "bytes24", "int192"]
    function Unresolved_fcff5ed6(address arg0, address arg1, uint192 arg2) public {
        address var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a] / 0x01));
        require(!(uint192(arg2)) > 0x056bc75e2d63100000);
        var_a = uint256(keccak256(var_f));
        require(uint192(storage_map_b[var_a] / 0x01) == 0);
        var_a = uint256(keccak256(var_f));
        require(uint32(storage_map_b[var_a] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_a = uint256(keccak256(var_f));
        require(uint32(storage_map_b[var_a] / 0x01000000000000000000000000000000000000000000000000) == 0);
        uint256 var_g = var_g + 0x40;
        var_a = uint256(keccak256(var_f));
        storage_map_b[var_a] = (uint192(var_i) * 0x01) | (uint64(storage_map_b[var_a]));
        storage_map_b[var_a] = (uint32(var_j) * 0x01000000000000000000000000000000000000000000000000) | (uint224(storage_map_b[var_a]));
        emit Event_986876e6(address(arg0), address(arg1), uint192(arg2));
        uint256 var_l = 0;
        address var_m = address(msg.sender);
        address var_n = address(this);
        require(address(unresolved_fc0c546a / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_fc0c546a / 0x01).{ gas: gasleft() - 0x02c6, value: var_l ether }Unresolved_23b872dd(var_m, var_n); // call
        require(var_g.length);
    }
    
    /// @custom:selector    0x803c8383
    /// @custom:signature   Unresolved_803c8383(address arg0, address arg1, uint32 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    function Unresolved_803c8383(address arg0, address arg1, uint32 arg2) public pure returns (uint256) {
        return uint256(keccak256(var_d));
    }
    
    /// @custom:selector    0x1d8ceb44
    /// @custom:signature   Unresolved_1d8ceb44(address arg0, uint32 arg1, uint192 arg2, uint256 arg3) public returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint192", "bytes24", "int192"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1d8ceb44(address arg0, uint32 arg1, uint192 arg2, uint256 arg3) public returns (address) {
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg3)) / 0x20) * 0x20));
        require(var_a.length == 0x41);
        require(!(bytes1(var_o)) < 0x1b);
        require(bytes1(var_o) == 0x1b);
        require(bytes1(var_o) == 0x1b);
        address var_u = ecrecover(uint256(keccak256(var_m)), bytes1(var_o), uint256(var_r), uint256(var_t));
        require(var_u);
        require(!(address(var_u)) == 0);
        return address(var_u);
        require(bytes1(var_o + 0x1b) == 0x1b);
        require(bytes1(var_o + 0x1b) == 0x1b);
    }
    
    /// @custom:selector    0x8c76b4b7
    /// @custom:signature   Unresolved_8c76b4b7(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8c76b4b7(uint256 arg0) public {
        require(address(msg.sender) == (address(unresolved_0a00840c / 0x01)));
        if (!(address(var_d).code.length) > 0) {
            address var_e = address(var_d);
            storage_map_e[var_e] = (0x01 * 0x01) | (uint248(storage_map_e[var_e]));
        }
    }
    
    /// @custom:selector    0x990030cc
    /// @custom:signature   Unresolved_990030cc(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_990030cc(address arg0) public view returns (bool) {
        address var_b = address(arg0);
        return !(!bytes1(storage_map_f[var_b] / 0x01));
    }
    
    /// @custom:selector    0x1ac25e99
    /// @custom:signature   Unresolved_1ac25e99(address arg0, uint32 arg1, uint192 arg2, uint256 arg3) public returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint192", "bytes24", "int192"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1ac25e99(address arg0, uint32 arg1, uint192 arg2, uint256 arg3) public returns (address) {
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg3)) / 0x20) * 0x20));
        require(var_a.length == 0x41);
        require(!(bytes1(var_o)) < 0x1b);
        require(bytes1(var_o) == 0x1b);
        require(bytes1(var_o) == 0x1b);
        address var_u = ecrecover(uint256(keccak256(var_m)), bytes1(var_o), uint256(var_r), uint256(var_t));
        require(var_u);
        require(!(address(var_u)) == 0);
        return address(var_u);
        require(bytes1(var_o + 0x1b) == 0x1b);
        require(bytes1(var_o + 0x1b) == 0x1b);
    }
    
    /// @custom:selector    0x1f52cc35
    /// @custom:signature   Unresolved_1f52cc35(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1f52cc35(uint256 arg0) public {
        require(address(msg.sender) == (address(unresolved_0a00840c / 0x01)));
        address var_d = address(var_e);
        if (!storage_map_g[var_d] / 0x01) {
            var_d = address(var_e);
            storage_map_g[var_d] = (0 * 0x01) | (uint248(storage_map_g[var_d]));
        }
    }
    
    /// @custom:selector    0x016a8cf6
    /// @custom:signature   Unresolved_016a8cf6(address arg0, uint32 arg1, uint192 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint192", "bytes24", "int192"]
    function Unresolved_016a8cf6(address arg0, uint32 arg1, uint192 arg2) public {
        require(uint192(arg2) > 0);
        require(uint32(arg1) > 0);
        uint256 var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_h[var_d] / 0x01000000000000000000000000000000000000000000000000) > 0);
        var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_h[var_d] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_d = uint256(keccak256(var_e));
        require(!(uint192((storage_map_h[var_d] / 0x01) + (arg2))) > 0x056bc75e2d63100000);
        var_d = uint256(keccak256(var_e));
        storage_map_h[var_d] = (uint192((storage_map_h[var_d] / 0x01) + (arg2)) * 0x01) | (uint64(storage_map_h[var_d]));
        var_d = uint256(keccak256(var_e));
        require(!(uint192(storage_map_h[var_d] / 0x01)) < (uint192(arg2)));
        emit Event_283bcbed(address(msg.sender), address(arg0), uint32(arg1), uint192(arg2));
        uint256 var_g = 0;
        address var_h = address(msg.sender);
        address var_i = address(this);
        require(address(unresolved_fc0c546a / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_fc0c546a / 0x01).{ gas: gasleft() - 0x02c6, value: var_g ether }Unresolved_23b872dd(var_h, var_i); // call
        require(var_k.length);
    }
    
    /// @custom:selector    0x7a7ebd7b
    /// @custom:signature   Unresolved_7a7ebd7b(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7a7ebd7b(uint256 arg0) public view returns (bytes memory) {
        uint256 var_b = uint256(arg0);
        return abi.encodePacked(uint192(storage_map_i[var_b] / 0x01), uint32(storage_map_i[var_b] / 0x01000000000000000000000000000000000000000000000000));
    }
    
    /// @custom:selector    0x5a8e9d66
    /// @custom:signature   Unresolved_5a8e9d66(address arg0, uint32 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function Unresolved_5a8e9d66(address arg0, uint32 arg1) public {
        uint256 var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_h[var_d] / 0x01000000000000000000000000000000000000000000000000) > 0);
        var_d = uint256(keccak256(var_e));
        require(block.number > (uint32(storage_map_h[var_d] / 0x01000000000000000000000000000000000000000000000000)));
        var_d = uint256(keccak256(var_e));
        var_g = var_g + 0x40;
        require(uint32(var_m) > 0);
        require(!(uint192(storage_map_h[var_d] / 0x01)) > (uint192(var_n)));
        var_d = uint256(keccak256(var_e));
        require(!(uint192(storage_map_g[var_d] / 0x01)) > (uint192(storage_map_h[var_d] / 0x01)));
        var_d = uint256(keccak256(var_e));
        storage_map_j[var_d] = uint64(storage_map_j[var_d]);
        storage_map_j[var_d] = uint224(storage_map_j[var_d]);
        var_d = uint256(keccak256(var_e));
        storage_map_j[var_d] = uint64(storage_map_j[var_d]);
        storage_map_j[var_d] = uint224(storage_map_j[var_d]);
        var_d = uint256(keccak256(var_e));
        uint256 var_o = 0;
        address var_q = address(arg0);
        uint256 var_r = uint192((storage_map_h[var_d] / 0x01) - (storage_map_g[var_d] / 0x01));
        require(address(unresolved_fc0c546a / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_fc0c546a / 0x01).{ gas: gasleft() - 0x02c6, value: var_o ether }Unresolved_a9059cbb(var_q, var_r); // call
        require(var_g.length);
        var_o = 0;
        var_q = address(msg.sender);
        var_r = uint192(var_n - (storage_map_h[var_d] / 0x01));
        require(address(unresolved_fc0c546a / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_fc0c546a / 0x01).{ gas: gasleft() - 0x02c6, value: var_o ether }Unresolved_a9059cbb(var_q, var_r); // call
        require(var_g.length);
        emit Event_5f32714d(address(msg.sender), address(arg0), uint32(arg1), uint192(storage_map_h[var_d] / 0x01), uint192((storage_map_h[var_d] / 0x01) - (storage_map_g[var_d] / 0x01)));
    }
    
    /// @custom:selector    0x22a3eab5
    /// @custom:signature   Unresolved_22a3eab5(uint256 arg0) public view returns (uint192)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_22a3eab5(uint256 arg0) public view returns (uint192) {
        uint256 var_b = uint256(arg0);
        return uint192(storage_map_f[var_b] / 0x01);
    }
    
    /// @custom:selector    0x323cb59b
    /// @custom:signature   Unresolved_323cb59b(address arg0, uint32 arg1, uint192 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint192", "bytes24", "int192"]
    function Unresolved_323cb59b(address arg0, uint32 arg1, uint192 arg2) public {
        uint256 var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_h[var_d] / 0x01000000000000000000000000000000000000000000000000) > 0);
        var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_h[var_d] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_d = uint256(keccak256(var_e));
        require(!(uint192(arg2)) > (uint192(storage_map_h[var_d] / 0x01)));
        var_d = uint256(keccak256(var_e));
        storage_map_h[var_d] = (uint32(block.number + (unresolved_0a00840c / 0x010000000000000000000000000000000000000000)) * 0x01000000000000000000000000000000000000000000000000) | (uint224(storage_map_h[var_d]));
        var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_h[var_d] / 0x01000000000000000000000000000000000000000000000000) > block.number);
        var_d = uint256(keccak256(var_e));
        storage_map_h[var_d] = (uint192(arg2) * 0x01) | (uint64(storage_map_h[var_d]));
        emit Event_960e55a8(address(msg.sender), address(arg0), uint32(arg1), uint192(arg2));
    }
    
    /// @custom:selector    0x77c13323
    /// @custom:signature   Unresolved_77c13323(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_77c13323(uint256 arg0) public view returns (bytes memory) {
        uint256 var_b = uint256(arg0);
        return abi.encodePacked(uint192(storage_map_i[var_b] / 0x01), uint32(storage_map_i[var_b] / 0x01000000000000000000000000000000000000000000000000));
    }
    
    /// @custom:selector    0x79694f08
    /// @custom:signature   Unresolved_79694f08(address arg0, address arg1, uint32 arg2, uint192 arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    /// @param              arg3 ["uint192", "bytes24", "int192"]
    function Unresolved_79694f08(address arg0, address arg1, uint32 arg2, uint192 arg3) public {
        address var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a] / 0x01));
        require(uint192(arg3) > 0);
        require(uint32(arg2) > 0);
        var_a = uint256(keccak256(var_f));
        require(uint32(storage_map_b[var_a] / 0x01000000000000000000000000000000000000000000000000) > 0);
        var_a = uint256(keccak256(var_f));
        require(uint32(storage_map_b[var_a] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_a = uint256(keccak256(var_f));
        require(!(uint192((storage_map_b[var_a] / 0x01) + (arg3))) > 0x056bc75e2d63100000);
        var_a = uint256(keccak256(var_f));
        storage_map_b[var_a] = (uint192((storage_map_b[var_a] / 0x01) + (arg3)) * 0x01) | (uint64(storage_map_b[var_a]));
        var_a = uint256(keccak256(var_f));
        require(!(uint192(storage_map_b[var_a] / 0x01)) < (uint192(arg3)));
        emit Event_283bcbed(address(arg0), address(arg1), uint32(arg2), uint192(arg3));
        uint256 var_g = 0;
        address var_h = address(msg.sender);
        address var_i = address(this);
        require(address(unresolved_fc0c546a / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_fc0c546a / 0x01).{ gas: gasleft() - 0x02c6, value: var_g ether }Unresolved_23b872dd(var_h, var_i); // call
        require(var_k.length);
    }
    
    /// @custom:selector    0xa6b7fa36
    /// @custom:signature   Unresolved_a6b7fa36(uint32 arg0, uint192 arg1, uint256 arg2) public
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["uint192", "bytes24", "int192"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a6b7fa36(uint32 arg0, uint192 arg1, uint256 arg2) public {
        require(uint192(arg1) > 0);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg2)) / 0x20) * 0x20));
        require(var_a.length == 0x41);
        require(!(bytes1(var_o)) < 0x1b);
        require(bytes1(var_o) == 0x1b);
        require(bytes1(var_o) == 0x1b);
        var_d = 0;
        var_a = 0x20 + var_a;
        address var_u = ecrecover(uint256(keccak256(var_m)), bytes1(var_o), uint256(var_r), uint256(var_t));
        require(var_u);
        require(!(address(var_u)) == 0);
        uint256 var_x = uint256(keccak256(var_m));
        require(uint32(storage_map_k[var_x] / 0x01000000000000000000000000000000000000000000000000) > 0);
        var_x = uint256(keccak256(var_m));
        require(uint32(storage_map_k[var_x] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_x = uint256(keccak256(var_m));
        require(!(uint192(arg1)) > (uint192(storage_map_k[var_x] / 0x01)));
        var_x = uint256(keccak256(var_m));
        require(uint192(storage_map_l[var_x] / 0x01) < (uint192(arg1)));
        var_x = uint256(keccak256(var_m));
        storage_map_l[var_x] = (uint192(arg1) * 0x01) | (uint64(storage_map_l[var_x]));
        address var_z = address(msg.sender);
        uint192 var_h = uint192(arg1 - (storage_map_l[var_x] / 0x01));
        require(address(unresolved_fc0c546a / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_fc0c546a / 0x01).{ gas: gasleft() - 0x02c6, value: var_d ether }Unresolved_a9059cbb(var_z, var_h, var_aa); // call
        require(var_a.length);
        emit Event_e588a2bb(address(var_u), address(msg.sender), uint32(arg0), uint192(arg1 - (storage_map_l[var_x] / 0x01)));
        require(bytes1(var_o + 0x1b) == 0x1b);
        require(bytes1(var_o + 0x1b) == 0x1b);
    }
    
    /// @custom:selector    0xc0ee0b8a
    /// @custom:signature   Unresolved_c0ee0b8a(address arg0, uint192 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint192", "bytes24", "int192"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_c0ee0b8a(address arg0, uint192 arg1, uint256 arg2) public {
        require(address(msg.sender) == (address(unresolved_fc0c546a / 0x01)));
        require(uint192(arg1) == arg1);
        require(arg2 == 0x28);
        require(arg2 == 0x28);
        require(address(arg0) == (address(var_d / 0x01000000000000000000000000)));
        address var_e = address(arg0);
        require(bytes1(storage_map_e[var_e] / 0x01));
        require(!(arg2) == 0x28);
        require(!(uint192(arg1)) > 0x056bc75e2d63100000);
        var_e = uint256(keccak256(var_l));
        require(uint192(storage_map_m[var_e] / 0x01) == 0);
        var_e = uint256(keccak256(var_l));
        require(uint32(storage_map_m[var_e] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_e = uint256(keccak256(var_l));
        require(uint32(storage_map_m[var_e] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_e = uint256(keccak256(var_l));
        storage_map_m[var_e] = (uint192(var_n) * 0x01) | (uint64(storage_map_m[var_e]));
        storage_map_m[var_e] = (uint32(var_d) * 0x01000000000000000000000000000000000000000000000000) | (uint224(storage_map_m[var_e]));
        emit Event_986876e6(address(var_d / 0x01000000000000000000000000), address(var_j / 0x01000000000000000000000000), uint192(arg1));
        require(uint192(arg1) > 0);
        require(uint32(var_p / 0x0100000000000000000000000000000000000000000000000000000000) > 0);
        var_e = uint256(keccak256(var_l));
        require(uint32(storage_map_m[var_e] / 0x01000000000000000000000000000000000000000000000000) > 0);
        var_e = uint256(keccak256(var_l));
        require(uint32(storage_map_m[var_e] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_e = uint256(keccak256(var_l));
        require(!(uint192((storage_map_m[var_e] / 0x01) + arg1)) > 0x056bc75e2d63100000);
        var_e = uint256(keccak256(var_l));
        storage_map_m[var_e] = (uint192((storage_map_m[var_e] / 0x01) + arg1) * 0x01) | (uint64(storage_map_m[var_e]));
        var_e = uint256(keccak256(var_l));
        require(!(uint192(storage_map_m[var_e] / 0x01)) < (uint192(arg1)));
        emit Event_283bcbed(address(var_d / 0x01000000000000000000000000), address(var_j / 0x01000000000000000000000000), uint32(var_p / 0x0100000000000000000000000000000000000000000000000000000000), uint192(arg1));
        require(address(arg0) == (address(var_d / 0x01000000000000000000000000)));
    }
    
    /// @custom:selector    0x1c6f609b
    /// @custom:signature   Unresolved_1c6f609b(address arg0, uint32 arg1, uint192 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint192", "bytes24", "int192"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_1c6f609b(address arg0, uint32 arg1, uint192 arg2, uint256 arg3, uint256 arg4) public {
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg3)) / 0x20) * 0x20));
        require(var_a.length == 0x41);
        require(!(bytes1(var_o)) < 0x1b);
        require(bytes1(var_o) == 0x1b);
        require(bytes1(var_o) == 0x1b);
        address var_u = ecrecover(uint256(keccak256(var_m)), bytes1(var_o), uint256(var_r), uint256(var_t));
        require(var_u);
        require(!(address(var_u)) == 0);
        require(bytes1(var_o + 0x1b) == 0x1b);
        require(bytes1(var_o + 0x1b) == 0x1b);
    }
    
    /// @custom:selector    0x0eba6b06
    /// @custom:signature   Unresolved_0eba6b06(address arg0, address arg1, uint32 arg2) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    function Unresolved_0eba6b06(address arg0, address arg1, uint32 arg2) public view returns (bytes memory) {
        uint256 var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_h[var_d] / 0x01000000000000000000000000000000000000000000000000) > 0);
        var_d = uint256(keccak256(var_e));
        return abi.encodePacked(uint256(keccak256(var_e)), uint192(storage_map_h[var_d] / 0x01), uint32(storage_map_h[var_d] / 0x01000000000000000000000000000000000000000000000000), uint192(storage_map_h[var_d] / 0x01), uint192(storage_map_g[var_d] / 0x01));
    }
    
    /// @custom:selector    0xa6d15963
    /// @custom:signature   Unresolved_a6d15963(address arg0, uint192 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint192", "bytes24", "int192"]
    function Unresolved_a6d15963(address arg0, uint192 arg1) public {
        require(!(uint192(arg1)) > 0x056bc75e2d63100000);
        uint256 var_d = uint256(keccak256(var_e));
        require(uint192(storage_map_h[var_d] / 0x01) == 0);
        var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_h[var_d] / 0x01000000000000000000000000000000000000000000000000) == 0);
        var_d = uint256(keccak256(var_e));
        require(uint32(storage_map_h[var_d] / 0x01000000000000000000000000000000000000000000000000) == 0);
        uint256 var_g = var_g + 0x40;
        var_d = uint256(keccak256(var_e));
        storage_map_h[var_d] = (uint192(var_i) * 0x01) | (uint64(storage_map_h[var_d]));
        storage_map_h[var_d] = (uint32(var_j) * 0x01000000000000000000000000000000000000000000000000) | (uint224(storage_map_h[var_d]));
        emit Event_986876e6(address(msg.sender), address(arg0), uint192(arg1));
        uint256 var_l = 0;
        address var_m = address(msg.sender);
        address var_n = address(this);
        require(address(unresolved_fc0c546a / 0x01).code.length);
        (bool success, bytes memory ret0) = address(unresolved_fc0c546a / 0x01).{ gas: gasleft() - 0x02c6, value: var_l ether }Unresolved_23b872dd(var_m, var_n); // call
        require(var_g.length);
    }
}