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
    uint256 public constant CUSTOM_STORAGE_ROOT = 45796612852752504061424105507636704528473001728082746730129388143851577723648;
    uint256 public constant IMPLEMENTATION = 1181419154190855605142346125239769577808412886851;
    string public constant namespace = 0xBytes([83, 109, 97, 114, 116, 87, 97, 108, 108, 101, 116, 46, 69, 82, 67, 55, 50, 48, 49, 46, 67, 117, 115, 116, 111, 109, 83, 116, 111, 114, 97, 103, 101]);
    uint256 public constant proxiableUUID = 9f03a026;
    uint256 public constant unresolved_150b7a02 = 9518847204935358166548570266051330015907116135037852959641967396525866745856;
    uint256 public constant unresolved_803a24ba = 32;
    bytes public constant unresolved_84b0196e = 0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000b536d61727457616c6c65740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005322e302e300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    uint256 public constant unresolved_b0d691fe = 150797238586684342137401109178576904242;
    uint256 public constant unresolved_bc197c81 = 85079846004653662714766699975045623869329292922955859326096393626212993335296;
    uint256 public constant unresolved_f23a6e61 = 109562948294120585953088955926913691080166221410047079322077399086870164406272;
    
    bytes store_a; // storage slot: ~keccak256(memory[0:0x24])
    bytes store_d; // storage slot: keccak256(memory[0:0x24]) + 0x01
    bytes store_i; // storage slot: 0x02 + keccak256(memory[0:0x24])
    bytes32 store_j; // storage slot: keccak256(memory[0:0x24]) + arg0
    bytes32 store_k; // storage slot: storage_map_b[arg0] + keccak256(memory[0:0x24]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
    bytes32 store_l; // storage slot: 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (keccak256(memory[0:0x24]) + (store_a >> 0x01))
    uint256 store_e; // storage slot: keccak256(memory[0:0x24]) + 0x02
    uint256 store_f; // storage slot: keccak256(memory[0:0x24]) + 0x03
    uint256 store_g; // storage slot: keccak256(memory[0:0x24]) + (store_a >> 0x01)
    uint256 tstore_a; // storage slot: unknown
    uint64 store_q; // storage slot: var_a
    uint8 store_r; // storage slot: var_a
    
    mapping(uint16 => bytes32) storage_map_p; // storage slot: 0x093590beee5223367553b176e89f81aa867eda5e289dfe13961df947933089ac
    mapping(uint256 => bytes32) storage_map_h; // storage slot: 0x653ff6dcbda533c3c7d8ffb646da3e510d0de40f237170c4da3f874472aecb03
    mapping(bytes32 => mapping(uint256 => bytes32)) storage_map_o; // storage slot: 0xd0d1bd54e9d038badf8c6e8604633a46480fa6b609616e73025b209a31512900
    mapping(address => bytes32) storage_map_m; // storage slot: 0xfbcd105708ec59f8c906916d7982ccfdec8e4968f4e2160be8d0079133243149
    mapping(uint256 => address) storage_map_s; // storage slot: var_d
    mapping(uint256 => bytes) storage_map_b; // storage slot: keccak256(memory[0:0x24])
    mapping(uint256 => mapping(address => bytes32)) storage_map_n; // storage slot: var_b
    mapping(uint256 => uint256) storage_map_c; // storage slot: var_a
    
    error CustomError_00000000();
    event Event_3c0e5def();
    event Event_b4843df9();
    event Event_b7fb3811();
    event Event_bc7cd75a();
    event Event_c7f505b2();
    event NonceConsumed(uint192, uint64);
    event OwnerAdded(bytes32, address, uint256);
    event OwnerRemoved(bytes32, address);
    event OwnerUpdated(bytes32, address, uint256);
    event TransferFromNative(address, address, address, uint256);
    event TransferFromToken(address, address, address, address, uint256);
    event WalletInitialized();
    
    /// @custom:selector    0x7935e145
    /// @custom:signature   addOwner(bytes32 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function addOwner(bytes32 arg0, address arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg1 - arg1));
        require(!(msg.sender - address(this)), CustomError_a575ba1c());
        require(arg0 != 0xfbb67fda52d4bfb8bf, CustomError_f5a267f1());
        if (arg0) {
            require(store_a, CustomError_8d09a73e());
            require(!storage_map_b[arg0], CustomError_8d09a73e());
            if (!(var_f + (var_f + 0x34 - var_f + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_f + (var_f + 0x34 - var_f + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_f)) {
                uint256 var_f = var_f + (var_f + 0x34 - var_f + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(arg0 != keccak256(memory[var_f + 0x20:var_f + 0x20 + var_g]), CustomError_c954459d());
                require(arg1 == 0x01, CustomError_5b4cda16());
                require(arg1 == 0x01, CustomError_5b4cda16());
                uint256 var_a = var_a;
                storage_map_c[var_a] = var_i | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[var_a];
                uint256 var_a = var_a;
                storage_map_c[var_a] = arg2;
                require(arg0 != 0xfbb67fda52d4bfb8bf, CustomError_f5a267f1());
                if (!arg0) {
                    if (!storage_map_b) {
                        storage_map_b = 0xfbb67fda52d4bfb8bf;
                    } else {
                        if (storage_map_b != 0xfbb67fda52d4bfb8bf) {
                            if (!store_d) {
                                store_d = 0xfbb67fda52d4bfb8bf;
                            } else {
                                if (store_d != 0xfbb67fda52d4bfb8bf && !store_e) {
                                    store_e = 0xfbb67fda52d4bfb8bf;
                                }
                            }
                        }
                    }
                } else {
                    if (!store_a) {
                        if (!storage_map_b) {
                            storage_map_b = arg0;
                        } else {
                            if (storage_map_b != arg0) {
                                if (!store_d) {
                                    store_d = arg0;
                                } else {
                                    if (store_d != arg0) {
                                        if (!store_e) {
                                            store_e = arg0;
                                        } else {
                                            if (store_e != arg0) {
                                                storage_map_b[storage_map_b] = 0x01;
                                                storage_map_b[store_d] = 0x02;
                                                storage_map_b[store_e] = 0x03;
                                                if (!storage_map_b[arg0]) {
                                                    store_f = arg0;
                                                    storage_map_b[arg0] = 0x04;
                                                    store_a = 0x09;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        if (!storage_map_b[arg0]) {
                            store_g = arg0;
                            storage_map_b[arg0] = 0x01 + (store_a >> 0x01);
                            store_a = 0x01 | 0x01 + (store_a >> 0x01) << 0x01;
                        }
                    }
                }
                emit OwnerAdded(arg0, arg1, arg2);
            }
        }
    }
    
    /// @custom:selector    0xa05b775f
    /// @custom:signature   getExpiration(uint256 arg0) public pure returns (uint40)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getExpiration(uint256 arg0) public pure returns (uint40) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        return uint40(arg0 >> 0xa0);
    }
    
    /// @custom:selector    0x3e1b0812
    /// @custom:signature   getNonce(uint192 arg0) public view returns (uint64)
    /// @param              arg0 ["uint192", "bytes24", "int192"]
    function getNonce(uint192 arg0) public view returns (uint64) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_h[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xda2f8895
    /// @custom:signature   getOwnerKeys() public view returns (bytes memory)
    function getOwnerKeys() public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return abi.encodePacked(0x20, var_j);
    }
    
    /// @custom:selector    0xea7ee010
    /// @custom:signature   getTokenAllowance(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function getTokenAllowance(address arg0, address arg1) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        address var_a = var_a;
        var_c = storage_map_c[arg1][arg1];
        return var_c;
    }
    
    /// @custom:selector    0x6575f6aa
    /// @custom:signature   hashTypedData(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function hashTypedData(bytes32 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_a = keccak256(memory[0x18:0x18 + 0x42]);
        return var_a;
    }
    
    /// @custom:selector    0xfca7a691
    /// @custom:signature   hashTypedDataSansChainId(bytes32 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function hashTypedDataSansChainId(bytes32 arg0) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
    }
    
    /// @custom:selector    0x9fde78ae
    /// @custom:signature   hasOwner(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function hasOwner(bytes32 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 != 0xfbb67fda52d4bfb8bf, CustomError_f5a267f1());
        if (!arg0) {
            if (!store_a) {
                if (storage_map_b == 0xfbb67fda52d4bfb8bf) {
                    return true;
                } else {
                    if (store_d == 0xfbb67fda52d4bfb8bf) {
                        return true;
                    } else {
                        if (store_i == 0xfbb67fda52d4bfb8bf) {
                            return true;
                        } else {
                            return false;
                        }
                    }
                }
            } else {
                var_c = storage_map_b[0xfbb67fda52d4bfb8bf];
                return var_c;
            }
        } else {
            if (!store_a) {
                if (storage_map_b == arg0) {
                    return true;
                } else {
                    if (store_d == arg0) {
                        return true;
                    } else {
                        if (store_i == arg0) {
                            return true;
                        } else {
                            return false;
                        }
                    }
                }
            } else {
                var_c = storage_map_b[arg0];
                return var_c;
            }
        }
    }
    
    /// @custom:selector    0x1f6dc437
    /// @custom:signature   isAdmin(uint256 arg0) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isAdmin(uint256 arg0) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        return 0x01 == uint8(arg0 >> 0xc8);
    }
    
    /// @custom:selector    0x57e191af
    /// @custom:signature   isSettingsExpired(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isSettingsExpired(uint256 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (uint40(arg0 >> 0xa0)) {
            return block.timestamp > (block.timestamp > uint40(arg0 >> 0xa0));
        } else {
            return uint40(arg0 >> 0xa0);
        }
    }
    
    /// @custom:selector    0x24359879
    /// @custom:signature   ownerAt(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function ownerAt(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (!store_a) {
            require(0x03 > arg0, CustomError_4e23d035());
        } else {
            require(store_a >> 0x01 > arg0, CustomError_4e23d035());
        }
        return (store_j != 0xfbb67fda52d4bfb8bf) * store_j;
    }
    
    /// @custom:selector    0x0db02622
    /// @custom:signature   ownerCount() public view returns (uint256)
    function ownerCount() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!store_a) {
            if (!storage_map_b) {
                return 0;
            } else {
                if (!store_d) {
                    return 0x01;
                } else {
                    if (!store_e) {
                        return 0x02;
                    } else {
                        return 0x03;
                    }
                }
            }
        } else {
            return store_a >> 0x01;
        }
    }
    
    /// @custom:selector    0xfccc3146
    /// @custom:signature   removeOwner(bytes32 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function removeOwner(bytes32 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(msg.sender - address(this)), CustomError_a575ba1c());
        require(arg0 != 0xfbb67fda52d4bfb8bf, CustomError_f5a267f1());
        if (arg0) {
            require(store_a, CustomError_580e542f());
            require(storage_map_b[arg0], CustomError_580e542f());
            uint256 var_a = var_a;
            var_e = storage_map_c[var_a].field_0;
            emit OwnerRemoved(arg0, var_e);
            uint256 var_a = var_a;
            storage_map_c[var_a] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[var_a];
            uint256 var_a = var_a;
            storage_map_c[var_a] = 0;
            require(arg0 != 0xfbb67fda52d4bfb8bf, CustomError_f5a267f1());
            if (!arg0) {
                if (storage_map_b == 0xfbb67fda52d4bfb8bf) {
                    storage_map_b = store_d;
                    store_d = store_e;
                    store_e = 0;
                } else {
                    if (store_d == 0xfbb67fda52d4bfb8bf) {
                        store_d = store_e;
                        store_e = 0;
                    } else {
                        if (store_i == 0xfbb67fda52d4bfb8bf) {
                            store_i = 0;
                        }
                    }
                }
            } else {
                if (!store_a) {
                    if (storage_map_b == arg0) {
                        storage_map_b = store_d;
                        store_d = store_e;
                        store_e = 0;
                    } else {
                        if (store_d == arg0) {
                            store_d = store_e;
                            store_e = 0;
                        } else {
                            if (store_i == arg0) {
                                store_i = 0;
                            }
                        }
                    }
                } else {
                    if (storage_map_b[arg0]) {
                        if (type(uint256).max + (storage_map_b[arg0] - ((store_a >> 0x01) + type(uint256).max))) {
                            store_k = store_l;
                            storage_map_b[store_l] = storage_map_b[store_l];
                            store_a = (store_a >> 0x01) + type(uint256).max << 0x01 | 0x01;
                            storage_map_b[store_l] = 0;
                        } else {
                            store_a = (store_a >> 0x01) + type(uint256).max << 0x01 | 0x01;
                            storage_map_b[arg0] = 0;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x9659291c
    /// @custom:signature   transferFromNative(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function transferFromNative(address arg0, uint256 arg1) public payable returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        if (!arg1) {
            return true;
        } else {
            uint256 var_b = var_b;
            require(storage_map_m[msg.sender] >= arg1, CustomError_c98f1814());
            if (storage_map_m[msg.sender] >= type(uint256).max) {
                payable(address(arg0)).transfer(arg1);
                if (!ret0.length) {
                    require(success, CustomError_b06a467a());
                    emit TransferFromNative(address(this), msg.sender, arg0, arg1);
                    return true;
                }
            }
        }
    }
    
    /// @custom:selector    0xb4765db7
    /// @custom:signature   transferFromToken(address arg0, address arg1, uint256 arg2) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function transferFromToken(address arg0, address arg1, uint256 arg2) public payable returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        if (!arg2) {
            return true;
        } else {
            require(arg0 != 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee, CustomError_85b28148());
            uint256 var_b = var_b;
            require(storage_map_n[msg.sender][msg.sender] >= arg2, CustomError_c95c2f23());
            if (storage_map_n[0xc95c2f2300000000000000000000000000000000000000000000000000000000][msg.sender] >= type(uint256).max) {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(arg1, arg2); // call
                if (!(success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                    require(!(!success & 0x01));
                    require(arg0.code.length & !ret0.length & success, CustomError_5274afe7());
                } else {
                    require(success, CustomError_5274afe7());
                }
                emit TransferFromToken(address(this), msg.sender, arg0, arg0, arg2);
                return true;
            }
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x150b7a0200000000000000000000000000000000000000000000000000000000) {
            return 0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x150b7a0200000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x0e720282
    /// @custom:signature   Unresolved_0e720282(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_0e720282(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xe0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg6 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        require(block.timestamp > arg3, CustomError_7a4df079());
        require(block.timestamp < arg4, CustomError_3d91b05f());
        if (!(var_l + (0x0100 + (var_l + 0x20) - var_l + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_l + (0x0100 + (var_l + 0x20) - var_l + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_l)) {
            uint256 var_l = var_l + (0x0100 + (var_l + 0x20) - var_l + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(msg.data[0x04 + arg6] >= 0x20, CustomError_8baa579f());
            require(0x20 <= msg.data[0x04 + arg6]);
            if (!(var_l + (var_l + 0x34 - var_l + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_l + (var_l + 0x34 - var_l + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_l)) {
                uint256 var_l = var_l + (var_l + 0x34 - var_l + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(msg.data[0x04 + arg6 + 0x20] != keccak256(memory[var_l + 0x20:var_l + 0x20 + var_o]), CustomError_8baa579f());
                uint256 var_a = var_a;
                uint256 var_a = var_a;
            }
        }
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] == 0x41) {
            if (msg.data[0x04 + arg1 + 0x20 + 0x20] > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                if (address(this)) {
                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                } else {
                    return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                }
            } else {
                uint8 var_b = uint8(msg.data[0x04 + arg1 + 0x20 + 0x40]);
                uint256 var_d = msg.data[0x04 + arg1 + 0x20 + 0x20];
                require(memory[0x20]);
            }
        } else {
            if (msg.data[0x04 + arg1] > 0x26) {
                require(0x20 <= msg.data[0x04 + arg1]);
                require(0x26 <= msg.data[0x04 + arg1]);
                if (uint48(msg.data[0x20 + (0x04 + arg1 + 0x20)] >> 0xd0)) {
                    if (block.timestamp > uint48(msg.data[0x20 + (0x04 + arg1 + 0x20)] >> 0xd0)) {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    } else {
                        if (!(var_f + (var_f + 0x34 - var_f + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_f + (var_f + 0x34 - var_f + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_f)) {
                            uint256 var_f = var_f + (var_f + 0x34 - var_f + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            if (msg.data[0x04 + arg1 + 0x20] == keccak256(memory[var_f + 0x20:var_f + 0x20 + var_h])) {
                                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                            } else {
                                uint256 var_e = var_e;
                                uint256 var_e = var_e;
                            }
                        }
                    }
                } else {
                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                }
            } else {
                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
            }
        }
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(!(msg.sender + 0xffffffffffffffffffffffffffffffff8e8d821dd1a1627450f125390c825fce), CustomError_d663742a());
        payable(address(msg.sender)).transfer(arg2);
        if (!ret0.length) {
            require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
            require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
            require(0x04 <= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
            if ((0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])] & 0xffffffff00000000000000000000000000000000000000000000000000000000 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x8dd7712f00000000000000000000000000000000000000000000000000000000) {
                return 0x01;
            } else {
                require(msg.data[0x04 + arg0 + 0x0100] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]]);
                if (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]] < 0x26) {
                    return 0x01;
                } else {
                    require(msg.data[0x04 + arg0 + 0x0100] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]]);
                    require(0x20 <= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]]);
                    require(0x26 <= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]]);
                    if (!(var_d + (var_d + 0x34 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x34 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (var_d + 0x34 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        if (msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100])] == keccak256(memory[var_d + 0x20:var_d + 0x20 + var_f])) {
                            if (0x01) {
                                require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                                require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
                                require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
                                require(0x04 <= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
                                require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
                                require(0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]) - (0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))) >= 0x20);
                                require(msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))] <= 0xffffffffffffffff);
                                require(0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))] + 0x1f < 0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]));
                                if (msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))]] <= 0xffffffffffffffff && !(var_d + (0x20 + (msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))]] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + (msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))]] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                                    uint256 var_d = var_d + (0x20 + (msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))]] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                    require(0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))] + (msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))]] << 0x05) + 0x20 <= 0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]));
                                    if (0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))] + 0x20 < 0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))] + (msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))]] << 0x05) + 0x20) {
                                        require(msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))] + 0x20] <= 0xffffffffffffffff);
                                        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]) - (0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))] + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))] + 0x20])) >= 0x60);
                                        if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
                                            uint256 var_d = var_d + 0x60;
                                            require(!(address(msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))] + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))] + 0x20] + 0x20]) - msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))] + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))] + 0x20] + 0x20]));
                                            require(msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))] + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60])) + msg.data[0x04 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]))] + 0x20] + 0x60] > 0xffffffffffffffff);
                                        }
                                    } else {
                                        if (0 >= var_f) {
                                            return 0x01;
                                        } else {
                                            if (0 < var_f) {
                                                if (!0) {
                                                    return 0x01;
                                                } else {
                                                    if (uint16(msg.data[0x04 + arg0 + 0x20] >> 0x40) < storage_map_p[uint16(msg.data[0x04 + arg0 + 0x20] >> 0x50)].field_0) {
                                                        if (!0) {
                                                            return 0x01;
                                                        } else {
                                                            require(msg.data[0x04 + arg0 + 0x40] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                                                            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] <= 0xffffffffffffffff);
                                                            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]]);
                                                            require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                                                            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
                                                            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
                                                            require(msg.data[0x04 + arg0 + 0xe0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                                                            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]] <= 0xffffffffffffffff);
                                                            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]]);
                                                        }
                                                    } else {
                                                        if (uint16(msg.data[0x04 + arg0 + 0x20] >> 0x40) + 0x01 <= 0xffff) {
                                                            uint16 var_a = uint16(msg.data[0x04 + arg0 + 0x20] >> 0x50);
                                                            storage_map_p[var_a] = storage_map_p[var_a] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 | uint16(uint16(msg.data[0x04 + arg0 + 0x20] >> 0x40) + 0x01);
                                                            emit Event_b4843df9(uint16(msg.data[0x04 + arg0 + 0x20] >> 0x50), uint16(msg.data[0x04 + arg0 + 0x20] >> 0x40));
                                                            return 0x01;
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            uint256 var_a = var_a;
                            uint256 var_a = var_a;
                        }
                        return 0x01;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x274f15a0
    /// @custom:signature   Unresolved_274f15a0(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_274f15a0(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(!storage_map_o[arg0][arg1].field_0, CustomError_232555ae());
        if (msg.data[0x04 + arg2]) {
            if (!(var_h + (var_h + 0x80 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + (var_h + 0x80 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
                uint256 var_h = var_h + (var_h + 0x80 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(msg.data[0x04 + arg2] >= 0x20, CustomError_8baa579f());
                require(0x20 <= msg.data[0x04 + arg2]);
                if (!(var_h + (var_h + 0x34 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + (var_h + 0x34 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
                    uint256 var_h = var_h + (var_h + 0x34 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(msg.data[0x04 + arg2 + 0x20] != keccak256(memory[var_h + 0x20:var_h + 0x20 + var_k]), CustomError_8baa579f());
                    uint256 var_a = var_a;
                    uint256 var_a = var_a;
                }
            }
        } else {
            require(!(msg.sender - address(this)), CustomError_a575ba1c());
            storage_map_o[arg0][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_o[arg0][arg1];
            emit Event_b7fb3811(arg0, arg1);
        }
    }
    
    /// @custom:selector    0x3f707e6b
    /// @custom:signature   Unresolved_3f707e6b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_3f707e6b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (var_d << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(msg.data[0x04 + arg0 + 0x20] <= 0xffffffffffffffff);
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data.length - (0x04 + arg0 + msg.data[0x04 + arg0 + 0x20])) >= 0x60);
            if (!(var_c + 0x60 > 0xffffffffffffffff | var_c + 0x60 < var_c)) {
                require(!(address(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20] + 0x20]) - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20] + 0x20]));
                require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20] + 0x60] <= 0xffffffffffffffff);
            }
        }
    }
    
    /// @custom:selector    0x466e5483
    /// @custom:signature   Unresolved_466e5483(uint256 arg0, uint256 arg1, address arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_466e5483(uint256 arg0, uint256 arg1, address arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg0 + (msg.data[0x04 + arg0] << 0x06) + 0x24 <= msg.data.length);
        require(store_q, CustomError_f92ee8a9());
        require(!address(this).code.length, CustomError_f92ee8a9());
        storage_map_c = storage_map_c & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 | 0x01;
        address var_c = address(this).code[0x1d:0x1d + 0x40];
        uint256 var_b = var_b + 0x20 + 0x40;
        if (var_c == 0x20) {
            require(var_b + var_c + 0x20 - (var_b + 0x20) >= 0x20);
            require(address(var_f) - var_f);
        } else {
            require(!msg.sender, CustomError_e6fbfd66());
            require(msg.data[0x04 + arg0], CustomError_1010ccc9());
            if (0 < msg.data[0x04 + arg0]) {
                if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
                    require(!(address(msg.data[arg0 + 0x24 + 0x20]) - msg.data[arg0 + 0x24 + 0x20]));
                    require(msg.data[arg0 + 0x24] != 0xfbb67fda52d4bfb8bf, CustomError_f5a267f1());
                    if (msg.data[arg0 + 0x24]) {
                        require(store_a, CustomError_8d09a73e());
                        require(!storage_map_b[msg.data[arg0 + 0x24]], CustomError_8d09a73e());
                        if (!(var_b + (var_b + 0x34 - var_b + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_b + (var_b + 0x34 - var_b + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_b)) {
                            uint256 var_b = var_b + (var_b + 0x34 - var_b + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            require(msg.data[arg0 + 0x24] != keccak256(memory[var_b + 0x20:var_b + 0x20 + var_c]), CustomError_c954459d());
                            require(address(msg.data[arg0 + 0x24 + 0x20]) == 0x01, CustomError_5b4cda16());
                            require(address(msg.data[arg0 + 0x24 + 0x20]) == 0x01, CustomError_5b4cda16());
                            uint256 var_a = var_a;
                            storage_map_c[var_a] = address(msg.data[arg0 + 0x24 + 0x20]) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[var_a];
                            uint256 var_a = var_a;
                            storage_map_c[var_a] = 0x0100000000000000000000000000000000000000000000000000;
                            require(msg.data[arg0 + 0x24] != 0xfbb67fda52d4bfb8bf, CustomError_f5a267f1());
                            if (msg.data[arg0 + 0x24] && !store_a) {
                                storage_map_b[storage_map_b] = 0x01;
                                storage_map_b[store_d] = 0x02;
                                storage_map_b[store_e] = 0x03;
                            }
                        }
                    }
                }
            } else {
                emit WalletInitialized();
                if (!store_r) {
                    storage_map_c = 0xffffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffffff & storage_map_c;
                    emit Event_c7f505b2(0x01);
                }
            }
        }
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(address(this) != 0xcef0aac642f0f9b9cd575cc08faa511afdf54743, CustomError_9f03a026());
        require(!(msg.sender - address(this)), CustomError_a575ba1c());
        uint256 var_a = var_a;
        (bool success, bytes memory ret0) = address(storage_map_c).Unresolved_(memory[0x1d:0x1d + 0x04]); // staticcall
        require(!(var_c - var_a), CustomError_55299b49());
        emit Event_bc7cd75a(storage_map_c);
        storage_map_c = arg0;
        if (msg.data[0x04 + arg1]) {
            (bool success, bytes memory ret0) = address(storage_map_c).Unresolved_(memory[var_d:var_d + msg.data[0x04 + arg1]]); // delegatecall
            require(success);
        }
    }
    
    /// @custom:selector    0x550d0122
    /// @custom:signature   Unresolved_550d0122(uint16 arg0) public view returns (uint16)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function Unresolved_550d0122(uint16 arg0) public view returns (uint16) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_p[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x6b1ab6de
    /// @custom:signature   Unresolved_6b1ab6de(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6b1ab6de(uint256 arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (!(var_c + (var_c + 0x34 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (var_c + 0x34 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (var_c + 0x34 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (arg0 == keccak256(memory[var_c + 0x20:var_c + 0x20 + var_f])) {
                return abi.encodePacked(0x01, 0x0100000000000000000000000000000000000000000000000000);
            } else {
                uint256 var_d = var_d;
                if (!storage_map_s[var_d].field_0) {
                    return abi.encodePacked(0, 0);
                } else {
                    uint256 var_d = var_d;
                    var_h = storage_map_s[var_d];
                    return abi.encodePacked(var_h.field_0.field_0, var_h);
                }
            }
        }
    }
    
    /// @custom:selector    0x8388464e
    /// @custom:signature   Unresolved_8388464e(address arg0) public pure returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8388464e(address arg0) public pure returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        return arg0;
    }
    
    /// @custom:selector    0x850aaf62
    /// @custom:signature   Unresolved_850aaf62(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_850aaf62(address arg0, uint256 arg1) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        uint256 var_b = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_a:var_a + (var_a + msg.data[0x04 + arg1] - var_a)]); // delegatecall
        require(ret0.length, CustomError_99410554());
        if (ret0.length <= 0xffffffffffffffff) {
            require(var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a, CustomError_99410554());
        }
    }
    
    /// @custom:selector    0x88b7ab63
    /// @custom:signature   Unresolved_88b7ab63(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_88b7ab63(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xe0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg6 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        if (msg.sender - arg1) {
            address var_c = var_g;
            revert CustomError_a54718e8();
        } else {
            require(block.timestamp > arg3, CustomError_7a4df079());
            require(block.timestamp < arg4, CustomError_3d91b05f());
            if (!(var_m + (0x0100 + (var_m + 0x20) - var_m + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_m + (0x0100 + (var_m + 0x20) - var_m + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_m)) {
                uint256 var_m = var_m + (0x0100 + (var_m + 0x20) - var_m + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(msg.data[0x04 + arg6] >= 0x20, CustomError_8baa579f());
                require(0x20 <= msg.data[0x04 + arg6]);
                if (!(var_m + (var_m + 0x34 - var_m + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_m + (var_m + 0x34 - var_m + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_m)) {
                    uint256 var_m = var_m + (var_m + 0x34 - var_m + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(msg.data[0x04 + arg6 + 0x20] != keccak256(memory[var_m + 0x20:var_m + 0x20 + var_p]), CustomError_8baa579f());
                    uint256 var_a = var_a;
                    uint256 var_a = var_a;
                }
            }
        }
    }
    
    /// @custom:selector    0x8dd7712f
    /// @custom:signature   Unresolved_8dd7712f(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_8dd7712f(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(!(msg.sender - 0x71727de22e5e9d8baf0edac6f37da032), CustomError_d663742a());
        require(msg.data[0x04 + arg0 + 0x0100] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]]);
        require(0x20 <= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]]);
        require(0x26 <= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]]);
        if (!(var_d + (var_d + 0x34 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x34 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (var_d + 0x34 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100])] != keccak256(memory[var_d + 0x20:var_d + 0x20 + var_f]), CustomError_c954459d());
            uint256 var_a = var_a;
            uint256 var_a = var_a;
        }
    }
    
    /// @custom:selector    0xa05bd44e
    /// @custom:signature   Unresolved_a05bd44e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_a05bd44e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0 + 0x40] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]]);
        require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
        require(msg.data[0x04 + arg0 + 0xe0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]]);
    }
    
    /// @custom:selector    0xa85a325c
    /// @custom:signature   Unresolved_a85a325c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_a85a325c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        if (!(var_a + 0x40 > 0xffffffffffffffff | var_a + 0x40 < var_a)) {
            uint256 var_a = var_a + 0x40;
            require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
            require(arg0 + msg.data[0x04 + arg0] + 0x04 + 0x1f < msg.data.length);
            if (msg.data[arg0 + msg.data[0x04 + arg0] + 0x04] <= 0xffffffffffffffff && !(var_a + (0x20 + (msg.data[arg0 + msg.data[0x04 + arg0] + 0x04] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x20 + (msg.data[arg0 + msg.data[0x04 + arg0] + 0x04] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                uint256 var_a = var_a + (0x20 + (var_d << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(arg0 + msg.data[0x04 + arg0] + 0x04 + (msg.data[arg0 + msg.data[0x04 + arg0] + 0x04] << 0x05) + 0x20 <= msg.data.length);
                if (arg0 + msg.data[0x04 + arg0] + 0x04 + 0x20 < arg0 + msg.data[0x04 + arg0] + 0x04 + (msg.data[arg0 + msg.data[0x04 + arg0] + 0x04] << 0x05) + 0x20) {
                    require(msg.data[arg0 + msg.data[0x04 + arg0] + 0x04 + 0x20] <= 0xffffffffffffffff);
                    require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data.length - (arg0 + msg.data[0x04 + arg0] + 0x04 + msg.data[arg0 + msg.data[0x04 + arg0] + 0x04 + 0x20])) >= 0x60);
                    if (!(var_a + 0x60 > 0xffffffffffffffff | var_a + 0x60 < var_a)) {
                        uint256 var_a = var_a + 0x60;
                        require(!(address(msg.data[arg0 + msg.data[0x04 + arg0] + 0x04 + msg.data[arg0 + msg.data[0x04 + arg0] + 0x04 + 0x20] + 0x20]) - msg.data[arg0 + msg.data[0x04 + arg0] + 0x04 + msg.data[arg0 + msg.data[0x04 + arg0] + 0x04 + 0x20] + 0x20]));
                        require(msg.data[arg0 + msg.data[0x04 + arg0] + 0x04 + msg.data[arg0 + msg.data[0x04 + arg0] + 0x04 + 0x20] + 0x60] <= 0xffffffffffffffff);
                        require(arg0 + msg.data[0x04 + arg0] + 0x04 + msg.data[arg0 + msg.data[0x04 + arg0] + 0x04 + 0x20] + msg.data[arg0 + msg.data[0x04 + arg0] + 0x04 + msg.data[arg0 + msg.data[0x04 + arg0] + 0x04 + 0x20] + 0x60] + 0x20 + 0x1f < msg.data.length);
                    }
                } else {
                    require(arg1 <= 0xffffffffffffffff);
                    require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
                    bytes32 var_e = var_i >> 0x40;
                    emit NonceConsumed(var_e, uint64(var_i));
                    storage_map_h[var_e] = storage_map_h[var_e] & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 | uint64(storage_map_h[var_e].field_0 + 0x01);
                    require(uint64(var_i) == storage_map_h[var_i >> 0x40].field_0, CustomError_b1373a6c());
                    require(msg.data[0x04 + arg1] >= 0x26, CustomError_b670f2a3());
                    require(0x20 <= msg.data[0x04 + arg1]);
                    require(0x26 <= msg.data[0x04 + arg1]);
                    require(uint48(msg.data[0x20 + (0x04 + arg1 + 0x20)] >> 0xd0), CustomError_de711c17());
                    require(block.timestamp <= uint48(msg.data[0x20 + (0x04 + arg1 + 0x20)] >> 0xd0), CustomError_de711c17());
                    if (!(var_a + (var_a + 0x34 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (var_a + 0x34 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                        uint256 var_a = var_a + (var_a + 0x34 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(msg.data[0x04 + arg1 + 0x20] != keccak256(memory[var_a + 0x20:var_a + 0x20 + var_l]), CustomError_c954459d());
                        uint256 var_b = var_b;
                        uint256 var_b = var_b;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xae7dbde1
    /// @custom:signature   Unresolved_ae7dbde1(uint256 arg0, address arg1, address arg2, uint256 arg3) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_ae7dbde1(uint256 arg0, address arg1, address arg2, uint256 arg3) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg0 + msg.data[0x04 + arg0] * 0x60 + 0x24 <= msg.data.length);
        require(!(msg.sender - address(this)), CustomError_a575ba1c());
        if (0 < msg.data[0x04 + arg0]) {
            if (0 < msg.data[0x04 + arg0]) {
                require(!(address(msg.data[arg0 + 0x24 + 0x20]) - msg.data[arg0 + 0x24 + 0x20]));
                require(address(msg.data[arg0 + 0x24 + 0x20]), CustomError_5461585f());
                require(address(msg.data[arg0 + 0x24]) - msg.data[arg0 + 0x24]);
            }
        } else {
            return true;
        }
    }
    
    /// @custom:selector    0xf3256709
    /// @custom:signature   Unresolved_f3256709(uint256 arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f3256709(uint256 arg0, uint256 arg1) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        var_c = storage_map_o[arg0][arg1].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xac4c5fcc
    /// @custom:signature   updateOwner(bytes32 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function updateOwner(bytes32 arg0, address arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg1 - arg1));
        require(!(msg.sender - address(this)), CustomError_a575ba1c());
        require(arg0 != 0xfbb67fda52d4bfb8bf, CustomError_f5a267f1());
        if (arg0) {
            require(store_a, CustomError_580e542f());
            require(storage_map_b[arg0], CustomError_580e542f());
            if (arg1 != 0x01) {
                require(arg1.code.length, CustomError_5b4cda16());
                uint256 var_a = var_a;
                storage_map_c[var_a] = var_e | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[var_a];
            } else {
                require(arg1 == 0x01, CustomError_5b4cda16());
                uint256 var_a = var_a;
                storage_map_c[var_a] = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[var_a];
            }
            uint256 var_a = var_a;
            storage_map_c[var_a] = arg2;
            emit OwnerUpdated(arg0, arg1, arg2);
        }
    }
}