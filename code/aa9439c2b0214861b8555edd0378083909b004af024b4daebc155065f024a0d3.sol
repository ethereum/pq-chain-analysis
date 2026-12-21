// Decompiled with heimdall 0.9.2.
// One address that runs this code: 0x8c0109c76e892a5481b156285faee6f0ab0ff1a0
// Runtime code read at Ethereum mainnet block 26,438,999.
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
    uint256 storage_map_f[store_d + keccak256(var_j)];
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_h;
    address public unresolved_7dc0d1d0;
    address public unresolved_52c743d2;
    address public unresolved_adf07791;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_f;
    bytes32 store_d;
    
    event Event_38e3aaf1();
    event Event_1cdc11bc();
    
    /// @custom:selector    0x305b73d9
    /// @custom:signature   Unresolved_305b73d9(address arg0, address arg1, bool arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_305b73d9(address arg0, address arg1, bool arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (bool) {
        if (!msg.value > 0) {
            if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                emit Event_38e3aaf1(0, 0x06);
                return 0;
                if (address(unresolved_adf07791 / 0x01) == (address(unresolved_7dc0d1d0 / 0x01))) {
                    address var_d = ecrecover(uint256(keccak256(var_d)), bytes1(arg3), uint256(arg4), uint256(arg5));
                    if (!var_d) {
                        if (!msg.data.length) {
                            if (!msg.value > 0) {
                                if (0x213ac932 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                    if (!msg.value > 0) {
                                        if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                            emit Event_38e3aaf1(0, 0x06);
                                            return 0;
                                            address var_j = address(arg0);
                                            if (!storage_map_c[var_j] > 0) {
                                                emit Event_38e3aaf1(arg1, 0x02);
                                                return 0;
                                                address var_d = ecrecover(uint256(keccak256(var_d)), bytes1(arg2), uint256(arg3), uint256(arg4));
                                                if (!var_d) {
                                                    if (!msg.data.length) {
                                                        if (!msg.value > 0) {
                                                            if (0x213ac932 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                if (!msg.value > 0) {
                                                                    if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                        emit Event_38e3aaf1(0, 0x06);
                                                                        return 0;
                                                                        var_j = address(arg0);
                                                                        if (!storage_map_c[var_j] > 0) {
                                                                            emit Event_38e3aaf1(arg1, 0x02);
                                                                            return 0;
                                                                            address var_d = ecrecover(uint256(keccak256(var_d)), bytes1(arg2), uint256(arg3), uint256(arg4));
                                                                            if (!var_d) {
                                                                                if (!msg.data.length) {
                                                                                    if (!msg.value > 0) {
                                                                                        if (0x213ac932 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                            if (!msg.value > 0) {
                                                                                                if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                                                    emit Event_38e3aaf1(0, 0x06);
                                                                                                    return 0;
                                                                                                    var_j = address(arg0);
                                                                                                    if (!storage_map_c[var_j] > 0) {
                                                                                                        emit Event_38e3aaf1(arg1, 0x02);
                                                                                                        return 0;
                                                                                                        address var_d = ecrecover(uint256(keccak256(var_d)), bytes1(arg2), uint256(arg3), uint256(arg4));
                                                                                                        if (!var_d) {
                                                                                                            var_h = 0x20 + (0x20 + (0x20 + (0x20 + var_h)));
                                                                                                            if (!msg.data.length) {
                                                                                                                if (!msg.value > 0) {
                                                                                                                    if (0x213ac932 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                        if (0x305b73d9 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                            if (0x365b98b2 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                if (!arg0 < store_d) {
                                                                                                                                    if (0x4209fff1 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                        var_j = address(arg0);
                                                                                                                                        return !(!storage_map_c[var_j] > 0);
                                                                                                                                        if (0x52c743d2 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                            return address(unresolved_52c743d2 / 0x01);
                                                                                                                                            if (0x7adbf973 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                if (!msg.value > 0) {
                                                                                                                                                    if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                                                                                                        emit Event_38e3aaf1(0, 0x06);
                                                                                                                                                        unresolved_7dc0d1d0 = (arg0 * 0x01) | (uint96(unresolved_7dc0d1d0));
                                                                                                                                                        emit Event_38e3aaf1(0, 0x06);
                                                                                                                                                        if (0x7dc0d1d0 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                            return address(unresolved_7dc0d1d0 / 0x01);
                                                                                                                                                            if (0xadf07791 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                                return address(unresolved_adf07791 / 0x01);
                                                                                                                                                                if (0xf32efd3c == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                                    if (!msg.value > 0) {
                                                                                                                                                                        if (address(unresolved_adf07791 / 0x01) == (address(var_h.length))) {
                                                                                                                                                                            var_j = arg1;
                                                                                                                                                                            if (!storage_map_c[var_j] / 0x01) {
                                                                                                                                                                                emit Event_38e3aaf1(arg1, 0x04);
                                                                                                                                                                                if (0) {
                                                                                                                                                                                    store_d = 0x01 + store_d;
                                                                                                                                                                                    if (!store_d > (0x01 + store_d)) {
                                                                                                                                                                                        var_j = address(arg0);
                                                                                                                                                                                        storage_map_c[var_j] = store_d;
                                                                                                                                                                                        if (!store_d < store_d) {
                                                                                                                                                                                            var_j = 0x01;
                                                                                                                                                                                            storage_map_f[store_d + keccak256(var_j)] = (var_aa * 0x01) | (uint96(storage_map_f[store_d + keccak256(var_j)]));
                                                                                                                                                                                            emit Event_1cdc11bc(arg1, address(arg0));
                                                                                                                                                                                            var_w = 0x01;
                                                                                                                                                                                            return 0x01;
                                                                                                                                                                                            var_j = 0x01;
                                                                                                                                                                                            if (!(keccak256(var_j) + store_d) > (keccak256(var_j) + (0x01 + store_d))) {
                                                                                                                                                                                            }
                                                                                                                                                                                            return 0;
                                                                                                                                                                                            var_j = arg1;
                                                                                                                                                                                            storage_map_c[var_j] = var_w | (uint248(storage_map_c[var_j]));
                                                                                                                                                                                            if (0x01) {
                                                                                                                                                                                                return 0;
                                                                                                                                                                                                if (address(unresolved_adf07791 / 0x01) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                                                                                                                                                    return 0;
                                                                                                                                                                                                    unresolved_adf07791 = (arg0 * 0x01) | (uint96(unresolved_adf07791));
                                                                                                                                                                                                    unresolved_52c743d2 = (arg1 * 0x01) | (uint96(unresolved_52c743d2));
                                                                                                                                                                                                    return 0x01;
                                                                                                                                                                                                }
                                                                                                                                                                                            }
                                                                                                                                                                                        }
                                                                                                                                                                                    }
                                                                                                                                                                                }
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x365b98b2
    /// @custom:signature   Unresolved_365b98b2(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_365b98b2(uint256 arg0) public view {
        if (!arg0 < store_d) {
        }
    }
    
    /// @custom:selector    0x213ac932
    /// @custom:signature   Unresolved_213ac932(address arg0, address arg1, bool arg2, bool arg3, uint256 arg4, uint256 arg5) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_213ac932(address arg0, address arg1, bool arg2, bool arg3, uint256 arg4, uint256 arg5) public payable returns (bool) {
        if (!msg.value > 0) {
            if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                emit Event_38e3aaf1(0, 0x06);
                return 0;
                address var_b = address(arg0);
                if (!storage_map_g[var_b] > 0) {
                    emit Event_38e3aaf1(arg1, 0x02);
                    return 0;
                    address var_e = ecrecover(uint256(keccak256(var_e)), bytes1(arg2), uint256(arg3), uint256(arg4));
                    if (!var_e) {
                        if (!msg.data.length) {
                            if (!msg.value > 0) {
                                if (0x213ac932 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                    if (0x305b73d9 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                        if (!msg.value > 0) {
                                            if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                emit Event_38e3aaf1(0, 0x06);
                                                return 0;
                                                if (address(unresolved_adf07791 / 0x01) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                    address var_e = ecrecover(uint256(keccak256(var_e)), bytes1(arg3), uint256(arg4), uint256(arg5));
                                                    if (!var_e) {
                                                        if (!msg.data.length) {
                                                            if (!msg.value > 0) {
                                                                if (0x213ac932 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                    if (0x305b73d9 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                        if (!msg.value > 0) {
                                                                            if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                                emit Event_38e3aaf1(0, 0x06);
                                                                                return 0;
                                                                                if (address(unresolved_adf07791 / 0x01) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                                    address var_e = ecrecover(uint256(keccak256(var_e)), bytes1(arg3), uint256(arg4), uint256(arg5));
                                                                                    if (!var_e) {
                                                                                        if (!msg.data.length) {
                                                                                            if (!msg.value > 0) {
                                                                                                if (0x213ac932 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                    if (0x305b73d9 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                        if (!msg.value > 0) {
                                                                                                            if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                                                                emit Event_38e3aaf1(0, 0x06);
                                                                                                                return 0;
                                                                                                                if (address(unresolved_adf07791 / 0x01) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                                                                    address var_e = ecrecover(uint256(keccak256(var_e)), bytes1(arg3), uint256(arg4), uint256(arg5));
                                                                                                                    if (!var_e) {
                                                                                                                        var_i = 0x20 + (0x20 + (0x20 + (0x20 + var_i)));
                                                                                                                        if (!msg.data.length) {
                                                                                                                            if (!msg.value > 0) {
                                                                                                                                if (0x213ac932 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                    if (0x305b73d9 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                        if (!msg.value > 0) {
                                                                                                                                            if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                                                                                                emit Event_38e3aaf1(0, 0x06);
                                                                                                                                                return 0;
                                                                                                                                                if (address(unresolved_adf07791 / 0x01) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                                                                                                    if (address(unresolved_adf07791 / 0x01) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                                                                                                        return 0;
                                                                                                                                                        unresolved_adf07791 = (arg0 * 0x01) | (uint96(unresolved_adf07791));
                                                                                                                                                        unresolved_52c743d2 = (arg1 * 0x01) | (uint96(unresolved_52c743d2));
                                                                                                                                                        return 0x01;
                                                                                                                                                        if (0x365b98b2 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                            if (!arg0 < store_d) {
                                                                                                                                                                if (0x4209fff1 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                                    var_b = address(arg0);
                                                                                                                                                                    return !(!storage_map_g[var_b] > 0);
                                                                                                                                                                    if (0x52c743d2 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                                        return address(unresolved_52c743d2 / 0x01);
                                                                                                                                                                        if (0x7adbf973 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                                            if (!msg.value > 0) {
                                                                                                                                                                                if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                                                                                                                                    emit Event_38e3aaf1(0, 0x06);
                                                                                                                                                                                    unresolved_7dc0d1d0 = (arg0 * 0x01) | (uint96(unresolved_7dc0d1d0));
                                                                                                                                                                                    emit Event_38e3aaf1(0, 0x06);
                                                                                                                                                                                    if (0x7dc0d1d0 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                                                        return address(unresolved_7dc0d1d0 / 0x01);
                                                                                                                                                                                        if (0xadf07791 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                                                            return address(unresolved_adf07791 / 0x01);
                                                                                                                                                                                            if (0xf32efd3c == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                                                                if (!msg.value > 0) {
                                                                                                                                                                                                    if (!msg.value > 0) {
                                                                                                                                                                                                        if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                                                                                                                                                            emit Event_38e3aaf1(0, 0x06);
                                                                                                                                                                                                            return 0;
                                                                                                                                                                                                            var_b = address(arg0);
                                                                                                                                                                                                            if (!storage_map_g[var_b] > 0) {
                                                                                                                                                                                                                emit Event_38e3aaf1(arg1, 0x02);
                                                                                                                                                                                                                return 0;
                                                                                                                                                                                                                if (address(unresolved_adf07791 / 0x01) == (address(var_i.length))) {
                                                                                                                                                                                                                    var_b = arg2;
                                                                                                                                                                                                                    if (!storage_map_g[var_b] / 0x01) {
                                                                                                                                                                                                                    }
                                                                                                                                                                                                                }
                                                                                                                                                                                                            }
                                                                                                                                                                                                        }
                                                                                                                                                                                                    }
                                                                                                                                                                                                }
                                                                                                                                                                                            }
                                                                                                                                                                                        }
                                                                                                                                                                                    }
                                                                                                                                                                                }
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x4209fff1
    /// @custom:signature   Unresolved_4209fff1(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4209fff1(address arg0) public view returns (bool) {
        address var_a = address(arg0);
        return !(!storage_map_h[var_a] > 0);
    }
    
    /// @custom:selector    0x7adbf973
    /// @custom:signature   Unresolved_7adbf973(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7adbf973(uint256 arg0) public payable {
        if (!msg.value > 0) {
            if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                emit Event_38e3aaf1(0, 0x06);
                unresolved_7dc0d1d0 = (arg0 * 0x01) | (uint96(unresolved_7dc0d1d0));
                emit Event_38e3aaf1(0, 0x06);
            }
        }
    }
    
    /// @custom:selector    0xf32efd3c
    /// @custom:signature   Unresolved_f32efd3c(address arg0, address arg1, bool arg2, bool arg3, uint256 arg4, uint256 arg5) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_f32efd3c(address arg0, address arg1, bool arg2, bool arg3, uint256 arg4, uint256 arg5) public payable returns (bool) {
        if (!msg.value > 0) {
            if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                emit Event_38e3aaf1(0, 0x06);
                return 0;
                address var_b = address(arg0);
                if (!storage_map_g[var_b] == 0) {
                    address var_f = ecrecover(uint256(keccak256(var_f)), bytes1(arg3), uint256(arg4), uint256(arg5));
                    if (!var_f) {
                        if (!msg.data.length) {
                            if (!msg.value > 0) {
                                if (0x213ac932 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                    if (!msg.value > 0) {
                                        if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                            emit Event_38e3aaf1(0, 0x06);
                                            return 0;
                                            var_b = address(arg0);
                                            if (!storage_map_g[var_b] > 0) {
                                                emit Event_38e3aaf1(arg1, 0x02);
                                                return 0;
                                                address var_f = ecrecover(uint256(keccak256(var_f)), bytes1(arg2), uint256(arg3), uint256(arg4));
                                                if (!var_f) {
                                                    if (!msg.data.length) {
                                                        if (!msg.value > 0) {
                                                            if (0x213ac932 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                if (!msg.value > 0) {
                                                                    if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                        emit Event_38e3aaf1(0, 0x06);
                                                                        return 0;
                                                                        var_b = address(arg0);
                                                                        if (!storage_map_g[var_b] > 0) {
                                                                            emit Event_38e3aaf1(arg1, 0x02);
                                                                            return 0;
                                                                            address var_f = ecrecover(uint256(keccak256(var_f)), bytes1(arg2), uint256(arg3), uint256(arg4));
                                                                            if (!var_f) {
                                                                                if (!msg.data.length) {
                                                                                    if (!msg.value > 0) {
                                                                                        if (0x213ac932 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                            if (!msg.value > 0) {
                                                                                                if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                                                    emit Event_38e3aaf1(0, 0x06);
                                                                                                    return 0;
                                                                                                    var_b = address(arg0);
                                                                                                    if (!storage_map_g[var_b] > 0) {
                                                                                                        emit Event_38e3aaf1(arg1, 0x02);
                                                                                                        return 0;
                                                                                                        if (0x305b73d9 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                            if (!msg.value > 0) {
                                                                                                                if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                                                                    emit Event_38e3aaf1(0, 0x06);
                                                                                                                    return 0;
                                                                                                                    if (address(unresolved_adf07791 / 0x01) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                                                                        address var_f = ecrecover(uint256(keccak256(var_f)), bytes1(arg3), uint256(arg4), uint256(arg5));
                                                                                                                        if (!var_f) {
                                                                                                                            var_j = 0x20 + (0x20 + (0x20 + (0x20 + var_j)));
                                                                                                                            if (!msg.data.length) {
                                                                                                                                if (!msg.value > 0) {
                                                                                                                                    if (0x213ac932 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                        if (0x305b73d9 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                            if (0x365b98b2 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                if (!arg0 < store_d) {
                                                                                                                                                    if (0x4209fff1 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                        var_b = address(arg0);
                                                                                                                                                        return !(!storage_map_g[var_b] > 0);
                                                                                                                                                        if (0x52c743d2 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                            return address(unresolved_52c743d2 / 0x01);
                                                                                                                                                            if (0x7adbf973 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                                if (!msg.value > 0) {
                                                                                                                                                                    if (!(address(msg.sender)) == (address(unresolved_7dc0d1d0 / 0x01))) {
                                                                                                                                                                        emit Event_38e3aaf1(0, 0x06);
                                                                                                                                                                        unresolved_7dc0d1d0 = (arg0 * 0x01) | (uint96(unresolved_7dc0d1d0));
                                                                                                                                                                        emit Event_38e3aaf1(0, 0x06);
                                                                                                                                                                        if (0x7dc0d1d0 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                                            return address(unresolved_7dc0d1d0 / 0x01);
                                                                                                                                                                            if (0xadf07791 == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                                                return address(unresolved_adf07791 / 0x01);
                                                                                                                                                                                if (0xf32efd3c == (msg.data[0] / 0x0100000000000000000000000000000000000000000000000000000000)) {
                                                                                                                                                                                    if (!msg.value > 0) {
                                                                                                                                                                                        if (address(unresolved_adf07791 / 0x01) == (address(var_j.length))) {
                                                                                                                                                                                            var_b = arg2;
                                                                                                                                                                                            if (!storage_map_g[var_b] / 0x01) {
                                                                                                                                                                                                emit Event_38e3aaf1(arg2, 0x04);
                                                                                                                                                                                                if (0) {
                                                                                                                                                                                                    unresolved_adf07791 = (arg0 * 0x01) | (uint96(unresolved_adf07791));
                                                                                                                                                                                                    unresolved_52c743d2 = (arg1 * 0x01) | (uint96(unresolved_52c743d2));
                                                                                                                                                                                                    return 0x01;
                                                                                                                                                                                                    return 0;
                                                                                                                                                                                                    var_b = arg2;
                                                                                                                                                                                                    storage_map_g[var_b] = 0x01 | (uint248(storage_map_g[var_b]));
                                                                                                                                                                                                    if (0x01) {
                                                                                                                                                                                                        return 0;
                                                                                                                                                                                                        unresolved_adf07791 = (arg0 * 0x01) | (uint96(unresolved_adf07791));
                                                                                                                                                                                                        unresolved_52c743d2 = (arg1 * 0x01) | (uint96(unresolved_52c743d2));
                                                                                                                                                                                                        return 0x01;
                                                                                                                                                                                                        emit Event_38e3aaf1(arg2, 0x01);
                                                                                                                                                                                                        return 0;
                                                                                                                                                                                                    }
                                                                                                                                                                                                }
                                                                                                                                                                                            }
                                                                                                                                                                                        }
                                                                                                                                                                                    }
                                                                                                                                                                                }
                                                                                                                                                                            }
                                                                                                                                                                        }
                                                                                                                                                                    }
                                                                                                                                                                }
                                                                                                                                                            }
                                                                                                                                                        }
                                                                                                                                                    }
                                                                                                                                                }
                                                                                                                                            }
                                                                                                                                        }
                                                                                                                                    }
                                                                                                                                }
                                                                                                                            }
                                                                                                                        }
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}