// heimdall 0.9.2 (decompile), runtime code of 0x875e89b3bb6492edad5640090a01fa39d1447d4e, read at block 26,660,000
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
    bytes public constant unresolved_3c02936c = 0xBytes([48, 58, 95, 95, 110, 97, 116, 105, 118, 101, 95, 95, 58, 48, 58, 49, 56]);
    
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_p;
    bytes32 store_ab;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_w;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_e;
    address public unresolved_b0d691fe;
    bytes32 store_s;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_y;
    mapping(bytes32 => bytes32) storage_map_d;
    bytes32 store_r;
    mapping(bytes32 => bytes32) storage_map_v;
    mapping(bytes32 => bytes32) storage_map_k;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_i;
    address public unresolved_f806f737;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_b;
    address public unresolved_7cb6299e;
    mapping(bytes32 => bytes32) storage_map_o;
    
    event Event_a4872659();
    event Event_47d23537();
    event Event_aee674e6();
    event Event_bd83ce5b();
    event Event_e61c3915();
    event Event_2a21d20d();
    event Event_3fce98b3();
    
    /// @custom:selector    0xa24c7373
    /// @custom:signature   Unresolved_a24c7373(address arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a24c7373(address arg0, uint256 arg1) public view returns (bytes memory) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c));
        address var_a = address(arg0);
        return abi.encodePacked(storage_map_a[var_h], storage_map_b[var_h], storage_map_c[var_h], storage_map_d[var_h], storage_map_e[var_h]);
    }
    
    /// @custom:selector    0x44eb3df9
    /// @custom:signature   Unresolved_44eb3df9(bool arg0, address arg1, uint256 arg2, bool arg3, uint256 arg4) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_44eb3df9(bool arg0, address arg1, uint256 arg2, bool arg3, uint256 arg4) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg0 - (bytes1(arg0)));
        require(arg1 - (address(arg1)));
        require(arg3 - (bytes1(arg3)));
        require(arg4 > 0xffffffffffffffff);
        if (arg4 > 0xffffffffffffffff) {
            if (((var_c + (uint248((0x20 + (0x1f + (arg4))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg4))) + 0x1f))) < var_c)) {
                uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg4))) + 0x1f));
                require(arg4 > 0xffffffffffffffff);
                address var_a = msg.sender;
                require(((var_c + (uint248((0x20 + (0x1f + (arg4))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg4))) + 0x1f))) < var_c));
                require(!msg.sender == (address(unresolved_f806f737)));
                require(!bytes1(storage_map_g[var_a]));
                require(bytes1(arg0));
                require(0 == (bytes1(arg0) == 0x01));
                require(!bytes1(arg0));
                require(!(bytes1(arg0)) < 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000);
                require(!(bytes1(arg0) / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) < 0x04ee2d6d415b85acef8100000000);
                require(!((bytes1(arg0) / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) < 0x2386f26fc10000);
                require(!(((bytes1(arg0) / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) < 0x05f5e100);
                require(!((((bytes1(arg0) / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) < 0x2710);
                require(!(((((bytes1(arg0) / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) / 0x2710) < 0x64);
                require(!((((((bytes1(arg0) / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) / 0x2710) / 0x64) < 0x0a);
                require(0x80 > 0xffffffffffffffff);
            }
            require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c));
            var_c = var_c + 0x40;
            require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
            require(!bytes1(arg3));
            storage_map_h[var_j] = (address(arg1 << 0x08) | (uint72(storage_map_h[var_j])) | (bytes1(arg3 << 0xa8)) | (bytes1(arg0 << 0xb0))) | 0x01;
            require(!var_c.length);
            require(var_c.length > 0xffffffffffffffff);
            require(!bytes1(storage_map_i[var_j]));
            require(((storage_map_i[var_j] >> 0x01) < 0x20) == (bytes1(storage_map_i[var_j])));
            var_a = keccak256(var_j) + 0x01;
            require((storage_map_i[var_j] >> 0x01) > 0x1f);
            require(var_c.length < 0x20);
            require(keccak256(var_a) + ((var_c.length + 0x1f) >> 0x05) < (((0x1f + (storage_map_j[var_k] >> 0x01)) >> 0x05) + keccak256(var_a)));
            var_a = keccak256(var_j) + 0x01;
            require(0x01 == (var_c.length > 0x1f));
            require(0 < (uint248(var_c.length)));
            storage_map_g[var_a] = (~(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff >> (bytes1(var_c.length << 0x03)))) & (var_l);
            storage_map_i[var_j] = (var_c.length << 0x01) + 0x01;
            storage_map_k[var_j] = 0;
            require(uint248(var_c.length) < var_c.length);
        }
        (bool success, bytes memory ret0) = address(arg1).Unresolved_95d89b41(var_q); // staticcall
        (bool success, bytes memory ret0) = address(arg1).Unresolved_313ce567(var_q); // staticcall
        if (0x20 > ret0.length) {
        }
        require(!((msg.sender == (address(unresolved_f806f737)))), "Only the superuser or admin can call this function");
    }
    
    /// @custom:selector    0xd34a297d
    /// @custom:signature   Unresolved_d34a297d(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d34a297d(address arg0, uint256 arg1) public view returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c));
        address var_a = address(arg0);
        return storage_map_a[var_h];
    }
    
    /// @custom:selector    0xe6227a93
    /// @custom:signature   Unresolved_e6227a93(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e6227a93(uint256 arg0) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        if (arg0 > 0xffffffffffffffff) {
            require((arg0) > 0xffffffffffffffff, "Only the superuser or admin can call this function");
            uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
            require(((var_c + (uint248(((0x20 + (((0x1f + (arg0))))) + 0x1f)))) > 0xffffffffffffffff) | ((var_c + (uint248(((0x20 + (((0x1f + (arg0))))) + 0x1f)))) < var_c), "Only the superuser or admin can call this function");
            address var_a = msg.sender;
            require(!((msg.sender == (address(unresolved_f806f737)))), "Only the superuser or admin can call this function");
            storage_map_a[var_h] = 0;
            require(!((bytes1(storage_map_g[var_a]))), "Only the superuser or admin can call this function");
            require(!((bytes1((storage_map_m[keccak256(var_h) + 0x01])))), "Only the superuser or admin can call this function");
            require((((storage_map_m[keccak256(var_h) + 0x01]) >> 0x01) < 0x20) == (bytes1((storage_map_m[keccak256(var_h) + 0x01]))), "Only the superuser or admin can call this function");
            require((storage_map_m[keccak256(var_h) + 0x01]) >> 0x01, "Only the superuser or admin can call this function");
            require(0x01 == (((storage_map_m[keccak256(var_h) + 0x01]) >> 0x01) > 0x1f), "Only the superuser or admin can call this function");
        }
        require(!((msg.sender == (address(unresolved_f806f737)))), "Only the superuser or admin can call this function");
    }
    
    /// @custom:selector    0x0d39dfdf
    /// @custom:signature   Unresolved_0d39dfdf(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_0d39dfdf(address arg0, uint256 arg1, uint256 arg2) public payable {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        require(!bytes1(storage_map_o[var_g]));
        require(!msg.sender == (address(arg0)));
        address var_a = msg.sender;
        require(!bytes1(storage_map_g[var_a]));
        require(0 == (!bytes1(storage_map_o[var_g] >> 0xb0)));
        require(0x01 - (bytes1(storage_map_o[var_g] >> 0xb0)));
        address var_i = address(arg0);
        (bool success, bytes memory ret0) = address(storage_map_o[var_g] >> 0x08).Unresolved_dd62ed3e(var_i); // staticcall
        require(0 - arg2, "Amount is not allowed in the ERC20 contract");
        var_i = address(arg0);
        (bool success, bytes memory ret0) = address(storage_map_o[var_g] >> 0x08).{ value: 0 ether }Unresolved_23b872dd(var_i); // call
        require(!0, "Deposit account is invalid to increase");
        require(msg.value, "Deposit account is invalid to increase");
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), "Deposit account is invalid to increase");
        var_c = var_c + 0x40;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), "Deposit account is invalid to increase");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x40;
        require(!(!bytes1(storage_map_g[var_a])), "Deposit account is invalid to increase");
        require(!(!bytes1(storage_map_g[var_a])), "Deposit account is invalid to increase");
        require(!(bytes1(storage_map_g[var_a] >> 0x08)), "Deposit account is invalid to increase");
        require(!var_c.length, "Deposit account is invalid to increase");
        var_a = address(arg0);
        require(storage_map_o[var_g] > (storage_map_o[var_g] + msg.value), "Deposit account is invalid to increase");
        storage_map_o[var_g] = storage_map_o[var_g] + msg.value;
        require(block.number == (storage_map_p[var_g]), "Deposit account is invalid to increase");
        require(storage_map_q[var_g] == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "Deposit account is invalid to increase");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_q[var_g] = 0x01 + (storage_map_q[var_g]);
        require(!(!bytes1(storage_map_g[var_a])), "Deposit account is invalid to increase");
        var_u = 0x20;
        require(ret0.length < 0x20);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        require(var_c.length - var_c.length, "Fail to deposit ERC20 token");
        require(!var_c.length, "Fail to deposit ERC20 token");
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        require(var_c.length - arg2);
        var_j = address(arg0);
        var_k = address(this);
        uint256 var_l = arg2;
        (bool success, bytes memory ret0) = address(storage_map_o[var_g] >> 0x08).{ value: 0 ether }Unresolved_23b872dd(var_j, var_k, var_l, var_u); // call
        if (ret0.length < 0x20) {
        }
        require(!((msg.sender == (address(arg0)))), "Only admin or owner can call this function");
    }
    
    /// @custom:selector    0x85276fa9
    /// @custom:signature   Unresolved_85276fa9(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_85276fa9(address arg0) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        require(!((msg.sender == (address(unresolved_f806f737)))), "Only the superuser or admin can call this function");
        address var_a = msg.sender;
        require(!((bytes1(storage_map_g[var_a]))), "Only the superuser or admin can call this function");
        require((address((unresolved_7cb6299e >> 0x08))) - (address(arg0)), "Only the superuser or admin can call this function");
        store_r = 0;
        require(store_r, "Only the superuser or admin can call this function");
        require(0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b < (0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b + store_r), "Only the superuser or admin can call this function");
        emit Event_bd83ce5b(msg.sender);
        require(0 < store_r, "Only the superuser or admin can call this function");
        require(!((0 < store_r)), "Only the superuser or admin can call this function");
        require(msg.sender == (address((store_s >> 0))), "Only the superuser or admin can call this function");
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "Only the superuser or admin can call this function");
        require(0x02 < store_r, "Only the superuser or admin can call this function");
        unresolved_7cb6299e = (uint96(unresolved_7cb6299e)) | (address(arg0 << 0x08));
        require(!((store_r < 0x010000000000000000)), "Only the superuser or admin can call this function");
        require(!((msg.sender == (address(unresolved_f806f737)))), "Only the superuser or admin can call this function");
    }
    
    /// @custom:selector    0x70480275
    /// @custom:signature   Unresolved_70480275(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70480275(address arg0) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        require(!((msg.sender == (address(unresolved_f806f737)))), "Only the superuser can call this function");
        address var_f = address(arg0);
        storage_map_t[var_f] = (uint248(storage_map_t[var_f])) | 0x01;
        emit Event_aee674e6(address(arg0), msg.sender);
    }
    
    /// @custom:selector    0x365a76d8
    /// @custom:signature   Unresolved_365a76d8(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_365a76d8(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x01a0);
        require(arg2 > 0xffffffffffffffff);
        require(((msg.data.length - arg2) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xe0);
        require(arg3 - (address(arg3)));
        require(arg5 > 0xffffffffffffffff);
        require(((msg.data.length - arg5) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xe0);
        require(arg6 - (address(arg6)));
        require(arg8 > 0xffffffffffffffff);
        require(arg8 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg8))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg8))) + 0x1f))) < var_c));
        require(arg10 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x8c79ba3a
    /// @custom:signature   Unresolved_8c79ba3a(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8c79ba3a(address arg0) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = msg.sender;
        require(!((bytes1(storage_map_g[var_a]))), "Only admin or owner can call this function");
        require(!((bytes1(storage_map_g[var_a]))), "Only admin or owner can call this function");
        var_a = address(arg0);
        storage_map_g[var_a] = (uint240(storage_map_g[var_a])) | 0x01;
        emit Event_47d23537(address(arg0), msg.sender);
        require(!(((address(arg0)) == msg.sender)), "Only admin or owner can call this function");
        var_a = address(arg0);
        storage_map_g[var_a] = (uint240(storage_map_g[var_a])) | 0x01;
        emit Event_47d23537(address(arg0), msg.sender);
    }
    
    /// @custom:selector    0x429b62e5
    /// @custom:signature   Unresolved_429b62e5(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_429b62e5(address arg0) public view returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_g[var_a]));
    }
    
    /// @custom:selector    0x7c0eaca2
    /// @custom:signature   Unresolved_7c0eaca2(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7c0eaca2(address arg0) public view returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return storage_map_u[var_i];
        return storage_map_u[var_i];
    }
    
    /// @custom:selector    0x2688df7e
    /// @custom:signature   Unresolved_2688df7e(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_2688df7e(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x01a0);
        require(arg2 > 0xffffffffffffffff);
        require(((msg.data.length - arg2) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xe0);
        require(arg3 - (address(arg3)));
        require(arg5 > 0xffffffffffffffff);
        require(((msg.data.length - arg5) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xe0);
        require(arg6 - (address(arg6)));
        require(arg8 > 0xffffffffffffffff);
        require(arg8 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg8))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg8))) + 0x1f))) < var_c));
        require(arg10 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x27e1f7df
    /// @custom:signature   Unresolved_27e1f7df(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_27e1f7df(address arg0) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        require(!((msg.sender == (address(unresolved_f806f737)))), "Only the superuser can call this function");
        address var_f = address(arg0);
        storage_map_t[var_f] = uint248(storage_map_t[var_f]);
        emit Event_a4872659(address(arg0), msg.sender);
    }
    
    /// @custom:selector    0xdfcdd70d
    /// @custom:signature   Unresolved_dfcdd70d(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_dfcdd70d(uint256 arg0) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        if (arg0 > 0xffffffffffffffff) {
            require(arg0 > 0xffffffffffffffff);
            uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
            require(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c));
            require(!bytes1(storage_map_p[var_g]));
            require(((storage_map_p[var_g] >> 0x01) < 0x20) == (bytes1(storage_map_p[var_g])));
            require(0 == (bytes1(storage_map_p[var_g])));
            require(0x01 == (bytes1(storage_map_p[var_g])));
        }
    }
    
    /// @custom:selector    0xd087d288
    /// @custom:signature   Unresolved_d087d288() public payable returns (uint256)
    function Unresolved_d087d288() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(unresolved_b0d691fe).Unresolved_35567e1a(var_b); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        uint256 var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
        return var_d.length;
    }
    
    /// @custom:selector    0x847798c5
    /// @custom:signature   Unresolved_847798c5(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_847798c5(address arg0) public view returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_g[var_a]));
    }
    
    /// @custom:selector    0xdc5893f4
    /// @custom:signature   Unresolved_dc5893f4() public payable
    function Unresolved_dc5893f4() public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(!((msg.sender == (address(unresolved_f806f737)))), "Only the superuser or admin can call this function");
        address var_a = msg.sender;
        require(!((bytes1(storage_map_g[var_a]))), "Only the superuser or admin can call this function");
        store_r = 0;
        require(store_r, "Only the superuser or admin can call this function");
        require(0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b < (0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b + store_r), "Only the superuser or admin can call this function");
        emit Event_bd83ce5b(msg.sender);
        emit Event_bd83ce5b(msg.sender);
        require(!((msg.sender == (address(unresolved_f806f737)))), "Only the superuser or admin can call this function");
    }
    
    /// @custom:selector    0x216482fc
    /// @custom:signature   Unresolved_216482fc(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_216482fc(uint256 arg0, uint256 arg1) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
        require(!arg1);
        require(0 == (!bytes1(storage_map_o[var_g] >> 0xb0)));
        require(0x01 - (bytes1(storage_map_o[var_g] >> 0xb0)));
        address var_h = msg.sender;
        (bool success, bytes memory ret0) = address(storage_map_o[var_g] >> 0x08).{ value: 0 ether }Unresolved_a9059cbb(var_h); // call
        require(!0, "Deposit amount is less than the input amount to decrease");
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), "Deposit amount is less than the input amount to decrease");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x40;
        require(!(!bytes1(storage_map_g[var_a])), "Deposit amount is less than the input amount to decrease");
        require(!(!bytes1(storage_map_g[var_a])), "Deposit amount is less than the input amount to decrease");
        require(!(bytes1(storage_map_g[var_a] >> 0x08)), "Deposit amount is less than the input amount to decrease");
        var_a = address(msg.sender);
        require(storage_map_o[var_g] < arg1, "Deposit amount is less than the input amount to decrease");
        require((storage_map_o[var_g] - arg1) > storage_map_o[var_g], "Deposit account is invalid to decrease");
        storage_map_o[var_g] = storage_map_o[var_g] - arg1;
        require(block.number == (storage_map_v[var_g]), "Deposit account is invalid to decrease");
        require(storage_map_w[var_g] == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "Deposit account is invalid to decrease");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_w[var_g] = 0x01 + (storage_map_w[var_g]);
        emit Event_2a21d20d(address(msg.sender), address(msg.sender), 0x60, arg1, storage_map_o[var_g], var_c.length);
        require(!(!bytes1(storage_map_g[var_a])), "Deposit account is invalid to decrease");
        if (0x20 > ret0.length) {
        }
        require(!arg1);
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg1);
    }
    
    /// @custom:selector    0xfed4fbf7
    /// @custom:signature   Unresolved_fed4fbf7(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fed4fbf7(address arg0) public payable {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a), "Deposit account is invalid to increase");
        uint256 var_a = var_a + 0x40;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a), "Deposit account is invalid to increase");
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x40;
        require(!(!bytes1(storage_map_x[var_b])), "Deposit account is invalid to increase");
        require(!(!bytes1(storage_map_x[var_b])), "Deposit account is invalid to increase");
        require(!(bytes1(storage_map_x[var_b] >> 0x08)), "Deposit account is invalid to increase");
        require(!var_a.length, "Deposit account is invalid to increase");
        var_b = address(arg0);
        require(storage_map_h[var_j] > (storage_map_h[var_j] + msg.value), "Deposit account is invalid to increase");
        storage_map_h[var_j] = storage_map_h[var_j] + msg.value;
        require(block.number == (storage_map_i[var_j]), "Deposit account is invalid to increase");
        require(storage_map_k[var_j] == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "Deposit account is invalid to increase");
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_k[var_j] = 0x01 + (storage_map_k[var_j]);
        emit Event_3fce98b3(address(msg.sender), address(arg0), 0x60, msg.value, storage_map_h[var_j], var_a.length);
        emit Event_3fce98b3(address(msg.sender), address(arg0), 0x60, msg.value, storage_map_h[var_j], var_a.length, var_r);
        require(!(!bytes1(storage_map_x[var_b])), "Deposit account is invalid to increase");
    }
    
    /// @custom:selector    0x086774db
    /// @custom:signature   Unresolved_086774db(bool arg0, address arg1, uint256 arg2, bool arg3) public pure returns (bytes memory)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_086774db(bool arg0, address arg1, uint256 arg2, bool arg3) public pure returns (bytes memory) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg0 - (bytes1(arg0)));
        require(arg1 - (address(arg1)));
        require(arg3 - (bytes1(arg3)));
        if (!arg0) {
            require(!bytes1(arg0));
            require(!(bytes1(arg0)) < 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000);
            require(!(bytes1(arg0) / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) < 0x04ee2d6d415b85acef8100000000);
            require(!((bytes1(arg0) / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) < 0x2386f26fc10000);
            require(!(((bytes1(arg0) / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) < 0x05f5e100);
            require(!((((bytes1(arg0) / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) < 0x2710);
            require(!(((((bytes1(arg0) / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) / 0x2710) < 0x64);
            require(!((((((bytes1(arg0) / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) / 0x2710) / 0x64) < 0x0a);
            require(0x80 > 0xffffffffffffffff);
            require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c));
        }
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
        uint256 var_c = var_c + 0x40;
        return abi.encodePacked(0x20, var_c.length);
        return abi.encodePacked(0x20, var_c.length, var_k);
    }
    
    /// @custom:selector    0x3355e677
    /// @custom:signature   Unresolved_3355e677(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_3355e677(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff, "Deposit amount is less than the input amount to decrease");
        require(((var_c + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) < var_c), "Deposit amount is less than the input amount to decrease");
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg2))) + 0x1f));
        require(!arg3, "Deposit amount is less than the input amount to decrease");
        require(!(msg.sender == (address(unresolved_f806f737))), "Deposit amount is less than the input amount to decrease");
        address var_a = msg.sender;
        require(!(bytes1(storage_map_g[var_a])), "Deposit amount is less than the input amount to decrease");
        var_a = address(arg0);
        require(!(bytes1(storage_map_g[var_a])), "Deposit amount is less than the input amount to decrease");
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), "Deposit amount is less than the input amount to decrease");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x40;
        require(!(!bytes1(storage_map_g[var_a])), "Deposit amount is less than the input amount to decrease");
        require(!(!bytes1(storage_map_g[var_a])), "Deposit amount is less than the input amount to decrease");
        require(!(bytes1(storage_map_g[var_a] >> 0x08)), "Deposit amount is less than the input amount to decrease");
        var_a = address(arg0);
        require(storage_map_h[var_j] < arg3, "Deposit amount is less than the input amount to decrease");
        require((storage_map_h[var_j] - arg3) > storage_map_h[var_j], "Deposit account is invalid to decrease");
        storage_map_h[var_j] = storage_map_h[var_j] - arg3;
        require(block.number == (storage_map_y[var_j]), "Deposit account is invalid to decrease");
        require(storage_map_z[var_j] == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "Deposit account is invalid to decrease");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_z[var_j] = 0x01 + (storage_map_z[var_j]);
        require(!(!bytes1(storage_map_g[var_a])), "Deposit account is invalid to decrease");
        require(msg.sender - (address(arg0)), "Message sender can transfer only owned tokens");
        if (!msg.sender == (address(unresolved_f806f737))) {
        }
    }
    
    /// @custom:selector    0xc1f1e882
    /// @custom:signature   Unresolved_c1f1e882(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c1f1e882(address arg0) public view returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return abi.encodePacked(!(!bytes1(storage_map_g[var_a])), (bytes1(storage_map_g[var_a] >> 0x08)));
    }
    
    /// @custom:selector    0x584465f2
    /// @custom:signature   Unresolved_584465f2(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_584465f2(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        require(!((msg.sender == (address(unresolved_f806f737)))), "Only the superuser can call this function");
        unresolved_b0d691fe = (uint96(unresolved_b0d691fe)) | (address(arg0));
        return ;
    }
    
    /// @custom:selector    0x3a871cdd
    /// @custom:signature   Unresolved_3a871cdd(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_3a871cdd(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0160, "account: not from EntryPoint");
        require(msg.sender - (address(unresolved_b0d691fe)), "account: not from EntryPoint");
        require(arg0 + (arg0 + 0x0140) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x0140) > 0xffffffffffffffff, "ECDSA: invalid signature");
        require(((var_h + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x0140)))) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x0140)))) + 0x1f))) < var_h), "ECDSA: invalid signature");
        uint256 var_h = var_h + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x0140)))) + 0x1f));
        var_i = msg.data[36:36];
        require(0 == (var_h.length == 0x41), "ECDSA: invalid signature");
        require(var_k > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "ECDSA: invalid signature");
        require(!(0x03 < 0x05), "ECDSA: invalid signature");
        require(0x03, "ECDSA: invalid signature");
        uint256 var_e = 0;
        var_l = 0x01;
        require(!(bytes1(storage_map_aa[var_e])), "ECDSA: invalid signature");
        require(arg2, "ECDSA: invalid signature");
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg2);
        require(!ret0.length, "ECDSA: invalid signature");
        return 0;
        return 0;
        require(arg2, "ECDSA: invalid signature");
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg2);
        require(!ret0.length, "ECDSA: invalid signature");
        return 0x01;
        return 0x01;
        require(0x02, "ECDSA: invalid signature");
        require(0x01, "ECDSA: invalid signature length");
        require(0x03 == 0x03, "ECDSA: invalid signature 's' value");
        address var_e = ecrecover(keccak256(var_e), bytes1(var_p), var_i, var_k);
        require(!var_l);
        if (!address(var_e)) {
        }
    }
    
    /// @custom:selector    0x84b61581
    /// @custom:signature   Unresolved_84b61581(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_84b61581(address arg0) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        require(!((msg.sender == (address(unresolved_f806f737)))), "Only the superuser or admin can call this function");
        address var_a = msg.sender;
        require(!((bytes1(storage_map_g[var_a]))), "Only the superuser or admin can call this function");
        var_a = address(arg0);
        storage_map_g[var_a] = (uint240(storage_map_g[var_a])) | 0x0101;
        emit Event_e61c3915(address(arg0), msg.sender);
        require(!((msg.sender == (address(unresolved_f806f737)))), "Only the superuser or admin can call this function");
        var_a = address(arg0);
        storage_map_g[var_a] = (uint240(storage_map_g[var_a])) | 0x0101;
        emit Event_e61c3915(address(arg0), msg.sender);
    }
    
    /// @custom:selector    0xd21c13ee
    /// @custom:signature   Unresolved_d21c13ee(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d21c13ee(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(!arg0 < store_r);
        require(!arg0 < store_r);
        return address(store_ab >> 0);
    }
    
    /// @custom:selector    0x58454e3c
    /// @custom:signature   Unresolved_58454e3c(address arg0, uint256 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_58454e3c(address arg0, uint256 arg1) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c));
    }
}