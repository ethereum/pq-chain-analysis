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
    uint256 public constant BPS_BASE = 10000;
    uint256 public constant unresolved_313ce567 = 8;
    uint256 public constant unresolved_75b238fc = 74447917106227587185069542233768419360415527974423666340979253117352358844277;
    uint256 public constant unresolved_a217fddf = 0;
    
    bytes store_g; // storage slot: 0x01
    bytes store_e; // storage slot: arg0
    bytes store_r; // storage slot: msg.data[0x04 + arg0 + 0x20]
    bytes32 store_o; // storage slot: arg0 << 0x60 | uint8(arg2)
    bytes32 store_p; // storage slot: arg0 << 0x60 | msg.data[arg1 + 0x24 + 0x20]
    bytes32 store_q; // storage slot: arg0 << 0x60 | var_k
    uint56 store_m; // storage slot: arg0 << 0x60 | uint8(arg2)
    uint56 store_n; // storage slot: arg0 << 0x60 | uint8(arg2)
    
    mapping(uint256 => mapping(address => bytes32)) storage_map_l; // storage slot: 0x00
    mapping(bytes32 => bytes) storage_map_a; // storage slot: 0x02
    mapping(bytes32 => bytes32) storage_map_f; // storage slot: 0x03
    mapping(uint256 => bytes) storage_map_j; // storage slot: 0x04
    mapping(uint256 => bytes32) storage_map_b; // storage slot: 0x05
    mapping(uint256 => bytes32) storage_map_c; // storage slot: 0x06
    mapping(address => uint8) storage_map_i; // storage slot: 0x07
    mapping(address => bytes32) storage_map_d; // storage slot: 0x08
    mapping(bytes32 => bytes32) storage_map_h; // storage slot: 0x0b
    mapping(address => uint8) storage_map_k; // storage slot: 0x7d7ffb7a348e1c6a02869081a26547b49160dd3df72d1d75a570eb9b698292ec
    
    error TimeMsOverflow(uint256);
    event Event_2f878811();
    event Event_3595cc7f();
    event Event_f6391f5c();
    event PendingStateGuardDeleted(bytes32);
    event PriceGuardUpdated(bytes32, uint128, uint128);
    event PusherRevoked(address, address);
    event StateGuardPending(bytes32, address);
    event StateGuardUpdated(bytes32, address);
    
    /// @custom:selector    0x39432629
    /// @custom:signature   acceptStateGuardRole(bytes32 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function acceptStateGuardRole(bytes32 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(storage_map_a[arg0], CustomError_4e054b40());
        require(msg.sender == storage_map_b[arg0].field_0, CustomError_9027ce0a());
        storage_map_b[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_b[arg0];
        storage_map_c[arg0] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[arg0];
        emit StateGuardUpdated(arg0, msg.sender);
    }
    
    /// @custom:selector    0xba3f48e4
    /// @custom:signature   allowPushers(uint256 arg0, address[] arg1, bytes[] arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function allowPushers(uint256 arg0, address[] arg1, bytes[] arg2) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(arg2 + 0x23 < msg.data.length);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg2] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg2] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (var_d << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(arg2 + (msg.data[0x04 + arg2] << 0x05) + 0x24 <= msg.data.length);
            if (arg2 + 0x24 < arg2 + (msg.data[0x04 + arg2] << 0x05) + 0x24) {
                require(msg.data[arg2 + 0x24] <= 0xffffffffffffffff);
                require(arg2 + msg.data[arg2 + 0x24] + 0x43 < msg.data.length);
                if (msg.data[arg2 + msg.data[arg2 + 0x24] + 0x24] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[arg2 + msg.data[arg2 + 0x24] + 0x24]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[arg2 + msg.data[arg2 + 0x24] + 0x24]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                    require(arg2 + msg.data[arg2 + 0x24] + 0x44 + msg.data[arg2 + msg.data[arg2 + 0x24] + 0x24] > msg.data.length);
                }
            } else {
                require(block.timestamp <= arg0, CustomError_559895a3());
                require(!(msg.data[0x04 + arg1] - var_f));
                if (0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg1]) {
                    require(!(msg.data[0x04 + arg1 + 0x20] - address(msg.data[0x04 + arg1 + 0x20])));
                    if (address(msg.data[0x04 + arg1 + 0x20]) == storage_map_d[address(msg.data[0x04 + arg1 + 0x20])].field_0) {
                        revert CustomError_82ba25e5();
                    } else {
                        revert CustomError_e200a9fd();
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x1e2eaeaf
    /// @custom:signature   extsload(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function extsload(bytes32 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        return store_e;
    }
    
    /// @custom:selector    0x35fd631a
    /// @custom:signature   extsload(bytes32 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function extsload(bytes32 arg0, uint256 arg1) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        return abi.encodePacked(0x20, arg1);
    }
    
    /// @custom:selector    0x89f7d2cc
    /// @custom:signature   getCompressedOracle(bytes32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getCompressedOracle(bytes32 arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (!(var_a + 0x60 > 0xffffffffffffffff | var_a + 0x60 < var_a)) {
            uint256 var_a = var_a + 0x60;
            if (!(var_a + 0x60 > 0xffffffffffffffff | var_a + 0x60 < var_a)) {
                uint256 var_a = var_a + 0x60;
                require(storage_map_a[arg0], CustomError_4e054b40());
                if (!(var_a + 0x60 > 0xffffffffffffffff | var_a + 0x60 < var_a)) {
                    uint256 var_a = var_a + 0x60;
                    if (storage_map_f[arg0].field_2 >> 0x01 < 0x20 != (storage_map_f[arg0].field_2 & 0x01) && (0x01 == (storage_map_f[arg0].field_2 & 0x01) && !(var_a + (var_a + 0x20 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (var_a + 0x20 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a))) {
                        uint256 var_a = var_a + (var_a + 0x20 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        if (!address(var_p >> 0x60)) {
                            return abi.encodePacked(uint32(var_r), uint8(var_t), uint8(var_o), 0);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x3f4e4251
    /// @custom:signature   getOracleCount() public view returns (uint256)
    function getOracleCount() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_g;
    }
    
    /// @custom:selector    0xb5e4b813
    /// @custom:signature   getOracleData(bytes32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getOracleData(bytes32 arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (!(var_a + 0x80 > 0xffffffffffffffff | var_a + 0x80 < var_a)) {
            uint256 var_a = var_a + 0x80;
            if (!(var_a + 0x60 > 0xffffffffffffffff | var_a + 0x60 < var_a)) {
                uint256 var_a = var_a + 0x60;
                require(storage_map_a[arg0], CustomError_4e054b40());
                if (!(var_a + 0x60 > 0xffffffffffffffff | var_a + 0x60 < var_a)) {
                    uint256 var_a = var_a + 0x60;
                    if (storage_map_f[arg0].field_2 >> 0x01 < 0x20 != (storage_map_f[arg0].field_2 & 0x01) && (0x01 == (storage_map_f[arg0].field_2 & 0x01) && !(var_a + (var_a + 0x20 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (var_a + 0x20 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a))) {
                        uint256 var_a = var_a + (var_a + 0x20 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        if (!(var_a + 0x80 > 0xffffffffffffffff | var_a + 0x80 < var_a)) {
                            uint256 var_a = var_a + 0x80;
                            if (!address(var_u >> 0x60)) {
                                return abi.encodePacked(uint64(var_w), uint16(var_y), uint16(var_t), uint56(var_ab));
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xeeb8e988
    /// @custom:signature   getOracleInfo(bytes32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getOracleInfo(bytes32 arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (!(var_a + 0x60 > 0xffffffffffffffff | var_a + 0x60 < var_a)) {
            uint256 var_a = var_a + 0x60;
            require(storage_map_a[arg0], CustomError_4e054b40());
            if (!(var_a + 0x60 > 0xffffffffffffffff | var_a + 0x60 < var_a)) {
                uint256 var_a = var_a + 0x60;
                if (storage_map_f[arg0].field_2 >> 0x01 < 0x20 != (storage_map_f[arg0].field_2 & 0x01)) {
                    if (0x01 == (storage_map_f[arg0].field_2 & 0x01)) {
                        if (!(var_a + (var_a + 0x20 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (var_a + 0x20 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                            uint256 var_a = var_a + (var_a + 0x20 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            return abi.encodePacked(0x20, address(var_n), address(var_p), 0x60, var_t);
                        }
                    } else {
                        if (!(var_a + (0 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                            uint256 var_a = var_a + (0 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            return abi.encodePacked(0x20, address(var_n), address(var_p), 0x60, var_t);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x38a43b07
    /// @custom:signature   getSlotLayout(bytes32 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getSlotLayout(bytes32 arg0) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
    }
    
    /// @custom:selector    0x790d7aae
    /// @custom:signature   isFeedActive(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isFeedActive(bytes32 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(storage_map_a[arg0], CustomError_4e054b40());
        if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
            uint256 var_d = var_d + 0x60;
            if (storage_map_f[arg0].field_2 >> 0x01 < 0x20 != (storage_map_f[arg0].field_2 & 0x01) && (0x01 == (storage_map_f[arg0].field_2 & 0x01) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d))) {
                uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (storage_map_h[var_i >> 0x60 << 0x60 | var_i] & 0x80) {
                    return uint8(0x01 << uint8(var_i) & (0x0f & storage_map_h[var_i >> 0x60 << 0x60 | var_i]));
                } else {
                    if (!(var_d + 0x40 > 0xffffffffffffffff | var_d + 0x40 < var_d)) {
                        if (uint8(var_i) < storage_map_i[address(var_i >> 0x60)].field_0) {
                            return uint8(0x01 << uint8(var_i) & 0x0f);
                        } else {
                            if (uint8(var_i) == storage_map_i[address(var_i >> 0x60)].field_0) {
                                if ((0x01 << storage_map_i[address(var_i >> 0x60)].field_8) + type(uint256).max <= 0x01 << storage_map_i[address(var_i >> 0x60)].field_8) {
                                    return uint8(0x01 << uint8(var_i) & uint8((0x01 << storage_map_i[address(var_i >> 0x60)].field_8) + type(uint256).max));
                                }
                            } else {
                                return uint8(0x01 << uint8(var_i) & 0);
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x18892f46
    /// @custom:signature   namespaceRemapping(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function namespaceRemapping(address arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_d[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x9214554d
    /// @custom:signature   oracleInfo(bytes32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function oracleInfo(bytes32 arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (storage_map_f[arg0].field_2 >> 0x01 < 0x20 != (storage_map_f[arg0].field_2 & 0x01)) {
            if (0x01 == (storage_map_f[arg0].field_2 & 0x01)) {
                if (!(var_e + (var_e + 0x20 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (var_e + 0x20 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
                    uint256 var_e = var_e + (var_e + 0x20 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    return abi.encodePacked(storage_map_f[arg0].field_0, storage_map_f[arg0].field_1.field_0, 0x60, var_j);
                }
            } else {
                if (!(var_e + (0 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (0 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
                    var_a = storage_map_f[arg0].field_0;
                    var_b = storage_map_f[arg0].field_1.field_0;
                    return abi.encodePacked(var_a, var_b, 0x60, var_j);
                }
            }
        }
    }
    
    /// @custom:selector    0x3a0416e5
    /// @custom:signature   pendingStateGuard(bytes32 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function pendingStateGuard(bytes32 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_b[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x88f3543a
    /// @custom:signature   price(bytes32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function price(bytes32 arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(storage_map_a[arg0], CustomError_4e054b40());
        if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
            uint256 var_d = var_d + 0x60;
            if (storage_map_f[arg0].field_2 >> 0x01 < 0x20 != (storage_map_f[arg0].field_2 & 0x01) && (0x01 == (storage_map_f[arg0].field_2 & 0x01) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d))) {
                uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (!(var_d + 0x80 > 0xffffffffffffffff | var_d + 0x80 < var_d)) {
                    uint256 var_d = var_d + 0x80;
                    if (!address(var_n >> 0x60)) {
                        return abi.encodePacked(uint64(var_p), uint16(var_r), uint16(var_m), uint56(uint56(var_u) / 0x03e8));
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x893ddf87
    /// @custom:signature   priceGuard(bytes32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function priceGuard(bytes32 arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_j[arg0].field_0;
        bytes32 var_d = storage_map_j[arg0] >> 0x80;
        return abi.encodePacked(var_c, var_d);
    }
    
    /// @custom:selector    0xa9faa07c
    /// @custom:signature   purgePendingStateGuardRole(bytes32 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function purgePendingStateGuardRole(bytes32 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(storage_map_a[arg0], CustomError_4e054b40());
        require(msg.sender == storage_map_c[arg0].field_0, CustomError_9027ce0a());
        storage_map_b[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_b[arg0];
        emit PendingStateGuardDeleted(arg0);
    }
    
    /// @custom:selector    0x5abb1580
    /// @custom:signature   revokePusher() public payable
    function revokePusher() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(storage_map_d[msg.sender].field_0 != msg.sender, CustomError_e200a9fd());
        storage_map_d[msg.sender] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_d[msg.sender];
        emit PusherRevoked(msg.sender, storage_map_d[msg.sender].field_0);
    }
    
    /// @custom:selector    0xd4a34be7
    /// @custom:signature   setPendingStateGuardRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setPendingStateGuardRole(bytes32 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(storage_map_a[arg0], CustomError_4e054b40());
        require(msg.sender == storage_map_c[arg0].field_0, CustomError_9027ce0a());
        storage_map_b[arg0] = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_b[arg0];
        emit StateGuardPending(arg0, arg1);
    }
    
    /// @custom:selector    0xaf0e42f4
    /// @custom:signature   setPriceGuard(bytes32 arg0, uint128 arg1, uint128 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg2 ["address", "uint128", "bytes16", "int128"]
    function setPriceGuard(bytes32 arg0, uint128 arg1, uint128 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg1 - uint128(arg1)));
        require(!(arg2 - uint128(arg2)));
        require(storage_map_a[arg0], CustomError_4e054b40());
        require(msg.sender == storage_map_c[arg0].field_0, CustomError_9027ce0a());
        require(uint128(arg1) < uint128(arg2));
        if (!(var_d + 0x40 > 0xffffffffffffffff | var_d + 0x40 < var_d)) {
            storage_map_j[arg0] = var_g << 0x80 & 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 | uint128(var_h);
            emit PriceGuardUpdated(arg0, uint128(arg1), uint128(arg2));
        }
    }
    
    /// @custom:selector    0x3549bd04
    /// @custom:signature   stateGuard(bytes32 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function stateGuard(bytes32 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_c[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x7965db0b00000000000000000000000000000000000000000000000000000000) {
            return 0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x7965db0b00000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x186071b8
    /// @custom:signature   Unresolved_186071b8(uint256 arg0) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_186071b8(uint256 arg0) public pure returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && (!(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c) && (msg.data[0x04 + arg0] <= 0xffffffffffffffff && 0 >= 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0))) {
            return abi.encodePacked(0x20, var_g);
        }
    }
    
    /// @custom:selector    0x1d14159e
    /// @custom:signature   Unresolved_1d14159e(address arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_1d14159e(address arg0, uint256 arg1, uint256 arg2) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(arg1 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x06) + arg1 + 0x24 <= msg.data.length);
        require(arg0 != msg.sender, CustomError_48e56b67());
        require(storage_map_k[msg.sender].field_0, CustomError_48e56b67());
        require(!(storage_map_d[arg0].field_0 - arg0), CustomError_a0273970());
        if (0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg1]) {
            require(storage_map_a[msg.data[arg1 + 0x24]], CustomError_4e054b40());
            require(storage_map_a[msg.data[arg1 + 0x24 + 0x20]], CustomError_4e054b40());
        }
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_l[arg0].field_1;
        return var_c;
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(storage_map_l[storage_map_l[arg0].field_1][msg.sender].field_0, CustomError_e2517d3f());
        if (!storage_map_l[arg0][arg1].field_0) {
            storage_map_l[arg0][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_l[arg0][arg1];
            emit Event_2f878811(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(!(arg1 - msg.sender), CustomError_6697b232());
        if (storage_map_l[arg0][arg1].field_0) {
            storage_map_l[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_l[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x4312c514
    /// @custom:signature   Unresolved_4312c514(uint256 arg0, address arg1, address arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4312c514(uint256 arg0, address arg1, address arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(storage_map_a[arg0], CustomError_4e054b40());
        require(msg.sender == storage_map_c[arg0].field_0, CustomError_9027ce0a());
        require(arg1 != arg2);
        storage_map_f[arg0] = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_f[arg0];
        storage_map_f[arg0].field_1 = arg2 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_f[arg0].field_1;
        emit Event_3595cc7f(arg0, arg1, arg2);
    }
    
    /// @custom:selector    0x50e2230f
    /// @custom:signature   Unresolved_50e2230f(address arg0, bool arg1) public view returns (uint0)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_50e2230f(address arg0, bool arg1) public view returns (uint0) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - uint8(arg1)));
        bytes32 var_a = arg0 << 0x60 | arg1;
        if (storage_map_h[arg0 << 0x60 | arg1] & 0x80) {
            return uint8(0x0f & storage_map_h[var_a]);
        } else {
            if (!(var_d + 0x40 > 0xffffffffffffffff | var_d + 0x40 < var_d)) {
                var_f = storage_map_i[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_8;
                if (uint8(arg1) < storage_map_i[arg0].field_0) {
                    return 0x0f;
                } else {
                    if (uint8(arg1) == storage_map_i[arg0].field_0) {
                        if ((0x01 << storage_map_i[arg0].field_8) + type(uint256).max <= 0x01 << storage_map_i[arg0].field_8) {
                            return uint8((0x01 << var_f) + type(uint256).max);
                        }
                    } else {
                        return 0;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x53bfbb75
    /// @custom:signature   Unresolved_53bfbb75(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_53bfbb75(uint256 arg0, uint256 arg1) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(storage_map_a[msg.data[0x04 + arg0 + 0x20]], CustomError_4e054b40());
            if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
                uint256 var_d = var_d + 0x60;
                if (storage_map_f[msg.data[0x04 + arg0 + 0x20]].field_2 >> 0x01 < 0x20 != (storage_map_f[msg.data[0x04 + arg0 + 0x20]].field_2 & 0x01) && (0x01 == (storage_map_f[msg.data[0x04 + arg0 + 0x20]].field_2 & 0x01) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d))) {
                    uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(address(var_i >> 0x60) != msg.sender, CustomError_48e56b67());
                    require(storage_map_k[msg.sender].field_0, CustomError_48e56b67());
                    if (storage_map_h[var_i >> 0x60 << 0x60 | var_i] & 0x80) {
                        require(uint8(0x0f & storage_map_h[var_i >> 0x60 << 0x60 | var_i] & 0x01 << uint8(var_i)), CustomError_4a577720());
                        require(var_i > 0x03);
                    } else {
                        if (!(var_d + 0x40 > 0xffffffffffffffff | var_d + 0x40 < var_d) && uint8(var_i) < storage_map_i[address(var_i >> 0x60)].field_0) {
                            require(uint8(0x0f & 0x01 << uint8(var_i)), CustomError_4a577720());
                            require(var_i > 0x03);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x78ce3ae1
    /// @custom:signature   Unresolved_78ce3ae1(address arg0, uint256 arg1, uint248 arg2, uint256 arg3) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint248", "bytes31", "int248"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_78ce3ae1(address arg0, uint256 arg1, uint248 arg2, uint256 arg3) public payable returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(arg3 <= 0xffffffffffffffff);
        require(arg3 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(arg3 + msg.data[0x04 + arg3] + 0x24 <= msg.data.length);
        require(block.timestamp <= arg1, CustomError_559895a3());
        require(arg0, CustomError_a0273970());
        require(uint56(arg2 >> 0x08) <= 0xffffffffffffff, CustomError_fd419f7c());
        if (block.timestamp <= block.timestamp) {
            require(uint56(uint56(arg2 >> 0x08) / 0x03e8) <= block.timestamp, CustomError_0ff02cef());
            require(store_m <= 0xffffffffffffff, CustomError_fd419f7c());
            if (uint56(arg2 >> 0x08) <= store_n) {
                return false;
            } else {
                if (!(var_i + 0xc0 > 0xffffffffffffffff | var_i + 0xc0 < var_i)) {
                    uint256 var_i = var_i + 0xc0;
                    if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && !(var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_i)) {
                        uint256 var_i = var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_l) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        uint256 var_l = msg.data[0x04 + arg3];
                        require(arg3 + 0x24 + msg.data[0x04 + arg3] <= msg.data.length);
                        uint256 var_m = msg.data[arg3 + 0x24:arg3 + 0x24 + var_l];
                        if (var_o > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                            require(0x03 >= 0x04, CustomError_d78bce0c());
                        } else {
                            var_n = keccak256(memory[0:0x3c]);
                            require(memory[0x20]);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        var_c = storage_map_l[arg0][arg1].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x9be76216
    /// @custom:signature   Unresolved_9be76216(address arg0, uint256 arg1, bool arg2, bool arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_9be76216(address arg0, uint256 arg1, bool arg2, bool arg3) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(arg1 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg1 + msg.data[0x04 + arg1] * 0x60 + 0x24 <= msg.data.length);
        require(arg0 != msg.sender, CustomError_48e56b67());
        require(storage_map_k[msg.sender].field_0, CustomError_48e56b67());
        require(!(storage_map_d[arg0].field_0 - arg0), CustomError_a0273970());
        if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c)) {
            uint256 var_c = var_c + 0x40;
            if (0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg1]) {
                require(storage_map_a[msg.data[arg1 + 0x24]], CustomError_4e054b40());
                if (!(var_c + 0x60 > 0xffffffffffffffff | var_c + 0x60 < var_c)) {
                    uint256 var_c = var_c + 0x60;
                    if (storage_map_f[msg.data[arg1 + 0x24]].field_2 >> 0x01 < 0x20 != (storage_map_f[msg.data[arg1 + 0x24]].field_2 & 0x01) && (0x01 == (storage_map_f[msg.data[arg1 + 0x24]].field_2 & 0x01) && !(var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c))) {
                        uint256 var_c = var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(address(var_k >> 0x60) == arg0, CustomError_14c6e3c8());
                        if (0 < msg.data[0x04 + arg1]) {
                            require(!(msg.data[arg1 + 0x24 + 0x20] - uint8(msg.data[arg1 + 0x24 + 0x20])));
                            if (0 < msg.data[0x04 + arg1]) {
                                require(!(msg.data[arg1 + 0x24 + 0x40] - uint8(msg.data[arg1 + 0x24 + 0x40])));
                                require(uint8(msg.data[arg1 + 0x24 + 0x40]) < 0x04, CustomError_490ed8f0());
                                require(uint8(msg.data[arg1 + 0x24 + 0x20]) <= uint8(var_l), CustomError_3628a81b());
                                require(uint8(msg.data[arg1 + 0x24 + 0x20]) != uint8(var_l), CustomError_490ed8f0());
                                require(uint8(var_k) != uint8(msg.data[arg1 + 0x24 + 0x20]), CustomError_1e174bbd());
                                if (storage_map_h[arg0 << 0x60 | msg.data[arg1 + 0x24 + 0x20]] & 0x80) {
                                    require(uint8(0x0f & storage_map_h[arg0 << 0x60 | msg.data[arg1 + 0x24 + 0x20]] & 0x01 << uint8(var_k)), CustomError_4a577720());
                                    require(!uint8(0x0f & storage_map_h[arg0 << 0x60 | msg.data[arg1 + 0x24 + 0x20]] & 0x01 << uint8(msg.data[arg1 + 0x24 + 0x40])), CustomError_63b67304());
                                    require(var_k <= 0x03);
                                    require(msg.data[arg1 + 0x24 + 0x40] <= 0x03);
                                    store_p = uint48(store_q >> 0x10 + (0x04 - var_k) * 0x30) << 0x10 + (0x04 - msg.data[arg1 + 0x24 + 0x40]) * 0x30 | store_p & ~(0xffffffffffff << 0x10 + (0x04 - msg.data[arg1 + 0x24 + 0x40]) * 0x30);
                                    require(var_k <= 0x03);
                                    store_q = 0xffff << 0x10 + (0x04 - var_k) * 0x30 | store_q & ~(0xffffffffffff << 0x10 + (0x04 - var_k) * 0x30);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xacf0ebbb
    /// @custom:signature   Unresolved_acf0ebbb(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_acf0ebbb(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        if (((arg1 ^ store_g) * (arg1 < store_g) ^ store_g) - ((arg1 ^ store_g) * (arg1 < store_g) ^ store_g ^ (arg0 ^ ((arg1 ^ store_g) * (arg1 < store_g) ^ store_g)) * (arg0 < ((arg1 ^ store_g) * (arg1 < store_g) ^ store_g))) <= 0xffffffffffffffff && (!(var_c + (0x20 + (((arg1 ^ store_g) * (arg1 < store_g) ^ store_g) - ((arg1 ^ store_g) * (arg1 < store_g) ^ store_g ^ (arg0 ^ ((arg1 ^ store_g) * (arg1 < store_g) ^ store_g)) * (arg0 < ((arg1 ^ store_g) * (arg1 < store_g) ^ store_g))) << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (((arg1 ^ store_g) * (arg1 < store_g) ^ store_g) - ((arg1 ^ store_g) * (arg1 < store_g) ^ store_g ^ (arg0 ^ ((arg1 ^ store_g) * (arg1 < store_g) ^ store_g)) * (arg0 < ((arg1 ^ store_g) * (arg1 < store_g) ^ store_g))) << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c) && (((arg1 ^ store_g) * (arg1 < store_g) ^ store_g) - ((arg1 ^ store_g) * (arg1 < store_g) ^ store_g ^ (arg0 ^ ((arg1 ^ store_g) * (arg1 < store_g) ^ store_g)) * (arg0 < ((arg1 ^ store_g) * (arg1 < store_g) ^ store_g))) <= 0xffffffffffffffff && 0 >= ((arg1 ^ store_g) * (arg1 < store_g) ^ store_g) - ((arg1 ^ store_g) * (arg1 < store_g) ^ store_g ^ (arg0 ^ ((arg1 ^ store_g) * (arg1 < store_g) ^ store_g)) * (arg0 < ((arg1 ^ store_g) * (arg1 < store_g) ^ store_g)))))) {
            return abi.encodePacked(0x20, var_h);
        }
    }
    
    /// @custom:selector    0xcb684f67
    /// @custom:signature   Unresolved_cb684f67(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_cb684f67(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (var_d << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && 0 >= 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) {
                if (0 < msg.data[0x04 + arg0]) {
                    if (0 < msg.data[0x04 + arg0] && !(var_c + 0x80 > 0xffffffffffffffff | var_c + 0x80 < var_c)) {
                        uint256 var_c = var_c + 0x80;
                        if (!(var_c + 0x60 > 0xffffffffffffffff | var_c + 0x60 < var_c)) {
                            uint256 var_c = var_c + 0x60;
                            require(storage_map_a[msg.data[0x04 + arg0 + 0x20]], CustomError_4e054b40());
                            if (!(var_c + 0x60 > 0xffffffffffffffff | var_c + 0x60 < var_c)) {
                                uint256 var_c = var_c + 0x60;
                                if (storage_map_f[msg.data[0x04 + arg0 + 0x20]].field_2 >> 0x01 < 0x20 != (storage_map_f[msg.data[0x04 + arg0 + 0x20]].field_2 & 0x01) && (0x01 == (storage_map_f[msg.data[0x04 + arg0 + 0x20]].field_2 & 0x01) && !(var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c))) {
                                    uint256 var_c = var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                    if (!(var_c + 0x80 > 0xffffffffffffffff | var_c + 0x80 < var_c)) {
                                        uint256 var_c = var_c + 0x80;
                                    }
                                }
                            }
                        }
                    }
                } else {
                    return abi.encodePacked(0x20, var_w);
                }
            }
        }
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(storage_map_l[storage_map_l[arg0].field_1][msg.sender].field_0, CustomError_e2517d3f());
        if (storage_map_l[arg0][arg1].field_0) {
            storage_map_l[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_l[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0xdbd035ff
    /// @custom:signature   Unresolved_dbd035ff(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_dbd035ff(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        uint256 var_b = msg.data[0x04 + arg0];
        return abi.encodePacked(0x20, var_b);
    }
    
    /// @custom:selector    0xe84afaeb
    /// @custom:signature   Unresolved_e84afaeb(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e84afaeb(uint256 arg0, address arg1) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(!(msg.data[0x04 + arg0 + 0x20] - address(msg.data[0x04 + arg0 + 0x20])));
            if (address(msg.data[0x04 + arg0 + 0x20]) == msg.sender) {
                revert CustomError_82ba25e5();
            } else {
                revert CustomError_294f8a17();
            }
        }
    }
    
    /// @custom:selector    0xeff77369
    /// @custom:signature   Unresolved_eff77369(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_eff77369(uint256 arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(block.timestamp <= arg0, CustomError_559895a3());
        if (0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg1]) {
            require(!(msg.data[0x04 + arg1 + 0x20] - address(msg.data[0x04 + arg1 + 0x20])));
            require(address(msg.data[0x04 + arg1 + 0x20]) != storage_map_d[address(msg.data[0x04 + arg1 + 0x20])].field_0, CustomError_82ba25e5());
            require(address(msg.data[0x04 + arg1 + 0x20]) != msg.sender, CustomError_e200a9fd());
            if (!(var_g + 0x60 > 0xffffffffffffffff | var_g + 0x60 < var_g)) {
                (bool success, bytes memory ret0) = address(msg.data[0x04 + arg1 + 0x20]).Unresolved_d117ca5f(msg.sender); // staticcall
                if (!ret0.length) {
                    require(success);
                    require(0x60 + var_h - 0x60 >= 0x20);
                    require(!(0x24 - 0x24));
                    require(!0x24);
                }
            }
        }
    }
}