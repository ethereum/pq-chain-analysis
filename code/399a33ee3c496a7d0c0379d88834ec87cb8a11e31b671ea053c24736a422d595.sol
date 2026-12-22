// Decompiled with heimdall 0.9.2.
// One address that runs this code: 0xc3bbfd5cd59157bece43c5782a394e7c2000a9e2
// Runtime code read at Ethereum mainnet block 26,660,000.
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
    uint256 public constant MIN_RECOVERY_PERIOD = 60;
    bytes public constant NAME = 0xBytes([86, 97, 114, 105, 97, 98, 108, 101, 32, 68, 101, 108, 97, 121, 32, 83, 111, 99, 105, 97, 108, 32, 82, 101, 99, 111, 118, 101, 114, 121, 32, 77, 111, 100, 117, 108, 101]);
    uint256 public constant DEFAULT_RECOVERY_PERIOD = 604800;
    uint256 public constant unresolved_13b4e33d = 1;
    uint256 public constant unresolved_1b3adcf7 = 0;
    uint256 public constant unresolved_7f0b9179 = 40189156584574281619547127771191683280299647024949035021402690119698629203286;
    uint256 public constant MAX_RECOVERY_PERIOD = 3153600000;
    bytes public constant VERSION = 0xBytes([49, 46, 48, 46, 48]);
    
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_w;
    mapping(bytes32 => bytes32) storage_map_ac;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_y;
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_ae;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_v;
    mapping(bytes32 => bytes32) storage_map_k;
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_ab;
    mapping(bytes32 => bytes32) storage_map_af;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_ag;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_n;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_ad;
    
    event NonceInvalidated(address, uint256);
    event ChangedThreshold(address, uint256);
    event Event_d6603c7b();
    event RecoveryCanceled(address, uint256);
    event RecoveryDelayChanged(address, uint64, uint64);
    event RecoveryFinalized(address, address[], uint256, uint256);
    event RecoveryConfirmed(address, address, bytes32);
    event GuardianAdded(address, address);
    event RecoveryExecuted(address, address[], uint256, uint256, uint64, uint256);
    error InvalidGuardian();
    
    /// @custom:selector    0x86353eb5
    /// @custom:signature   Unresolved_86353eb5(address arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_86353eb5(address arg0, uint256 arg1) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        var_l = arg1;
        address var_m = keccak256(var_l);
        var_a = 0x20 + (var_a + (0x20 * (storage_map_h[var_l])));
        require(!storage_map_h[var_l]);
        var_l = var_m + 0x07;
        require((var_a + 0x20) + (0x20 * (storage_map_h[var_l])) > (0x20 + (var_a + 0x20)));
        require(!0 < (var_aq));
        return abi.encodePacked(0x20, var_a.length, address(var_at), var_au, var_av, uint64(var_aw), uint64(var_ax), var_ay, var_az, 0x0140, var_ba, var_bb);
    }
    
    /// @custom:selector    0x668adbd9
    /// @custom:signature   Unresolved_668adbd9(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_668adbd9(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(0x01 - block.chainid, CustomError_d21eab37());
        require(0x38 - block.chainid, CustomError_d21eab37());
        require(0x01 - block.chainid, CustomError_d21eab37());
        require(0x38 - block.chainid, CustomError_d21eab37());
        require(!0x98f3c9e6e3face36baad05fe09d375ef1464288b, CustomError_d21eab37());
        require(0x98f3c9e6e3face36baad05fe09d375ef1464288b, CustomError_d21eab37());
        var_m = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_m); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!((var_a + ret0.length) - var_a) < 0x60);
        require(!var_a.length > 0xffffffffffffffff);
        require(!((var_a + ret0.length) - (var_a + var_a.length)) < 0x0160);
        require(!((var_a + 0x0160) < var_a) | ((var_a + 0x0160) > 0xffffffffffffffff));
        require(var_s == (bytes1(var_s)));
        require(var_u == (uint32(var_u)));
        require(0x92 - block.chainid, CustomError_d21eab37());
        require(!0x98f3c9e6e3face36baad05fe09d375ef1464288b, CustomError_d21eab37());
        require(0x98f3c9e6e3face36baad05fe09d375ef1464288b, CustomError_d21eab37());
        var_m = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).parseAndVerifyVM(var_m); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!((var_a + ret0.length) - var_a) < 0x60);
        require(!var_a.length > 0xffffffffffffffff);
        require(!((var_a + ret0.length) - (var_a + var_a.length)) < 0x0160);
        require(!((var_a + 0x0160) < var_a) | ((var_a + 0x0160) > 0xffffffffffffffff));
        require(var_s == (bytes1(var_s)));
        if (0x8f - block.chainid) {
            if (!0x98f3c9e6e3face36baad05fe09d375ef1464288b) {
            }
            if (0x92 - block.chainid) {
                if (0x01 - block.chainid) {
                    if (0x38 - block.chainid) {
                        require(0x92 - block.chainid);
                        require(0x01 - block.chainid);
                    }
                }
                require(0x38 - block.chainid);
                require(0x92 - block.chainid);
                require(0x01 - block.chainid);
                require(0x38 - block.chainid);
                require(0x92 - block.chainid);
            }
        }
    }
    
    /// @custom:selector    0x70ae92d2
    /// @custom:signature   nonce(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function nonce(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return storage_map_j[var_a];
    }
    
    /// @custom:selector    0x936f7d86
    /// @custom:signature   Unresolved_936f7d86(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_936f7d86(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x694e80c3
    /// @custom:signature   changeThreshold(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function changeThreshold(uint256 arg0) public {
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(msg.sender).Unresolved_2d9ad53d(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_9a043ec1());
        require(var_c.length == var_c.length, CustomError_9a043ec1());
        require(var_c.length, CustomError_9a043ec1());
        address var_e = msg.sender;
        require(!(uint64(storage_map_k[var_e])), CustomError_122d82d6());
        var_e = msg.sender;
        require(!storage_map_l[var_e], CustomError_aabd5a09());
        require(!arg0, CustomError_aabd5a09());
        require(!(arg0 > storage_map_l[var_e]), CustomError_aabd5a09());
        var_e = msg.sender;
        storage_map_l[var_e] = arg0;
        emit ChangedThreshold(msg.sender, arg0);
        var_e = msg.sender;
        require(storage_map_l[var_e] + 0x01, CustomError_aabd5a09());
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_l[var_e] = 0x01 + storage_map_l[var_e];
        var_e = var_e;
        emit NonceInvalidated(msg.sender, 0x01 + storage_map_l[var_e]);
        require(arg0, CustomError_aabd5a09());
    }
    
    /// @custom:selector    0x941d2535
    /// @custom:signature   Unresolved_941d2535(address arg0) public view returns (uint64)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_941d2535(address arg0) public view returns (uint64) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return uint64(storage_map_m[var_b]);
    }
    
    /// @custom:selector    0xb9e20957
    /// @custom:signature   setupRecovery(address[] arg0, uint256 arg1, uint64 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    function setupRecovery(address[] arg0, uint256 arg1, uint64 arg2) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(arg2 == (uint64(arg2)));
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(msg.sender).Unresolved_2d9ad53d(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_9a043ec1());
        require(var_c.length == var_c.length, CustomError_9a043ec1());
        require(var_c.length, CustomError_9a043ec1());
        address var_e = msg.sender;
        require(!(uint64(storage_map_k[var_e])), CustomError_122d82d6());
        var_e = msg.sender;
        require(!storage_map_l[var_e], CustomError_38aeb011());
        require(0 - (arg0), CustomError_aabd5a09());
        require(!arg1, CustomError_aabd5a09());
        require(!(arg1 > (arg0)), CustomError_aabd5a09());
        require(uint64(arg2) < 0x3c, CustomError_4fbe5dba());
        require(!(uint64(arg2) > 0xbbf81e00), CustomError_4fbe5dba());
        var_e = 0x01;
        storage_map_l[var_e] = 0x01 | (uint96(storage_map_l[var_e]));
        require(!arg0);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (arg0)) < (arg0));
        require(!(((0x20 * (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (arg0))) + ((0x04 + arg0) + 0x20) + 0x20) - ((0x20 * (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (arg0))) + ((0x04 + arg0) + 0x20))) < 0x20);
        require((0x20 * (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (arg0))) + (arg0 + 0x20) == (address((0x20 * (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (arg0))) + (arg0 + 0x20))));
        require(!(address((0x20 * (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (arg0))) + (arg0 + 0x20))), CustomError_a6c1146b());
        require(0x01 == (address((0x20 * (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (arg0))) + (arg0 + 0x20))), CustomError_a6c1146b());
        require(!(0x01 == (address((0x20 * (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (arg0))) + (arg0 + 0x20)))), CustomError_a6c1146b());
        var_e = address((0x20 * (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (arg0))) + (arg0 + 0x20));
        require(!(address(storage_map_l[var_e])), CustomError_6f3bdabb());
        var_e = 0x01;
        var_e = address((0x20 * (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (arg0))) + (arg0 + 0x20));
        storage_map_l[var_e] = (uint96(storage_map_l[var_e])) | (address(storage_map_l[var_e]));
        var_e = 0x01;
        storage_map_l[var_e] = (uint96(storage_map_l[var_e])) | (address((0x20 * (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (arg0))) + (arg0 + 0x20)));
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (arg0)), CustomError_a6c1146b());
        require(!(0 < (arg0)), CustomError_a6c1146b());
        require(0 < (arg0), CustomError_a6c1146b());
        var_e = address(msg.sender);
        require(!(uint64(storage_map_l[var_e])), CustomError_a6c1146b());
        var_e = msg.sender;
        storage_map_l[var_e] = (arg0);
        storage_map_l[var_e] = arg1;
        storage_map_l[var_e] = (uint64(arg2)) | (uint192(storage_map_l[var_e]));
        var_e = var_e;
        emit ChangedThreshold(msg.sender, arg1);
        emit RecoveryDelayChanged(msg.sender, uint64(storage_map_l[var_e]), uint64(arg2));
        var_e = msg.sender;
        storage_map_l[var_e] = (arg0);
        storage_map_l[var_e] = arg1;
        storage_map_l[var_e] = (uint64(arg2)) | (uint192(storage_map_l[var_e]));
        emit ChangedThreshold(msg.sender, arg1);
        emit RecoveryDelayChanged(msg.sender, 0x093a80, uint64(arg2));
        require(!(msg.sender == (address((0x20 * (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (arg0))) + (arg0 + 0x20)))), CustomError_a6c1146b());
        if (!address((0x20 * (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (arg0))) + (arg0 + 0x20))) {
        }
        require(!(uint64(arg2) < 0x3c), CustomError_4fbe5dba());
        require(arg1, CustomError_aabd5a09());
    }
    
    /// @custom:selector    0xc026e7ee
    /// @custom:signature   guardiansCount(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function guardiansCount(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return storage_map_j[var_a];
    }
    
    /// @custom:selector    0x4039ed55
    /// @custom:signature   Unresolved_4039ed55(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4039ed55(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x064e2d0e
    /// @custom:signature   Unresolved_064e2d0e(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_064e2d0e(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(arg3 == arg3);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_2d9ad53d(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_9a043ec1());
        require(var_c.length == var_c.length, CustomError_9a043ec1());
        require(var_c.length, CustomError_9a043ec1());
        require(0x01 == (address(msg.sender)), CustomError_bcee6f9b());
        require(!(0x01 == (address(msg.sender))), CustomError_bcee6f9b());
        require(0 - (arg1), CustomError_aabd5a09());
        require(!arg2, CustomError_aabd5a09());
        require(!(arg2 > (arg1)), CustomError_aabd5a09());
        require(!0 < (arg1));
        require(0 < (arg1));
        require(!(((0 + ((0x04 + arg1) + 0x20)) + 0x20) - (0 + ((0x04 + arg1) + 0x20))) < 0x20);
        require((0 + (arg1 + 0x20)) == (address(0 + (arg1 + 0x20))));
        require(!(address(0 + (arg1 + 0x20))), CustomError_f02e8ac1());
        require(0x01 == (address(0 + (arg1 + 0x20))), CustomError_f02e8ac1());
        require(!(0x01 == (address(0 + (arg1 + 0x20)))), CustomError_f02e8ac1());
        require(!0x01 > 0x01);
        require(!0x01 < (arg1));
        require(0x01 < (arg1));
        require(!(((0x20 + ((0x04 + arg1) + 0x20)) + 0x20) - (0x20 + ((0x04 + arg1) + 0x20))) < 0x20);
        require((0x20 + (arg1 + 0x20)) == (address(0x20 + (arg1 + 0x20))));
        require(address(0 + (arg1 + 0x20)) - (address(0x20 + (arg1 + 0x20))), CustomError_f02e8ac1());
        require(!(address(0 + (arg1 + 0x20)) == (address(arg0))), CustomError_f02e8ac1());
        if (!address(0 + (arg1 + 0x20))) {
        }
        address var_e = address(arg0);
        require(!0 < (arg1));
        require((arg1 + 0x20) == (address(arg1 + 0x20)));
        var_c = 0x20 + var_c;
        var_k = this.code[19014:19051];
        var_c = 0x40 + var_c;
        var_c = 0xc0 + var_c;
        var_e = storage_map_l[var_e];
        var_e = msg.sender;
        require(storage_map_l[var_e] - (keccak256(var_k)), CustomError_5f8a9c0b());
        var_e = storage_map_l[var_e];
        var_e = msg.sender;
        storage_map_l[var_e] = keccak256(var_k);
        emit RecoveryConfirmed(address(arg0), msg.sender, keccak256(var_k));
        require(!arg3, CustomError_8af69cf1());
        var_e = address(arg0);
        require(0 - storage_map_l[var_e], CustomError_8af69cf1());
        var_e = 0x01;
        var_e = address(arg0);
        require(!(address(storage_map_l[var_e])), CustomError_8af69cf1());
        require(!(!0x01 == (address(storage_map_l[var_e]))), CustomError_8af69cf1());
        require(!(!0x01 == (address(storage_map_l[var_e]))), CustomError_8af69cf1());
        require(!(0 < storage_map_l[var_e]), CustomError_8af69cf1());
        var_e = address(arg0);
        require(!uint64(storage_map_n[var_e]));
        require(0 > storage_map_l[var_e]);
        (bool success, bytes memory ret0) = address(arg0).getOwners(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(!var_c.length > 0xffffffffffffffff);
        require(((var_c + var_c.length) + 0x1f) < (var_c + ret0.length));
        require(!(var_ac) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (var_ad << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (var_ad << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        var_c = var_c + (uint248((0x20 + (var_ad << 0x05)) + 0x1f));
        require(!((var_c + var_c.length) + (var_ad << 0x05) + 0x20) > (var_c + ret0.length));
        require(!((var_c + var_c.length) + 0x20) < ((var_c + var_c.length) + (var_ad << 0x05) + 0x20));
        require(var_af == (address(var_af)));
        (bool success, bytes memory ret0) = address(arg0).getThreshold(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        var_e = address(arg0);
        require(!uint64(storage_map_l[var_e]));
        require(!(uint64(storage_map_l[var_e]) + (uint64(block.timestamp))) > 0xffffffffffffffff);
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_l[var_e] = 0;
        storage_map_o[var_e] = arg2;
        storage_map_n[var_e] = (uint64(storage_map_l[var_e] + (block.timestamp))) | (uint192(storage_map_n[var_e]));
        storage_map_p[var_e] = 0;
        var_e = keccak256(var_e) + 0x03;
        require(!(keccak256(var_e) + (storage_map_p[var_e])) > keccak256(var_e));
        require(!0 < (arg1));
        require(0 < (arg1));
        require(!(((0 + ((0x04 + arg1) + 0x20)) + 0x20) - (0 + ((0x04 + arg1) + 0x20))) < 0x20);
        var_e = address(arg0);
        storage_map_l[var_e] = keccak256(var_k);
        storage_map_l[var_e] = storage_map_l[var_e];
        storage_map_l[var_e] = storage_map_l[var_e] + 0x01;
        require(!0 < (arg1));
        emit RecoveryExecuted(address(arg0), keccak256(var_ap), arg2, storage_map_l[var_e], uint64(storage_map_l[var_e] + (block.timestamp)), 0);
        require(!(uint64(storage_map_n[var_e])), CustomError_8af69cf1());
        var_e = storage_map_l[var_e];
        var_e = address(storage_map_l[var_e]);
        if (storage_map_l[var_e] - (keccak256(var_k))) {
            var_e = address(storage_map_l[var_e]);
            if (!address(storage_map_l[var_e])) {
                if (!address(storage_map_l[var_e])) {
                    if (!0x01 < storage_map_l[var_e]) {
                        var_e = storage_map_l[var_e];
                        var_e = address(storage_map_l[var_e]);
                        require(storage_map_l[var_e] - (keccak256(var_k)), CustomError_aabd5a09());
                        var_e = address(storage_map_l[var_e]);
                        require(!(address(storage_map_l[var_e])), CustomError_aabd5a09());
                        require(!(0x01 < storage_map_l[var_e]), CustomError_aabd5a09());
                        require(storage_map_l[var_e] - (keccak256(var_k)), CustomError_aabd5a09());
                        var_e = storage_map_l[var_e];
                        var_e = address(storage_map_l[var_e]);
                        require(!(address(storage_map_l[var_e])), CustomError_aabd5a09());
                        var_e = address(storage_map_l[var_e]);
                        require(!(!0x01 == (address(storage_map_l[var_e]))), CustomError_aabd5a09());
                        require(!(!0x01 == (address(storage_map_l[var_e]))), CustomError_aabd5a09());
                        require(storage_map_l[var_e] - (keccak256(var_k)), CustomError_aabd5a09());
                        var_e = storage_map_l[var_e];
                        var_e = address(storage_map_l[var_e]);
                        require(!(address(storage_map_l[var_e])), CustomError_aabd5a09());
                        var_e = address(storage_map_l[var_e]);
                        require(!(!0x01 == (address(storage_map_l[var_e]))), CustomError_aabd5a09());
                        require(!(!0x01 == (address(storage_map_l[var_e]))), CustomError_aabd5a09());
                    }
                }
                var_e = address(storage_map_l[var_e]);
                require(storage_map_l[var_e] - (keccak256(var_k)), CustomError_aabd5a09());
                require(!(address(storage_map_l[var_e])), CustomError_aabd5a09());
            }
            var_e = address(storage_map_l[var_e]);
            require(!(address(storage_map_l[var_e])), CustomError_aabd5a09());
            require(!(address(storage_map_l[var_e])), CustomError_aabd5a09());
        }
        require(arg2, CustomError_aabd5a09());
        var_e = address(msg.sender);
        require(!(!address(storage_map_l[var_e])), CustomError_bcee6f9b());
    }
    
    /// @custom:selector    0x0728e1e7
    /// @custom:signature   Unresolved_0728e1e7(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_0728e1e7(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!arg3 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x6be843f1
    /// @custom:signature   Unresolved_6be843f1(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_6be843f1(uint256 arg0, uint256 arg1) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!0 < (arg0));
        require(0 < (arg0));
        require(!((arg0 + 0x20) + ((arg0 + 0x20) + 0)) > 0xffffffffffffffff);
        require(0x01 - block.chainid, CustomError_d21eab37());
        require(0x38 - block.chainid, CustomError_d21eab37());
        require(0x01 - block.chainid, CustomError_d21eab37());
        require(0x38 - block.chainid, CustomError_d21eab37());
        require(!0x98f3c9e6e3face36baad05fe09d375ef1464288b, CustomError_d21eab37());
        require(0x98f3c9e6e3face36baad05fe09d375ef1464288b, CustomError_d21eab37());
        var_m = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_m); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!((var_a + ret0.length) - var_a) < 0x60);
        require(!var_a.length > 0xffffffffffffffff);
        require(!((var_a + ret0.length) - (var_a + var_a.length)) < 0x0160);
        require(!((var_a + 0x0160) < var_a) | ((var_a + 0x0160) > 0xffffffffffffffff));
        require(var_s == (bytes1(var_s)));
        require(var_u == (uint32(var_u)));
        require(0x92 - block.chainid, CustomError_d21eab37());
        require(!0x98f3c9e6e3face36baad05fe09d375ef1464288b, CustomError_d21eab37());
        require(0x98f3c9e6e3face36baad05fe09d375ef1464288b, CustomError_d21eab37());
        var_m = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).parseAndVerifyVM(var_m); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!((var_a + ret0.length) - var_a) < 0x60);
        require(!var_a.length > 0xffffffffffffffff);
        require(!((var_a + ret0.length) - (var_a + var_a.length)) < 0x0160);
        require(!((var_a + 0x0160) < var_a) | ((var_a + 0x0160) > 0xffffffffffffffff));
        require(var_s == (bytes1(var_s)));
        if (0x8f - block.chainid) {
            if (!0x98f3c9e6e3face36baad05fe09d375ef1464288b) {
            }
            if (0x92 - block.chainid) {
                if (0x01 - block.chainid) {
                    if (0x38 - block.chainid) {
                        require(0x92 - block.chainid);
                        require(0x01 - block.chainid);
                    }
                }
                require(0x38 - block.chainid);
                require(0x92 - block.chainid);
                require(0x01 - block.chainid);
                require(0x38 - block.chainid);
                require(0x92 - block.chainid);
            }
        }
    }
    
    /// @custom:selector    0x315a7af3
    /// @custom:signature   finalizeRecovery(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function finalizeRecovery(address arg0) public {
        require(arg0 == (address(arg0)));
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_2d9ad53d(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_9a043ec1());
        require(var_c.length == var_c.length, CustomError_9a043ec1());
        require(var_c.length, CustomError_9a043ec1());
        address var_e = address(arg0);
        var_c = 0x20 + (var_c + (0x20 * (storage_map_p[var_e])));
        require(!(storage_map_p[var_e]), CustomError_4ff3a202());
        var_e = keccak256(var_e) + 0x03;
        require((var_c + 0x20) + (0x20 * (storage_map_p[var_e])) > (0x20 + (var_c + 0x20)), CustomError_4ff3a202());
        require(0 - (uint64(var_l)), CustomError_4ff3a202());
        require(!(block.timestamp < (uint64(var_l))), CustomError_4ff3a202());
        (bool success, bytes memory ret0) = address(arg0).getOwners(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(!var_c.length > 0xffffffffffffffff);
        require(((var_c + var_c.length) + 0x1f) < (var_c + ret0.length));
        require(!(var_m) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (var_o << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (var_o << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        var_c = var_c + (uint248((0x20 + (var_o << 0x05)) + 0x1f));
        require(!((var_c + var_c.length) + (var_o << 0x05) + 0x20) > (var_c + ret0.length));
        require(!((var_c + var_c.length) + 0x20) < ((var_c + var_c.length) + (var_o << 0x05) + 0x20));
        require(var_q == (address(var_q)));
        require(0 - var_c.length);
        (bool success, bytes memory ret0) = address(arg0).getThreshold(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        var_e = address(arg0);
        require(keccak256(var_w) == storage_map_l[var_e]);
        var_e = address(arg0);
        storage_map_l[var_e] = 0;
        storage_map_o[var_e] = 0;
        storage_map_n[var_e] = uint192(storage_map_n[var_e]);
        storage_map_p[var_e] = 0;
        var_e = keccak256(var_e) + 0x03;
        require(!(keccak256(var_e) + (storage_map_p[var_e])) > keccak256(var_e));
        var_e = address(arg0);
        storage_map_l[var_e] = 0;
        storage_map_l[var_e] = 0;
        var_e = address(arg0);
        require(storage_map_l[var_e] + 0x01);
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_l[var_e] = 0x01 + storage_map_l[var_e];
        var_e = address(arg0);
        storage_map_l[var_e] = (uint64(block.timestamp)) | (uint192(storage_map_l[var_e]));
        var_e = 0x01 + storage_map_l[var_e];
        storage_map_l[var_e] = block.chainid;
        storage_map_o[var_e] = (address(arg0)) | (uint96(storage_map_o[var_e]));
        storage_map_n[var_e] = 0x01 + storage_map_l[var_e];
        storage_map_p[var_e] = storage_map_l[var_e];
        storage_map_q[var_e] = (uint64(block.timestamp)) | (uint192(storage_map_q[var_e]));
        var_e = address(arg0);
        require(!uint64(storage_map_l[var_e]));
        storage_map_q[var_e] = (uint192(storage_map_q[var_e])) | (0x010000000000000000 * (uint64(storage_map_l[var_e])));
        storage_map_r[var_e] = keccak256(var_w);
        var_e = address(arg0);
        require(!storage_map_l[var_e] > 0xffffffffffffffff);
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + (0x20 + (0x20 * storage_map_l[var_e]));
        require(!storage_map_l[var_e]);
        var_w = msg.data[4:4];
        var_e = 0x01;
        require(!address(storage_map_l[var_e]));
        require(0x01 == (address(storage_map_l[var_e])));
        require(0x01 == (address(storage_map_l[var_e])));
        var_e = address(arg0);
        var_c = ((0x20 + var_c) + 0x40) + 0x20;
        storage_map_s[var_e] = keccak256(var_w);
        storage_map_t[var_e] = var_ac;
        require(!0 < (var_ad));
        require(0 < (var_ae));
        var_c = 0x84 + var_c;
        address var_an = address(arg0);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_468721a7(var_an); // call
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_a90a866d());
        require(var_c.length == var_c.length, CustomError_a90a866d());
        require(var_c.length, CustomError_a90a866d());
        require(0 < (var_ae));
        require(address(var_ag) == (address(var_au)));
        require(0 < (var_ae));
        require(!0x01 < (var_ae));
        require(0x01 < (var_ae));
        var_c = 0x64 + var_c;
        address var_aw = address(arg0);
        var_an = 0;
        var_ao = 0x80;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_468721a7(var_aw, var_an, var_ao); // call
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_a90a866d());
        require(var_c.length == var_c.length, CustomError_a90a866d());
        require(var_c.length, CustomError_a90a866d());
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        (bool success, bytes memory ret0) = address(arg0).getThreshold(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == (var_ay));
        require(!0 < (var_ae));
        emit RecoveryFinalized(address(arg0), keccak256(var_ba), var_ac, storage_map_l[var_e]);
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        if (!0 < storage_map_l[var_e]) {
        }
        if (!address(storage_map_l[var_e])) {
        }
    }
    
    /// @custom:selector    0xc839b56c
    /// @custom:signature   setRecoveryDelay(uint64 arg0) public
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function setRecoveryDelay(uint64 arg0) public {
        require(arg0 == (uint64(arg0)));
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(msg.sender).Unresolved_2d9ad53d(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_9a043ec1());
        require(var_c.length == var_c.length, CustomError_9a043ec1());
        require(var_c.length, CustomError_9a043ec1());
        address var_e = msg.sender;
        require(!(uint64(storage_map_k[var_e])), CustomError_122d82d6());
        require(uint64(arg0) < 0x3c, CustomError_4fbe5dba());
        require(!(uint64(arg0) > 0xbbf81e00), CustomError_4fbe5dba());
        var_e = address(msg.sender);
        require(!(uint64(storage_map_l[var_e])), CustomError_4fbe5dba());
        var_e = msg.sender;
        storage_map_l[var_e] = (uint64(arg0)) | (uint192(storage_map_l[var_e]));
        require(storage_map_l[var_e] + 0x01, CustomError_4fbe5dba());
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_l[var_e] = 0x01 + storage_map_l[var_e];
        var_e = var_e;
        emit NonceInvalidated(msg.sender, 0x01 + storage_map_l[var_e]);
        emit RecoveryDelayChanged(msg.sender, uint64(storage_map_l[var_e]), uint64(arg0));
        var_e = msg.sender;
        storage_map_l[var_e] = (uint64(arg0)) | (uint192(storage_map_l[var_e]));
        require(storage_map_l[var_e] + 0x01, CustomError_4fbe5dba());
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_l[var_e] = 0x01 + storage_map_l[var_e];
        var_e = var_e;
        emit NonceInvalidated(msg.sender, 0x01 + storage_map_l[var_e]);
        emit RecoveryDelayChanged(msg.sender, 0x093a80, uint64(arg0));
        require(!(uint64(arg0) < 0x3c), CustomError_4fbe5dba());
    }
    
    /// @custom:selector    0xe777efc8
    /// @custom:signature   consumedProofs(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function consumedProofs(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_m[var_b]));
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   domainSeparator() public view returns (uint256)
    function domainSeparator() public view returns (uint256) {
        var_c = this.code[19014:19051];
        var_a = 0x40 + var_a;
        return keccak256(var_c);
    }
    
    /// @custom:selector    0xb1f85f69
    /// @custom:signature   executeRecovery(address arg0, address[] arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function executeRecovery(address arg0, address[] arg1, uint256 arg2) public {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_2d9ad53d(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_9a043ec1());
        require(var_c.length == var_c.length, CustomError_9a043ec1());
        require(var_c.length, CustomError_9a043ec1());
        require(0 - (arg1), CustomError_aabd5a09());
        require(!arg2, CustomError_aabd5a09());
        require(!(arg2 > (arg1)), CustomError_aabd5a09());
        require(!0 < (arg1));
        require(0 < (arg1));
        require(!(((0 + ((0x04 + arg1) + 0x20)) + 0x20) - (0 + ((0x04 + arg1) + 0x20))) < 0x20);
        require((0 + (arg1 + 0x20)) == (address(0 + (arg1 + 0x20))));
        require(!(address(0 + (arg1 + 0x20))), CustomError_f02e8ac1());
        require(0x01 == (address(0 + (arg1 + 0x20))), CustomError_f02e8ac1());
        require(!(0x01 == (address(0 + (arg1 + 0x20)))), CustomError_f02e8ac1());
        require(!0x01 > 0x01);
        require(!0x01 < (arg1));
        require(0x01 < (arg1));
        require(!(((0x20 + ((0x04 + arg1) + 0x20)) + 0x20) - (0x20 + ((0x04 + arg1) + 0x20))) < 0x20);
        require((0x20 + (arg1 + 0x20)) == (address(0x20 + (arg1 + 0x20))));
        require(address(0 + (arg1 + 0x20)) - (address(0x20 + (arg1 + 0x20))), CustomError_f02e8ac1());
        require(!(address(0 + (arg1 + 0x20)) == (address(arg0))), CustomError_f02e8ac1());
        if (!address(0 + (arg1 + 0x20))) {
        }
        address var_e = address(arg0);
        require(!0 < (arg1));
        require((arg1 + 0x20) == (address(arg1 + 0x20)));
        var_c = 0x20 + var_c;
        var_k = this.code[19014:19051];
        var_c = 0x40 + var_c;
        var_c = 0xc0 + var_c;
        var_e = address(arg0);
        require(0 - storage_map_l[var_e], CustomError_8af69cf1());
        var_e = 0x01;
        var_e = address(arg0);
        require(!(address(storage_map_l[var_e])), CustomError_8af69cf1());
        require(!(!0x01 == (address(storage_map_l[var_e]))), CustomError_8af69cf1());
        require(!(!0x01 == (address(storage_map_l[var_e]))), CustomError_8af69cf1());
        require(!(0 < storage_map_l[var_e]), CustomError_8af69cf1());
        var_e = address(arg0);
        require(!uint64(storage_map_n[var_e]));
        require(0 > storage_map_l[var_e]);
        (bool success, bytes memory ret0) = address(arg0).getOwners(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(!var_c.length > 0xffffffffffffffff);
        require(((var_c + var_c.length) + 0x1f) < (var_c + ret0.length));
        require(!(var_ac) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (var_ad << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (var_ad << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        var_c = var_c + (uint248((0x20 + (var_ad << 0x05)) + 0x1f));
        require(!((var_c + var_c.length) + (var_ad << 0x05) + 0x20) > (var_c + ret0.length));
        require(!((var_c + var_c.length) + 0x20) < ((var_c + var_c.length) + (var_ad << 0x05) + 0x20));
        require(var_af == (address(var_af)));
        (bool success, bytes memory ret0) = address(arg0).getThreshold(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        var_e = address(arg0);
        require(!uint64(storage_map_l[var_e]));
        require(!(uint64(storage_map_l[var_e]) + (uint64(block.timestamp))) > 0xffffffffffffffff);
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_l[var_e] = 0;
        storage_map_o[var_e] = arg2;
        storage_map_n[var_e] = (uint64(storage_map_l[var_e] + (block.timestamp))) | (uint192(storage_map_n[var_e]));
        storage_map_p[var_e] = 0;
        var_e = keccak256(var_e) + 0x03;
        require(!(keccak256(var_e) + (storage_map_p[var_e])) > keccak256(var_e));
        require(!0 < (arg1));
        require(0 < (arg1));
        require(!(((0 + ((0x04 + arg1) + 0x20)) + 0x20) - (0 + ((0x04 + arg1) + 0x20))) < 0x20);
        var_e = address(arg0);
        storage_map_l[var_e] = keccak256(var_k);
        storage_map_l[var_e] = storage_map_l[var_e];
        storage_map_l[var_e] = storage_map_l[var_e] + 0x01;
        require(!0 < (arg1));
        emit RecoveryExecuted(address(arg0), keccak256(var_ap), arg2, storage_map_l[var_e], uint64(storage_map_l[var_e] + (block.timestamp)), 0);
        require(!(uint64(storage_map_n[var_e])), CustomError_8af69cf1());
        var_e = storage_map_l[var_e];
        var_e = address(storage_map_l[var_e]);
        if (storage_map_l[var_e] - (keccak256(var_k))) {
            var_e = address(storage_map_l[var_e]);
            if (!address(storage_map_l[var_e])) {
                if (!address(storage_map_l[var_e])) {
                    if (!0x01 < storage_map_l[var_e]) {
                        var_e = storage_map_l[var_e];
                        var_e = address(storage_map_l[var_e]);
                        if (storage_map_l[var_e] - (keccak256(var_k))) {
                            var_e = address(storage_map_l[var_e]);
                            if (!address(storage_map_l[var_e])) {
                                if (0x01 == (address(storage_map_l[var_e]))) {
                                    require(storage_map_l[var_e] - (keccak256(var_k)), CustomError_aabd5a09());
                                    var_e = storage_map_l[var_e];
                                    var_e = address(storage_map_l[var_e]);
                                    require(!(address(storage_map_l[var_e])), CustomError_aabd5a09());
                                    var_e = address(storage_map_l[var_e]);
                                    require(!(0x01 < storage_map_l[var_e]), CustomError_aabd5a09());
                                    require(storage_map_l[var_e] - (keccak256(var_k)), CustomError_aabd5a09());
                                    require(!(address(storage_map_l[var_e])), CustomError_aabd5a09());
                                    var_e = storage_map_l[var_e];
                                    var_e = address(storage_map_l[var_e]);
                                    require(!(!0x01 == (address(storage_map_l[var_e]))), CustomError_aabd5a09());
                                    var_e = address(storage_map_l[var_e]);
                                    require(storage_map_l[var_e] - (keccak256(var_k)), CustomError_aabd5a09());
                                    require(!(address(storage_map_l[var_e])), CustomError_aabd5a09());
                                }
                            }
                            require(!(!0x01 == (address(storage_map_l[var_e]))), CustomError_aabd5a09());
                        }
                        var_e = address(storage_map_l[var_e]);
                        require(!(!0x01 == (address(storage_map_l[var_e]))), CustomError_aabd5a09());
                        require(storage_map_l[var_e] - (keccak256(var_k)), CustomError_aabd5a09());
                        require(!(address(storage_map_l[var_e])), CustomError_aabd5a09());
                        var_e = storage_map_l[var_e];
                        var_e = address(storage_map_l[var_e]);
                        require(!(address(storage_map_l[var_e])), CustomError_aabd5a09());
                        var_e = address(storage_map_l[var_e]);
                        require(!(!0x01 == (address(storage_map_l[var_e]))), CustomError_aabd5a09());
                        require(!(!0x01 == (address(storage_map_l[var_e]))), CustomError_aabd5a09());
                    }
                    require(storage_map_l[var_e] - (keccak256(var_k)), CustomError_aabd5a09());
                }
                require(!(address(storage_map_l[var_e])), CustomError_aabd5a09());
            }
            var_e = address(storage_map_l[var_e]);
            require(!(!0x01 == (address(storage_map_l[var_e]))), CustomError_aabd5a09());
            require(!(address(storage_map_l[var_e])), CustomError_aabd5a09());
        }
        require(arg2, CustomError_aabd5a09());
    }
    
    /// @custom:selector    0xc86ec2bf
    /// @custom:signature   threshold(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function threshold(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return storage_map_j[var_a];
    }
    
    /// @custom:selector    0xefa42c1b
    /// @custom:signature   Unresolved_efa42c1b(address arg0, uint256 arg1) public payable returns (uint64)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_efa42c1b(address arg0, uint256 arg1) public payable returns (uint64) {
        require(arg0 == (address(arg0)));
        require(0 - arg1, CustomError_7f0cedc1());
        var_a = arg1;
        address var_b = keccak256(var_a);
        var_c = 0x20 + (var_c + (0x20 * (storage_map_aa[var_a])));
        require(!(storage_map_aa[var_a]), CustomError_7f0cedc1());
        var_a = var_b + 0x07;
        require((var_c + 0x20) + (0x20 * (storage_map_aa[var_a])) > (0x20 + (var_c + 0x20)), CustomError_7f0cedc1());
        require(!(address(var_p) == (address(arg0))), CustomError_7f0cedc1());
        require(!(!(address(var_p)) == (address(arg0))), CustomError_7f0cedc1());
        require(0x01 - block.chainid, CustomError_d21eab37());
        require(0x38 - block.chainid, CustomError_d21eab37());
        require(0x98f3c9e6e3face36baad05fe09d375ef1464288b, CustomError_d21eab37());
        require(!0 < (var_aj));
        var_c = (((0x20 + var_c) + 0x40) + 0x0140) + 0x20;
        address var_an = 0;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).{ value: msg.value }Unresolved_b19a437e(var_an); // call
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == (uint64(var_c.length)));
        emit Event_d6603c7b(address(arg0), arg1, uint64(var_c.length));
        return uint64(var_c.length);
        require(0x92 - block.chainid, CustomError_d21eab37());
        require(0x8f - block.chainid, CustomError_d21eab37());
        require(0, CustomError_d21eab37());
    }
    
    /// @custom:selector    0x28bb4809
    /// @custom:signature   recoveryPeriod(address arg0) public view returns (uint64)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function recoveryPeriod(address arg0) public view returns (uint64) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        require(!uint64(storage_map_j[var_a]));
        return uint64(storage_map_j[var_a]);
        return 0x093a80;
    }
    
    /// @custom:selector    0x0ba234d6
    /// @custom:signature   cancelRecovery() public
    function cancelRecovery() public {
        address var_a = msg.sender;
        require(0 - (uint64(storage_map_ac[var_a])), CustomError_8a60636c());
        var_a = msg.sender;
        storage_map_j[var_a] = 0;
        storage_map_u[var_a] = 0;
        storage_map_v[var_a] = uint192(storage_map_v[var_a]);
        storage_map_w[var_a] = 0;
        var_a = keccak256(var_a) + 0x03;
        require(!(keccak256(var_a) + (storage_map_w[var_a]) > keccak256(var_a)), CustomError_8a60636c());
        var_a = msg.sender;
        storage_map_j[var_a] = 0;
        storage_map_j[var_a] = 0;
        emit RecoveryCanceled(msg.sender, storage_map_j[var_a]);
    }
    
    /// @custom:selector    0x5f19df08
    /// @custom:signature   getRecoveryHash(address arg0, address[] arg1, uint256 arg2, uint256 arg3) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function getRecoveryHash(address arg0, address[] arg1, uint256 arg2, uint256 arg3) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!0 < (arg1));
        require((arg1 + 0x20) == (address(arg1 + 0x20)));
        uint256 var_b = 0x20 + var_b;
        var_f = this.code[19014:19051];
        var_b = 0x40 + var_b;
        var_b = 0xc0 + var_b;
        return keccak256(var_f);
    }
    
    /// @custom:selector    0xf18858ab
    /// @custom:signature   getGuardians(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getGuardians(address arg0) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        if (!storage_map_j[var_a] > 0xffffffffffffffff) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            address var_e = var_e + (0x20 + (0x20 * storage_map_j[var_a]));
            if (!storage_map_j[var_a]) {
                var_a = 0x01;
                require(!storage_map_j[var_a] > 0xffffffffffffffff);
                require(!storage_map_j[var_a]);
                require(!address(storage_map_j[var_a]));
                return abi.encodePacked(0x20, var_e.length);
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                require(0x01 == (address(storage_map_j[var_a])));
            }
            require(0x01 == (address(storage_map_j[var_a])));
        }
    }
    
    /// @custom:selector    0x4f9a28b9
    /// @custom:signature   getRecoveryRequest(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getRecoveryRequest(address arg0) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        address var_f = address(arg0);
        var_a = 0x20 + (var_a + (0x20 * (storage_map_ag[var_f])));
        require(!storage_map_ag[var_f]);
        var_f = keccak256(var_f) + 0x03;
        require((var_a + 0x20) + (0x20 * (storage_map_ag[var_f])) > (0x20 + (var_a + 0x20)));
        require(!0 < (var_u));
        return abi.encodePacked(0x20, var_a.length, var_v, uint64(var_w), 0x80, var_x);
    }
    
    /// @custom:selector    0x5a57b46f
    /// @custom:signature   invalidateNonce() public
    function invalidateNonce() public {
        address var_a = msg.sender;
        if (storage_map_j[var_a] + 0x01) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            storage_map_j[var_a] = 0x01 + storage_map_j[var_a];
            var_a = var_a;
            emit NonceInvalidated(msg.sender, 0x01 + storage_map_j[var_a]);
        }
    }
    
    /// @custom:selector    0xbe0e54d7
    /// @custom:signature   addGuardianWithThreshold(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function addGuardianWithThreshold(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(msg.sender).Unresolved_2d9ad53d(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_9a043ec1());
        require(var_c.length == var_c.length, CustomError_9a043ec1());
        require(var_c.length, CustomError_9a043ec1());
        address var_e = msg.sender;
        require(!(uint64(storage_map_k[var_e])), CustomError_122d82d6());
        require(!(address(arg0)), CustomError_a6c1146b());
        require(0x01 == (address(arg0)), CustomError_a6c1146b());
        require(!(0x01 == (address(arg0))), CustomError_a6c1146b());
        var_e = address(arg0);
        require(!(address(storage_map_l[var_e])), CustomError_6f3bdabb());
        var_e = msg.sender;
        require(!(0x01 > (storage_map_l[var_e] + 0x01)), CustomError_aabd5a09());
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!arg1, CustomError_aabd5a09());
        require(!(arg1 > (storage_map_l[var_e] + 0x01)), CustomError_aabd5a09());
        var_e = 0x01;
        require(address(storage_map_l[var_e]), CustomError_aabd5a09());
        var_e = 0x01;
        var_e = address(arg0);
        storage_map_l[var_e] = (uint96(storage_map_l[var_e])) | (address(storage_map_l[var_e]));
        storage_map_l[var_e] = (address(arg0)) | (uint96(storage_map_l[var_e]));
        var_e = msg.sender;
        storage_map_l[var_e] = storage_map_l[var_e] + 0x01;
        emit GuardianAdded(msg.sender, address(arg0));
        var_e = msg.sender;
        require(arg1 == storage_map_l[var_e], CustomError_aabd5a09());
        var_e = msg.sender;
        storage_map_l[var_e] = arg1;
        emit ChangedThreshold(msg.sender, arg1);
        var_e = msg.sender;
        require(storage_map_l[var_e] + 0x01, CustomError_aabd5a09());
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_l[var_e] = 0x01 + storage_map_l[var_e];
        var_e = var_e;
        emit NonceInvalidated(msg.sender, 0x01 + storage_map_l[var_e]);
        require(arg1, CustomError_aabd5a09());
        require(!(msg.sender == (address(arg0))), CustomError_a6c1146b());
        if (!address(arg0)) {
        }
    }
    
    /// @custom:selector    0x4dfdec04
    /// @custom:signature   recoveryOwnerStateHash(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function recoveryOwnerStateHash(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return storage_map_j[var_a];
    }
    
    /// @custom:selector    0xd4ee9734
    /// @custom:signature   Unresolved_d4ee9734(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d4ee9734(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x26429217
    /// @custom:signature   Unresolved_26429217(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_26429217(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_m[var_b];
    }
}