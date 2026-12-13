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
    uint256 public constant localEidV2 = 30101;
    uint256 public constant unresolved_a217fddf = 0;
    uint256 public constant vid = 30101;
    
    bytes32 store_a; // storage slot: 0x01
    uint8 store_j; // storage slot: 0x01
    address store_k; // storage slot: 0x02
    bytes32 store_f; // storage slot: 0x02
    bytes store_i; // storage slot: 0x04
    uint64 store_g; // storage slot: 0x04
    bytes32 store_h; // storage slot: 0x06
    uint64 public quorum; // storage slot: 0x06
    
    mapping(uint256 => mapping(address => bytes32)) storage_map_d; // storage slot: 0x00
    mapping(uint32 => bytes) storage_map_c; // storage slot: 0x03
    mapping(address => bytes32) storage_map_l; // storage slot: 0x05
    mapping(uint32 => uint128) storage_map_b; // storage slot: 0x07
    mapping(uint256 => uint8) storage_map_m; // storage slot: 0x08
    
    error DVN_OnlySelf();
    event Event_2f878811();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_f6391f5c();
    event SetDefaultMultiplierBps(uint16);
    event SetDstConfig((uint32,uint64,uint16,uint128)[]);
    event SetPriceFeed(address);
    event SetWorkerLib(address);
    event UpdateQuorum(uint64);
    
    /// @custom:selector    0xd2ae2104
    /// @custom:signature   allowlistSize() public view returns (uint64)
    function allowlistSize() public view returns (uint64) {
        return uint64(store_a / 0x01000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x9e944965
    /// @custom:signature   dstConfig(uint32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function dstConfig(uint32 arg0) public view returns (bytes memory) {
        require(true);
        return abi.encodePacked(storage_map_b[arg0].field_0.field_0, uint16(storage_map_b[arg0] / 0x010000000000000000), uint128(storage_map_b[arg0] / 0x0100000000000000000000));
    }
    
    /// @custom:selector    0x26e67a37
    /// @custom:signature   getSupportedOptionTypes(uint32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function getSupportedOptionTypes(uint32 arg0) public view returns (bytes memory) {
        require(true);
        return abi.encodePacked(0x20, var_g);
    }
    
    /// @custom:selector    0x2de11376
    /// @custom:signature   hasAcl(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function hasAcl(address arg0) public view returns (bool) {
        require(true);
        if (!storage_map_d[0x4270fae16c6d150d00e80b689daca99e8073b1838ff2b6063a37be9d851283e4][arg0].field_0) {
            if (!uint64(store_a / 0x01000000000000000000000000000000000000000000)) {
                if (uint64(store_a / 0x01000000000000000000000000000000000000000000)) {
                    return false;
                } else {
                    return true;
                }
            } else {
                if (!storage_map_d[arg0][arg0].field_0) {
                    return false;
                } else {
                    return true;
                }
            }
        } else {
            return false;
        }
    }
    
    /// @custom:selector    0xc358de0a
    /// @custom:signature   setDefaultMultiplierBps(uint16 arg0) public
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function setDefaultMultiplierBps(uint16 arg0) public {
        require(true);
        if (storage_map_d[msg.sender][msg.sender].field_0) {
            store_a = arg0 * 0x010000000000000000000000000000000000000000000000000000000000 | 0xff0000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffff & store_a;
            emit SetDefaultMultiplierBps(arg0);
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x724e78da
    /// @custom:signature   setPriceFeed(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setPriceFeed(address arg0) public {
        require(true);
        if (storage_map_d[msg.sender][msg.sender].field_0) {
            store_f = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
            emit SetPriceFeed(arg0);
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x8585c945
    /// @custom:signature   setQuorum(uint64 arg0) public
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function setQuorum(uint64 arg0) public {
        require(true);
        require(msg.sender == address(this), CustomError_faba723a());
        require(0 - arg0, CustomError_5f86e177());
        require(store_g >= arg0, CustomError_f1c582ae());
        store_h = arg0 | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & store_h;
        emit UpdateQuorum(arg0);
    }
    
    /// @custom:selector    0xcd88b903
    /// @custom:signature   setSupportedOptionTypes(uint32 arg0, uint8[] arg1) public
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setSupportedOptionTypes(uint32 arg0, uint8[] arg1) public {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (storage_map_d[msg.sender][msg.sender].field_0) {
            storage_map_c[arg0] = msg.data[0x04 + arg1];
            storage_map_c[arg0][0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_c[arg0][0];
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0xc7b2370b
    /// @custom:signature   setWorkerFeeLib(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setWorkerFeeLib(address arg0) public {
        require(true);
        if (storage_map_d[msg.sender][msg.sender].field_0) {
            store_a = arg0 * 0x0100 | 0xffffffffffffffffffffff0000000000000000000000000000000000000000ff & store_a;
            emit SetWorkerLib(arg0);
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0xfd62e750
    /// @custom:signature   signerSize() public view returns (uint256)
    function signerSize() public view returns (uint256) {
        return store_i;
    }
    
    /// @custom:selector    0x01e33667
    /// @custom:signature   Unresolved_01e33667(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_01e33667(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x1095b6d7
    /// @custom:signature   Unresolved_1095b6d7(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1095b6d7(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x16c38b3c
    /// @custom:signature   Unresolved_16c38b3c(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_16c38b3c(uint256 arg0) public {
        if (!msg.value) {
            if (storage_map_d[0][msg.sender].field_0) {
                if (!arg0) {
                    require(store_j, "Pausable: not paused");
                    store_a = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_a;
                    emit Event_5db9ee0a(msg.sender);
                } else {
                    require(!store_j, "Pausable: paused");
                    store_a = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_a;
                    emit Event_62e78cea(msg.sender);
                }
            } else {
                if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_h && (0x01 < var_h && (true | !0x02 && 0x01 <= 0x29)))))) {
                    require(0x29 > 0x01, "Strings: hex length insufficient");
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        return storage_map_d[arg0].field_1;
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public {
        require(true);
        uint256 var_a = var_a;
        if (arg0 != var_a) {
            uint256 var_a = var_a;
            require(!(arg0 - var_a), CustomError_94fdc372());
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_f && (0x01 < var_f && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        } else {
            require(msg.sender == address(this), CustomError_faba723a());
            uint256 var_a = var_a;
            if (arg0 == var_a && (storage_map_d[arg0][arg1].field_0 && !storage_map_d[arg0][arg1].field_0)) {
                storage_map_d[arg0][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[arg0][arg1];
                emit Event_2f878811(arg0, arg1, msg.sender);
            }
        }
    }
    
    /// @custom:selector    0x30bb3aac
    /// @custom:signature   Unresolved_30bb3aac(uint32 arg0, uint64 arg1, address arg2, uint256 arg3) public returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_30bb3aac(uint32 arg0, uint64 arg1, address arg2, uint256 arg3) public returns (uint256) {
        require(true);
        require(true);
        require(true);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(!storage_map_d[0x4270fae16c6d150d00e80b689daca99e8073b1838ff2b6063a37be9d851283e4][arg2].field_0, CustomError_4ab5ebcd());
        require(!uint64(store_a / 0x01000000000000000000000000000000000000000000), CustomError_4ab5ebcd());
    }
    
    /// @custom:selector    0x31cb6105
    /// @custom:signature   Unresolved_31cb6105(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_31cb6105(address arg0, uint256 arg1) public {
        if (!msg.value) {
            require(msg.sender == address(this), CustomError_faba723a());
            if (!arg1) {
                require(storage_map_l[arg0], CustomError_7e1e4ae2());
                if (storage_map_l[arg0] - 0x01 <= storage_map_l[arg0] && (store_i - 0x01 <= store_i && (store_i - 0x01 < store_i && storage_map_l[arg0] - 0x01 < store_i))) {
                    store_i[storage_map_l[arg0] - 0x01] = store_i[store_i - 0x01];
                    storage_map_l[store_i[store_i - 0x01]] = storage_map_l[store_i[store_i - 0x01]];
                    if (store_i) {
                        store_i[store_i - 0x01] = 0;
                        store_i -= 0x01;
                        storage_map_l[arg0] = 0;
                        revert CustomError_7e1e4ae2();
                    }
                }
            } else {
                require(arg0, CustomError_5cbf6e26());
                if (!storage_map_l[arg0]) {
                    store_i += 0x01;
                    store_i[store_i] = arg0;
                    storage_map_l[arg0] = store_i;
                }
                revert CustomError_58c8d2a0();
            }
        }
        revert();
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public pure {
        require(false, CustomError_dec9f031());
    }
    
    /// @custom:selector    0x52d3b871
    /// @custom:signature   Unresolved_52d3b871(uint256 arg0, uint32 arg1, uint64 arg2, uint16 arg3, address arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint16", "bytes2", "int16"]
    /// @param              arg4 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_52d3b871(uint256 arg0, uint32 arg1, uint64 arg2, uint16 arg3, address arg4) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (storage_map_d[msg.sender][msg.sender].field_0) {
            if (0 >= msg.data[0x04 + arg0]) {
                if (0 >= msg.data[0x04 + arg0]) {
                    emit SetDstConfig(0x20, msg.data[0x04 + arg0]);
                } else {
                    require(msg.data[0x20 + (0x04 + arg0)] == uint32(msg.data[0x20 + (0x04 + arg0)]));
                    require(msg.data[0x20 + (0x04 + arg0) + 0x20] == uint64(msg.data[0x20 + (0x04 + arg0) + 0x20]));
                    require(msg.data[0x20 + (0x04 + arg0) + 0x40] == uint16(msg.data[0x20 + (0x04 + arg0) + 0x40]));
                    require(msg.data[0x20 + (0x04 + arg0) + 0x60] == uint128(msg.data[0x20 + (0x04 + arg0) + 0x60]));
                }
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(0x20 + (0x20 + (0x04 + arg0)) + 0x20 - (0x20 + (0x20 + (0x04 + arg0))) >= 0x20);
                    require(msg.data[0x20 + (0x20 + (0x04 + arg0))] == uint64(msg.data[0x20 + (0x20 + (0x04 + arg0))]));
                    require(0x20 + (0x04 + arg0) + 0x60 - (0x20 + (0x04 + arg0) + 0x40) >= 0x20);
                    require(msg.data[0x20 + (0x04 + arg0) + 0x40] == uint16(msg.data[0x20 + (0x04 + arg0) + 0x40]));
                    require(0x20 + (0x04 + arg0) + 0x80 - (0x20 + (0x04 + arg0) + 0x60) >= 0x20);
                    require(msg.data[0x20 + (0x04 + arg0) + 0x60] == uint128(msg.data[0x20 + (0x04 + arg0) + 0x60]));
                    require(0x20 + (0x04 + arg0) + 0x20 - (0x20 + (0x04 + arg0)) >= 0x20);
                    require(msg.data[0x20 + (0x04 + arg0)] == uint32(msg.data[0x20 + (0x04 + arg0)]));
                }
            }
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_j && (0x01 < var_j && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x5553fb8e
    /// @custom:signature   Unresolved_5553fb8e(uint16 arg0) public pure
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function Unresolved_5553fb8e(uint16 arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_j;
    }
    
    /// @custom:selector    0x736c0d5b
    /// @custom:signature   Unresolved_736c0d5b(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_736c0d5b(address arg0) public view returns (bool) {
        require(true);
        return storage_map_l[arg0];
    }
    
    /// @custom:selector    0x741bef1a
    /// @custom:signature   Unresolved_741bef1a() public view returns (address)
    function Unresolved_741bef1a() public view returns (address) {
        return store_k;
    }
    
    /// @custom:selector    0x7df73e27
    /// @custom:signature   Unresolved_7df73e27(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7df73e27(address arg0) public view returns (bool) {
        require(true);
        return storage_map_l[arg0];
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(true);
        return storage_map_d[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0x94cf795e
    /// @custom:signature   Unresolved_94cf795e() public view returns (bytes memory)
    function Unresolved_94cf795e() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0x95d376d7
    /// @custom:signature   Unresolved_95d376d7(uint256 arg0, uint256 arg1, uint64 arg2, address arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_95d376d7(uint256 arg0, uint256 arg1, uint64 arg2, address arg3) public payable returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (storage_map_d[msg.sender][msg.sender].field_0) {
            require(0x04 + arg0 + 0xa0 - (0x04 + arg0 + 0x80) >= 0x20);
            require(msg.data[0x04 + arg0 + 0x80] == address(msg.data[0x04 + arg0 + 0x80]));
            require(!storage_map_d[0x4270fae16c6d150d00e80b689daca99e8073b1838ff2b6063a37be9d851283e4][address(msg.data[0x04 + arg0 + 0x80])].field_0, CustomError_4ab5ebcd());
            if (uint64(store_a / 0x01000000000000000000000000000000000000000000)) {
                address var_a = address(msg.data[0x04 + arg0 + 0x80]);
                revert CustomError_4ab5ebcd();
            }
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_l && (0x01 < var_l && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0xb143044b
    /// @custom:signature   Unresolved_b143044b(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_b143044b(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (storage_map_d[msg.sender][msg.sender].field_0) {
            if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
                require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff61);
                require(msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x20 - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) >= 0x20);
                require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)] == uint32(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)]));
                if (uint32(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)]) != 0x7595 && msg.data[0x60 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20))] <= block.timestamp) {
                    require(msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x20 - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) >= 0x20);
                    require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)] == uint32(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)]));
                    require(msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40 - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x20) >= 0x20);
                    require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x20] == address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x20]));
                    require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40] < msg.data.length - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]] <= 0xffffffffffffffff);
                    require(0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]) <= msg.data.length - msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]]);
                }
            }
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_f && (0x01 < var_f && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0xc5e193cd
    /// @custom:signature   Unresolved_c5e193cd(uint16 arg0) public pure
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function Unresolved_c5e193cd(uint16 arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xc7a823e0
    /// @custom:signature   Unresolved_c7a823e0(uint256 arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_c7a823e0(uint256 arg0, uint256 arg1) public returns (bool) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (quorum == quorum * 0x41 / 0x41 | !0x41) {
            if (msg.data[0x04 + arg1] == quorum * 0x41) {
                if (true | !0x41 && (0x01 <= 0x01 && true | !0x41)) {
                    require(0 <= 0x41);
                    require(0x41 <= msg.data[0x04 + arg1]);
                    if (!(0x41 - var_h)) {
                        uint256 var_d = var_d + 0x20;
                        require(memory[0x20]);
                    }
                }
            } else {
                if (0x01 < 0x04) {
                    return abi.encodePacked(0, 0x01);
                }
            }
        }
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public {
        require(true);
        uint256 var_a = var_a;
        if (arg0 != var_a) {
            uint256 var_a = var_a;
            require(!(arg0 - var_a), CustomError_94fdc372());
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_f && (0x01 < var_f && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        } else {
            require(msg.sender == address(this), CustomError_faba723a());
            if (uint64(store_a / 0x01000000000000000000000000000000000000000000)) {
                store_a = uint64(type(uint256).max + uint64(store_a / 0x01000000000000000000000000000000000000000000)) * 0x01000000000000000000000000000000000000000000 | 0xffffff0000000000000000ffffffffffffffffffffffffffffffffffffffffff & store_a;
                if (storage_map_d[arg0][arg1].field_0) {
                    storage_map_d[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[arg0][arg1];
                    emit Event_f6391f5c(arg0, arg1, msg.sender);
                }
            }
        }
    }
    
    /// @custom:selector    0xdafe0ccc
    /// @custom:signature   Unresolved_dafe0ccc(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dafe0ccc(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf010cb23
    /// @custom:signature   Unresolved_f010cb23(uint32 arg0, address arg1, uint256 arg2, uint256 arg3) public pure returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_f010cb23(uint32 arg0, address arg1, uint256 arg2, uint256 arg3) public pure returns (uint256) {
        require(true);
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        uint256 var_d = 0x38 + (msg.data[0x04 + arg2] + (0x20 + var_d));
        return keccak256(memory[0x20 + var_d:0x20 + var_d + var_h]);
    }
    
    /// @custom:selector    0xf3b4ebd0
    /// @custom:signature   Unresolved_f3b4ebd0(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_f3b4ebd0(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x60 + (0x04 + arg0)] > block.timestamp, CustomError_0bbaf263());
        require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        if (address(msg.data[0x04 + arg0 + 0x20]) != address(this)) {
            require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
            require(msg.data[0x04 + arg0] == uint32(msg.data[0x04 + arg0]));
            if (uint32(msg.data[0x04 + arg0]) != 0x7595) {
                require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
                require(msg.data[0x04 + arg0] == uint32(msg.data[0x04 + arg0]));
                require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                require(msg.data[0x04 + arg0 + 0x40] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]]);
            }
        }
    }
    
    /// @custom:selector    0xf42ed2ed
    /// @custom:signature   Unresolved_f42ed2ed(address arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_f42ed2ed(address arg0, uint256 arg1, uint256 arg2) public pure {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg2 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xfdb9b0f1
    /// @custom:signature   Unresolved_fdb9b0f1(address arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_fdb9b0f1(address arg0, uint256 arg1, uint256 arg2) public pure {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg2 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xaef18bf7
    /// @custom:signature   usedHashes(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedHashes(bytes32 arg0) public view returns (bool) {
        return storage_map_m[arg0].field_0;
    }
    
    /// @custom:selector    0xc416aa51
    /// @custom:signature   workerFeeLib() public view returns (address)
    function workerFeeLib() public view returns (address) {
        return address(store_a / 0x0100);
    }
}