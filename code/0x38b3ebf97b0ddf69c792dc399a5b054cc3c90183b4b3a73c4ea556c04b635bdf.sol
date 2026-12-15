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
    bytes public constant unresolved_ffa1ad74 = 0xBytes([49, 46, 51, 46, 48]);
    
    bytes store_d; // storage slot: 0x03
    uint256 public unresolved_e75235b8; // storage slot: 0x04
    bytes32 store_j; // storage slot: 0x05
    address store_g; // storage slot: 0xcc69885fda6bcc1a4ace058b4a62bf5e179ea78fd58a1ccd71c22cc9b688792f
    bytes32 store_h; // storage slot: 0xcc69885fda6bcc1a4ace058b4a62bf5e179ea78fd58a1ccd71c22cc9b688792f
    address store_b; // storage slot: 0xe90b7bceb6e7df5418fb78d8ee546e97c83a08bbccc01a0644d599ccd2a7c2e0
    address store_c; // storage slot: 0xe90b7bceb6e7df5418fb78d8ee546e97c83a08bbccc01a0644d599ccd2a7c2e0
    bytes store_i; // storage slot: arg0
    
    mapping(address => address) storage_map_f; // storage slot: 0x01
    mapping(address => bytes32) storage_map_a; // storage slot: 0x02
    mapping(address => bytes32) storage_map_k; // storage slot: 0x06
    
    error CustomError_00000000();
    event AddedOwner(address);
    event ChangedThreshold(uint256);
    event EnabledModule(address);
    event ExecutionFromModuleFailure(address);
    event ExecutionFromModuleSuccess(address);
    
    /// @custom:selector    0x0d582f13
    /// @custom:signature   addOwnerWithThreshold(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function addOwnerWithThreshold(address arg0, uint256 arg1) public {
        require(true);
        require(address(this) == msg.sender, "GS031");
        if (arg0) {
            require(0x01 == arg0, "GS203");
            require(0x01 != arg0, "GS203");
            require(!storage_map_a[arg0].field_0, "GS204");
            storage_map_a[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_a[arg0] | store_b;
            store_c = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c | arg0;
            if (store_d + 0x01) {
                store_d += 0x01;
                emit AddedOwner(arg0);
                if (unresolved_e75235b8 != arg1) {
                    require(address(this) == msg.sender, "GS031");
                    require(arg1 <= store_d, "GS201");
                    require(arg1 >= 0x01, "GS202");
                    unresolved_e75235b8 = arg1;
                    emit ChangedThreshold(arg1);
                }
            }
        }
    }
    
    /// @custom:selector    0x694e80c3
    /// @custom:signature   changeThreshold(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function changeThreshold(uint256 arg0) public {
        require(address(this) == msg.sender, "GS031");
        require(arg0 <= store_d, "GS201");
        require(arg0 >= 0x01, "GS202");
        unresolved_e75235b8 = arg0;
        emit ChangedThreshold(arg0);
    }
    
    /// @custom:selector    0x610b5925
    /// @custom:signature   enableModule(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function enableModule(address arg0) public {
        require(true);
        require(address(this) == msg.sender, "GS031");
        require(arg0, "GS101");
        require(0x01 != arg0, "GS101");
        require(!storage_map_f[arg0].field_0, "GS102");
        storage_map_f[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_f[arg0] | store_g;
        store_h = arg0 | store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit EnabledModule(arg0);
    }
    
    /// @custom:selector    0x3408e470
    /// @custom:signature   getChainId() public view returns (uint256)
    function getChainId() public view returns (uint256) {
        return block.chainid;
    }
    
    /// @custom:selector    0xcc2f8452
    /// @custom:signature   getModulesPaginated(address arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getModulesPaginated(address arg0, uint256 arg1) public view returns (bytes memory) {
        require(true);
        if (arg1 <= 0xffffffffffffffff) {
            if (0x01 == storage_map_f[arg0].field_0.field_0) {
                return abi.encodePacked(0x40, storage_map_f[arg0].field_0.field_0, var_h);
            } else {
                if (0 < var_h) {
                    return abi.encodePacked(0x40, storage_map_f[storage_map_f[arg0].field_0.field_0].field_0.field_0, var_h);
                }
            }
        }
    }
    
    /// @custom:selector    0x5624b25b
    /// @custom:signature   getStorageAt(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getStorageAt(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        if (!(0x20 & arg1 > 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && 0x20 * arg1 <= 0xffffffffffffffff) {
            return abi.encodePacked(0x20, var_f);
        }
    }
    
    /// @custom:selector    0x2d9ad53d
    /// @custom:signature   isModuleEnabled(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isModuleEnabled(address arg0) public view returns (bool) {
        require(true);
        if (arg0 == 0x01) {
            return arg0 != 0x01;
        } else {
            return storage_map_f[arg0].field_0;
        }
    }
    
    /// @custom:selector    0x2f54bf6e
    /// @custom:signature   Unresolved_2f54bf6e(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f54bf6e(address arg0) public view returns (bool) {
        require(true);
        if (0x01 == arg0) {
            return 0x01 != arg0;
        } else {
            return storage_map_a[arg0].field_0;
        }
    }
    
    /// @custom:selector    0x468721a7
    /// @custom:signature   Unresolved_468721a7(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_468721a7(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bool) {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(arg3 < 0x02);
            if (0x01 == msg.sender) {
                require(0x01 != msg.sender, "GS104");
                if (arg3 <= 0x01) {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_a + 0x20:var_a + 0x20 + var_e]); // delegatecall
                    if (!success) {
                        emit ExecutionFromModuleFailure(msg.sender);
                    } else {
                        emit ExecutionFromModuleSuccess(msg.sender);
                    }
                    return success;
                }
            } else {
                require(storage_map_f[msg.sender].field_0, "GS104");
            }
        }
    }
    
    /// @custom:selector    0x5229073f
    /// @custom:signature   Unresolved_5229073f(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_5229073f(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bool) {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(arg3 < 0x02);
            if (0x01 == msg.sender) {
                require(0x01 != msg.sender, "GS104");
                if (arg3 <= 0x01) {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_a + 0x20:var_a + 0x20 + var_e]); // delegatecall
                    emit ExecutionFromModuleFailure(msg.sender);
                    if (0 >= var_e) {
                        return abi.encodePacked(success, 0x40, var_e);
                    } else {
                        return abi.encodePacked(success, 0x40, var_e, var_k);
                    }
                }
            } else {
                require(storage_map_f[msg.sender].field_0, "GS104");
            }
        }
    }
    
    /// @custom:selector    0x6a761202
    /// @custom:signature   Unresolved_6a761202(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, address arg7) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6a761202(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, address arg7) public pure {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg3 < 0x02);
        require(true);
    }
    
    /// @custom:selector    0xa0e67e2b
    /// @custom:signature   Unresolved_a0e67e2b() public view returns (bytes memory)
    function Unresolved_a0e67e2b() public view returns (bytes memory) {
        if (store_d <= 0xffffffffffffffff && 0x01 == store_c) {
            return abi.encodePacked(0x20, var_h);
        }
    }
    
    /// @custom:selector    0xa3edc925
    /// @custom:signature   Unresolved_a3edc925(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a3edc925(uint256 arg0, uint256 arg1, uint256 arg2) public {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            if (!(arg2 & 0x41 > type(uint256).max / arg2) && arg2) {
                require(arg2 * 0x41 / arg2 == 0x41);
                require(var_e >= arg2 * 0x41, "GS020");
                if (0 < arg2) {
                    if (uint8(var_f) <= 0x1e) {
                        uint256 var_a = var_a + 0x20;
                        revert();
                    } else {
                        if (uint8(var_f) >= 0x04) {
                            uint256 var_a = var_a + 0x20;
                            address var_l = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_e]), uint8(uint8(var_f) - 0x04), var_c, var_k);
                            require(memory[0x20]);
                            require(storage_map_a[address(var_l)].field_0, "GS026");
                            require(0x01 != address(var_l), "GS026");
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xaffed0e0
    /// @custom:signature   Unresolved_affed0e0() public view returns (uint256)
    function Unresolved_affed0e0() public view returns (uint256) {
        return store_j;
    }
    
    /// @custom:selector    0xb4faba09
    /// @custom:signature   Unresolved_b4faba09(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_b4faba09(address arg0, uint256 arg1) public {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_a + 0x20:var_a + 0x20 + var_e]); // delegatecall
            revert CustomError_0();
        }
    }
    
    /// @custom:selector    0xb63e800d
    /// @custom:signature   Unresolved_b63e800d(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_b63e800d(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(true);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xd8d11f78
    /// @custom:signature   Unresolved_d8d11f78(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_d8d11f78(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg3 < 0x02);
    }
    
    /// @custom:selector    0xe009cfde
    /// @custom:signature   Unresolved_e009cfde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e009cfde(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xe318b52b
    /// @custom:signature   Unresolved_e318b52b(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e318b52b(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xe86637db
    /// @custom:signature   Unresolved_e86637db(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_e86637db(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg3 < 0x02);
    }
    
    /// @custom:selector    0xed516d51
    /// @custom:signature   Unresolved_ed516d51(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ed516d51(uint256 arg0, uint256 arg1) public {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            require(unresolved_e75235b8, "GS001");
            if (!(unresolved_e75235b8 & 0x41 > type(uint256).max / unresolved_e75235b8) && unresolved_e75235b8) {
                require(unresolved_e75235b8 * 0x41 / unresolved_e75235b8 == 0x41);
                require(var_e >= unresolved_e75235b8 * 0x41, "GS020");
                if (0 < unresolved_e75235b8) {
                    if (uint8(var_f) <= 0x1e) {
                        uint256 var_a = var_a + 0x20;
                        revert();
                    } else {
                        if (uint8(var_f) >= 0x04) {
                            uint256 var_a = var_a + 0x20;
                            address var_l = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_e]), uint8(uint8(var_f) - 0x04), var_c, var_k);
                            require(memory[0x20]);
                            require(storage_map_a[address(var_l)].field_0, "GS026");
                            require(0x01 != address(var_l), "GS026");
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   Unresolved_f698da25() public view returns (uint256)
    function Unresolved_f698da25() public view returns (uint256) {
        uint256 var_e = 0x80 + var_e;
        return keccak256(memory[0x20 + var_e:0x20 + var_e + var_g]);
    }
    
    /// @custom:selector    0xf8dc5dd9
    /// @custom:signature   Unresolved_f8dc5dd9(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f8dc5dd9(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x6665da9d
    /// @custom:signature   uuidNonces(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function uuidNonces(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_k[arg0];
    }
}