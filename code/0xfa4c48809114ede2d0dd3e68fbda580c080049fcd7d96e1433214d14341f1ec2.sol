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
    uint256 public constant create2Prefix = 115339776388732929035197660848497720713218148788040405586178452820382218977280;
    uint256 public constant CREATE_WALLET_TYPEHASH = 61300945780835583005725206149133251052911937047257338944318323180963357756563;
    uint256 public constant FEE_BASIS_POINTS = 1000;
    uint256 public constant roleStore = 600758297987029524232665040870919898532852589185;
    uint256 public constant unresolved_cfdbf254 = 50;
    
    bytes store_i; // storage slot: 0x00
    bytes32[] store_l; // storage slot: 0x01
    bytes store_a; // storage slot: 0x03
    uint8 store_h; // storage slot: 0x03
    bytes store_e; // storage slot: 0x05
    bytes store_k; // storage slot: 0xec8156718a8372b1db44bb411437d0870f3e3790d4a08526d024ce1b0b668f6b
    
    mapping(uint256 => bytes) storage_map_c; // storage slot: 0x04
    mapping(address => bytes32) storage_map_f; // storage slot: 0x06
    mapping(address => uint8) storage_map_g; // storage slot: 0x07
    mapping(uint256 => address) storage_map_d; // storage slot: 0x08
    mapping(address => bytes32) storage_map_b; // storage slot: 0x09
    mapping(uint256 => uint8) storage_map_j; // storage slot: 0x0a
    
    error CustomError_00000000();
    event BankrollUpdated(address, address);
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_a114c947();
    event TokenFeeUpdated(address, uint256);
    event TokenWhitelistUpdated(address, bool);
    
    /// @custom:selector    0x0c657eb0
    /// @custom:signature   bankroll() public view returns (address)
    function bankroll() public view returns (address) {
        return address(store_a / 0x0100);
    }
    
    /// @custom:selector    0x1cead9a7
    /// @custom:signature   collectedFees(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function collectedFees(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_b[arg0];
    }
    
    /// @custom:selector    0xed24911d
    /// @custom:signature   getDomainSeparator() public view returns (uint256)
    function getDomainSeparator() public view returns (uint256) {
        if (0x245578a375b1eac852538ed289a709098354bd18 != address(this)) {
            if (0x245578a375b1eac852538ed289a709098354bd18 != address(this)) {
                uint256 var_g = 0xc0 + var_g;
                return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
            } else {
                return 0xda568c9d33c3db8ec3343364d1985d8e3bd5bde4f7f5f075e7850e484d4a7800;
            }
        } else {
            if (block.chainid != 0x01) {
                uint256 var_g = 0xc0 + var_g;
                return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
            } else {
                return 0xda568c9d33c3db8ec3343364d1985d8e3bd5bde4f7f5f075e7850e484d4a7800;
            }
        }
    }
    
    /// @custom:selector    0x252154fa
    /// @custom:signature   getTokenFee(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getTokenFee(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_c[arg0];
    }
    
    /// @custom:selector    0x25dd6f91
    /// @custom:signature   getWalletBySalt(bytes32 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getWalletBySalt(bytes32 arg0) public view returns (address) {
        return storage_map_d[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0xe26f7900
    /// @custom:signature   getWhitelistedTokens() public view returns (bytes memory)
    function getWhitelistedTokens() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0xb5af090f
    /// @custom:signature   isTokenWhitelisted(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isTokenWhitelisted(address arg0) public view returns (bool) {
        require(true);
        return storage_map_f[arg0];
    }
    
    /// @custom:selector    0x439a3012
    /// @custom:signature   isValidWallet(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isValidWallet(address arg0) public view returns (bool) {
        require(true);
        return storage_map_g[arg0].field_0;
    }
    
    /// @custom:selector    0x3b996cf4
    /// @custom:signature   isWalletCreated(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isWalletCreated(address arg0) public view returns (bool) {
        require(true);
        return storage_map_g[arg0].field_0;
    }
    
    /// @custom:selector    0x6e7a33f8
    /// @custom:signature   saltToWallet(bytes32 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function saltToWallet(bytes32 arg0) public view returns (address) {
        return storage_map_d[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0xb1014cbb
    /// @custom:signature   setTokenFee(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setTokenFee(address arg0, uint256 arg1) public {
        require(true);
        uint256 var_e = 0x40 + var_e;
        (bool success, bytes memory ret0) = address(0x693aef0bbbc1060cd55c858485c8bd939fece281).Unresolved_ac4ab3fb(msg.sender); // staticcall
        require(success);
        uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_e + ret0.length - var_e >= 0x20);
        require(var_k, CustomError_a35b150b());
        require(arg1 <= 0x03e8, CustomError_2593a1da());
        storage_map_c[arg0] = arg1;
        emit TokenFeeUpdated(arg0, arg1);
    }
    
    /// @custom:selector    0x39e16d64
    /// @custom:signature   tokenFees(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function tokenFees(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_c[arg0];
    }
    
    /// @custom:selector    0x0dc4c794
    /// @custom:signature   Unresolved_0dc4c794(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_0dc4c794(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            require(msg.data.length >= msg.data[0x04 + arg0] + (0x04 + arg0 + 0x20));
            require(arg2 <= 0xffffffffffffffff);
        }
    }
    
    /// @custom:selector    0x127217d6
    /// @custom:signature   Unresolved_127217d6(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_127217d6(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x1ff9b6f2
    /// @custom:signature   Unresolved_1ff9b6f2(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1ff9b6f2(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x2dbfa735
    /// @custom:signature   Unresolved_2dbfa735(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2dbfa735(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x38c57514
    /// @custom:signature   Unresolved_38c57514(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_38c57514(uint256 arg0) public pure returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(msg.data.length >= msg.data[0x04 + arg0] + (0x04 + arg0 + 0x20));
            uint256 var_a = 0x20 + var_a + 0x20 + (var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20;
            return keccak256(memory[0x20 + var_a:0x20 + var_a + var_g]);
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public
    function Unresolved_3f4ba83a() public {
        uint256 var_e = 0x40 + var_e;
        (bool success, bytes memory ret0) = address(0x693aef0bbbc1060cd55c858485c8bd939fece281).Unresolved_ac4ab3fb(msg.sender); // staticcall
        require(success);
        uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_e + ret0.length - var_e >= 0x20);
        require(var_k, CustomError_a35b150b());
        require(store_h, CustomError_8dfc202b());
        store_a = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_a;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x556b88f4
    /// @custom:signature   Unresolved_556b88f4(uint256 arg0) public pure returns (uint248)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_556b88f4(uint256 arg0) public pure returns (uint248) {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(msg.data.length >= msg.data[0x04 + arg0] + (0x04 + arg0 + 0x20));
            bytes32 var_a = 0x06f8 + (0x20 + var_a) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
            uint256 var_a = 0x40 + (0x06f8 + (0x20 + var_a) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_a = 0x20 + (0x40 + (0x06f8 + (0x20 + var_a) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)) + var_k + var_k;
            uint256 var_a = 0x20 + var_a + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20;
            uint256 var_a = var_a + 0x75;
            return 0x20 + (0x40 + (0x06f8 + (0x20 + var_a) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0)) + var_k + var_k - var_a - 0x20;
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_h;
    }
    
    /// @custom:selector    0x766ef503
    /// @custom:signature   Unresolved_766ef503(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_766ef503(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bytes memory) {
        require(true);
        require(arg3 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(msg.data.length >= msg.data[0x04 + arg3] + (0x04 + arg3 + 0x20));
            require(store_i - 0x02, CustomError_3ee5aeb5());
            store_i = 0x02;
            require(!store_a, CustomError_d93c0665());
            require(arg0, CustomError_5f15c9a7());
            require(storage_map_g[arg0].field_0, CustomError_628d229a());
            require(block.timestamp <= arg2, CustomError_8baa579f());
            uint256 var_a = var_a + 0xc0;
            if (0x245578a375b1eac852538ed289a709098354bd18 == address(this)) {
                require(block.chainid != 0x01, CustomError_900bb2c9());
                uint256 var_a = 0xc0 + var_a;
                require(!storage_map_j[keccak256(memory[var_a:var_a + 0x42])].field_0, CustomError_900bb2c9());
                if (0x02 <= 0x03) {
                    if (0x02 <= 0x03) {
                        require(0x02 > 0x03, CustomError_fce698f7());
                        revert CustomError_f645eedf();
                    }
                    storage_map_j[keccak256(memory[var_a:var_a + 0x42])] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_j[keccak256(memory[var_a:var_a + 0x42])];
                    (bool success, bytes memory ret0) = address(0x693aef0bbbc1060cd55c858485c8bd939fece281).Unresolved_ac4ab3fb(0); // staticcall
                    if (success) {
                        uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        if (var_a + ret0.length - var_a >= 0x20) {
                            require(var_t, CustomError_a35b150b());
                            require(address(store_a / 0x0100), CustomError_5f15c9a7());
                            (bool success, bytes memory ret0) = address(arg0).Unresolved_9a242657(0); // call
                            require(success);
                            uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            require(var_a + ret0.length - var_a >= 0x20);
                            require(0 - var_t, CustomError_88967d2f());
                            require(storage_map_c[0] <= 0x03e8, CustomError_2593a1da());
                            if (storage_map_c[0] == storage_map_c[0] * var_t / var_t | !var_t && (var_t - storage_map_c[0] * var_t / 0x03e8 <= var_t && store_k <= storage_map_c[0] * var_t / 0x03e8 + store_k)) {
                                store_k += storage_map_c[0] * var_t / 0x03e8;
                                if (var_t - storage_map_c[0] * var_t / 0x03e8) {
                                    payable(address(address(store_a / 0x0100))).transfer(var_t - storage_map_c[0] * var_t / 0x03e8);
                                    require(success, CustomError_f4b3b1bc());
                                }
                                emit Event_a114c947(arg0, 0, var_t, storage_map_c[0] * var_t / 0x03e8, var_t - storage_map_c[0] * var_t / 0x03e8);
                                store_i = 0x01;
                                return abi.encodePacked(var_t, storage_map_c[0] * var_t / 0x03e8, var_t - storage_map_c[0] * var_t / 0x03e8);
                            }
                        }
                    }
                    revert();
                }
            }
        }
    }
    
    /// @custom:selector    0x76ce28f1
    /// @custom:signature   Unresolved_76ce28f1(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_76ce28f1(address arg0, uint256 arg1) public {
        if (!msg.value) {
            uint256 var_e = 0x40 + var_e;
            (bool success, bytes memory ret0) = address(0x693aef0bbbc1060cd55c858485c8bd939fece281).Unresolved_ac4ab3fb(msg.sender); // staticcall
            if (success) {
                uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (var_e + ret0.length - var_e >= 0x20) {
                    require(var_k, CustomError_a35b150b());
                    if (!arg1) {
                        if (!storage_map_f[arg0]) {
                            emit TokenWhitelistUpdated(store_e[store_e], arg1);
                        } else {
                            if (storage_map_f[arg0] - 0x01 <= storage_map_f[arg0] && (store_e - 0x01 <= store_e && (store_e - 0x01 < store_e && storage_map_f[arg0] - 0x01 < store_e))) {
                                store_e[storage_map_f[store_e[store_e]] - 0x01] = store_e[store_e - 0x01];
                                storage_map_f[store_e[store_e - 0x01]] = storage_map_f[store_e[store_e - 0x01]];
                                if (store_e) {
                                    store_e[store_e - 0x01] = 0;
                                    store_e -= 0x01;
                                    storage_map_f[store_e[store_e]] = 0;
                                    emit TokenWhitelistUpdated(store_e[store_e], arg1);
                                }
                            }
                        }
                    } else {
                        if (!storage_map_f[arg0]) {
                            store_e += 0x01;
                            store_e[store_e] = arg0;
                            storage_map_f[store_e[store_e]] = store_e;
                        }
                        emit TokenWhitelistUpdated(store_e[store_e], arg1);
                    }
                }
            }
            revert();
        }
        revert();
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public
    function Unresolved_8456cb59() public {
        uint256 var_e = 0x40 + var_e;
        (bool success, bytes memory ret0) = address(0x693aef0bbbc1060cd55c858485c8bd939fece281).Unresolved_ac4ab3fb(msg.sender); // staticcall
        require(success);
        uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_e + ret0.length - var_e >= 0x20);
        require(var_k, CustomError_a35b150b());
        require(!store_a, CustomError_d93c0665());
        store_a = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_a;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_l & 0x01) - (store_l >> 0x01 < 0x20) && (store_l & 0x01) - (store_l >> 0x01 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0xaad14f4d
    /// @custom:signature   Unresolved_aad14f4d(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_aad14f4d(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xdfa895fa
    /// @custom:signature   Unresolved_dfa895fa(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_dfa895fa(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xe80c201a
    /// @custom:signature   Unresolved_e80c201a(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e80c201a(uint256 arg0, uint256 arg1) public view returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(msg.data.length >= msg.data[0x04 + arg0] + (0x04 + arg0 + 0x20));
            uint256 var_a = 0x60 + (0x20 + var_a);
            if (0x245578a375b1eac852538ed289a709098354bd18 != address(this)) {
                if (0x245578a375b1eac852538ed289a709098354bd18 != address(this)) {
                    uint256 var_a = 0xc0 + var_a;
                }
            } else {
                if (block.chainid != 0x01) {
                    uint256 var_a = 0xc0 + var_a;
                }
            }
            return keccak256(memory[var_a:var_a + 0x42]);
        }
    }
    
    /// @custom:selector    0xf177360d
    /// @custom:signature   Unresolved_f177360d(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f177360d(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x0418b9b7
    /// @custom:signature   updateBankroll(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function updateBankroll(address arg0) public {
        require(true);
        uint256 var_e = 0x40 + var_e;
        (bool success, bytes memory ret0) = address(0x693aef0bbbc1060cd55c858485c8bd939fece281).Unresolved_ac4ab3fb(msg.sender); // staticcall
        require(success);
        uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_e + ret0.length - var_e >= 0x20);
        require(var_k, CustomError_a35b150b());
        require(arg0, CustomError_5f15c9a7());
        store_a = store_a & 0xffffffffffffffffffffff0000000000000000000000000000000000000000ff | 0x0100 * arg0;
        emit BankrollUpdated(address(store_a / 0x0100), arg0);
    }
    
    /// @custom:selector    0xf978fd61
    /// @custom:signature   usedSignatures(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedSignatures(bytes32 arg0) public view returns (bool) {
        return storage_map_j[arg0].field_0;
    }
}