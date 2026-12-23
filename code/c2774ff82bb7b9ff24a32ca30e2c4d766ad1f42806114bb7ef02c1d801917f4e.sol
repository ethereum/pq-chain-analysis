// heimdall 0.9.2 (decompile), runtime code of 0xcf5fb5e0d2f61a60e3bc02c23ccdeed87dcf2158, read at block 26,660,000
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
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_w;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_n;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_v;
    mapping(bytes32 => bytes32) storage_map_k;
    
    event Event_3de43c9e();
    event Event_2f7cfc63();
    event Event_74fb75c3();
    event Event_6f850cda();
    event Event_d6461a3a();
    
    /// @custom:selector    0x60546602
    /// @custom:signature   Unresolved_60546602(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_60546602(uint256 arg0) public view returns (bool) {
        uint256 var_g = arg0;
        return !(address(storage_map_a[var_g]));
    }
    
    /// @custom:selector    0x7c35be7a
    /// @custom:signature   Unresolved_7c35be7a(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7c35be7a(uint256 arg0) public view returns (bool) {
        uint256 var_g = arg0;
        if (!address(storage_map_a[var_g])) {
            var_g = arg0;
            return !(storage_map_f[var_g]);
            return !(!address(storage_map_a[var_g]));
        }
    }
    
    /// @custom:selector    0x7964ea87
    /// @custom:signature   Unresolved_7964ea87(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_7964ea87(uint256 arg0, uint256 arg1, uint256 arg2) public {
        var_c = msg.data[36:36];
        uint256 var_n = arg0;
        var_a = 0x40 + var_a;
        var_a = var_a + 0x74;
        require(var_a.length < 0x20);
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_a = 0x20 + ((0x20 + var_a) + var_a.length);
        require(var_a.length < 0x20);
        require(0x41 == var_a.length);
        require(!(bytes1(var_al)) < 0x1b);
        require(0x1b == (bytes1(var_al)));
        require(0x1b == (bytes1(var_al)));
        address var_ar = ecrecover(keccak256(var_ai), bytes1(var_al), var_c, var_aq);
        require(var_ar);
        require(!(address(storage_map_h[var_n])) == (address(msg.sender)));
        require(address(storage_map_h[var_n]) == (address(msg.sender)));
        var_n = arg0;
        var_a = var_a + 0xa0;
        require(arg1 < (storage_map_i[var_n]));
        (bool success, bytes memory ret0) = address(var_ae).transfer(arg1);
        require(!arg1 > (var_at));
        (bool success, bytes memory ret0) = address(var_au).transfer(var_at - arg1);
        var_n = arg0;
        storage_map_g[var_n] = uint96(storage_map_g[var_n]);
        storage_map_h[var_n] = uint96(storage_map_h[var_n]);
        storage_map_i[var_n] = 0;
        storage_map_j[var_n] = 0;
        storage_map_l[var_n] = 0;
        emit Event_3de43c9e(arg0);
        (bool success, bytes memory ret0) = address(var_ae).transfer(var_at);
        var_n = arg0;
        storage_map_g[var_n] = uint96(storage_map_g[var_n]);
        storage_map_h[var_n] = uint96(storage_map_h[var_n]);
        storage_map_i[var_n] = 0;
        storage_map_j[var_n] = 0;
        storage_map_l[var_n] = 0;
        emit Event_3de43c9e(arg0);
        if (!(address(storage_map_h[var_n])) == (address(msg.sender))) {
        }
        if (0x1b == (0x1b + (var_al))) {
            if (0x1b == (0x1b + (var_al))) {
            }
        }
        if ((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
        }
    }
    
    /// @custom:selector    0x41b6fcf7
    /// @custom:signature   Unresolved_41b6fcf7(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_41b6fcf7(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        uint256 var_e = var_e + 0x74;
        if (var_e.length < 0x20) {
            return keccak256(var_i);
        }
    }
    
    /// @custom:selector    0x6683f9ae
    /// @custom:signature   Unresolved_6683f9ae(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6683f9ae(uint256 arg0) public view returns (bool) {
        uint256 var_g = arg0;
        return !(!storage_map_f[var_g]);
    }
    
    /// @custom:selector    0xe62eea47
    /// @custom:signature   Unresolved_e62eea47(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e62eea47(uint256 arg0) public {
        uint256 var_g = arg0;
        var_g = arg0;
        require(!address(storage_map_a[var_g]));
        var_g = arg0;
        require(storage_map_f[var_g]);
        require(!storage_map_f[var_g]);
        var_g = arg0;
        storage_map_f[var_g] = block.number + (storage_map_d[var_g]);
        emit Event_d6461a3a(arg0);
        require(!address(storage_map_a[var_g]));
        require(address(storage_map_a[var_g]));
        var_g = arg0;
        storage_map_f[var_g] = block.number + (storage_map_d[var_g]);
        emit Event_d6461a3a(arg0);
    }
    
    /// @custom:selector    0xb214faa5
    /// @custom:signature   Unresolved_b214faa5(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b214faa5(uint256 arg0) public payable {
        uint256 var_g = arg0;
        var_g = arg0;
        require(!address(storage_map_a[var_g]));
        var_g = arg0;
        require(storage_map_f[var_g]);
        require(!storage_map_f[var_g]);
        var_g = arg0;
        storage_map_m[var_g] = msg.value + (storage_map_m[var_g]);
        uint256 var_ah = msg.value;
        emit Event_6f850cda(arg0, msg.value);
        require(!address(storage_map_a[var_g]));
        require(address(storage_map_a[var_g]));
        var_g = arg0;
        storage_map_m[var_g] = var_ah + (storage_map_m[var_g]);
        emit Event_6f850cda(arg0, msg.value);
    }
    
    /// @custom:selector    0x2f8f0c92
    /// @custom:signature   Unresolved_2f8f0c92(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f8f0c92(uint256 arg0, address arg1) public view returns (bool) {
        uint256 var_g = arg0;
        var_g = arg0;
        if (!address(storage_map_a[var_g])) {
            var_g = arg0;
            if (storage_map_f[var_g]) {
                return !(storage_map_f[var_g]);
                return !(!(address(arg1)) == (address(storage_map_a[var_g])));
                if (!address(storage_map_a[var_g])) {
                    return !(!(address(arg1)) == (address(storage_map_a[var_g])));
                    return !(!address(storage_map_a[var_g]));
                }
            }
        }
    }
    
    /// @custom:selector    0xad379089
    /// @custom:signature   Unresolved_ad379089(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ad379089(uint256 arg0) public view returns (bool) {
        uint256 var_g = arg0;
        var_g = arg0;
        if (!storage_map_f[var_g]) {
            var_g = arg0;
            if (!storage_map_f[var_g]) {
                return !(block.number < (var_ai));
                return !(!storage_map_f[var_g]);
            }
        }
    }
    
    /// @custom:selector    0x4722361c
    /// @custom:signature   Unresolved_4722361c(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4722361c(uint256 arg0, address arg1) public view returns (bool) {
        uint256 var_g = arg0;
        var_g = arg0;
        if (!address(storage_map_a[var_g])) {
            var_g = arg0;
            if (storage_map_f[var_g]) {
                return !(storage_map_f[var_g]);
                return !(!(address(arg1)) == (address(storage_map_a[var_g])));
                if (!address(storage_map_a[var_g])) {
                    return !(!(address(arg1)) == (address(storage_map_a[var_g])));
                    return !(!address(storage_map_a[var_g]));
                }
            }
        }
    }
    
    /// @custom:selector    0x987757dd
    /// @custom:signature   Unresolved_987757dd(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_987757dd(uint256 arg0) public {
        uint256 var_g = arg0;
        var_g = arg0;
        require(!storage_map_f[var_g]);
        var_g = arg0;
        require(!storage_map_f[var_g]);
        require(!block.number < (var_ah));
        var_g = arg0;
        (bool success, bytes memory ret0) = address(storage_map_a[var_g]).transfer(storage_map_c[var_g]);
        var_g = arg0;
        storage_map_a[var_g] = uint96(storage_map_a[var_g]);
        storage_map_b[var_g] = uint96(storage_map_b[var_g]);
        storage_map_c[var_g] = 0;
        storage_map_d[var_g] = 0;
        storage_map_e[var_g] = 0;
        emit Event_74fb75c3(arg0);
        require(storage_map_f[var_g]);
    }
    
    /// @custom:selector    0x7a7ebd7b
    /// @custom:signature   Unresolved_7a7ebd7b(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7a7ebd7b(uint256 arg0) public view returns (bytes memory) {
        uint256 var_b = arg0;
        return abi.encodePacked(address(storage_map_n[var_b]), address(storage_map_o[var_b]), storage_map_p[var_b], storage_map_q[var_b], storage_map_r[var_b]);
    }
    
    /// @custom:selector    0xec8be5b9
    /// @custom:signature   Unresolved_ec8be5b9(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_ec8be5b9(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public returns (bool) {
        var_c = msg.data[36:36];
        uint256 var_i = arg0;
        var_a = 0x40 + var_a;
        var_a = var_a + 0x74;
        require(var_a.length < 0x20);
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_a = 0x20 + ((0x20 + var_a) + var_a.length);
        require(var_a.length < 0x20);
        require(0x41 == var_a.length);
        require(!(bytes1(var_ag)) < 0x1b);
        require(0x1b == (bytes1(var_ag)));
        require(0x1b == (bytes1(var_ag)));
        var_a = var_a + 0x20;
        address var_am = ecrecover(keccak256(var_ad), bytes1(var_ag), var_c, var_al);
        require(var_am);
        if (!(address(storage_map_t[var_i])) == (address(arg2))) {
            return !(!(address(storage_map_t[var_i])) == (address(arg2)));
            return !(!(address(var_an)) == (address(var_ao)));
            if (!(address(storage_map_t[var_i])) == (address(arg2))) {
                return !(!(address(storage_map_t[var_i])) == (address(arg2)));
                return !(!(address(var_an)) == 0);
                if (0x1b == (0x1b + (var_ag))) {
                    if (0x1b == (0x1b + (var_ag))) {
                    }
                }
                if ((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                }
            }
        }
    }
    
    /// @custom:selector    0xfd745bce
    /// @custom:signature   Unresolved_fd745bce(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_fd745bce(uint256 arg0, address arg1, uint256 arg2) public payable {
        uint256 var_g = arg0;
        require(!address(storage_map_a[var_g]));
        var_a = var_a + 0xa0;
        var_g = arg0;
        storage_map_a[var_g] = (uint96(storage_map_a[var_g])) | (address(var_a.length));
        storage_map_b[var_g] = (uint96(storage_map_b[var_g])) | (address(var_s));
        storage_map_c[var_g] = var_t;
        storage_map_d[var_g] = var_u;
        storage_map_f[var_g] = var_v;
        emit Event_2f7cfc63(arg0, msg.sender, address(arg1), msg.value);
    }
}