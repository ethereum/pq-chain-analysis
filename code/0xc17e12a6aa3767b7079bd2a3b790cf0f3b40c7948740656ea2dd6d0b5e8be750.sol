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
    uint256 public constant MAX_MIN_WITHDRAW_AMOUNT = 10000000000000000000000;
    uint256 public constant unresolved_022d63fb = 432000;
    uint256 public constant unresolved_41302ac0 = 172800;
    uint256 public constant unresolved_4f2df247 = 86400;
    uint256 public constant unresolved_75b238fc = 74447917106227587185069542233768419360415527974423666340979253117352358844277;
    uint256 public constant unresolved_a217fddf = 0;
    uint256 public constant unresolved_c2b86d60 = 300;
    uint256 public constant unresolved_e63ab1e9 = 46064591742365316646970276594743220339571119322154097890182397547851832722986;
    uint256 public constant unresolved_fc0c546a = 321881767496471932767511139331871331526060561838;
    
    address store_o; // storage slot: 0x01
    bytes store_h; // storage slot: 0x01
    uint208 store_i; // storage slot: 0x01
    address store_f; // storage slot: 0x02
    address store_g; // storage slot: 0x02
    uint256 store_r; // storage slot: 0x03
    bytes32 store_q; // storage slot: 0x04
    uint8 store_p; // storage slot: 0x04
    bytes32[] store_s; // storage slot: 0x05
    address public unresolved_f99e2e5b; // storage slot: 0x07
    bytes32 store_k; // storage slot: 0x07
    address store_j; // storage slot: 0x08
    bytes32 store_c; // storage slot: 0x08
    address store_m; // storage slot: 0x09
    bytes32 store_l; // storage slot: 0x09
    uint256 public minWithdrawAmount; // storage slot: 0x0b
    uint256 public unresolved_31640e90; // storage slot: 0x0c
    bytes32 store_u; // storage slot: 0x0d
    bytes32 store_t; // storage slot: 0x0e
    
    mapping(uint256 => mapping(address => bytes32)) storage_map_b; // storage slot: 0x00
    mapping(address => uint256) public unresolved_04e86903; // storage slot: 0x0a
    
    error CustomError_00000000();
    event Event_0a67357d();
    event Event_16160606();
    event Event_1a30eb41();
    event Event_2b1fa2ed();
    event Event_2da466a7();
    event Event_2f878811();
    event Event_3377dc44();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_75e161b3();
    event Event_7b29f789();
    event Event_8886ebfc();
    event Event_e18584cc();
    event Event_e3aa0788();
    event Event_f1038c18();
    event Event_f6391f5c();
    
    /// @custom:selector    0x7db966a5
    /// @custom:signature   setWithdrawOperator(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setWithdrawOperator(address arg0) public payable {
        require(true);
        require(storage_map_b[msg.sender][msg.sender].field_0, CustomError_4ca88867());
        require(arg0, CustomError_5bc6d8a1());
        store_c = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
        emit Event_0a67357d(unresolved_f99e2e5b, arg0);
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x3149878600000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x3149878600000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            if (0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
                return 0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
            } else {
                return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
            }
        }
    }
    
    /// @custom:selector    0x0aa6220b
    /// @custom:signature   Unresolved_0aa6220b() public payable
    function Unresolved_0aa6220b() public payable {
        if (storage_map_b[0][msg.sender].field_0) {
            if (uint48(store_f / 0x010000000000000000000000000000000000000000000000000000)) {
                if (uint48(store_f / 0x010000000000000000000000000000000000000000000000000000) >= block.timestamp) {
                    emit Event_2b1fa2ed();
                } else {
                    store_h = 0x010000000000000000000000000000000000000000000000000000 * uint48(store_f / 0x010000000000000000000000000000000000000000) | store_i;
                }
            }
            store_f = store_g;
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x115c05fa
    /// @custom:signature   Unresolved_115c05fa() public payable
    function Unresolved_115c05fa() public payable {
        require(msg.sender == store_j, CustomError_b7721163());
        store_k = msg.sender | store_k & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        store_c = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
        emit Event_7b29f789(unresolved_f99e2e5b, msg.sender);
    }
    
    /// @custom:selector    0x1327d3d8
    /// @custom:signature   Unresolved_1327d3d8(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1327d3d8(address arg0) public payable {
        require(true);
        require(storage_map_b[msg.sender][msg.sender].field_0, CustomError_4ca88867());
        require(arg0, CustomError_682a6e7c());
        store_l = arg0 | store_l & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_e3aa0788(store_m, arg0);
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        return storage_map_b[arg0].field_1;
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable {
        require(true);
        require(arg0, "AccessControl: can't directly grant default admin role");
        if (storage_map_b[storage_map_b[arg0].field_1][msg.sender].field_0) {
            require(arg0, "AccessControl: default admin already granted");
            if (!storage_map_b[arg0][arg1].field_0) {
                storage_map_b[arg0][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0][arg1];
                emit Event_2f878811(arg0, arg1, msg.sender);
            }
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_i && (0x01 < var_i && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x32284935
    /// @custom:signature   Unresolved_32284935(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_32284935(uint256 arg0) public payable {
        require(storage_map_b[msg.sender][msg.sender].field_0, CustomError_4ca88867());
        unresolved_31640e90 = arg0;
        emit Event_e18584cc(unresolved_31640e90, arg0);
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public payable {
        require(true);
        require(arg0, "AccessControl: only can renounce in two delayed steps");
        require(msg.sender == arg1, "AccessControl: can only renounce roles for self");
        if (storage_map_b[arg0][arg1].field_0) {
            storage_map_b[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x3a5381b5
    /// @custom:signature   Unresolved_3a5381b5() public view returns (address)
    function Unresolved_3a5381b5() public view returns (address) {
        return store_m;
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(storage_map_b[msg.sender][msg.sender].field_0, CustomError_4ca88867());
        require(store_p, "Pausable: not paused");
        store_q = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_q;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x401d4482
    /// @custom:signature   Unresolved_401d4482(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_401d4482(address arg0, uint256 arg1) public payable {
        require(true);
        require(msg.sender == unresolved_f99e2e5b, CustomError_07839b23());
        require(store_r - 0x02, "ReentrancyGuard: reentrant call");
        store_r = 0x02;
        require(address(this) != arg0, CustomError_9c8d2cd2());
        require(0 - arg1, CustomError_1f2a2005());
        (bool success, bytes memory ret0) = address(0x3861ad7a4fde897c0eb5f6d27d77b5a7d29c55ae).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        require(var_d >= arg1, CustomError_f4d678b8());
        require(address(this).balance >= 0, "Address: insufficient balance for call");
        payable(address(0x3861ad7a4fde897c0eb5f6d27d77b5a7d29c55ae)).transfer(0);
        if (ret0.length == 0) {
            if (!success) {
                require(!var_m);
                if (0 >= var_d) {
                    revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                } else {
                    revert("SafeERC20: low-level call failed");
                }
            } else {
                require(0 - var_m, "Address: call to non-contract");
                require(0x80 + var_m - 0x80 >= 0x20);
                require(0x70a0823100000000000000000000000000000000000000000000000000000000, "SafeERC20: ERC20 operation did not succeed");
                emit Event_16160606(msg.sender, arg0, arg1);
                store_r = 0x01;
            }
        } else {
            require(success);
            require(address(0x3861ad7a4fde897c0eb5f6d27d77b5a7d29c55ae).code.length, "Address: call to non-contract");
            require(0 == var_d, "SafeERC20: ERC20 operation did not succeed");
            emit Event_16160606(msg.sender, arg0, arg1);
            store_r = 0x01;
        }
    }
    
    /// @custom:selector    0x5abdb0dc
    /// @custom:signature   Unresolved_5abdb0dc(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5abdb0dc(uint256 arg0) public payable {
        require(storage_map_b[msg.sender][msg.sender].field_0, CustomError_4ca88867());
        require(arg0 <= 0x021e19e0c9bab2400000, CustomError_c6fba900());
        minWithdrawAmount = arg0;
        emit Event_1a30eb41(minWithdrawAmount, arg0);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_p;
    }
    
    /// @custom:selector    0x634e93da
    /// @custom:signature   Unresolved_634e93da(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_634e93da(address arg0) public payable {
        require(true);
        if (storage_map_b[0][msg.sender].field_0) {
            if (uint48(store_f / 0x010000000000000000000000000000000000000000000000000000)) {
                require(uint48(store_f / 0x010000000000000000000000000000000000000000000000000000) >= block.timestamp, "SafeCast: value doesn't fit in 48 bits");
                require(block.timestamp <= 0xffffffffffff, "SafeCast: value doesn't fit in 48 bits");
                if (uint48(store_h / 0x010000000000000000000000000000000000000000000000000000) + uint48(block.timestamp) <= 0xffffffffffff) {
                    store_h = arg0 | store_h & 0xffffffffffff0000000000000000000000000000000000000000000000000000 | 0x010000000000000000000000000000000000000000 * uint48(uint48(store_h / 0x010000000000000000000000000000000000000000000000000000) + uint48(block.timestamp));
                    if (uint48(store_h / 0x010000000000000000000000000000000000000000)) {
                        emit Event_8886ebfc();
                    }
                    emit Event_3377dc44(arg0, uint48(uint48(store_h / 0x010000000000000000000000000000000000000000000000000000) + uint48(block.timestamp)));
                }
            }
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_j && (0x01 < var_j && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x649a5ec7
    /// @custom:signature   Unresolved_649a5ec7(uint48 arg0) public payable
    /// @param              arg0 ["uint48", "bytes6", "int48"]
    function Unresolved_649a5ec7(uint48 arg0) public payable {
        require(true);
        if (storage_map_b[0][msg.sender].field_0) {
            if (uint48(store_f / 0x010000000000000000000000000000000000000000000000000000)) {
                if (arg0 > uint48(store_h / 0x010000000000000000000000000000000000000000000000000000)) {
                    require(arg0 >= 0x069780, "SafeCast: value doesn't fit in 48 bits");
                    require(block.timestamp <= 0xffffffffffff, "SafeCast: value doesn't fit in 48 bits");
                    if (0x069780 + uint48(block.timestamp) <= 0xffffffffffff) {
                        if (uint48(store_f / 0x010000000000000000000000000000000000000000000000000000)) {
                            if (uint48(store_f / 0x010000000000000000000000000000000000000000000000000000) >= block.timestamp) {
                                emit Event_2b1fa2ed();
                            } else {
                                store_h = 0x010000000000000000000000000000000000000000000000000000 * uint48(store_f / 0x010000000000000000000000000000000000000000) | store_i;
                            }
                        }
                        store_f = uint48(0x069780 + uint48(block.timestamp)) * 0x010000000000000000000000000000000000000000000000000000 | (uint208(arg0 * 0x010000000000000000000000000000000000000000) | store_g);
                        emit Event_f1038c18(arg0, uint48(0x069780 + uint48(block.timestamp)));
                    }
                } else {
                    require(uint48(store_h / 0x010000000000000000000000000000000000000000000000000000) - arg0 > 0xffffffffffff, "SafeCast: value doesn't fit in 48 bits");
                }
            }
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_k && (0x01 < var_k && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(storage_map_b[msg.sender][msg.sender].field_0, CustomError_4ca88867());
        require(!store_p, "Pausable: paused");
        store_q = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_q;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_s & 0x01) - (store_s >> 0x01 < 0x20) && (store_s & 0x01) - (store_s >> 0x01 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            uint256 var_e = msg.data[msg.data.length:msg.data.length + 0x20];
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, 0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (var_a + 0xe0)) - var_a, block.chainid, address(this), 0, 0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (var_a + 0xe0)))) - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0x84ef8ffc
    /// @custom:signature   Unresolved_84ef8ffc() public view returns (address)
    function Unresolved_84ef8ffc() public view returns (address) {
        return store_g;
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        return store_g;
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(true);
        return storage_map_b[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0xa1ac9666
    /// @custom:signature   Unresolved_a1ac9666(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a1ac9666(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(store_r - 0x02, "ReentrancyGuard: reentrant call");
        store_r = 0x02;
        require(!store_p, "Pausable: paused");
        require(block.timestamp <= arg1, CustomError_0819bdcd());
        if (block.timestamp <= 0x012c + block.timestamp) {
            require(arg1 <= 0x012c + block.timestamp, CustomError_54090af9());
            require(arg0 > unresolved_04e86903[msg.sender], CustomError_969bf728());
            if (arg0 - unresolved_04e86903[msg.sender] <= arg0) {
                require(arg0 - unresolved_04e86903[msg.sender] >= minWithdrawAmount, CustomError_7fe7ad8f());
                uint256 var_g = 0xa0 + var_h - var_h - 0x20;
                uint256 var_h = 0xa0 + var_h;
                if (0x5d38589e9574df1abe4b85cab7a870c285cd23c3 == address(this)) {
                    uint256 var_h = 0xc0 + var_h;
                    if (var_u <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                        uint256 var_h = var_h + 0x20;
                        require(memory[0x20]);
                    } else {
                        if (0x03 <= 0x04) {
                            if (0x03 <= 0x04) {
                                if (0x03 <= 0x04) {
                                    require(0x03 > 0x04, "ECDSA: invalid signature 's' value");
                                    revert("ECDSA: invalid signature length");
                                }
                                revert("ECDSA: invalid signature");
                            }
                            require(store_m == 0, CustomError_4af26915());
                            (bool success, bytes memory ret0) = address(0x3861ad7a4fde897c0eb5f6d27d77b5a7d29c55ae).Unresolved_70a08231(address(this), 0x18); // staticcall
                            require(success);
                            uint256 var_h = var_h + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            require(var_h + ret0.length - var_h >= 0x20);
                            require(var_q >= arg0 - unresolved_04e86903[msg.sender], CustomError_f4d678b8());
                            if (0 - unresolved_31640e90) {
                                require(store_t > arg0 - unresolved_04e86903[msg.sender] + store_t, CustomError_14f310c9());
                            } else {
                                unresolved_04e86903[msg.sender] = arg0;
                                require(address(this).balance >= 0, "Address: insufficient balance for call");
                                payable(address(0x3861ad7a4fde897c0eb5f6d27d77b5a7d29c55ae)).transfer(0);
                                if (ret0.length == 0) {
                                    if (!success) {
                                        require(!var_ak);
                                        if (0 >= var_q) {
                                            revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                                        } else {
                                            revert("SafeERC20: low-level call failed");
                                        }
                                    } else {
                                        require(0 - var_ak, "Address: call to non-contract");
                                        require(0x80 + var_ak - 0x80 >= 0x20);
                                        require(var_g, "SafeERC20: ERC20 operation did not succeed");
                                        emit Event_75e161b3(msg.sender, arg0 - unresolved_04e86903[msg.sender], arg0, arg1);
                                        store_r = 0x01;
                                    }
                                } else {
                                    require(success);
                                    require(address(0x3861ad7a4fde897c0eb5f6d27d77b5a7d29c55ae).code.length, "Address: call to non-contract");
                                    require(0 == var_q, "SafeERC20: ERC20 operation did not succeed");
                                    emit Event_75e161b3(msg.sender, arg0 - unresolved_04e86903[msg.sender], arg0, arg1);
                                    store_r = 0x01;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xa1eda53c
    /// @custom:signature   Unresolved_a1eda53c() public view returns (bytes memory)
    function Unresolved_a1eda53c() public view returns (bytes memory) {
        if (uint48(store_f / 0x010000000000000000000000000000000000000000000000000000) >= block.timestamp) {
            return abi.encodePacked(uint48(store_f / 0x010000000000000000000000000000000000000000), uint48(store_f / 0x010000000000000000000000000000000000000000000000000000));
        } else {
            return abi.encodePacked(0, 0);
        }
    }
    
    /// @custom:selector    0xa9084143
    /// @custom:signature   Unresolved_a9084143() public view returns (uint256)
    function Unresolved_a9084143() public view returns (uint256) {
        if (0 - unresolved_31640e90) {
            if (store_t >= unresolved_31640e90) {
                return 0;
            } else {
                if (unresolved_31640e90 - store_t <= unresolved_31640e90) {
                    return unresolved_31640e90 - store_t;
                }
            }
        } else {
            return type(uint256).max;
        }
    }
    
    /// @custom:selector    0xb6b55f25
    /// @custom:signature   Unresolved_b6b55f25(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b6b55f25(uint256 arg0) public payable {
        require(store_r - 0x02, "ReentrancyGuard: reentrant call");
        store_r = 0x02;
        require(!store_p, "Pausable: paused");
        require(0 - arg0, CustomError_1f2a2005());
        uint256 var_d = 0x84 + var_e - var_e + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
        require(address(this).balance >= 0, "Address: insufficient balance for call");
        payable(address(0x3861ad7a4fde897c0eb5f6d27d77b5a7d29c55ae)).transfer(0);
        if (ret0.length == 0) {
            if (!success) {
                require(!var_k);
                if (0 >= var_o) {
                    revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                } else {
                    revert("SafeERC20: low-level call failed");
                }
            } else {
                require(0 - var_k, "Address: call to non-contract");
                require(0x80 + var_k - 0x80 >= 0x20);
                require(var_d, "SafeERC20: ERC20 operation did not succeed");
                emit Event_2da466a7(msg.sender, arg0);
                store_r = 0x01;
            }
        } else {
            require(success);
            require(address(0x3861ad7a4fde897c0eb5f6d27d77b5a7d29c55ae).code.length, "Address: call to non-contract");
            require(0 == var_o, "SafeERC20: ERC20 operation did not succeed");
            emit Event_2da466a7(msg.sender, arg0);
            store_r = 0x01;
        }
    }
    
    /// @custom:selector    0xc3efe6c9
    /// @custom:signature   Unresolved_c3efe6c9() public view returns (address)
    function Unresolved_c3efe6c9() public view returns (address) {
        return store_j;
    }
    
    /// @custom:selector    0xcc8463c8
    /// @custom:signature   Unresolved_cc8463c8() public view returns (uint48)
    function Unresolved_cc8463c8() public view returns (uint48) {
        if (!uint48(store_f / 0x010000000000000000000000000000000000000000000000000000)) {
            if (uint48(store_f / 0x010000000000000000000000000000000000000000000000000000)) {
                return uint48(store_f / 0x010000000000000000000000000000000000000000);
            } else {
                return uint48(store_h / 0x010000000000000000000000000000000000000000000000000000);
            }
        } else {
            if (uint48(store_f / 0x010000000000000000000000000000000000000000000000000000) < block.timestamp) {
                return uint48(store_f / 0x010000000000000000000000000000000000000000);
            } else {
                return uint48(store_h / 0x010000000000000000000000000000000000000000000000000000);
            }
        }
    }
    
    /// @custom:selector    0xcefc1429
    /// @custom:signature   Unresolved_cefc1429() public payable
    function Unresolved_cefc1429() public payable {
        require(store_o == msg.sender, "AccessControl: pending admin must accept");
        require(uint48(store_h / 0x010000000000000000000000000000000000000000), "AccessControl: transfer delay not passed");
        require(uint48(store_h / 0x010000000000000000000000000000000000000000) < block.timestamp, "AccessControl: transfer delay not passed");
        storage_map_b[0][store_f] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[0][store_f];
        emit Event_f6391f5c(0, store_f, msg.sender);
        revert("AccessControl: default admin already granted");
    }
    
    /// @custom:selector    0xcf6eefb7
    /// @custom:signature   Unresolved_cf6eefb7() public view returns (bytes memory)
    function Unresolved_cf6eefb7() public view returns (bytes memory) {
        return abi.encodePacked(store_h, uint48(store_h / 0x010000000000000000000000000000000000000000));
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public payable {
        require(true);
        require(arg0, "AccessControl: can't directly revoke default admin role");
        if (storage_map_b[storage_map_b[arg0].field_1][msg.sender].field_0) {
            if (storage_map_b[arg0][arg1].field_0) {
                storage_map_b[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0][arg1];
                emit Event_f6391f5c(arg0, arg1, msg.sender);
            }
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0xd602b9fd
    /// @custom:signature   Unresolved_d602b9fd() public payable
    function Unresolved_d602b9fd() public payable {
        if (storage_map_b[0][msg.sender].field_0) {
            store_h = store_h & 0xffffffffffff0000000000000000000000000000000000000000000000000000;
            if (uint48(store_h / 0x010000000000000000000000000000000000000000)) {
                emit Event_8886ebfc();
            }
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0xe5711e8b
    /// @custom:signature   Unresolved_e5711e8b(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e5711e8b(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xfee404b2
    /// @custom:signature   Unresolved_fee404b2() public view returns (uint256)
    function Unresolved_fee404b2() public view returns (uint256) {
        return store_u;
    }
    
    /// @custom:selector    0x661d60fa
    /// @custom:signature   withdrawnInCurrentPeriod() public view returns (uint256)
    function withdrawnInCurrentPeriod() public view returns (uint256) {
        return store_t;
    }
}