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
    uint256 public constant proxiableUUID = e07c8dba;
    uint256 public constant STABLESWAP_TYPEHASH = 106739191283550183590837286800498617509320167881739550786312513057465112673579;
    uint256 public constant SWAP_TYPEHASH = 95069187334604438330023061905419061969950772592858008325149962690627107782334;
    bytes public constant unresolved_ad3cb1cc = 0xBytes([53, 46, 48, 46, 48]);
    
    address public USDX; // storage slot: 0x00
    address public UniswapV2Router02; // storage slot: 0x01
    address public StableFactory; // storage slot: 0x02
    address public paymaster; // storage slot: 0x04
    uint256 public relayerFeeUSDX; // storage slot: 0x05
    address public unresolved_9e42ff90; // storage slot: 0x06
    address public unresolved_3fc8cef3; // storage slot: 0x08
    bytes32 store_i; // storage slot: 0xa16a46d94261c7517cc8ff89f61c0ce93598e3c849801011dee649a6a557d100
    address store_a; // storage slot: var_a
    bytes32 store_d; // storage slot: var_a
    bytes32 store_m; // storage slot: var_e
    uint64 store_c; // storage slot: var_a
    uint8 store_e; // storage slot: var_a
    
    mapping(address => bytes32) storage_map_h; // storage slot: 0x03
    mapping(address => bytes32) storage_map_b; // storage slot: 0x07
    
    error CustomError_00000000();
    event Event_8be0079c();
    event Event_bc7cd75a();
    
    /// @custom:selector    0x1717c328
    /// @custom:signature   addPaymaster(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function addPaymaster(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_118cdaa7());
        storage_map_b[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0];
        return ;
    }
    
    /// @custom:selector    0x0c89ef35
    /// @custom:signature   hasEnoughAllowance(address arg0, address arg1, uint256 arg2) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function hasEnoughAllowance(address arg0, address arg1, uint256 arg2) public payable returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        (bool success, bytes memory ret0) = address(arg1).Unresolved_dd62ed3e(arg0); // staticcall
        require(success);
        if (success) {
            if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                uint256 var_d = var_d + 0x20;
                require(var_d + 0x20 - var_d >= 0x20);
                return var_h >= arg2;
            }
        } else {
            return 0 >= arg2;
        }
    }
    
    /// @custom:selector    0xf8c8765e
    /// @custom:signature   initialize(address arg0, address arg1, address arg2, address arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function initialize(address arg0, address arg1, address arg2, address arg3) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(!(arg3 - arg3));
        require(store_c, CustomError_f92ee8a9());
        require(!address(this).code.length, CustomError_f92ee8a9());
        store_d = 0x01 | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000;
        if (!(var_b + 0x40 > 0xffffffffffffffff | var_b + 0x40 < var_b)) {
            uint256 var_b = var_b + 0x40;
            if (!(var_b + 0x40 > 0xffffffffffffffff | var_b + 0x40 < var_b)) {
                require(store_e, CustomError_d7e6bcf8());
                require(store_e, CustomError_d7e6bcf8());
                if (var_h <= 0xffffffffffffffff && (store_d >> 0x01 < 0x20 != (store_d & 0x01) && 0x01 == (var_h > 0x1f))) {
                    store_d = (var_h << 0x01) + 0x01;
                }
            }
        }
    }
    
    /// @custom:selector    0x6a3d40cf
    /// @custom:signature   paymasters(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function paymasters(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_b[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x4a089281
    /// @custom:signature   removePaymaster(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function removePaymaster(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_118cdaa7());
        storage_map_b[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0];
        return ;
    }
    
    /// @custom:selector    0x4d885844
    /// @custom:signature   stable_swap(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint8 arg5, bytes32 arg6, bytes32 arg7) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function stable_swap(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint8 arg5, bytes32 arg6, bytes32 arg7) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0100);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(!(arg5 - uint8(arg5)));
        require(storage_map_b[msg.sender].field_0, "WhiterockRelayer: caller not a paymaster");
        if (storage_map_h[arg0].field_0 != 0xffffffff) {
            storage_map_h[var_j] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000 & storage_map_h[var_j] | uint32(storage_map_h[var_j].field_0 + 0x01);
            if (!(var_p + 0x0100 > 0xffffffffffffffff | var_p + 0x0100 < var_p)) {
                uint256 var_p = var_p + 0x0100;
                if (store_d >> 0x01 < 0x20 != (store_d & 0x01) && !(var_p + (var_p + 0x20 - var_p + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_p + (var_p + 0x20 - var_p + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_p)) {
                    uint256 var_p = var_p + (var_p + 0x20 - var_p + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                }
            }
        }
    }
    
    /// @custom:selector    0x5e6781c9
    /// @custom:signature   transfer(address arg0, address arg1, address arg2, uint256 arg3, uint8 arg4, bytes32 arg5, bytes32 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function transfer(address arg0, address arg1, address arg2, uint256 arg3, uint8 arg4, bytes32 arg5, bytes32 arg6) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(!(arg4 - uint8(arg4)));
        require(storage_map_b[msg.sender].field_0, "WhiterockRelayer: caller not a paymaster");
        if (storage_map_h[arg0].field_0 != 0xffffffff) {
            storage_map_h[var_j] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000 & storage_map_h[var_j] | uint32(storage_map_h[var_j].field_0 + 0x01);
            if (!(var_o + 0xe0 > 0xffffffffffffffff | var_o + 0xe0 < var_o)) {
                uint256 var_o = var_o + 0xe0;
                if (store_d >> 0x01 < 0x20 != (store_d & 0x01) && !(var_o + (var_o + 0x20 - var_o + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_o + (var_o + 0x20 - var_o + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_o)) {
                    uint256 var_o = var_o + (var_o + 0x20 - var_o + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                }
            }
        }
    }
    
    /// @custom:selector    0x1079b16e
    /// @custom:signature   Unresolved_1079b16e(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, bool arg5, uint256 arg6, uint256 arg7) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_1079b16e(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, bool arg5, uint256 arg6, uint256 arg7) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0120);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(!(arg6 - uint8(arg6)));
        require(storage_map_b[msg.sender].field_0, "WhiterockRelayer: caller not a paymaster");
        if (storage_map_h[arg0].field_0 != 0xffffffff) {
            storage_map_h[var_j] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000 & storage_map_h[var_j] | uint32(storage_map_h[var_j].field_0 + 0x01);
            if (!(var_p + 0x0100 > 0xffffffffffffffff | var_p + 0x0100 < var_p)) {
                uint256 var_p = var_p + 0x0100;
                if (store_d >> 0x01 < 0x20 != (store_d & 0x01) && !(var_p + (var_p + 0x20 - var_p + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_p + (var_p + 0x20 - var_p + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_p)) {
                    uint256 var_p = var_p + (var_p + 0x20 - var_p + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                }
            }
        }
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view
    function Unresolved_3644e515() public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        if (store_d >> 0x01 < 0x20 != (store_d & 0x01) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        }
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(arg1 + 0x23 < msg.data.length);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg1];
            require(arg1 + msg.data[0x04 + arg1] + 0x24 <= msg.data.length);
            require(0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50 == address(this), CustomError_e07c8dba());
            require(0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50 != address(this), CustomError_e07c8dba());
            require(!(msg.sender - store_a), CustomError_118cdaa7());
            (bool success, bytes memory ret0) = address(msg.sender).proxiableUUID(); // staticcall
            if (success) {
                if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                    uint256 var_c = var_c + 0x20;
                    require(var_c + 0x20 - var_c < 0x20, CustomError_4c9c8ce3());
                }
            } else {
                require(success, CustomError_4c9c8ce3());
                uint256 var_a = var_a;
                require(!(0 - var_a), CustomError_aa1d49a4());
                require(arg0.code.length, CustomError_4c9c8ce3());
                store_d = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
                emit Event_bc7cd75a(arg0);
                if (!var_g) {
                    return ;
                } else {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_c + 0x20:var_c + 0x20 + var_g]); // delegatecall
                    if (!ret0.length) {
                        if (success) {
                            if (!var_h) {
                                require(arg0.code.length, CustomError_9996b315());
                            } else {
                                require(var_h, CustomError_9996b315());
                            }
                            return ;
                        } else {
                            require(var_h, CustomError_d6bda275());
                        }
                    } else {
                        if (ret0.length <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                            if (success) {
                                require(arg0.code.length, CustomError_9996b315());
                                return ;
                            } else {
                                require(var_g, CustomError_d6bda275());
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable returns (uint256)
    function Unresolved_715018a6() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - store_a), CustomError_118cdaa7());
        store_d = store_d & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_a, 0);
        return ;
    }
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   Unresolved_7ecebe00(address arg0) public view returns (uint32)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7ecebe00(address arg0) public view returns (uint32) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_h[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view
    function Unresolved_84b0196e() public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!store_i, "EIP712: Uninitialized");
        if (store_m >> 0x01 < 0x20 != (store_m & 0x01) && !(var_g + (var_g + 0x20 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (var_g + 0x20 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
            uint256 var_g = var_g + (var_g + 0x20 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (store_m >> 0x01 < 0x20 != (store_m & 0x01) && !(var_g + (var_g + 0x20 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (var_g + 0x20 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                uint256 var_g = var_g + (var_g + 0x20 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            }
        }
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_a;
    }
    
    /// @custom:selector    0xd505accf
    /// @custom:signature   Unresolved_d505accf(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_d505accf(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg4 - uint8(arg4)));
        require(storage_map_b[msg.sender].field_0, "WhiterockRelayer: caller not a paymaster");
        if (!(var_m + 0x0120 > 0xffffffffffffffff | var_m + 0x0120 < var_m)) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_d505accf{ value: 0 }(arg1); // call
            if (!ret0.length && gasleft() - gasleft() <= gasleft() && (gasleft() - gasleft()) * tx.gasprice / (gasleft() - gasleft()) == tx.gasprice | !(gasleft() - gasleft())) {
                (bool success, bytes memory ret0) = address(unresolved_9e42ff90).Unresolved_feaf968c(var_p); // staticcall
                require(success);
                require(success, "Invalid ETH price");
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_118cdaa7());
        require(arg0, CustomError_1e4fbdf7());
        store_d = arg0 | store_d & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_a, arg0);
        return ;
    }
    
    /// @custom:selector    0x06872f18
    /// @custom:signature   updateRelayerFee(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function updateRelayerFee(uint256 arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(msg.sender - store_a), CustomError_118cdaa7());
        relayerFeeUSDX = arg0;
        return ;
    }
}