// heimdall 0.9.2 (decompile), runtime code of 0xcc157019dc8cb9b0636ad801d247312d51ff3c6e, read at block 26,660,000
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
    uint256 public constant unresolved_b0d691fe = 383729645941358223586800115189053225969362399496;
    uint256 public constant unresolved_8da5cb5b = 1343310466271806477498275841954202928613811295001;
    uint256 public constant unresolved_3644e515 = 101322667033678619283072616798322851062804179631804280517428674088152724544952;
    bytes public constant unresolved_54fd4d50 = 0xBytes([50, 46, 48, 46, 48, 45, 101, 110, 104, 97, 110, 99, 101, 100]);
    
    bytes32 store_k;
    mapping(bytes32 => bytes32) storage_map_a;
    uint256 public unresolved_60464627;
    uint256 public unresolved_eec7faa1;
    address public unresolved_82bfefc8;
    uint256 public unresolved_05b9cb3c;
    bytes32 store_i;
    address public unresolved_d6ce1dc6;
    uint256 public unresolved_e93a2fd6;
    uint256 public unresolved_09c82018;
    mapping(bytes32 => bytes32) storage_map_j;
    bytes32 store_m;
    uint256 public unresolved_7c021ea5;
    
    event Event_5b65b0c1();
    event Event_8be0079c();
    error CustomError_00000000();
    event Event_62e78cea();
    event Event_4c12853b();
    event Event_a45b8543();
    event Event_cae3b5ef();
    event Event_8ec058f3();
    event Event_62ee1d87();
    event Event_aaeda929();
    event Event_3d334807();
    event Event_5db9ee0a();
    event Event_cce40c13();
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(address(arg0) - arg0);
        require(address(arg1) - arg1);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg3))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg3))) + 0x1f))) < var_c));
        return 0x150b7a0200000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff, CustomError_f645eedf());
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c), CustomError_f645eedf());
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        var_e = msg.data[36:36];
        require(var_c.length - 0x41, CustomError_f645eedf());
        require(var_h > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_f645eedf());
        require(!(0x04 > 0x03), CustomError_f645eedf());
        require(0x03, CustomError_f645eedf());
        require(!(0 == 0xeb4c1fe541e5361340f10b5c712d82aa6e441319), CustomError_f645eedf());
        return 0x74fcfddf00000000000000000000000000000000000000000000000000000000;
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        require(!(0x04 > 0x03), CustomError_f645eedf());
        require(0x02, CustomError_f645eedf());
        require(!(0x04 > 0x03), CustomError_fce698f7());
        require(0x01, CustomError_fce698f7());
        require(!(0x04 > 0x03), CustomError_d78bce0c());
        require(0x03 == 0x03, CustomError_d78bce0c());
        var_a = 0xd78bce0c00000000000000000000000000000000000000000000000000000000;
        address var_a = ecrecover(keccak256(var_a), bytes1(var_j), var_e, var_h);
        require(!var_m);
        if (!address(var_a)) {
        }
    }
    
    /// @custom:selector    0x1e83409a
    /// @custom:signature   Unresolved_1e83409a(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1e83409a(address arg0) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(address(arg0) - arg0);
        address var_a = msg.sender;
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        var_a = address(arg0);
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        var_a = address(arg0);
        require(!bytes1(storage_map_a[var_a]));
        require(0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0);
        require(!0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0);
        require(!address(unresolved_82bfefc8 >> 0x08));
        var_e = 0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0;
        (bool success, bytes memory ret0) = address(unresolved_82bfefc8 >> 0x08).Unresolved_a9059cbb(var_e); // call
        var_e = 0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0;
        (bool success, bytes memory ret0) = address(unresolved_82bfefc8 >> 0x08).Unresolved_a9059cbb(var_e); // call
        require(unresolved_7c021ea5 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        unresolved_7c021ea5 = 0x01 + unresolved_7c021ea5;
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        uint256 var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(var_g.length - var_g.length);
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(var_g.length - var_g.length);
        if (!unresolved_eec7faa1) {
            require(!unresolved_eec7faa1);
            require(address(arg0));
            require(!unresolved_eec7faa1);
        }
    }
    
    /// @custom:selector    0x2dcaafc9
    /// @custom:signature   Unresolved_2dcaafc9(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2dcaafc9(address arg0) public view returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(address(arg0) - arg0);
        return address(arg0).code.length;
    }
    
    /// @custom:selector    0x4a4e3bd5
    /// @custom:signature   Unresolved_4a4e3bd5() public payable
    function Unresolved_4a4e3bd5() public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(msg.sender - 0xeb4c1fe541e5361340f10b5c712d82aa6e441319, CustomError_8dfc202b());
        require(!(bytes1(unresolved_82bfefc8)), CustomError_8dfc202b());
        unresolved_82bfefc8 = uint248(unresolved_82bfefc8);
        emit Event_5db9ee0a(msg.sender);
        emit Event_5b65b0c1(msg.sender);
    }
    
    /// @custom:selector    0x27036c93
    /// @custom:signature   Unresolved_27036c93() public payable
    function Unresolved_27036c93() public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        if (!address(this).balance) {
            (bool success, bytes memory ret0) = address(0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0).transfer(address(this).balance);
            if (!ret0.length) {
                emit Event_62ee1d87(msg.sender, address(this).balance);
                if (unresolved_60464627 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) {
                    unresolved_60464627 = 0x01 + unresolved_60464627;
                    if (unresolved_e93a2fd6 > (unresolved_e93a2fd6 + address(this).balance)) {
                        unresolved_e93a2fd6 = unresolved_e93a2fd6 + address(this).balance;
                        emit Event_3d334807(msg.sender, 0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0, address(this).balance);
                        if (ret0.length > 0xffffffffffffffff) {
                            if (((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_d)) {
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x4d971f46
    /// @custom:signature   Unresolved_4d971f46(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4d971f46(address arg0) public view returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(address(arg0) - arg0);
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x9e5d4c49
    /// @custom:signature   Unresolved_9e5d4c49(address arg0, uint256 arg1, uint256 arg2) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_9e5d4c49(address arg0, uint256 arg1, uint256 arg2) public payable returns (bytes memory) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(address(arg0) - arg0);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        require(bytes1(unresolved_82bfefc8), CustomError_d93c0665());
        require(!(address(arg0)), CustomError_1e8d5367());
        var_a = address(arg0);
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        (bool success, bytes memory ret0) = address(arg0).transfer(arg1);
        require(!ret0.length, CustomError_6c544f33());
        emit Event_cce40c13(address(arg0), arg1, 0x80, success, (uint248(arg2 + 0x1f) + (var_l + 0x80) + 0x20) - var_l, (arg2), var_m);
        return abi.encodePacked(0x20, var_m);
        require(ret0.length > 0xffffffffffffffff, CustomError_6c544f33());
        require(((var_l + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_l + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_l), CustomError_6c544f33());
        uint256 var_l = var_l + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f));
        emit Event_cce40c13(address(arg0), arg1, 0x80, success, (uint248(arg2 + 0x1f) + (var_l + 0x80) + 0x20) - var_l, (arg2), var_l.length);
        return abi.encodePacked(0x20, var_l.length, success);
    }
    
    /// @custom:selector    0xb61d27f6
    /// @custom:signature   Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(address(arg0) - arg0);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(msg.sender - 0x4337084d9e255ff0702461cf8895ce9e3b5ff108);
        require(arg2 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) < var_c));
        (bool success, bytes memory ret0) = address(arg0).transfer(arg1);
    }
    
    /// @custom:selector    0x4e71d92d
    /// @custom:signature   Unresolved_4e71d92d() public payable
    function Unresolved_4e71d92d() public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        address var_a = msg.sender;
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        var_a = address(msg.sender);
        require(!bytes1(storage_map_a[var_a]));
        require(0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0);
        require(!0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0);
        require(!address(unresolved_82bfefc8 >> 0x08));
        var_e = 0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0;
        (bool success, bytes memory ret0) = address(unresolved_82bfefc8 >> 0x08).Unresolved_a9059cbb(var_e); // call
        var_e = 0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0;
        (bool success, bytes memory ret0) = address(unresolved_82bfefc8 >> 0x08).Unresolved_a9059cbb(var_e); // call
        require(unresolved_7c021ea5 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        unresolved_7c021ea5 = 0x01 + unresolved_7c021ea5;
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        uint256 var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(var_g.length - var_g.length);
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(var_g.length - var_g.length);
        if (!unresolved_eec7faa1) {
            if (address(msg.sender)) {
                if (!unresolved_eec7faa1) {
                    if (!address(unresolved_82bfefc8 >> 0x08)) {
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x153b0d1e
    /// @custom:signature   Unresolved_153b0d1e(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_153b0d1e(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(address(arg0) - arg0);
        require(arg1 - arg1);
        require(msg.sender - (address(unresolved_d6ce1dc6)), CustomError_c55ddc97());
        require(!(address(arg0)), CustomError_8e4c8aa6());
        address var_a = address(arg0);
        storage_map_a[var_a] = (bytes1(arg1)) | (uint248(storage_map_a[var_a]));
        emit Event_cae3b5ef(address(arg0), msg.sender, arg1);
    }
    
    /// @custom:selector    0x34fcd5be
    /// @custom:signature   Unresolved_34fcd5be(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_34fcd5be(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(msg.sender - 0x4337084d9e255ff0702461cf8895ce9e3b5ff108);
        require(0 < (arg0));
        require(!0 < (arg0));
        require(address((arg0 + 0x20) + ((arg0 + 0x20) + 0)) - ((arg0 + 0x20) + ((arg0 + 0x20) + 0)));
        require((arg0 + 0x20) + ((arg0 + 0x20) + 0) + ((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x40) > 0xffffffffffffffff);
        require((arg0 + 0x20) + ((arg0 + 0x20) + 0) + ((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x40) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xdbac26e9
    /// @custom:signature   Unresolved_dbac26e9(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dbac26e9(address arg0) public view returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(address(arg0) - arg0);
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x565c99ac
    /// @custom:signature   Unresolved_565c99ac(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_565c99ac(uint256 arg0, uint256 arg1) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(msg.sender - (address(unresolved_d6ce1dc6)), CustomError_c55ddc97());
        require(arg0 - (arg1), CustomError_a24a13a6());
        require(0 < (arg0));
        require(!0 < (arg0));
        require(address(0 + (arg0 + 0x20)) - (0 + (arg0 + 0x20)));
        require(address(0 + (arg0 + 0x20)));
        require(!0 < (arg1));
        require((0 + (arg1 + 0x20)) - (0 + (arg1 + 0x20)));
        require(!0 < (arg0));
        require(address(0 + (arg0 + 0x20)) - (0 + (arg0 + 0x20)));
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(address(arg0) - arg0);
        require(address(arg1) - arg1);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(((var_c + (uint248(((arg2 << 0x05) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((arg2 << 0x05) + 0x20) + 0x1f))) < var_c));
        require((0x20 + (0x04 + arg2)) < ((0x04 + arg2) + (arg2 << 0x05) + 0x20));
        require(arg3 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x5d8d24dc
    /// @custom:signature   Unresolved_5d8d24dc(uint256 arg0, uint256 arg1, address arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5d8d24dc(uint256 arg0, uint256 arg1, address arg2) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        require(bytes1(unresolved_82bfefc8), CustomError_d93c0665());
        require(0 < (arg0));
        require(!0 < (arg0));
        require(address((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x20) - ((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x20));
        require(!(!address((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x20)), CustomError_1e8d5367());
        require(!(address((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x20)), CustomError_1e8d5367());
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        require(0);
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        emit Event_8ec058f3(msg.sender, (arg0), 0);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(address(arg0) - arg0);
        require(msg.sender - 0xeb4c1fe541e5361340f10b5c712d82aa6e441319, CustomError_8e4c8aa6());
        require(!(address(arg0)), CustomError_8e4c8aa6());
        emit Event_8be0079c(0xeb4c1fe541e5361340f10b5c712d82aa6e441319, address(arg0));
    }
    
    /// @custom:selector    0xcf5b4fd5
    /// @custom:signature   Unresolved_cf5b4fd5(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cf5b4fd5(uint256 arg0) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(msg.sender - (address(unresolved_d6ce1dc6)), CustomError_c55ddc97());
        require(bytes1(unresolved_82bfefc8), CustomError_d93c0665());
        unresolved_82bfefc8 = (uint248(unresolved_82bfefc8)) | 0x01;
        emit Event_62e78cea(msg.sender);
        emit Event_a45b8543(msg.sender, 0x20, (arg0));
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x150b7a0200000000000000000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x7d548c64
    /// @custom:signature   Unresolved_7d548c64(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7d548c64(uint256 arg0) public view returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        uint256 var_a = arg0;
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x323c828b
    /// @custom:signature   Unresolved_323c828b(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_323c828b(uint256 arg0, address arg1) public payable {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(bytes1(unresolved_82bfefc8), CustomError_d93c0665());
        require(msg.sender - 0xeb4c1fe541e5361340f10b5c712d82aa6e441319);
        require(!arg0);
        require(!arg0);
        require(((var_d + 0x40) > 0xffffffffffffffff) | ((var_d + 0x40) < var_d));
        uint256 var_d = var_d + 0x40;
        require(0 < (arg0));
        require(!0 < (arg0));
        require(address(0 + (arg0 + 0x20)) - (0 + (arg0 + 0x20)));
        require(!(address(0 + (arg0 + 0x20))), CustomError_1e8d5367());
        uint256 var_a = address(0 + (arg0 + 0x20));
        require(!(bytes1(storage_map_a[var_a])), CustomError_1e8d5367());
        (bool success, bytes memory ret0) = address(0 + (arg0 + 0x20)).{ value: msg.value / (arg0) }Unresolved_27036c93(var_g); // call
        require(!ret0.length, CustomError_1e8d5367());
        require(unresolved_e93a2fd6 > (unresolved_e93a2fd6 + (msg.value / (arg0))), CustomError_1e8d5367());
        require(ret0.length > 0xffffffffffffffff, CustomError_1e8d5367());
        require(((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_d), CustomError_1e8d5367());
        require(!(store_i < 0x010000000000000000), CustomError_1e8d5367());
        store_i = store_i + 0x01;
        require(!(store_i < store_i), CustomError_1e8d5367());
        var_a = 0x08;
        storage_map_j[var_a] = (uint96(storage_map_j[var_a])) | (address(0 + (arg0 + 0x20)));
        var_a = address(0 + (arg0 + 0x20));
        storage_map_a[var_a] = (uint248(storage_map_a[var_a])) | 0x01;
        require(unresolved_05b9cb3c == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_1e8d5367());
        var_a = msg.sender;
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        var_a = msg.sender;
        require(storage_map_a[var_a]);
        (bool success, bytes memory ret0) = address(0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0).{ value: msg.value }Unresolved_00000000(var_i); // call
    }
    
    /// @custom:selector    0x23b221a0
    /// @custom:signature   Unresolved_23b221a0(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_23b221a0(uint256 arg0) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20, CustomError_1e8d5367());
        address var_a = msg.sender;
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        var_a = address(msg.sender);
        require(!bytes1(storage_map_a[var_a]));
        require(0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0);
        require(!0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0);
        require(!address(unresolved_82bfefc8 >> 0x08));
        var_e = 0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0;
        (bool success, bytes memory ret0) = address(unresolved_82bfefc8 >> 0x08).Unresolved_a9059cbb(var_e); // call
        var_e = 0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0;
        (bool success, bytes memory ret0) = address(unresolved_82bfefc8 >> 0x08).Unresolved_a9059cbb(var_e); // call
        require(unresolved_7c021ea5 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        unresolved_7c021ea5 = 0x01 + unresolved_7c021ea5;
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        uint256 var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(var_g.length - var_g.length);
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(var_g.length - var_g.length);
        if (!arg0) {
            require(!arg0);
            require(address(msg.sender));
            require(!arg0);
        }
    }
    
    /// @custom:selector    0xd087d288
    /// @custom:signature   Unresolved_d087d288() public payable returns (uint256)
    function Unresolved_d087d288() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_35567e1a(var_b); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        uint256 var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
        return var_d.length;
    }
    
    /// @custom:selector    0xdbeb387f
    /// @custom:signature   Unresolved_dbeb387f() public view returns (bytes memory)
    function Unresolved_dbeb387f() public view returns (bytes memory) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        if (0 < store_i) {
            if (((var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f))) < var_c)) {
                uint248 var_c = var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f));
                return abi.encodePacked(0x20, var_c.length);
            }
        }
    }
    
    /// @custom:selector    0x12065fe0
    /// @custom:signature   Unresolved_12065fe0() public view returns (uint256)
    function Unresolved_12065fe0() public view returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        address var_a = msg.sender;
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x2ef0bdd8
    /// @custom:signature   Unresolved_2ef0bdd8(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, bool arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_2ef0bdd8(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, bool arg5) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        require(0 < (arg0));
        require(!0 < (arg0));
        require(!((arg0 + 0x20) + ((arg0 + 0x20) + 0)) < 0x03);
        require(!0x03 > ((arg0 + 0x20) + ((arg0 + 0x20) + 0)));
        require((arg0 + 0x20) + ((arg0 + 0x20) + 0));
        require(!((arg0 + 0x20) + ((arg0 + 0x20) + 0)) < 0x03);
        require(!0x03 > ((arg0 + 0x20) + ((arg0 + 0x20) + 0)));
        require((arg0 + 0x20) + ((arg0 + 0x20) + 0) - 0x01);
        require(((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x0120) - (bytes1((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x0120)));
        require(bytes1((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x0120));
        require(address((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x40) - ((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x40));
        require(address((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x20) - ((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x20));
        uint256 var_e = address((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x40);
        require(((var_i + (uint248((((var_i + 0x24) + 0x60) - var_i) + 0x1f))) > 0xffffffffffffffff) | ((var_i + (uint248((((var_i + 0x24) + 0x60) - var_i) + 0x1f))) < var_i));
        (bool success, bytes memory ret0) = address((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x20).Unresolved_42842e0e(var_e); // call
        require(!ret0.length);
        require(address((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x20) - ((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x20));
        require(ret0.length > 0xffffffffffffffff);
        require(!((arg0 + 0x20) + ((arg0 + 0x20) + 0)) < 0x03);
        if (!0x03 > ((arg0 + 0x20) + ((arg0 + 0x20) + 0))) {
            require(!0x03 > ((arg0 + 0x20) + ((arg0 + 0x20) + 0)));
        }
    }
    
    /// @custom:selector    0x1c67c841
    /// @custom:signature   Unresolved_1c67c841(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1c67c841(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(!arg0 < store_i);
        return address(store_k);
    }
    
    /// @custom:selector    0x2d0335ab
    /// @custom:signature   Unresolved_2d0335ab(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2d0335ab(address arg0) public view returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(address(arg0) - arg0);
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x6382d9ad
    /// @custom:signature   Unresolved_6382d9ad(address arg0, address arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6382d9ad(address arg0, address arg1) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(address(arg0) - arg0);
        require(address(arg1) - arg1);
        require(msg.sender - 0xeb4c1fe541e5361340f10b5c712d82aa6e441319);
        require(!address(arg1));
        require(address(arg0));
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_b); // staticcall
        require(0);
        address var_d = address(arg1);
        require(((var_f + (uint248(((var_f + 0x64) - var_f) + 0x1f))) > 0xffffffffffffffff) | ((var_f + (uint248(((var_f + 0x64) - var_f) + 0x1f))) < var_f));
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_d); // call
        require(ret0.length, CustomError_5274afe7());
        require(!(address(arg0).code.length), CustomError_5274afe7());
        var_g = 0x5274afe700000000000000000000000000000000000000000000000000000000;
        emit Event_aaeda929(address(arg0), address(arg1), 0);
        require(!(0x01 == var_g), CustomError_5274afe7());
        emit Event_aaeda929(address(arg0), address(arg1), 0);
        if (0x20 > ret0.length) {
        }
        require(address(this).balance, CustomError_8e4c8aa6());
        (bool success, bytes memory ret0) = address(arg1).transfer(address(this).balance);
        require(!ret0.length, CustomError_8e4c8aa6());
        emit Event_aaeda929(0, address(arg1), address(this).balance);
        require(ret0.length > 0xffffffffffffffff, CustomError_8e4c8aa6());
    }
    
    /// @custom:selector    0x8ca6c0db
    /// @custom:signature   Unresolved_8ca6c0db(address arg0, address arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8ca6c0db(address arg0, address arg1) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(address(arg0) - arg0);
        require(address(arg1) - arg1);
        require(msg.sender - address(this), CustomError_c55ddc97());
        address var_e = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_e); // staticcall
        if (!0) {
            var_e = address(arg1);
            (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_e); // call
            if (((var_g + 0x60) > 0xffffffffffffffff) | ((var_g + 0x60) < var_g)) {
                uint256 var_g = var_g + 0x60;
                require(!0);
                require(((var_g + 0x60) > 0xffffffffffffffff) | ((var_g + 0x60) < var_g));
                address var_l = address(arg1);
                require(0 < 0x03);
                var_g = var_g + (uint248(((var_g + 0x64) - var_g) + 0x1f));
                (bool success, bytes memory ret0) = address(arg0).Unresolved_2ccb1b30(var_l); // call
                require(!0 < 0x03);
                require(((var_g + (uint248(((var_g + 0x64) - var_g) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248(((var_g + 0x64) - var_g) + 0x1f))) < var_g));
                require(!ret0.length);
                require(ret0.length > 0xffffffffffffffff);
            }
            require(!0);
        }
    }
    
    /// @custom:selector    0x737708f6
    /// @custom:signature   Unresolved_737708f6(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_737708f6(address arg0) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(address(arg0) - arg0);
        require(msg.sender - (address(unresolved_d6ce1dc6)), CustomError_c55ddc97());
        address var_a = address(arg0);
        require(!(bytes1(storage_map_a[var_a])), "User not blacklisted");
        var_a = address(arg0);
        storage_map_a[var_a] = uint248(storage_map_a[var_a]);
        emit Event_cae3b5ef(address(arg0), msg.sender, 0);
    }
    
    /// @custom:selector    0x74fcfddf
    /// @custom:signature   Unresolved_74fcfddf(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_74fcfddf(address arg0) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(address(arg0) - arg0);
        require(msg.sender - 0xeb4c1fe541e5361340f10b5c712d82aa6e441319, CustomError_8e4c8aa6());
        require(!(address(arg0)), CustomError_8e4c8aa6());
        unresolved_d6ce1dc6 = (uint96(unresolved_d6ce1dc6)) | (address(arg0));
        emit Event_4c12853b(address(unresolved_d6ce1dc6), address(arg0), block.timestamp);
    }
    
    /// @custom:selector    0x8e76887b
    /// @custom:signature   Unresolved_8e76887b(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8e76887b(uint256 arg0, address arg1) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(0 < (arg0));
        require(!0 < (arg0));
        require(address(0 + (arg0 + 0x20)) - (0 + (arg0 + 0x20)));
        require(address(0 + (arg0 + 0x20)));
        uint256 var_a = address(0 + (arg0 + 0x20));
        require(bytes1(storage_map_a[var_a]));
        require(!store_i < 0x010000000000000000);
        store_i = store_i + 0x01;
        require(!store_i < store_i);
        var_a = 0x08;
        storage_map_j[var_a] = (uint96(storage_map_j[var_a])) | (address(0 + (arg0 + 0x20)));
        var_a = address(0 + (arg0 + 0x20));
        storage_map_a[var_a] = (uint248(storage_map_a[var_a])) | 0x01;
        require(unresolved_05b9cb3c == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        unresolved_05b9cb3c = 0x01 + unresolved_05b9cb3c;
        require(!address(this).code.length);
        (bool success, bytes memory ret0) = address(this).Unresolved_27036c93(var_e); // call
        require(!address(this).balance > address(this).balance);
        require(address(this).balance - address(this).balance > address(this).balance);
        require(((var_f + 0) > 0xffffffffffffffff) | ((var_f + 0) < var_f));
        uint256 var_f = var_f + 0;
        require((var_f - var_f) < 0);
        if (!address(0 + (arg0 + 0x20))) {
        }
    }
    
    /// @custom:selector    0xa4a340a8
    /// @custom:signature   Unresolved_a4a340a8(address arg0, uint256 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a4a340a8(address arg0, uint256 arg1) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(address(arg0) - arg0);
        require(((var_e + 0x80) > 0xffffffffffffffff) | ((var_e + 0x80) < var_e));
    }
    
    /// @custom:selector    0xa262f5f8
    /// @custom:signature   Unresolved_a262f5f8(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a262f5f8(address arg0) public payable {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(address(arg0) - arg0);
        address var_a = msg.sender;
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        var_a = address(arg0);
        require(!(bytes1(storage_map_a[var_a])), CustomError_1e8d5367());
        require(msg.value, CustomError_1e8d5367());
        (bool success, bytes memory ret0) = address(0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0).transfer(msg.value);
        require(!ret0.length, CustomError_1e8d5367());
        var_a = msg.sender;
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        require(bytes1(store_m), CustomError_1e8d5367());
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        var_a = 0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0;
        require(!bytes1(storage_map_a[var_a]));
        require(0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0);
        require(!0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0);
        require(!address(unresolved_82bfefc8 >> 0x08));
        var_e = 0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0;
        (bool success, bytes memory ret0) = address(unresolved_82bfefc8 >> 0x08).Unresolved_a9059cbb(var_e); // call
        var_e = 0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0;
        (bool success, bytes memory ret0) = address(unresolved_82bfefc8 >> 0x08).Unresolved_a9059cbb(var_e); // call
        require(unresolved_7c021ea5 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        unresolved_7c021ea5 = 0x01 + unresolved_7c021ea5;
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        uint256 var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(var_g.length - var_g.length);
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(var_g.length - var_g.length);
        require(!unresolved_eec7faa1, CustomError_1e8d5367());
        require(ret0.length > 0xffffffffffffffff, CustomError_1e8d5367());
        require(!(!address(arg0)), CustomError_1e8d5367());
        require(!msg.value, CustomError_1e8d5367());
        (bool success, bytes memory ret0) = address(arg0).transfer(msg.value);
        require(!ret0.length, CustomError_1e8d5367());
        var_a = msg.sender;
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        var_a = address(arg0);
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), CustomError_1e8d5367());
        var_a = address(arg0);
        if (!storage_map_a[var_a]) {
            require(!bytes1(storage_map_a[var_a]));
            require(address(arg0));
            require(!unresolved_eec7faa1);
        }
        require(ret0.length > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xbff86c26
    /// @custom:signature   Unresolved_bff86c26(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_bff86c26(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(bytes1(unresolved_82bfefc8), CustomError_d93c0665());
        require(arg0 == (arg1), CustomError_a24a13a6());
        require(!(arg0 == (arg1)), CustomError_a24a13a6());
        require(0 < (arg0));
        require(!0 < (arg0));
        require(address(0 + (arg0 + 0x20)) - (0 + (arg0 + 0x20)));
        if (!address(0 + (arg0 + 0x20))) {
        }
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0, address arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_f23a6e61(address arg0, address arg1, uint256 arg2) public pure returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(address(arg0) - arg0);
        require(address(arg1) - arg1);
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg4))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg4))) + 0x1f))) < var_c));
        return 0xf23a6e6100000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x70ae92d2
    /// @custom:signature   Unresolved_70ae92d2(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70ae92d2(address arg0) public view returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(address(arg0) - arg0);
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(msg.sender - 0x4337084d9e255ff0702461cf8895ce9e3b5ff108);
        require(arg0 + (msg.data[arg0 + 0x0104]) > 0xffffffffffffffff);
        require(arg0 + (msg.data[arg0 + 0x0104]) > 0xffffffffffffffff, CustomError_f645eedf());
        require(((var_c + (uint248((0x20 + (0x1f + (arg0 + (msg.data[arg0 + 0x0104])))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg0 + (msg.data[arg0 + 0x0104])))) + 0x1f))) < var_c), CustomError_f645eedf());
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0 + (msg.data[arg0 + 0x0104])))) + 0x1f));
        var_e = msg.data[36:36];
        require(var_c.length - 0x41, CustomError_f645eedf());
        require(var_h > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_f645eedf());
        require(!(0x04 > 0x03), CustomError_f645eedf());
        require(0x03, CustomError_f645eedf());
        require(!(0 == 0xeb4c1fe541e5361340f10b5c712d82aa6e441319), CustomError_f645eedf());
        require(arg2, CustomError_f645eedf());
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg2);
        require(!ret0.length, CustomError_f645eedf());
        return 0;
        return 0;
        require(arg2, CustomError_f645eedf());
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg2);
        require(!ret0.length, CustomError_f645eedf());
        return 0x01;
        return 0x01;
        require(!(0x04 > 0x03), CustomError_f645eedf());
        require(0x02, CustomError_f645eedf());
        require(!(0x04 > 0x03), CustomError_fce698f7());
        require(0x01, CustomError_fce698f7());
        require(!(0x04 > 0x03), CustomError_d78bce0c());
        require(0x03 == 0x03, CustomError_d78bce0c());
        var_a = 0xd78bce0c00000000000000000000000000000000000000000000000000000000;
        address var_a = ecrecover(keccak256(var_a), bytes1(var_j), var_e, var_h);
        require(!var_m);
        if (!address(var_a)) {
        }
    }
}