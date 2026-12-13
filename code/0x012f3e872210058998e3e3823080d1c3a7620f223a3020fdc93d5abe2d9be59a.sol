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
    uint256 public constant CLAIM_TYPEHASH = 40325383005941540766904252798431778719991372407692562074235783000865113392745;
    uint256 public constant unresolved_01ae6b97 = 30000;
    uint256 public constant unresolved_102f2a78 = 5000;
    
    string public unresolved_06fdde03; // storage slot: 0x00
    string public unresolved_95d89b41; // storage slot: 0x01
    address public unresolved_8da5cb5b; // storage slot: 0x06
    bytes32 store_y; // storage slot: 0x06
    address public unresolved_e30c3978; // storage slot: 0x07
    bytes32 store_v; // storage slot: 0x07
    bytes32[] store_ab; // storage slot: 0x08
    address public unresolved_238ac933; // storage slot: 0x0a
    bytes32 store_w; // storage slot: 0x0a
    uint256 public feeUsd; // storage slot: 0x0b
    address public unresolved_741bef1a; // storage slot: 0x0c
    bytes32 store_n; // storage slot: 0x0c
    uint256 public maxStaleness; // storage slot: 0x0d
    uint256 public fixedFeeWei; // storage slot: 0x0e
    uint256 public toleranceBps; // storage slot: 0x0f
    address public unresolved_8b3ff224; // storage slot: 0x10
    bytes32 store_t; // storage slot: 0x10
    uint256 public unresolved_0ad8b2c1; // storage slot: 0x11
    bytes32 store_u; // storage slot: 0x12
    uint8 store_s; // storage slot: 0x12
    bytes32 store_z; // storage slot: 0x13
    bytes32 store_x; // storage slot: 0x14
    bytes32 store_ae; // storage slot: 0x15
    uint256 public totalRevoked; // storage slot: 0x16
    bytes32 store_i; // storage slot: 0x19
    uint256 store_af; // storage slot: 0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00
    
    mapping(uint256 => address) public unresolved_6352211e; // storage slot: 0x02
    mapping(uint256 => uint256) storage_map_l; // storage slot: 0x03
    mapping(uint256 => bytes32) storage_map_k; // storage slot: 0x04
    mapping(bytes32 => mapping(uint256 => uint8)) storage_map_j; // storage slot: 0x05
    mapping(address => bytes32) storage_map_a; // storage slot: 0x17
    mapping(uint256 => uint8) storage_map_f; // storage slot: 0x18
    
    error CustomError_00000000();
    event Event_1c0dfb53();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_7084f547();
    event Event_8be0079c();
    event Event_8c5be1e5();
    event FeeUsdUpdated(uint256);
    event FixedFeeUpdated(uint256);
    event OwnershipTransferStarted(address, address);
    event PriceFeedUpdated(address, uint256);
    event Revoked(uint256, address);
    event SignerUpdated(address);
    event ToleranceUpdated(uint256);
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x29998d4b
    /// @custom:signature   claimedBy(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function claimedBy(address arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_a[arg0];
    }
    
    /// @custom:selector    0xb45a3c0e
    /// @custom:signature   locked(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function locked(uint256 arg0) public view returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(unresolved_6352211e[arg0].field_0.field_0, CustomError_7e273289());
        return true;
    }
    
    /// @custom:selector    0x075378af
    /// @custom:signature   passUsed(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function passUsed(uint256 arg0) public view returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        return storage_map_f[arg0].field_0;
    }
    
    /// @custom:selector    0x3ae9a260
    /// @custom:signature   quoteFee() public returns (uint256)
    function quoteFee() public returns (uint256) {
        if (unresolved_741bef1a) {
            (bool success, bytes memory ret0) = address(unresolved_741bef1a).Unresolved_feaf968c(var_b); // staticcall
            if (success) {
                uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            }
            revert();
        } else {
            require(fixedFeeWei, CustomError_048d7f5f());
            return fixedFeeWei;
        }
    }
    
    /// @custom:selector    0x20c5429b
    /// @custom:signature   revoke(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function revoke(uint256 arg0) public {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20) {
            require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
            require(unresolved_6352211e[arg0].field_0.field_0, CustomError_9fe59932());
            store_i = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_i;
            if (unresolved_6352211e[arg0].field_0.field_0 != 0 && storage_map_j[unresolved_6352211e[arg0].field_0.field_0.field_0][0].field_0) {
                if (storage_map_j[unresolved_6352211e[arg0].field_0.field_0.field_0][0].field_0) {
                    require(unresolved_6352211e[arg0].field_0.field_0, CustomError_7e273289());
                    require(unresolved_6352211e[arg0].field_0.field_0 != 0, CustomError_a9fbf51f());
                    require(storage_map_j[unresolved_6352211e[arg0].field_0.field_0.field_0][0].field_0, CustomError_a9fbf51f());
                    emit Event_8c5be1e5(storage_map_j[unresolved_6352211e[arg0].field_0.field_0.field_0][0].field_0.field_0, 0, arg0);
                    storage_map_k[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_k[arg0];
                    storage_map_l[storage_map_k[arg0].field_0.field_0.field_0] -= 0x01;
                    storage_map_l[0] += 0x01;
                    unresolved_6352211e[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & unresolved_6352211e[arg0];
                    emit Transfer(unresolved_6352211e[arg0].field_0.field_0, 0, arg0);
                    require(unresolved_6352211e[arg0].field_0.field_0, CustomError_7e273289());
                    store_i = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_i;
                    totalRevoked += 0x01;
                    emit Revoked(arg0, unresolved_6352211e[arg0].field_0.field_0);
                } else {
                    if (storage_map_j[unresolved_6352211e[arg0].field_0.field_0.field_0][0].field_0.field_0) {
                        revert CustomError_177e802f();
                    } else {
                        revert CustomError_7e273289();
                    }
                }
            }
            revert CustomError_a4420a95();
        }
        revert();
    }
    
    /// @custom:selector    0x057894db
    /// @custom:signature   setFeeUsd(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setFeeUsd(uint256 arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        feeUsd = arg0;
        emit FeeUsdUpdated(arg0);
    }
    
    /// @custom:selector    0x6107a3cb
    /// @custom:signature   setFixedFeeWei(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setFixedFeeWei(uint256 arg0) public {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20) {
            require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
            require(arg0 != 0, CustomError_048d7f5f());
            fixedFeeWei = arg0;
            emit FixedFeeUpdated(arg0);
        }
        revert();
    }
    
    /// @custom:selector    0x73faf46d
    /// @custom:signature   setPriceFeed(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setPriceFeed(address arg0, uint256 arg1) public {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
            require(arg0 != 0, CustomError_048d7f5f());
            store_n = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_n;
            maxStaleness = arg1;
            emit PriceFeedUpdated(arg0, arg1);
        }
        revert();
    }
    
    /// @custom:selector    0xab4c6b9c
    /// @custom:signature   setToleranceBps(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setToleranceBps(uint256 arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        require(arg0 <= 0x03e8, CustomError_b355cf26());
        toleranceBps = arg0;
        emit ToleranceUpdated(arg0);
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if ((0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0xb45a3c0e00000000000000000000000000000000000000000000000000000000) {
            return (0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0xb45a3c0e00000000000000000000000000000000000000000000000000000000;
        } else {
            if ((0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x80ac58cd00000000000000000000000000000000000000000000000000000000) {
                return (0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x80ac58cd00000000000000000000000000000000000000000000000000000000;
            } else {
                return (0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
            }
        }
    }
    
    /// @custom:selector    0x081812fc
    /// @custom:signature   Unresolved_081812fc(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_081812fc(uint256 arg0) public view returns (address) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(unresolved_6352211e[arg0].field_0.field_0, CustomError_7e273289());
        return storage_map_k[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(false, CustomError_a4420a95());
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(true);
    }
    
    /// @custom:selector    0x3b7592f2
    /// @custom:signature   Unresolved_3b7592f2() public view returns (bool)
    function Unresolved_3b7592f2() public view returns (bool) {
        return store_s;
    }
    
    /// @custom:selector    0x3db40399
    /// @custom:signature   Unresolved_3db40399(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_3db40399(address arg0, uint256 arg1, uint256 arg2) public {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60) {
            require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
            require(arg1 <= 0x1388, CustomError_e592cda4());
            if (!arg2) {
                require(!arg2, CustomError_e592cda4());
            } else {
                require(arg1 != 0, CustomError_e592cda4());
            }
            store_t = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t;
            unresolved_0ad8b2c1 = arg1;
            store_u = arg2 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_u;
            emit Event_1c0dfb53(arg0, arg1, arg2);
        }
        revert();
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public
    function Unresolved_3f4ba83a() public {
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        require(uint8(store_v / 0x010000000000000000000000000000000000000000), CustomError_8dfc202b());
        store_v = 0 * 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_v;
        emit Event_5db9ee0a(var_b);
    }
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42842e0e(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(true);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return uint8(store_v / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x5eddd157
    /// @custom:signature   Unresolved_5eddd157(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5eddd157(uint256 arg0) public pure {
        revert();
    }
    
    /// @custom:selector    0x6c19e783
    /// @custom:signature   Unresolved_6c19e783(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6c19e783(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        require(arg0 - unresolved_8da5cb5b, CustomError_ae4d7b63());
        store_w = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_w;
        emit SignerUpdated(arg0);
    }
    
    /// @custom:selector    0x7036f00a
    /// @custom:signature   Unresolved_7036f00a() public view returns (uint256)
    function Unresolved_7036f00a() public view returns (uint256) {
        return store_x;
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(arg0, CustomError_89c62b64());
        return storage_map_l[arg0];
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        store_v = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_v;
        store_y = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_y;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x72a78692
    /// @custom:signature   Unresolved_72a78692() public view returns (uint256)
    function Unresolved_72a78692() public view returns (uint256) {
        return store_z;
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public
    function Unresolved_79ba5097() public {
        require(unresolved_e30c3978 == msg.sender, CustomError_118cdaa7());
        store_v = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_v;
        store_y = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_y;
        emit Event_8be0079c(unresolved_8da5cb5b, msg.sender);
    }
    
    /// @custom:selector    0x820cf183
    /// @custom:signature   Unresolved_820cf183(address arg0, uint256 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_820cf183(address arg0, uint256 arg1) public pure {
        revert();
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public
    function Unresolved_8456cb59() public {
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        require(!uint8(store_v / 0x010000000000000000000000000000000000000000), CustomError_d93c0665());
        store_v = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_v;
        emit Event_62e78cea(var_b);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_ab & 0x01) - (store_ab / 0x02 < 0x20) && (store_ab & 0x01) - (store_ab / 0x02 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            if (0x20 <= 0xffffffffffffffff && 0 <= 0xffffffffffffffff) {
                uint256 var_a = var_a + 0x20;
                return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, var_a + 0xe0 - var_a, var_a + 0xe0 + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) - var_a, block.chainid, address(this), 0, var_a + 0xe0 + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) - var_a, var_k, var_k, var_k);
            }
        }
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(false, CustomError_a4420a95());
    }
    
    /// @custom:selector    0xa2309ff8
    /// @custom:signature   Unresolved_a2309ff8() public view returns (uint256)
    function Unresolved_a2309ff8() public view returns (uint256) {
        return store_ae;
    }
    
    /// @custom:selector    0xb88d4fde
    /// @custom:signature   Unresolved_b88d4fde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b88d4fde(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80);
        require(true);
    }
    
    /// @custom:selector    0xc5cb0f41
    /// @custom:signature   Unresolved_c5cb0f41(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c5cb0f41(uint256 arg0) public view returns (uint256) {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20) {
            if (unresolved_8b3ff224 != 0) {
                if (!arg0 | unresolved_0ad8b2c1 == arg0 * unresolved_0ad8b2c1 / arg0) {
                    return arg0 * unresolved_0ad8b2c1 / 0x2710;
                }
            } else {
                return 0;
            }
        }
        revert();
    }
    
    /// @custom:selector    0xc87b56dd
    /// @custom:signature   Unresolved_c87b56dd(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c87b56dd(uint256 arg0) public view returns (bytes memory) {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20) {
            require(unresolved_6352211e[arg0].field_0.field_0, CustomError_7e273289());
            if (var_e > 0) {
                if (0x80 <= 0xffffffffffffffff) {
                    uint256 var_c = var_c + 0xa0;
                    if (!0x01) {
                        uint256 var_c = 0x20 + var_c + var_e + var_e;
                        return abi.encodePacked(var_o, var_e);
                    } else {
                        if (arg0 / 0x0a) {
                            if (!0x01) {
                                uint256 var_c = 0x20 + var_c + var_e + var_e;
                                return abi.encodePacked(var_o, var_e);
                            }
                        } else {
                            return abi.encodePacked(var_o, var_e);
                        }
                    }
                }
            } else {
                uint256 var_c = 0x20 + var_c;
                return abi.encodePacked(var_c + 0x20 - var_c, var_e);
            }
        }
        revert();
    }
    
    /// @custom:selector    0xe985e9c5
    /// @custom:signature   Unresolved_e985e9c5(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e985e9c5(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        store_v = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_v;
        emit OwnershipTransferStarted(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0x51cff8d9
    /// @custom:signature   withdraw(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function withdraw(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        require(store_af != 0x02, CustomError_3ee5aeb5());
        store_af = 0x02;
        require(arg0, CustomError_d92e233d());
        require(address(this).balance, CustomError_d0d04f60());
        payable(address(arg0)).transfer(address(this).balance);
        require(success, CustomError_750b219c());
        emit Event_7084f547(arg0, address(this).balance);
        store_af = 0x01;
    }
    
    /// @custom:selector    0x50188301
    /// @custom:signature   withdrawable() public view returns (uint256)
    function withdrawable() public view returns (uint256) {
        return address(this).balance;
    }
}