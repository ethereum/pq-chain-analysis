// heimdall 0.9.2 (decompile), runtime code of 0xcadc52b663ef148725ca8b5955d7dc2ef5a72121, read at block 26,660,000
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
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_w;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_y;
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_v;
    mapping(bytes32 => bytes32) storage_map_k;
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_ab;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_n;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_o;
    
    event Event_c7c92821();
    event Event_705401ab();
    event Event_52fd01ea();
    
    /// @custom:selector    0x59259b50
    /// @custom:signature   Unresolved_59259b50(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_59259b50(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xfd3d3199
    /// @custom:signature   Unresolved_fd3d3199(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fd3d3199(uint256 arg0) public {
        uint256 var_a = arg0;
        require(address(storage_map_a[var_a]), "Channel already settled");
        var_a = arg0;
        require(!(bytes1(storage_map_b[var_a])), "Channel already settled");
        require(storage_map_c[var_a] > 0, "Challenge period not expired");
        require(!(block.timestamp < (storage_map_c[var_a])), "Challenge period not expired");
        storage_map_b[var_a] = 0x01 | (uint248(storage_map_b[var_a]));
        require(!(storage_map_d[var_a]), "Transfer to agentA failed");
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).transfer(storage_map_d[var_a]);
        require(ret0.length == 0, "Transfer to agentA failed");
        require(!(storage_map_e[var_a]), "Transfer to agentB failed");
        (bool success, bytes memory ret0) = address(storage_map_f[var_a]).transfer(storage_map_e[var_a]);
        require(ret0.length == 0, "Transfer to agentB failed");
        emit Event_c7c92821(arg0, address(storage_map_a[var_a]), address(storage_map_f[var_a]), storage_map_d[var_a], storage_map_e[var_a]);
        emit Event_c7c92821(arg0, address(storage_map_a[var_a]), address(storage_map_f[var_a]), storage_map_d[var_a], storage_map_e[var_a]);
    }
    
    /// @custom:selector    0x79eef5e4
    /// @custom:signature   Unresolved_79eef5e4(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_79eef5e4(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(!arg4 > 0xffffffffffffffff);
        require(!(arg4) > 0xffffffffffffffff);
        uint256 var_a = arg0;
        require(address(storage_map_a[var_a]), "Not a channel participant");
        var_a = arg0;
        require(msg.sender == (address(storage_map_a[var_a])), "Not a channel participant");
        require(msg.sender == (address(storage_map_f[var_a])), "Not a channel participant");
        var_a = arg0;
        var_b = 0;
        require(!(bytes1(storage_map_b[var_a])), "Channel already settled");
        require(!(arg1 > (arg2 + arg1)), "Balances exceed total deposit");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((arg2 + arg1) > (storage_map_g[var_a])), "Balances exceed total deposit");
        var_m = 0x40 + var_m;
        var_m = var_m + 0xc0;
        require(arg4 == 0x82);
        require(!0 > 0x20);
        require(!0x20 > (arg4));
        require(!0x20 < 0x20);
        require(!0x20 > 0x40);
        require(!0x40 > (arg4));
        require(!0x20 < 0x20);
        require(0x40 < (arg4));
        address var_ai = ecrecover(keccak256(var_z), (0x40 + (arg4 + 0x20)) >> 0xf8, uint256(0 + (arg4 + 0x20)), uint256(0x20 + (arg4 + 0x20)));
        require(var_b);
        require(address(var_ai) == (address(storage_map_a[var_a])), "Invalid first signature");
        require(address(var_ai) == (address(storage_map_f[var_a])), "Invalid first signature");
        require(!0x41 > 0x61);
        require(!0x61 > (arg4));
        require(!0x20 < 0x20);
        require(!0x61 > 0x81);
        require(!0x81 > (arg4));
        require(!0x20 < 0x20);
        require(0x81 < (arg4));
        address var_ai = ecrecover(keccak256(var_z), (0x81 + (arg4 + 0x20)) >> 0xf8, uint256(0x41 + (arg4 + 0x20)), uint256(0x61 + (arg4 + 0x20)));
        require(var_b);
        require(address(var_ai) == (address(storage_map_a[var_a])), "Invalid second signature");
        require(address(var_ai) == (address(storage_map_f[var_a])), "Invalid second signature");
        require(address(var_ai) - (address(var_ai)), "Signatures must be from different agents");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x81 < (arg4));
        address var_ai = ecrecover(keccak256(var_z), (0x81 + (arg4 + 0x20)) >> 0xf8, uint256(0x41 + (arg4 + 0x20)), (0x61 + (arg4 + 0x20)));
        require(var_b);
        require(address(var_ai) == (address(storage_map_a[var_a])), "Invalid second signature");
        require(address(var_ai) == (address(storage_map_f[var_a])), "Invalid second signature");
        require(address(var_ai) - (address(var_ai)), "Signatures must be from different agents");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!0x61 > 0x81);
        require(!0x81 > (arg4));
        require(!0x20 < 0x20);
        require(0x81 < (arg4));
        address var_ai = ecrecover(keccak256(var_z), (0x81 + (arg4 + 0x20)) >> 0xf8, (0x41 + (arg4 + 0x20)), uint256(0x61 + (arg4 + 0x20)));
        require(var_b);
        if (address(var_ai) == (address(storage_map_a[var_a]))) {
        }
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x81 < (arg4));
        address var_ai = ecrecover(keccak256(var_z), (0x81 + (arg4 + 0x20)) >> 0xf8, (0x41 + (arg4 + 0x20)), (0x61 + (arg4 + 0x20)));
        require(var_b);
        if (address(var_ai) == (address(storage_map_a[var_a]))) {
        }
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x40 < (arg4));
        address var_ai = ecrecover(keccak256(var_z), (0x40 + (arg4 + 0x20)) >> 0xf8, uint256(0 + (arg4 + 0x20)), (0x20 + (arg4 + 0x20)));
        require(var_b);
        require(address(var_ai) == (address(storage_map_a[var_a])), "Invalid first signature");
        require(address(var_ai) == (address(storage_map_f[var_a])), "Invalid first signature");
    }
    
    /// @custom:selector    0x414c8f3d
    /// @custom:signature   Unresolved_414c8f3d(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_414c8f3d(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(!arg4 > 0xffffffffffffffff);
        require(!(arg4) > 0xffffffffffffffff);
        uint256 var_a = arg0;
        require(address(storage_map_a[var_a]), "Not a channel participant");
        var_a = arg0;
        require(msg.sender == (address(storage_map_a[var_a])), "Not a channel participant");
        require(msg.sender == (address(storage_map_f[var_a])), "Not a channel participant");
        var_a = arg0;
        var_b = 0;
        require(storage_map_h[var_a], "Balances exceed total deposit");
        require(block.timestamp < (storage_map_c[var_a]), "Balances exceed total deposit");
        require(arg3 > (storage_map_i[var_a]), "Balances exceed total deposit");
        require(!(arg1 > (arg2 + arg1)), "Balances exceed total deposit");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((arg2 + arg1) > (storage_map_g[var_a])), "Balances exceed total deposit");
        var_m = 0x40 + var_m;
        var_m = var_m + 0xc0;
        require(arg4 == 0x82);
        require(!0 > 0x20);
        require(!0x20 > (arg4));
        require(!0x20 < 0x20);
        require(!0x20 > 0x40);
        require(!0x40 > (arg4));
        require(!0x20 < 0x20);
        require(0x40 < (arg4));
        address var_ai = ecrecover(keccak256(var_z), (0x40 + (arg4 + 0x20)) >> 0xf8, uint256(0 + (arg4 + 0x20)), uint256(0x20 + (arg4 + 0x20)));
        require(var_b);
        require(address(var_ai) == (address(storage_map_a[var_a])), "Invalid first signature");
        require(address(var_ai) == (address(storage_map_f[var_a])), "Invalid first signature");
        require(!0x41 > 0x61);
        require(!0x61 > (arg4));
        require(!0x20 < 0x20);
        require(!0x61 > 0x81);
        require(!0x81 > (arg4));
        require(!0x20 < 0x20);
        require(0x81 < (arg4));
        address var_ai = ecrecover(keccak256(var_z), (0x81 + (arg4 + 0x20)) >> 0xf8, uint256(0x41 + (arg4 + 0x20)), uint256(0x61 + (arg4 + 0x20)));
        require(var_b);
        require(address(var_ai) == (address(storage_map_a[var_a])), "Invalid second signature");
        require(address(var_ai) == (address(storage_map_f[var_a])), "Invalid second signature");
        require(address(var_ai) - (address(var_ai)), "Signatures must be from different agents");
        storage_map_d[var_a] = arg1;
        storage_map_e[var_a] = arg2;
        storage_map_j[var_a] = arg3;
        emit Event_52fd01ea(arg0, msg.sender, arg1, arg2, arg3);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x81 < (arg4));
        address var_ai = ecrecover(keccak256(var_z), (0x81 + (arg4 + 0x20)) >> 0xf8, uint256(0x41 + (arg4 + 0x20)), (0x61 + (arg4 + 0x20)));
        require(var_b);
        require(address(var_ai) == (address(storage_map_a[var_a])), "Invalid second signature");
        require(address(var_ai) == (address(storage_map_f[var_a])), "Invalid second signature");
        require(address(var_ai) - (address(var_ai)), "Signatures must be from different agents");
        storage_map_d[var_a] = arg1;
        storage_map_e[var_a] = arg2;
        storage_map_j[var_a] = arg3;
        emit Event_52fd01ea(arg0, msg.sender, arg1, arg2, arg3);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!0x61 > 0x81);
        require(!0x81 > (arg4));
        require(!0x20 < 0x20);
        require(0x81 < (arg4));
        address var_ai = ecrecover(keccak256(var_z), (0x81 + (arg4 + 0x20)) >> 0xf8, (0x41 + (arg4 + 0x20)), uint256(0x61 + (arg4 + 0x20)));
        require(var_b);
        if (address(var_ai) == (address(storage_map_a[var_a]))) {
        }
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x81 < (arg4));
        address var_ai = ecrecover(keccak256(var_z), (0x81 + (arg4 + 0x20)) >> 0xf8, (0x41 + (arg4 + 0x20)), (0x61 + (arg4 + 0x20)));
        require(var_b);
        if (address(var_ai) == (address(storage_map_a[var_a]))) {
        }
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x40 < (arg4));
        address var_ai = ecrecover(keccak256(var_z), (0x40 + (arg4 + 0x20)) >> 0xf8, uint256(0 + (arg4 + 0x20)), (0x20 + (arg4 + 0x20)));
        require(var_b);
        require(address(var_ai) == (address(storage_map_a[var_a])), "Invalid first signature");
        require(address(var_ai) == (address(storage_map_f[var_a])), "Invalid first signature");
    }
    
    /// @custom:selector    0x831c2b82
    /// @custom:signature   Unresolved_831c2b82(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_831c2b82(uint256 arg0) public view returns (bool) {
        uint256 var_k = arg0;
        var_a = var_a + 0x0120;
        return abi.encodePacked(address(var_a.length), address(var_am), var_an, var_ao, var_ap, var_aq, var_ar, var_as, (var_at));
    }
    
    /// @custom:selector    0xf36bdb49
    /// @custom:signature   Unresolved_f36bdb49(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_f36bdb49(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(arg0 == (address(arg0)));
        require(address(arg0), "Challenge period too long");
        require(address(arg0) - msg.sender, "Challenge period too long");
        require(arg1 > 0, "Challenge period too long");
        require(arg1 > 0, "Challenge period too long");
        require(!(arg3 < 0x0e10), "Challenge period too long");
        require(!(arg3 > 0x278d00), "Challenge period too long");
        require(msg.value == arg1, "Incorrect depositA value");
        require(msg.sender < (address(arg0)), "Channel already exists");
        require(address(msg.sender) < (address(arg0)), "Channel already exists");
        var_h = keccak256(var_i);
        require(!(address(storage_map_t[var_h])), "Channel already exists");
        var_g = var_g + 0x0120;
        require(!(arg1 > (arg2 + arg1)), "Challenge period too short");
        var_h = keccak256(var_i);
        storage_map_t[var_h] = (address(var_g.length)) | (uint96(storage_map_t[var_h]));
        storage_map_u[var_h] = (address(var_i)) | (uint96(storage_map_u[var_h]));
        storage_map_v[var_h] = var_x;
        storage_map_w[var_h] = var_y;
        storage_map_x[var_h] = var_z;
        storage_map_y[var_h] = var_aa;
        storage_map_z[var_h] = var_ab;
        storage_map_aa[var_h] = var_ac;
        storage_map_ab[var_h] = (var_ad) | (uint248(storage_map_ab[var_h]));
        emit Event_705401ab(keccak256(var_i), address(msg.sender), address(arg0), arg1, arg2, arg3);
        return keccak256(var_i);
    }
}