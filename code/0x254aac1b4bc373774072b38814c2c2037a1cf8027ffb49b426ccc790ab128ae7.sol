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
    uint256 public constant METHOD_ERC20 = 62829727059955623112836945071234033139867555019985883765450849336385207940187;
    uint256 public constant METHOD_ERC721 = 52321871793045967682721444997239139535837157427166546099596387125737727325258;
    uint256 public constant METHOD_ERC721ANY = 100189732694820463431125968232801752726045848708558901735671738329558147498714;
    uint256 public constant SUPER_VALIDATOR_ROLE = 33115333334578928594306611495475074370547292579788587602281631864239240170941;
    uint256 public constant unresolved_a217fddf = 0;
    uint256 public constant VALIDATOR_ROLE = 29192220468049092302596025590562050913367834041628358783321743907224262662351;
    
    bytes32 store_e; // storage slot: 0x00
    uint8 store_d; // storage slot: 0x00
    uint256 public unresolved_54fd4d50; // storage slot: 0x02
    
    mapping(uint256 => mapping(address => bytes32)) storage_map_a; // storage slot: 0x01
    mapping(address => uint256) public unresolved_7ecebe00; // storage slot: 0x03
    
    error NotValid(address);
    event CompleteErc20Transfer(address, address, uint256);
    event CompleteErc721Transfer(address, address, uint256);
    event Event_2f878811();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_f6391f5c();
    event Header(address, uint256, uint256);
    event TransferErc20(address, address, uint256);
    event TransferErc721(address, address, uint256);
    
    /// @custom:selector    0xe1373db0
    /// @custom:signature   migrateErc20(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function migrateErc20(address arg0, address arg1, uint256 arg2) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60) {
            if (storage_map_a[0x49369d4cdde975f7efeb388a37a3d2367bb608fa4adb715765da406ed232cdbd][msg.sender].field_0) {
                uint256 var_e = 0x24 + var_f + 0x40 - var_f - 0x20;
                uint256 var_f = 0x40 + var_f;
                if (address(this).balance >= 0) {
                    require(arg0.code.length > 0, "Address: call to non-contract");
                    payable(address(arg0)).transfer(0);
                    if (ret0.length == 0) {
                        if (!success) {
                            require(var_l <= 0);
                            require(0 < var_p, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                        } else {
                            if (var_l > 0) {
                                require(0x80 + var_l - 0x80 >= 0x20);
                                require(var_e, "SafeERC20: ERC20 operation did not succeed");
                            }
                        }
                    } else {
                        uint256 var_f = var_f + (ret0.length + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(success);
                    }
                } else {
                    uint256 var_n = 0x04 + var_f + 0x20 - (0x04 + var_f);
                    revert("Address: insufficient balance for call");
                }
            } else {
                if (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && (0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd && (0x2a <= 0xffffffffffffffff && (0 < var_p && (0x01 < var_p && (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && 0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe)))))) {
                    require(0x29 > 0x01, "Strings: hex length insufficient");
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x0bce1053
    /// @custom:signature   migrateErc721(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function migrateErc721(address arg0, address arg1, uint256 arg2) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60) {
            if (storage_map_a[0x49369d4cdde975f7efeb388a37a3d2367bb608fa4adb715765da406ed232cdbd][msg.sender].field_0) {
                require(arg0.code.length);
                (bool success, bytes memory ret0) = address(arg0).Unresolved_42842e0e{ value: 0 }(address(this)); // call
                require(success);
            } else {
                if (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && (0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd && 0x2a <= 0xffffffffffffffff)) {
                    uint256 var_g = var_g + 0x60;
                    if (0 < var_h && (0x01 < var_h && (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && 0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe))) {
                        require(0x29 > 0x01, "Strings: hex length insufficient");
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x1a0fc4b0
    /// @custom:signature   migrateErc721Any(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function migrateErc721Any(address arg0, address arg1, uint256 arg2) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60) {
            if (storage_map_a[0x49369d4cdde975f7efeb388a37a3d2367bb608fa4adb715765da406ed232cdbd][msg.sender].field_0) {
                if (0 < arg2) {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_2f745c59(address(this)); // staticcall
                    if (success) {
                        uint256 var_f = var_f + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        if (var_f + ret0.length - var_f >= 0x20) {
                            require(arg0.code.length);
                            (bool success, bytes memory ret0) = address(arg0).Unresolved_42842e0e{ value: 0 }(address(this)); // call
                            require(success);
                        }
                    }
                    revert();
                }
            } else {
                if (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && (0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd && 0x2a <= 0xffffffffffffffff)) {
                    uint256 var_f = var_f + 0x60;
                    if (0 < var_j && (0x01 < var_j && (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && 0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe))) {
                        require(0x29 > 0x01, "Strings: hex length insufficient");
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x408def1e
    /// @custom:signature   setVersion(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setVersion(uint256 arg0) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20) {
            if (storage_map_a[0x49369d4cdde975f7efeb388a37a3d2367bb608fa4adb715765da406ed232cdbd][msg.sender].field_0) {
                unresolved_54fd4d50 = arg0;
            } else {
                if (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && (0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd && 0x2a <= 0xffffffffffffffff)) {
                    uint256 var_d = var_d + 0x60;
                    if (0 < var_e && (0x01 < var_e && (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && 0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe))) {
                        require(0x29 > 0x01, "Strings: hex length insufficient");
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xe981a69b
    /// @custom:signature   skipNonce(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function skipNonce(address arg0) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        if (storage_map_a[0x49369d4cdde975f7efeb388a37a3d2367bb608fa4adb715765da406ed232cdbd][msg.sender].field_0) {
            if (unresolved_7ecebe00[arg0] - type(uint256).max) {
                unresolved_7ecebe00[arg0] += 0x01;
                emit Header(arg0, unresolved_54fd4d50, unresolved_7ecebe00[arg0]);
            }
        } else {
            if (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && (0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd && 0x2a <= 0xffffffffffffffff)) {
                uint256 var_e = var_e + 0x60;
                if (0 < var_f && (0x01 < var_f && (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && 0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe))) {
                    require(0x29 > 0x01, "Strings: hex length insufficient");
                }
            }
        }
    }
    
    /// @custom:selector    0x87efa551
    /// @custom:signature   transferErc20(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function transferErc20(address arg0, uint256 arg1) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            require(!store_d, "Pausable: paused");
            uint256 var_d = 0x24 + var_e + 0x60 - var_e - 0x20;
            require(address(this).balance >= 0, "Address: insufficient balance for call");
            require(arg0.code.length > 0, "Address: call to non-contract");
            payable(address(arg0)).transfer(0);
            if (ret0.length == 0) {
                if (!success) {
                    require(var_k <= 0);
                    require(0 < var_o, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                } else {
                    if (var_k > 0) {
                        require(0x80 + var_k - 0x80 >= 0x20);
                        require(var_d, "SafeERC20: ERC20 operation did not succeed");
                    }
                    emit TransferErc20(msg.sender, arg0, arg1);
                }
            } else {
                uint256 var_e = var_e + (ret0.length + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(success);
                emit TransferErc20(msg.sender, arg0, arg1);
            }
        }
        revert();
    }
    
    /// @custom:selector    0xff4610cd
    /// @custom:signature   transferErc721(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function transferErc721(address arg0, uint256 arg1) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(!store_d, "Pausable: paused");
        require(arg0.code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_42842e0e{ value: 0 }(msg.sender); // call
        require(success);
        emit TransferErc721(msg.sender, arg0, arg1);
    }
    
    /// @custom:selector    0xa9f6acdc
    /// @custom:signature   transferErc721Any(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function transferErc721Any(address arg0, uint256 arg1) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            require(!store_d, "Pausable: paused");
            if (0 < arg1) {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_2f745c59(msg.sender); // staticcall
                if (success) {
                    uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    if (var_d + ret0.length - var_d >= 0x20) {
                        require(arg0.code.length);
                        (bool success, bytes memory ret0) = address(arg0).Unresolved_42842e0e{ value: 0 }(msg.sender); // call
                        require(success);
                        emit TransferErc721(msg.sender, arg0, var_h);
                    }
                }
                revert();
            }
        }
        revert();
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if ((0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x7965db0b00000000000000000000000000000000000000000000000000000000) {
            return (0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x7965db0b00000000000000000000000000000000000000000000000000000000;
        } else {
            return (0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_150b7a02(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80);
        require(true);
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        return storage_map_a[arg0].field_1;
    }
    
    /// @custom:selector    0x24f3d506
    /// @custom:signature   Unresolved_24f3d506(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_24f3d506(address arg0, uint256 arg1, uint256 arg2) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60) {
            require(arg2 <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] <= 0x04 + (msg.data.length - 0x04));
            uint256 var_j = 0x20 + var_k + 0xe0 - var_k - 0x20;
            uint256 var_k = 0x20 + var_k + 0xe0;
            if (address(this) == 0x4db1da8f683262a7c40f659845dc73c9ea159fdd) {
                uint256 var_k = 0x20 + var_k + 0xa0;
                if (var_t - 0x41) {
                    if (var_z >> 0xff <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe4 && uint8((var_z >> 0xff) + 0x1b) != 0x1b) {
                        uint256 var_k = 0x20 + var_k;
                        require(memory[0x20]);
                    }
                } else {
                    if (var_z <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                        uint256 var_k = 0x20 + var_k;
                        require(memory[0x20]);
                    } else {
                        if (0 <= 0x04 && 0x03 <= 0x04) {
                            if (!0x03) {
                                require(storage_map_a[0x408a36151f841709116a4e8aca4e0202874f7f54687dcb863b1ea4672dc9d8cf][0].field_0, CustomError_4c01805a());
                                require(!store_d, "Pausable: paused");
                                emit CompleteErc20Transfer(msg.sender, arg0, arg1);
                                require(address(this).balance >= 0, "Address: insufficient balance for call");
                                require(arg0.code.length > 0, "Address: call to non-contract");
                                payable(address(arg0)).transfer(0);
                                if (ret0.length == 0) {
                                    if (!success) {
                                        require(var_an <= 0);
                                        require(0 < var_t, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                                    } else {
                                        require(0x80 + var_an - 0x80 >= 0x20);
                                        require(var_j, "SafeERC20: ERC20 operation did not succeed");
                                        if (unresolved_7ecebe00[msg.sender] - type(uint256).max) {
                                            unresolved_7ecebe00[msg.sender] += 0x01;
                                            emit Header(msg.sender, unresolved_54fd4d50, unresolved_7ecebe00[msg.sender]);
                                        }
                                    }
                                } else {
                                    uint256 var_k = var_k + (ret0.length + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                    require(success);
                                }
                            } else {
                                if (0x01 <= 0x04 && 0x03 <= 0x04) {
                                    if (0x02 <= 0x04 && 0x03 <= 0x04) {
                                        if (0x03 <= 0x04) {
                                            require(0x03 > 0x04, "ECDSA: invalid signature 's' value");
                                        }
                                        revert("ECDSA: invalid signature length");
                                    }
                                    revert("ECDSA: invalid signature");
                                }
                            }
                        }
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            require(true);
            if (storage_map_a[storage_map_a[arg0].field_1][msg.sender].field_0) {
                if (!storage_map_a[arg0][arg1].field_0) {
                    storage_map_a[arg0][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0][arg1];
                    emit Event_2f878811(arg0, arg1, msg.sender);
                }
            } else {
                if (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && (0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd && 0x2a <= 0xffffffffffffffff)) {
                    uint256 var_d = var_d + 0x60;
                    if (0 < var_e && (0x01 < var_e && (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && 0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe))) {
                        require(0x29 > 0x01, "Strings: hex length insufficient");
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(arg1 == msg.sender, "AccessControl: can only renounce roles for self");
        if (storage_map_a[arg0][arg1].field_0) {
            storage_map_a[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        if (storage_map_a[0x49369d4cdde975f7efeb388a37a3d2367bb608fa4adb715765da406ed232cdbd][msg.sender].field_0) {
            require(store_d, "Pausable: not paused");
            store_e = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_e;
            emit Event_5db9ee0a(msg.sender);
        } else {
            if (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && (0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd && 0x2a <= 0xffffffffffffffff)) {
                uint256 var_e = var_e + 0x60;
                if (0 < var_h && (0x01 < var_h && (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && 0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe))) {
                    require(0x29 > 0x01, "Strings: hex length insufficient");
                }
            }
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_d;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        if (storage_map_a[0x49369d4cdde975f7efeb388a37a3d2367bb608fa4adb715765da406ed232cdbd][msg.sender].field_0) {
            require(!store_d, "Pausable: paused");
            store_e = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_e;
            emit Event_62e78cea(msg.sender);
        } else {
            if (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && (0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd && 0x2a <= 0xffffffffffffffff)) {
                uint256 var_e = var_e + 0x60;
                if (0 < var_h && (0x01 < var_h && (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && 0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe))) {
                    require(0x29 > 0x01, "Strings: hex length insufficient");
                }
            }
        }
    }
    
    /// @custom:selector    0x91cdfec5
    /// @custom:signature   Unresolved_91cdfec5(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_91cdfec5(address arg0, uint256 arg1, uint256 arg2) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60) {
            require(arg2 <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] <= 0x04 + (msg.data.length - 0x04));
            uint256 var_k = 0x20 + var_k + 0xe0;
            if (address(this) == 0x4db1da8f683262a7c40f659845dc73c9ea159fdd) {
                uint256 var_k = 0x20 + var_k + 0xa0;
                if (var_t - 0x41) {
                    if (var_z >> 0xff <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe4 && uint8((var_z >> 0xff) + 0x1b) != 0x1b) {
                        uint256 var_k = 0x20 + var_k;
                        require(memory[0x20]);
                    }
                } else {
                    if (var_z <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                        uint256 var_k = 0x20 + var_k;
                        require(memory[0x20]);
                    } else {
                        if (0 <= 0x04 && 0x03 <= 0x04) {
                            if (!0x03) {
                                require(storage_map_a[0x408a36151f841709116a4e8aca4e0202874f7f54687dcb863b1ea4672dc9d8cf][0].field_0, CustomError_4c01805a());
                                require(!store_d, "Pausable: paused");
                                if (0 >= arg1) {
                                    if (unresolved_7ecebe00[msg.sender] - type(uint256).max) {
                                        unresolved_7ecebe00[msg.sender] += 0x01;
                                        emit Header(msg.sender, unresolved_54fd4d50, unresolved_7ecebe00[msg.sender]);
                                    }
                                } else {
                                    (bool success, bytes memory ret0) = address(arg0).Unresolved_2f745c59(address(this), 0, var_ak); // staticcall
                                    if (success) {
                                        uint256 var_k = var_k + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                        if (var_k + ret0.length - var_k >= 0x20) {
                                            emit CompleteErc721Transfer(msg.sender, arg0, var_t);
                                            require(arg0.code.length);
                                            (bool success, bytes memory ret0) = address(arg0).Unresolved_42842e0e{ value: 0 }(address(this), msg.sender, var_t, var_am); // call
                                            require(success);
                                        }
                                    }
                                    revert();
                                }
                            } else {
                                if (0x01 <= 0x04 && 0x03 <= 0x04) {
                                    if (0x02 <= 0x04 && 0x03 <= 0x04) {
                                        if (0x03 <= 0x04) {
                                            require(0x03 > 0x04, "ECDSA: invalid signature 's' value");
                                        }
                                        revert("ECDSA: invalid signature length");
                                    }
                                    revert("ECDSA: invalid signature");
                                }
                            }
                        }
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        return storage_map_a[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            require(true);
            if (storage_map_a[storage_map_a[arg0].field_1][msg.sender].field_0) {
                if (storage_map_a[arg0][arg1].field_0) {
                    storage_map_a[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0][arg1];
                    emit Event_f6391f5c(arg0, arg1, msg.sender);
                }
            } else {
                if (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && (0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd && 0x2a <= 0xffffffffffffffff)) {
                    uint256 var_d = var_d + 0x60;
                    if (0 < var_e && (0x01 < var_e && (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && 0x28 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe))) {
                        require(0x29 > 0x01, "Strings: hex length insufficient");
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xeabd7bae
    /// @custom:signature   Unresolved_eabd7bae(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_eabd7bae(address arg0, uint256 arg1, uint256 arg2) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60) {
            require(arg2 <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] <= 0x04 + (msg.data.length - 0x04));
            uint256 var_k = 0x20 + var_k + 0xe0;
            if (address(this) == 0x4db1da8f683262a7c40f659845dc73c9ea159fdd) {
                uint256 var_k = 0x20 + var_k + 0xa0;
                if (var_t - 0x41) {
                    if (var_z >> 0xff <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe4 && uint8((var_z >> 0xff) + 0x1b) != 0x1b) {
                        uint256 var_k = 0x20 + var_k;
                        require(memory[0x20]);
                    }
                } else {
                    if (var_z <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                        uint256 var_k = 0x20 + var_k;
                        require(memory[0x20]);
                    } else {
                        if (0 <= 0x04 && 0x03 <= 0x04) {
                            if (!0x03) {
                                require(storage_map_a[0x408a36151f841709116a4e8aca4e0202874f7f54687dcb863b1ea4672dc9d8cf][0].field_0, CustomError_4c01805a());
                                require(!store_d, "Pausable: paused");
                                emit CompleteErc721Transfer(msg.sender, arg0, arg1);
                                require(arg0.code.length);
                                (bool success, bytes memory ret0) = address(arg0).Unresolved_42842e0e{ value: 0 }(address(this), msg.sender, arg1, var_al); // call
                                require(success);
                                if (unresolved_7ecebe00[msg.sender] - type(uint256).max) {
                                    unresolved_7ecebe00[msg.sender] += 0x01;
                                    emit Header(msg.sender, unresolved_54fd4d50, unresolved_7ecebe00[msg.sender]);
                                }
                            } else {
                                if (0x01 <= 0x04 && 0x03 <= 0x04) {
                                    if (0x02 <= 0x04 && 0x03 <= 0x04) {
                                        if (0x03 <= 0x04) {
                                            require(0x03 > 0x04, "ECDSA: invalid signature 's' value");
                                        }
                                        revert("ECDSA: invalid signature length");
                                    }
                                    revert("ECDSA: invalid signature");
                                }
                            }
                        }
                    }
                }
            }
        }
        revert();
    }
}