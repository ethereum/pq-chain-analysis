// heimdall 0.9.2 (decompile), runtime code of 0x14f699f8b31a84cc38617b8c31b78a271099becd, read at block 26,660,000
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
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    
    event Event_d1c19fbc();
    error CustomError_00000000();
    event Event_8752a472();
    
    /// @custom:selector    0x259311c9
    /// @custom:signature   Unresolved_259311c9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_259311c9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg1 > 0xffffffffffffffff);
        require(((msg.data.length - arg1) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_a[var_a])) < 0x05);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!bytes1(storage_map_a[var_a]));
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + (bytes1(storage_map_a[var_a])));
        require(!arg2);
        require(!(arg1) < 0x04);
        require(!0x04 > (arg1));
        require(arg1 - 0x02);
        require(((var_d + 0xa0) > 0xffffffffffffffff) | ((var_d + 0xa0) < var_d));
        uint256 var_d = var_d + 0xa0;
        require(!((arg2 + 0x20) + (arg2 + 0x20)) < 0x04);
        require(((arg2 + 0x20) + (arg2 + 0x20) + 0x40) > 0xffffffffffffffff);
        require((arg2 + 0x20) + (arg2 + 0x20) + ((arg2 + 0x20) + (arg2 + 0x20) + 0x40) > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (0x1f + ((arg2 + 0x20) + (arg2 + 0x20) + ((arg2 + 0x20) + (arg2 + 0x20) + 0x40)))) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + ((arg2 + 0x20) + (arg2 + 0x20) + ((arg2 + 0x20) + (arg2 + 0x20) + 0x40)))) + 0x1f))) < var_d));
        var_d = var_d + (uint248((0x20 + (0x1f + ((arg2 + 0x20) + (arg2 + 0x20) + ((arg2 + 0x20) + (arg2 + 0x20) + 0x40)))) + 0x1f));
        require(((arg2 + 0x20) + (arg2 + 0x20) + 0x60) > 0xffffffffffffffff);
        require((arg2 + 0x20) + (arg2 + 0x20) + ((arg2 + 0x20) + (arg2 + 0x20) + 0x60) > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + ((arg2 + 0x20) + (arg2 + 0x20) + ((arg2 + 0x20) + (arg2 + 0x20) + 0x60) << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + ((arg2 + 0x20) + (arg2 + 0x20) + ((arg2 + 0x20) + (arg2 + 0x20) + 0x60) << 0x05)) + 0x1f))) < var_d));
        var_d = var_d + (uint248((0x20 + ((arg2 + 0x20) + (arg2 + 0x20) + ((arg2 + 0x20) + (arg2 + 0x20) + 0x60) << 0x05)) + 0x1f));
        require((((0x04 + arg2) + 0x20) + (arg2 + 0x20) + ((arg2 + 0x20) + (arg2 + 0x20) + 0x60) + 0x20) < ((((0x04 + arg2) + 0x20) + (arg2 + 0x20) + ((arg2 + 0x20) + (arg2 + 0x20) + 0x60) + 0x20) + ((arg2 + 0x20) + (arg2 + 0x20) + ((arg2 + 0x20) + (arg2 + 0x20) + 0x60) * 0x60)));
        require(((var_d + 0x60) > 0xffffffffffffffff) | ((var_d + 0x60) < var_d));
        var_d = var_d + 0x60;
        require(((arg2 + 0x20) + (arg2 + 0x20) + ((arg2 + 0x20) + (arg2 + 0x20) + 0x60) + 0x20) - (address((arg2 + 0x20) + (arg2 + 0x20) + ((arg2 + 0x20) + (arg2 + 0x20) + 0x60) + 0x20)));
        require(((arg2 + 0x20) + (arg2 + 0x20) + 0x80) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x8340f549
    /// @custom:signature   Unresolved_8340f549(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_8340f549(address arg0, address arg1, uint256 arg2) public payable {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(!arg2, CustomError_aa7feadc());
        require(!(!address(arg1)), CustomError_aa7feadc());
        require(msg.value, CustomError_aa7feadc());
        var_a = address(arg1);
        require(storage_map_b[var_a] > (storage_map_b[var_a] + arg2));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = storage_map_b[var_a] + arg2;
        require(address(arg1));
        address var_e = msg.sender;
        require(((var_i + 0xa0) > 0xffffffffffffffff) | ((var_i + 0xa0) < var_i));
        (bool success, bytes memory ret0) = address(arg1).Unresolved_23b872dd(var_e); // call
        require(ret0.length, CustomError_5274afe7());
        require(!(address(arg1).code.length), CustomError_5274afe7());
        var_a = 0x5274afe700000000000000000000000000000000000000000000000000000000;
        emit Event_8752a472(address(arg0), address(arg1), arg2);
        require(!(0x01 == var_a), CustomError_5274afe7());
        emit Event_8752a472(address(arg0), address(arg1), arg2);
        emit Event_8752a472(address(arg0), address(arg1), arg2);
        require(msg.value - arg2, CustomError_aa7feadc());
    }
    
    /// @custom:selector    0xd710e92f
    /// @custom:signature   Unresolved_d710e92f(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d710e92f(uint256 arg0, address arg1) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c));
        require((0x20 + (0x04 + arg0)) < ((0x04 + arg0) + (arg0 << 0x05) + 0x20));
        require((0x20 + (arg0)) - (address(0x20 + (arg0))));
    }
    
    /// @custom:selector    0x925bc479
    /// @custom:signature   Unresolved_925bc479(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_925bc479(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg2 > 0xffffffffffffffff);
        require(((msg.data.length - arg2) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg3 > 0xffffffffffffffff);
        require(((msg.data.length - arg3) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0, CustomError_aa7feadc());
        require(!arg1, CustomError_aa7feadc());
        require(!(!address(arg0)), CustomError_aa7feadc());
        require(msg.value, CustomError_aa7feadc());
        var_a = address(arg0);
        require(storage_map_b[var_a] > (storage_map_b[var_a] + arg1));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = storage_map_b[var_a] + arg1;
        require(address(arg0));
        address var_e = msg.sender;
        require(((var_i + 0xa0) > 0xffffffffffffffff) | ((var_i + 0xa0) < var_i));
        uint256 var_i = var_i + 0xa0;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd(var_e); // call
        require(ret0.length, CustomError_5274afe7());
        require(!(address(arg0).code.length), CustomError_5274afe7());
        emit Event_8752a472(address(msg.sender), address(arg0), arg1);
        require(arg2 + (arg2) > 0xffffffffffffffff);
        require(arg2 + (arg2) == 0x02);
        require(arg2 + (arg2) == 0x02);
        require(arg2 + (arg2) == 0x02);
        require(!(arg2 + (arg2)) == 0x02);
        require((arg2 + 0x20) - (address(arg2 + 0x20)));
        require(!address(arg2 + 0x20));
        require((arg2 + 0x40) - (uint64(arg2 + 0x40)));
        require(uint64(arg2 + 0x40) < 0x0e10);
        require(!(arg3) < 0x04);
        require(!(0x04 > (arg3)), CustomError_baf3f0f7());
        require(arg3 - 0x01, CustomError_baf3f0f7());
        require((arg3 + 0x20), CustomError_baf3f0f7());
        require(((var_i + 0x80) > 0xffffffffffffffff) | ((var_i + 0x80) < var_i));
        var_i = var_i + 0x80;
        require(arg2 > 0xffffffffffffffff);
        require(arg2 + (arg2) > 0xffffffffffffffff);
        require(((var_i + (uint248((0x20 + (arg2 + (arg2) << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_i + (uint248((0x20 + (arg2 + (arg2) << 0x05)) + 0x1f))) < var_i));
        require((0x20 + ((0x04 + arg2) + (arg2))) < ((0x04 + arg2) + (arg2) + (arg2 + (arg2) << 0x05) + 0x20));
        require((0x20 + (arg2 + (arg2))) - (address(0x20 + (arg2 + (arg2)))));
        var_a = 0xa145c43e00000000000000000000000000000000000000000000000000000000;
        require(!(0x01 == var_a), CustomError_5274afe7());
        require(msg.value - arg1, CustomError_aa7feadc());
    }
    
    /// @custom:selector    0xa22b823d
    /// @custom:signature   Unresolved_a22b823d(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22b823d(uint256 arg0, uint256 arg1) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0, CustomError_1b136079());
        require((msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbc) < 0x60, CustomError_1b136079());
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_a[var_a]) < 0x05), CustomError_1b136079());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(bytes1(storage_map_a[var_a])), CustomError_1b136079());
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (bytes1(storage_map_a[var_a])), CustomError_1b136079());
        require(arg1 - 0x01, CustomError_1b136079());
        require(storage_map_c[var_a], CustomError_1b136079());
        if (((var_d + 0x80) > 0xffffffffffffffff) | ((var_d + 0x80) < var_d)) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            uint256 var_d = var_d + 0x80;
            var_a = keccak256(var_a);
            require(((var_d + 0x80) > 0xffffffffffffffff) | ((var_d + 0x80) < var_d), CustomError_a145c43e());
            require(0 < storage_map_b[var_a], CustomError_a145c43e());
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            var_d = var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f));
            require(((var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f))) < var_d), CustomError_a145c43e());
            var_d = var_d + 0xa0;
            require(((var_d + 0xa0) > 0xffffffffffffffff) | ((var_d + 0xa0) < var_d), CustomError_a145c43e());
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(!(0x04 > (bytes1(storage_map_f[var_a]))), CustomError_a145c43e());
            require(!(bytes1(storage_map_h[keccak256(var_a) + 0x0f])), CustomError_a145c43e());
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(((storage_map_h[keccak256(var_a) + 0x0f] >> 0x01) < 0x20) == (bytes1(storage_map_h[keccak256(var_a) + 0x0f])), CustomError_a145c43e());
            require(!(bytes1(storage_map_h[keccak256(var_a) + 0x0f])), CustomError_a145c43e());
            var_a = (keccak256(var_a) + 0x0f) + 0x02;
            require(0x01 == (bytes1(storage_map_h[keccak256(var_a) + 0x0f])), CustomError_a145c43e());
        }
    }
    
    /// @custom:selector    0xf3fef3a3
    /// @custom:signature   Unresolved_f3fef3a3(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f3fef3a3(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 - (address(arg0)));
        var_a = address(arg0);
        require(storage_map_b[var_a] < arg1, CustomError_cf479181());
        var_a = 0xcf47918100000000000000000000000000000000000000000000000000000000;
        var_a = address(arg0);
        require((storage_map_b[var_a] - arg1) > storage_map_b[var_a]);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = storage_map_b[var_a] - arg1;
        require(address(arg0));
        address var_f = msg.sender;
        require(((var_i + 0x80) > 0xffffffffffffffff) | ((var_i + 0x80) < var_i));
        uint256 var_i = var_i + 0x80;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_f); // call
        require(ret0.length, CustomError_5274afe7());
        require(!(address(arg0).code.length), CustomError_5274afe7());
        var_a = 0x5274afe700000000000000000000000000000000000000000000000000000000;
        emit Event_d1c19fbc(msg.sender, address(arg0), arg1);
        require(!(0x01 == var_a), CustomError_5274afe7());
        emit Event_d1c19fbc(msg.sender, address(arg0), arg1);
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg1);
        require(!ret0.length, CustomError_bf182be8());
        emit Event_d1c19fbc(msg.sender, address(arg0), arg1);
        require(ret0.length > 0xffffffffffffffff);
        require(((var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_i));
    }
    
    /// @custom:selector    0x2f33c4d6
    /// @custom:signature   Unresolved_2f33c4d6(uint256 arg0, uint256 arg1) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2f33c4d6(uint256 arg0, uint256 arg1) public pure returns (bytes memory) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        if (arg0 > 0xffffffffffffffff) {
            require(arg0 > 0xffffffffffffffff);
            uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
            require(((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c));
            require(arg0 > 0xffffffffffffffff);
            require(0 < ((0x20 + (arg0 << 0x05)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0));
            require(0 < (arg0));
            require(arg1 > 0xffffffffffffffff);
            var_c = var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f));
            require(((var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) < var_c));
            require(arg1 > 0xffffffffffffffff);
        }
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0xd37ff7b5
    /// @custom:signature   Unresolved_d37ff7b5(uint256 arg0, uint256 arg1, uint64 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    function Unresolved_d37ff7b5(uint256 arg0, uint256 arg1, uint64 arg2) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg1 > 0xffffffffffffffff);
        require(((msg.data.length - arg1) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg0 + (arg0) > 0xffffffffffffffff);
        require(arg0 + (arg0) == 0x02);
        require(arg0 + (arg0) == 0x02);
        require(arg0 + (arg0) == 0x02);
        require(!(arg0 + (arg0)) == 0x02);
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require(!address(arg0 + 0x20));
        require((arg0 + 0x40) - (uint64(arg0 + 0x40)));
        require(uint64(arg0 + 0x40) < 0x0e10);
        require(!(arg1) < 0x04);
        require(!(0x04 > (arg1)), CustomError_baf3f0f7());
        require(arg1 - 0x01, CustomError_baf3f0f7());
        require((arg1 + 0x20), CustomError_baf3f0f7());
        require(((var_c + 0x80) > 0xffffffffffffffff) | ((var_c + 0x80) < var_c));
        uint256 var_c = var_c + 0x80;
        require(arg0 > 0xffffffffffffffff);
        require(arg0 + (arg0) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 + (arg0) << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 + (arg0) << 0x05)) + 0x1f))) < var_c));
        require((0x20 + ((0x04 + arg0) + (arg0))) < ((0x04 + arg0) + (arg0) + (arg0 + (arg0) << 0x05) + 0x20));
        require((0x20 + (arg0 + (arg0))) - (address(0x20 + (arg0 + (arg0)))));
    }
    
    /// @custom:selector    0xbc7b456f
    /// @custom:signature   Unresolved_bc7b456f(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_bc7b456f(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xc0);
        require(arg1 > 0xffffffffffffffff);
        require(((msg.data.length - arg1) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require((msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9c) < 0x60, CustomError_f525e320());
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_a[var_a]) < 0x05), CustomError_f525e320());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(bytes1(storage_map_a[var_a])), CustomError_f525e320());
        require(!(bytes1(storage_map_a[var_a]) == 0x03), CustomError_f525e320());
        require(bytes1(storage_map_a[var_a]) == 0x03, CustomError_f525e320());
        require(!(arg1) < 0x04);
        require(!(0x04 > (arg1)), CustomError_baf3f0f7());
        require(arg1 == 0x03, CustomError_baf3f0f7());
        require(((var_d + 0x80) > 0xffffffffffffffff) | ((var_d + 0x80) < var_d));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_d = var_d + 0x80;
        var_a = keccak256(var_a);
        require(0 < storage_map_b[var_a]);
        require(((var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f))) < var_d));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_d = var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f));
        require(((var_d + 0xa0) > 0xffffffffffffffff) | ((var_d + 0xa0) < var_d));
        var_d = var_d + 0xa0;
        require(!(arg1) < 0x04);
        require((arg1 + 0x40) > 0xffffffffffffffff);
        require(arg1 + (arg1 + 0x40) > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (0x1f + (arg1 + (arg1 + 0x40)))) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + (arg1 + (arg1 + 0x40)))) + 0x1f))) < var_d));
        var_d = var_d + (uint248((0x20 + (0x1f + (arg1 + (arg1 + 0x40)))) + 0x1f));
        require((arg1 + 0x60) > 0xffffffffffffffff);
        require(arg1 + (arg1 + 0x60) > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (arg1 + (arg1 + 0x60) << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (arg1 + (arg1 + 0x60) << 0x05)) + 0x1f))) < var_d));
        var_d = var_d + (uint248((0x20 + (arg1 + (arg1 + 0x60) << 0x05)) + 0x1f));
        require(((0x04 + arg1) + (arg1 + 0x60) + 0x20) < (((0x04 + arg1) + (arg1 + 0x60) + 0x20) + (arg1 + (arg1 + 0x60) * 0x60)));
        require(((var_d + 0x60) > 0xffffffffffffffff) | ((var_d + 0x60) < var_d));
        var_d = var_d + 0x60;
        require((arg1 + (arg1 + 0x60) + 0x20) - (address(arg1 + (arg1 + 0x60) + 0x20)));
        require((arg1 + 0x80) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xde22731f
    /// @custom:signature   Unresolved_de22731f(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_de22731f(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg1 > 0xffffffffffffffff);
        require(((msg.data.length - arg1) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_a[var_a])) < 0x05);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!bytes1(storage_map_a[var_a]));
        require(bytes1(storage_map_a[var_a]) - 0x02);
        require(!(arg1) < 0x04);
        require(!0x04 > (arg1));
        require(arg1 - 0x03);
        require(!(arg1) + 0x20);
        require(arg1 + (arg1 + 0x80) > 0xffffffffffffffff);
        require(arg1 + (arg1 + 0x80) - 0x02);
        require(((var_d + 0x80) > 0xffffffffffffffff) | ((var_d + 0x80) < var_d));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_d = var_d + 0x80;
        var_a = keccak256(var_a);
        require(0 < storage_map_b[var_a]);
        require(((var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f))) < var_d));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_d = var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f));
        require(((var_d + 0xa0) > 0xffffffffffffffff) | ((var_d + 0xa0) < var_d));
        var_d = var_d + 0xa0;
        require(!(arg1) < 0x04);
        require((arg1 + 0x40) > 0xffffffffffffffff);
        require(arg1 + (arg1 + 0x40) > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (0x1f + (arg1 + (arg1 + 0x40)))) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + (arg1 + (arg1 + 0x40)))) + 0x1f))) < var_d));
        var_d = var_d + (uint248((0x20 + (0x1f + (arg1 + (arg1 + 0x40)))) + 0x1f));
        require((arg1 + 0x60) > 0xffffffffffffffff);
        require(arg1 + (arg1 + 0x60) > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (arg1 + (arg1 + 0x60) << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (arg1 + (arg1 + 0x60) << 0x05)) + 0x1f))) < var_d));
        var_d = var_d + (uint248((0x20 + (arg1 + (arg1 + 0x60) << 0x05)) + 0x1f));
        require(((0x04 + arg1) + (arg1 + 0x60) + 0x20) < (((0x04 + arg1) + (arg1 + 0x60) + 0x20) + (arg1 + (arg1 + 0x60) * 0x60)));
        require(((var_d + 0x60) > 0xffffffffffffffff) | ((var_d + 0x60) < var_d));
        var_d = var_d + 0x60;
        require((arg1 + (arg1 + 0x60) + 0x20) - (address(arg1 + (arg1 + 0x60) + 0x20)));
        require((arg1 + 0x80) > 0xffffffffffffffff);
        var_a = 0xbaf3f0f700000000000000000000000000000000000000000000000000000000;
        require(0x03 - (bytes1(storage_map_a[var_a])));
        require(!block.timestamp < (storage_map_i[var_a]));
        require(!(arg1) < 0x04);
        require(!(0x04 > (arg1)), CustomError_baf3f0f7());
        require(arg1 - 0x03, CustomError_baf3f0f7());
    }
    
    /// @custom:selector    0xe617208c
    /// @custom:signature   Unresolved_e617208c(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e617208c(uint256 arg0) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(((var_a + 0x80) > 0xffffffffffffffff) | ((var_a + 0x80) < var_a));
        uint256 var_a = var_a + 0x80;
        require(((var_a + 0xa0) > 0xffffffffffffffff) | ((var_a + 0xa0) < var_a));
        var_a = var_a + 0xa0;
        require(((var_a + 0x80) > 0xffffffffffffffff) | ((var_a + 0x80) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x80;
        var_b = keccak256(var_b);
        require(0 < storage_map_j[var_b]);
        require(((var_a + (uint248(((var_a + 0x20) - var_a) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248(((var_a + 0x20) - var_a) + 0x1f))) < var_a));
    }
    
    /// @custom:selector    0x5a9eb80e
    /// @custom:signature   Unresolved_5a9eb80e(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_5a9eb80e(uint256 arg0, uint256 arg1) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) < var_c));
        require((0x20 + (0x04 + arg1)) < ((0x04 + arg1) + (arg1 << 0x05) + 0x20));
        require((0x20 + (arg1)) - (address(0x20 + (arg1))));
    }
    
    /// @custom:selector    0xd0cce1e8
    /// @custom:signature   Unresolved_d0cce1e8(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_d0cce1e8(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg1 > 0xffffffffffffffff);
        require(((msg.data.length - arg1) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_a[var_a]) < 0x05), CustomError_f525e320());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(bytes1(storage_map_a[var_a])), CustomError_f525e320());
        require(bytes1(storage_map_a[var_a]) == 0x04, CustomError_f525e320());
        require(!(arg1) < 0x04);
        require(!(0x04 > (arg1)), CustomError_baf3f0f7());
        require(arg1, CustomError_baf3f0f7());
        var_a = 0xbaf3f0f700000000000000000000000000000000000000000000000000000000;
        require(0 == (bytes1(storage_map_a[var_a]) == 0x01), CustomError_f525e320());
        var_a = 0xf525e32000000000000000000000000000000000000000000000000000000000;
        require(0x02 - (bytes1(storage_map_a[var_a])));
        require(((var_d + 0xa0) > 0xffffffffffffffff) | ((var_d + 0xa0) < var_d));
        uint256 var_d = var_d + 0xa0;
        require(!(arg1) < 0x04);
        require((arg1 + 0x40) > 0xffffffffffffffff);
        require(arg1 + (arg1 + 0x40) > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (0x1f + (arg1 + (arg1 + 0x40)))) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + (arg1 + (arg1 + 0x40)))) + 0x1f))) < var_d));
        var_d = var_d + (uint248((0x20 + (0x1f + (arg1 + (arg1 + 0x40)))) + 0x1f));
        require((arg1 + 0x60) > 0xffffffffffffffff);
        require(arg1 + (arg1 + 0x60) > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (arg1 + (arg1 + 0x60) << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (arg1 + (arg1 + 0x60) << 0x05)) + 0x1f))) < var_d));
        var_d = var_d + (uint248((0x20 + (arg1 + (arg1 + 0x60) << 0x05)) + 0x1f));
        require(((0x04 + arg1) + (arg1 + 0x60) + 0x20) < (((0x04 + arg1) + (arg1 + 0x60) + 0x20) + (arg1 + (arg1 + 0x60) * 0x60)));
        require(((var_d + 0x60) > 0xffffffffffffffff) | ((var_d + 0x60) < var_d));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_d = var_d + 0x60;
        require((arg1 + (arg1 + 0x60) + 0x20) - (address(arg1 + (arg1 + 0x60) + 0x20)));
        require((arg1 + 0x80) > 0xffffffffffffffff);
        var_a = keccak256(var_a);
        require(0 < storage_map_b[var_a]);
        require(!(arg1) < 0x04);
        require(!0x04 > (arg1));
        uint256 var_s = (arg1);
        require(arg1 + (arg1 + 0x40) > 0xffffffffffffffff);
        require((arg1 + 0x60) + var_s > 0xffffffffffffffff);
        require(0 < ((arg1 + 0x60) + (arg1)));
        require(((arg1 + 0x60) + var_s + 0x20) - (address((arg1 + 0x60) + var_s + 0x20)));
    }
}