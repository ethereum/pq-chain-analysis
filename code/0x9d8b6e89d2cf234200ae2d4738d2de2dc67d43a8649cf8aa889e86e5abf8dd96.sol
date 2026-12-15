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
    uint256 public constant poolManager = 22154441650658625721468672576359056;
    bytes public constant signedRouteContext = 0xBytes([]);
    uint256 public constant SPOKE_POOL = 527988038192232753729240569054333975675339093445;
    address public constant unresolved_d737d0c7 = 0xAddress(0x0000000000000000000000000000000000000000);
    uint256 public constant V3_POSITION_MANAGER = 1115489085710619414828654646022418608911583149704;
    uint256 public constant V4_POSITION_MANAGER = 1079743985369682752236630611943330591092999777950;
    
    uint256 store_d; // storage slot: 0x01
    bytes32 store_f; // storage slot: 0x02
    bytes32 store_g; // storage slot: 0x03
    bytes32 store_e; // storage slot: 0x04
    address public unresolved_8da5cb5b; // storage slot: 0x06
    bytes32 tstore_a; // storage slot: unknown
    bytes32 tstore_b; // storage slot: unknown
    bytes32 tunresolved_8da5cb5b; // storage slot: unknown
    bytes32 tstore_d; // storage slot: unknown
    uint256 tstore_e; // storage slot: unknown
    
    mapping(address => bytes32) storage_map_a; // storage slot: 0x00
    mapping(address => mapping(uint256 => uint8)) storage_map_b; // storage slot: 0x05
    
    error CustomError_00000000();
    
    /// @custom:selector    0x7f01d430
    /// @custom:signature   isV3FactoryAllowed(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isV3FactoryAllowed(address arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_a[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x1a27b201
    /// @custom:signature   noncesUsed(address arg0, bytes32 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function noncesUsed(address arg0, bytes32 arg1) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        var_c = storage_map_b[arg0][arg1].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x2699626f
    /// @custom:signature   setV3Factory(address[] arg0, bool[] arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setV3Factory(address[] arg0, bool[] arg1) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(!(msg.sender - unresolved_8da5cb5b), "Not Owner");
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(!(msg.data[0x04 + arg0 + 0x20] - address(msg.data[0x04 + arg0 + 0x20])));
            if (0 < msg.data[0x04 + arg1]) {
                require(!(msg.data[0x04 + arg1 + 0x20] - msg.data[0x04 + arg1 + 0x20]));
                require(address(msg.data[0x04 + arg0 + 0x20]), CustomError_3914163d());
                storage_map_a[address(msg.data[0x04 + arg0 + 0x20])] = uint8(msg.data[0x04 + arg1 + 0x20]) | storage_map_a[address(msg.data[0x04 + arg0 + 0x20])] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                if (store_d < 0x010000000000000000) {
                    store_d += 0x01;
                }
            }
        }
    }
    
    /// @custom:selector    0x23a69e75
    /// @custom:signature   Unresolved_23a69e75(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_23a69e75(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg0 > 0, CustomError_316cf0eb());
        require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) >= 0x40);
        require(msg.data[0x04 + arg2 + 0x20] <= 0xffffffffffffffff);
        require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20] + 0x1f < 0x04 + arg2 + 0x20 + msg.data[0x04 + arg2]);
        if (msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]];
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20] + 0x20 + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]] <= 0x04 + arg2 + 0x20 + msg.data[0x04 + arg2]);
            require(!(msg.data[0x04 + arg2 + 0x20 + 0x20] - address(msg.data[0x04 + arg2 + 0x20 + 0x20])));
            require(msg.data[0x04 + arg2] + (0x04 + arg2 + 0x20) >= uint32(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20])]) + (0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20])) + 0x20, CustomError_3b99b53d());
            require(uint32(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20])]) >= 0x2b, CustomError_3b99b53d());
            require(0 < store_d, CustomError_32b13d91());
            if (0 < store_d) {
                address var_h = address(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20]) + 0x20] >> 0x60);
                (bool success, bytes memory ret0) = address(store_d[0].field_0).Unresolved_1698ee82(var_h); // staticcall
                require(success);
                if (success) {
                    if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                        uint256 var_c = var_c + 0x20;
                        require(var_c + 0x20 - var_c >= 0x20);
                        require(var_k - address(var_k));
                    }
                } else {
                    if (arg0 <= 0) {
                        if (msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20]) + 0x20 + 0x17] >> 0x60 >= msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20]) + 0x20] >> 0x60 && 0x2b <= 0x42 && uint32(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20])]) >= 0x42) {
                            require(0x17 > uint32(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20])]));
                        }
                    } else {
                        if (msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20]) + 0x20] >> 0x60 >= msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20]) + 0x20 + 0x17] >> 0x60) {
                            if (0x2b <= 0x42) {
                                if (uint32(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20])]) < 0x42) {
                                    require(arg0 <= tstore_d, CustomError_739dbe52());
                                    require(arg0 <= 0xffffffffffffffffffffffffffffffffffffffff, CustomError_c4bd89a9());
                                    require(!address(0x22d473030f116ddee9f6b43ac78ba3).code.length);
                                } else {
                                    require(0x17 <= uint32(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20])]));
                                    require(arg0 < 0x8000000000000000000000000000000000000000000000000000000000000000);
                                    if (arg0 != 0x8000000000000000000000000000000000000000000000000000000000000000) {
                                        require(uint32(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20])]) - 0x17 >= 0x2b, CustomError_3b99b53d());
                                    }
                                }
                            }
                        } else {
                            if (address(this) - address(msg.data[0x04 + arg2 + 0x20 + 0x20])) {
                                require(arg0 <= 0xffffffffffffffffffffffffffffffffffffffff, CustomError_c4bd89a9());
                                require(address(0x22d473030f116ddee9f6b43ac78ba3).code.length);
                                address var_h = address(msg.data[0x04 + arg2 + 0x20 + 0x20]);
                                (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_36c78516(var_h); // call
                                require(success);
                            } else {
                                if (address(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20]) + 0x20] >> 0x60)) {
                                    (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20]) + 0x20] >> 0x60)).Unresolved_70a08231(address(this)); // staticcall
                                    require(success);
                                    if (!success) {
                                        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20]) + 0x20] >> 0x60)).Unresolved_a9059cbb(msg.sender); // call
                                        require((0xc4bd89a900000000000000000000000000000000000000000000000000000000 == 0x01 & ret0.length > 0x1f | !ret0.length) & success, "TRANSFER_FAILED");
                                    }
                                } else {
                                    payable(address(msg.sender)).transfer(arg0);
                                    require(success, "ETH_TRANSFER_FAILED");
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x24856bc3
    /// @custom:signature   Unresolved_24856bc3(uint256 arg0, uint256 arg1, address arg2, uint32 arg3, uint256 arg4, uint32 arg5, uint256 arg6, address arg7, uint32 arg8) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint32", "bytes4", "int32"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["uint32", "bytes4", "int32"]
    function Unresolved_24856bc3(uint256 arg0, uint256 arg1, address arg2, uint32 arg3, uint256 arg4, uint32 arg5, uint256 arg6, address arg7, uint32 arg8) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(address(this) != msg.sender, CustomError_ff633a38());
        require(!address(tstore_e), CustomError_6f5ffb7e());
        tstore_e = msg.sender;
        require(!(msg.data[0x04 + arg1] - msg.data[0x04 + arg0]), CustomError_ff633a38());
        if (0 < msg.data[0x04 + arg0]) {
            if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg1]) {
                require(msg.data[0x04 + arg1 + 0x20] < msg.data.length - (0x04 + arg1 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) <= msg.data.length - msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]);
                if (0 == ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) < 0x21)) {
                    require(0 == ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) < 0x40), CustomError_d76a1e9e());
                    require(!((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) - 0x40), CustomError_d76a1e9e());
                    require(0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) >= 0x20);
                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]) >= 0x01a0);
                    if (!(var_c + 0x01a0 > 0xffffffffffffffff | var_c + 0x01a0 < var_c)) {
                        uint256 var_c = var_c + 0x01a0;
                        require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]] - address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]]));
                    }
                } else {
                    if ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) >= 0x10) {
                        if (0 == ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) == 0x10)) {
                            if (0 == ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) == 0x11)) {
                                if ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) - 0x12) {
                                    if ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) - 0x13) {
                                        require(!((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) - 0x14), CustomError_d76a1e9e());
                                        require(!((msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] & 0xffffffff00000000000000000000000000000000000000000000000000000000) - 0xdd46508f00000000000000000000000000000000000000000000000000000000), CustomError_f801e525());
                                        require(0x04 > msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]], CustomError_3b99b53d());
                                    } else {
                                        require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] - address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]));
                                    }
                                } else {
                                    require((msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x0c49ccbe00000000000000000000000000000000000000000000000000000000, CustomError_f801e525());
                                    uint256 var_f = msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x04];
                                    (bool success, bytes memory ret0) = address(0xc36442b4a4522e871399cd717abdd847ab11fe88).Unresolved_6352211e(var_f, var_g); // staticcall
                                    require(success);
                                    if (!success) {
                                        uint256 var_f = msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x04];
                                        (bool success, bytes memory ret0) = address(0xc36442b4a4522e871399cd717abdd847ab11fe88).Unresolved_081812fc(var_f, var_g); // staticcall
                                        require(success);
                                        if (success) {
                                            if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                                                uint256 var_c = var_c + 0x20;
                                                require(var_c + 0x20 - var_c >= 0x20);
                                                require(var_h - address(var_h));
                                            }
                                        } else {
                                            (bool success, bytes memory ret0) = address(0xc36442b4a4522e871399cd717abdd847ab11fe88).Unresolved_e985e9c5(0, address(tstore_e)); // staticcall
                                            require(success);
                                            require(success, CustomError_bb25d4c5());
                                            if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                                                uint256 var_c = var_c + 0x20;
                                                require(var_c + 0x20 - var_c >= 0x20);
                                                require(var_h - var_h, CustomError_bb25d4c5());
                                            }
                                        }
                                    }
                                }
                            } else {
                                require(!((msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] & 0xffffffff00000000000000000000000000000000000000000000000000000000) - 0x7ac2ff7b00000000000000000000000000000000000000000000000000000000), CustomError_f801e525());
                                uint256 var_h = var_i;
                                payable(address(0xc36442b4a4522e871399cd717abdd847ab11fe88)).transfer(0);
                            }
                        } else {
                            uint256 var_g = msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]];
                            (bool success, bytes memory ret0) = address(0x04444c5dc75cb358380d2e3de08a90).Unresolved_48c89491(0x20, var_g); // call
                            require(success);
                            require(success, CustomError_2c4029e9());
                            if (!(var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                                uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                require(var_c + ret0.length - var_c >= 0x20);
                                require(var_h <= 0xffffffffffffffff);
                                require(var_c + var_h + 0x1f < var_c + ret0.length);
                                if (var_k <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                                    uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                    require(var_c + var_h + var_k + 0x20 > var_c + ret0.length);
                                }
                            }
                        }
                    } else {
                        if ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) >= 0x08) {
                            if (0 == ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) == 0x08)) {
                                if ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) - 0x0a) {
                                    require(0 != ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) == 0x0e), CustomError_d76a1e9e());
                                    address var_f = address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]);
                                    (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20])).Unresolved_70a08231(var_f, 0x40); // staticcall
                                    require(success);
                                } else {
                                    require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) >= uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0xc0])]) + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0xc0])) + 0x20, CustomError_3b99b53d());
                                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] - address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]));
                                }
                            } else {
                                if (msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60]] <= msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60]] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x20)) {
                                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60]] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x20) <= msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]], CustomError_3b99b53d());
                                    if (!msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x80]) {
                                        if (!(address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]) - 0x01) && msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60]]) {
                                            require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20] - address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20]));
                                        }
                                    } else {
                                        if (address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]) - 0x01) {
                                            if (msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60]]) {
                                                require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20] - address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20]));
                                            }
                                        } else {
                                            if (msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60]]) {
                                                require(!(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20] - address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20])));
                                                if (address(this) - address(tstore_e)) {
                                                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20] <= 0xffffffffffffffffffffffffffffffffffffffff, CustomError_c4bd89a9());
                                                    require(address(0x22d473030f116ddee9f6b43ac78ba3).code.length);
                                                    address var_g = address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0xa0]);
                                                    (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_36c78516(address(tstore_e), var_g); // call
                                                    require(success);
                                                } else {
                                                    if (address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20])) {
                                                        (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20])).Unresolved_70a08231(address(this), var_g); // staticcall
                                                        require(success);
                                                        if (success) {
                                                            if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                                                                uint256 var_c = var_c + 0x20;
                                                                require(var_c + 0x20 - var_c < 0x20);
                                                            }
                                                        } else {
                                                            uint256 var_f = msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0xa0];
                                                            (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20])).Unresolved_a9059cbb(var_f, 0); // call
                                                            revert("TRANSFER_FAILED");
                                                        }
                                                    } else {
                                                        payable(address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0xa0])).transfer(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20]);
                                                        revert("ETH_TRANSFER_FAILED");
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (0 == ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) == 0x01)) {
                                require(!((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) - 0x03), CustomError_d76a1e9e());
                                require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) >= uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20])]) + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20])) + 0x20, CustomError_3b99b53d());
                                require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]] < msg.data.length - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                                require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]]] <= 0xffffffffffffffff);
                                require(0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]] + 0x20 <= msg.data.length - (msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]]] << 0x07));
                                if (0 >= msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]]]) {
                                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]] + 0x20] - address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]] + 0x20]));
                                }
                            } else {
                                require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) >= uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60])]) + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60])) + 0x20, CustomError_3b99b53d());
                                if (!msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x80]) {
                                    if (!(address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]) - 0x01)) {
                                        store_e = store_e & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0xa0]);
                                        tstore_d = msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x40];
                                        require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20] < 0x8000000000000000000000000000000000000000000000000000000000000000);
                                        require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20] == 0x8000000000000000000000000000000000000000000000000000000000000000, CustomError_3b99b53d());
                                    }
                                } else {
                                    store_e = store_e & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0xa0]);
                                    tstore_d = msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x40];
                                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20] < 0x8000000000000000000000000000000000000000000000000000000000000000);
                                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20] == 0x8000000000000000000000000000000000000000000000000000000000000000, CustomError_3b99b53d());
                                }
                            }
                        }
                    }
                }
            }
        } else {
            tstore_e = 0;
        }
    }
    
    /// @custom:selector    0x3593564c
    /// @custom:signature   Unresolved_3593564c(uint256 arg0, uint256 arg1, uint256 arg2, uint32 arg3, uint256 arg4, uint32 arg5, uint256 arg6, address arg7, uint32 arg8) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint32", "bytes4", "int32"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["uint32", "bytes4", "int32"]
    function Unresolved_3593564c(uint256 arg0, uint256 arg1, uint256 arg2, uint32 arg3, uint256 arg4, uint32 arg5, uint256 arg6, address arg7, uint32 arg8) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(block.timestamp <= arg2, CustomError_5bf6f916());
        require(address(this) != msg.sender, CustomError_ff633a38());
        require(!address(tstore_e), CustomError_6f5ffb7e());
        tstore_e = msg.sender;
        require(!(msg.data[0x04 + arg1] - msg.data[0x04 + arg0]), CustomError_ff633a38());
        if (0 < msg.data[0x04 + arg0]) {
            if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg1]) {
                require(msg.data[0x04 + arg1 + 0x20] < msg.data.length - (0x04 + arg1 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) <= msg.data.length - msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]);
                if (0 == ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) < 0x21)) {
                    require(0 == ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) < 0x40), CustomError_d76a1e9e());
                    require(!((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) - 0x40), CustomError_d76a1e9e());
                    require(0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) >= 0x20);
                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]) >= 0x01a0);
                    if (!(var_c + 0x01a0 > 0xffffffffffffffff | var_c + 0x01a0 < var_c)) {
                        uint256 var_c = var_c + 0x01a0;
                        require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]] - address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]]));
                    }
                } else {
                    if ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) >= 0x10) {
                        if (0 == ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) == 0x10)) {
                            if (0 == ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) == 0x11)) {
                                if ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) - 0x12) {
                                    if ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) - 0x13) {
                                        require(!((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) - 0x14), CustomError_d76a1e9e());
                                        require(!((msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] & 0xffffffff00000000000000000000000000000000000000000000000000000000) - 0xdd46508f00000000000000000000000000000000000000000000000000000000), CustomError_f801e525());
                                        require(0x04 > msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]], CustomError_3b99b53d());
                                    } else {
                                        require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] - address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]));
                                    }
                                } else {
                                    require((msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x0c49ccbe00000000000000000000000000000000000000000000000000000000, CustomError_f801e525());
                                    uint256 var_f = msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x04];
                                    (bool success, bytes memory ret0) = address(0xc36442b4a4522e871399cd717abdd847ab11fe88).Unresolved_6352211e(var_f, var_g); // staticcall
                                    require(success);
                                    if (!success) {
                                        uint256 var_f = msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x04];
                                        (bool success, bytes memory ret0) = address(0xc36442b4a4522e871399cd717abdd847ab11fe88).Unresolved_081812fc(var_f, var_g); // staticcall
                                        require(success);
                                        if (success) {
                                            if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                                                uint256 var_c = var_c + 0x20;
                                                require(var_c + 0x20 - var_c >= 0x20);
                                                require(var_h - address(var_h));
                                            }
                                        } else {
                                            (bool success, bytes memory ret0) = address(0xc36442b4a4522e871399cd717abdd847ab11fe88).Unresolved_e985e9c5(0, address(tstore_e)); // staticcall
                                            require(success);
                                            require(success, CustomError_bb25d4c5());
                                            if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                                                uint256 var_c = var_c + 0x20;
                                                require(var_c + 0x20 - var_c >= 0x20);
                                                require(var_h - var_h, CustomError_bb25d4c5());
                                            }
                                        }
                                    }
                                }
                            } else {
                                require(!((msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] & 0xffffffff00000000000000000000000000000000000000000000000000000000) - 0x7ac2ff7b00000000000000000000000000000000000000000000000000000000), CustomError_f801e525());
                                uint256 var_h = var_i;
                                payable(address(0xc36442b4a4522e871399cd717abdd847ab11fe88)).transfer(0);
                            }
                        } else {
                            uint256 var_g = msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]];
                            (bool success, bytes memory ret0) = address(0x04444c5dc75cb358380d2e3de08a90).Unresolved_48c89491(0x20, var_g); // call
                            require(success);
                            require(success, CustomError_2c4029e9());
                            if (!(var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                                uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                require(var_c + ret0.length - var_c >= 0x20);
                                require(var_h <= 0xffffffffffffffff);
                                require(var_c + var_h + 0x1f < var_c + ret0.length);
                                if (var_k <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                                    uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                    require(var_c + var_h + var_k + 0x20 > var_c + ret0.length);
                                }
                            }
                        }
                    } else {
                        if ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) >= 0x08) {
                            if (0 == ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) == 0x08)) {
                                if ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) - 0x0a) {
                                    require(0 != ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) == 0x0e), CustomError_d76a1e9e());
                                    address var_f = address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]);
                                    (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20])).Unresolved_70a08231(var_f, 0x40); // staticcall
                                    require(success);
                                } else {
                                    require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) >= uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0xc0])]) + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0xc0])) + 0x20, CustomError_3b99b53d());
                                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] - address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]));
                                }
                            } else {
                                if (msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60]] <= msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60]] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x20)) {
                                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60]] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) + 0x20) <= msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]], CustomError_3b99b53d());
                                    if (!msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x80]) {
                                        if (!(address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]) - 0x01) && msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60]]) {
                                            require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20] - address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20]));
                                        }
                                    } else {
                                        if (address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]) - 0x01) {
                                            if (msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60]]) {
                                                require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20] - address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20]));
                                            }
                                        } else {
                                            if (msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60]]) {
                                                require(!(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20] - address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20])));
                                                if (address(this) - address(tstore_e)) {
                                                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20] <= 0xffffffffffffffffffffffffffffffffffffffff, CustomError_c4bd89a9());
                                                    require(address(0x22d473030f116ddee9f6b43ac78ba3).code.length);
                                                    address var_g = address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0xa0]);
                                                    (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_36c78516(address(tstore_e), var_g); // call
                                                    require(success);
                                                } else {
                                                    if (address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20])) {
                                                        (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20])).Unresolved_70a08231(address(this), var_g); // staticcall
                                                        require(success);
                                                        if (success) {
                                                            if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                                                                uint256 var_c = var_c + 0x20;
                                                                require(var_c + 0x20 - var_c < 0x20);
                                                            }
                                                        } else {
                                                            uint256 var_f = msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0xa0];
                                                            (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60] + 0x20])).Unresolved_a9059cbb(var_f, 0); // call
                                                            revert("TRANSFER_FAILED");
                                                        }
                                                    } else {
                                                        payable(address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0xa0])).transfer(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20]);
                                                        revert("ETH_TRANSFER_FAILED");
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (0 == ((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) == 0x01)) {
                                require(!((msg.data[0x04 + arg0 + 0x20] >> 0xf8 & 0x7f) - 0x03), CustomError_d76a1e9e());
                                require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) >= uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20])]) + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20])) + 0x20, CustomError_3b99b53d());
                                require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]] < msg.data.length - (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                                require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]]] <= 0xffffffffffffffff);
                                require(0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]] + 0x20 <= msg.data.length - (msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]]] << 0x07));
                                if (0 >= msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]]]) {
                                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]] + 0x20] - address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])] + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]] + 0x20]));
                                }
                            } else {
                                require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])) >= uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60])]) + (0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + uint32(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x60])) + 0x20, CustomError_3b99b53d());
                                if (!msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x80]) {
                                    if (!(address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20])]) - 0x01)) {
                                        store_e = store_e & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0xa0]);
                                        tstore_d = msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x40];
                                        require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20] < 0x8000000000000000000000000000000000000000000000000000000000000000);
                                        require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20] == 0x8000000000000000000000000000000000000000000000000000000000000000, CustomError_3b99b53d());
                                    }
                                } else {
                                    store_e = store_e & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | address(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0xa0]);
                                    tstore_d = msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x40];
                                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20] < 0x8000000000000000000000000000000000000000000000000000000000000000);
                                    require(msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + 0x20] == 0x8000000000000000000000000000000000000000000000000000000000000000, CustomError_3b99b53d());
                                }
                            }
                        }
                    }
                }
            }
        } else {
            tstore_e = 0;
        }
    }
    
    /// @custom:selector    0x44684dc3
    /// @custom:signature   Unresolved_44684dc3(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_44684dc3(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0100);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(!(arg4 - arg4));
        require(arg6 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require(block.timestamp <= arg7, CustomError_5bf6f916());
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg1] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg1] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (var_d << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg1];
            if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && (0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg1])) {
                require(msg.data[0x04 + arg1 + 0x20] < msg.data.length - (0x04 + arg1 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) <= msg.data.length - msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]);
            }
        }
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(0x556e6976657273616c526f75746572000000000000000000000000000000000f == 0xff, CustomError_b3512b0c());
        if ((store_f & 0x01) != (store_f >> 0x01 < 0x20) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(0x3200000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
            if ((store_g & 0x01) != (store_g >> 0x01 < 0x20) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                    uint256 var_d = var_d + 0x20;
                    return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (var_j + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + (var_d + 0xe0) + 0x20 - var_d, block.chainid, address(this), 0, (var_j + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + ((var_j + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + (var_d + 0xe0) + 0x20) + 0x20 - var_d, var_j, var_j, var_j);
                }
            }
        }
    }
    
    /// @custom:selector    0x91dd7346
    /// @custom:signature   Unresolved_91dd7346(uint256 arg0, uint256 arg1, uint256 arg2, uint32 arg3, uint32 arg4, uint256 arg5) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg4 ["uint32", "bytes4", "int32"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_91dd7346(uint256 arg0, uint256 arg1, uint256 arg2, uint32 arg3, uint32 arg4, uint256 arg5) public view returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(msg.sender - 0x04444c5dc75cb358380d2e3de08a90), CustomError_ae18210a());
        require(!(msg.data[0x04 + arg0] + (0x04 + arg0 + 0x20) < 0x04 + arg0 + 0x20 + (uint32(msg.data[0x04 + arg0 + 0x20 + 0x40]) + 0x1f & 0xffffffe0) + (msg.data[0x04 + arg0 + 0x20 + (uint32(msg.data[0x04 + arg0 + 0x20 + 0x40]) + 0x1f & 0xffffffe0) + 0x60] << 0x05 & 0x1fffffffe0) + 0x80 | (msg.data[0x04 + arg0 + 0x20 + 0x20] ^ (uint32(msg.data[0x04 + arg0 + 0x20 + 0x40]) + 0x1f & 0xffffffe0) + 0x60 | msg.data[0x04 + arg0 + 0x20] ^ 0x40)), CustomError_3b99b53d());
        require(!(uint32(msg.data[0x04 + arg0 + 0x20 + 0x40]) - uint32(msg.data[0x04 + arg0 + 0x20 + (uint32(msg.data[0x04 + arg0 + 0x20 + 0x40]) + 0x1f & 0xffffffe0) + 0x60])), CustomError_aaad13f7());
        if (0 < uint32(msg.data[0x04 + arg0 + 0x20 + 0x40])) {
            if (0 < uint32(msg.data[0x04 + arg0 + 0x20 + 0x40]) && 0 < uint32(msg.data[0x04 + arg0 + 0x20 + (uint32(msg.data[0x04 + arg0 + 0x20 + 0x40]) + 0x1f & 0xffffffe0) + 0x60])) {
                require(msg.data[0x04 + arg0 + 0x20 + (uint32(msg.data[0x04 + arg0 + 0x20 + 0x40]) + 0x1f & 0xffffffe0) + 0x80] < msg.data.length - (0x04 + arg0 + 0x20 + (uint32(msg.data[0x04 + arg0 + 0x20 + 0x40]) + 0x1f & 0xffffffe0) + 0x80) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg0 + 0x20 + (uint32(msg.data[0x04 + arg0 + 0x20 + 0x40]) + 0x1f & 0xffffffe0) + 0x80 + msg.data[0x04 + arg0 + 0x20 + (uint32(msg.data[0x04 + arg0 + 0x20 + 0x40]) + 0x1f & 0xffffffe0) + 0x80]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg0 + 0x20 + (uint32(msg.data[0x04 + arg0 + 0x20 + 0x40]) + 0x1f & 0xffffffe0) + 0x80 + msg.data[0x04 + arg0 + 0x20 + (uint32(msg.data[0x04 + arg0 + 0x20 + 0x40]) + 0x1f & 0xffffffe0) + 0x80]) <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + (uint32(msg.data[0x04 + arg0 + 0x20 + 0x40]) + 0x1f & 0xffffffe0) + 0x80 + msg.data[0x04 + arg0 + 0x20 + (uint32(msg.data[0x04 + arg0 + 0x20 + 0x40]) + 0x1f & 0xffffffe0) + 0x80]]);
                if (msg.data[0x04 + arg0 + 0x20 + 0x60] >> 0xf8 >= 0x0b) {
                    require((msg.data[0x04 + arg0 + 0x20 + 0x60] >> 0xf8) - 0x0c, CustomError_3b99b53d());
                    require((msg.data[0x04 + arg0 + 0x20 + 0x60] >> 0xf8) - 0x0f, CustomError_3b99b53d());
                    require((msg.data[0x04 + arg0 + 0x20 + 0x60] >> 0xf8) - 0x0b, CustomError_3b99b53d());
                    require((msg.data[0x04 + arg0 + 0x20 + 0x60] >> 0xf8) - 0x0e, CustomError_3b99b53d());
                    if (msg.data[0x04 + arg0 + 0x20 + 0x60] >> 0xf8 == 0x10) {
                        revert CustomError_3b99b53d();
                    } else {
                        revert CustomError_5cda29d7();
                    }
                } else {
                    require((msg.data[0x04 + arg0 + 0x20 + 0x60] >> 0xf8) - 0x07, CustomError_3b99b53d());
                    require((msg.data[0x04 + arg0 + 0x20 + 0x60] >> 0xf8) - 0x06, CustomError_3b99b53d());
                    require((msg.data[0x04 + arg0 + 0x20 + 0x60] >> 0xf8) - 0x09, CustomError_3b99b53d());
                    if (msg.data[0x04 + arg0 + 0x20 + 0x60] >> 0xf8 == 0x08) {
                        revert CustomError_3b99b53d();
                    } else {
                        revert CustomError_5cda29d7();
                    }
                }
            }
        } else {
            if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                return abi.encodePacked(0x20, var_g);
            }
        }
    }
    
    /// @custom:selector    0xfa461e33
    /// @custom:signature   Unresolved_fa461e33(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_fa461e33(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg0 > 0, CustomError_316cf0eb());
        require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) >= 0x40);
        require(msg.data[0x04 + arg2 + 0x20] <= 0xffffffffffffffff);
        require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20] + 0x1f < 0x04 + arg2 + 0x20 + msg.data[0x04 + arg2]);
        if (msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]];
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20] + 0x20 + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]] <= 0x04 + arg2 + 0x20 + msg.data[0x04 + arg2]);
            require(!(msg.data[0x04 + arg2 + 0x20 + 0x20] - address(msg.data[0x04 + arg2 + 0x20 + 0x20])));
            require(msg.data[0x04 + arg2] + (0x04 + arg2 + 0x20) >= uint32(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20])]) + (0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20])) + 0x20, CustomError_3b99b53d());
            require(uint32(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20])]) >= 0x2b, CustomError_3b99b53d());
            require(0 < store_d, CustomError_32b13d91());
            if (0 < store_d) {
                address var_h = address(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20]) + 0x20] >> 0x60);
                (bool success, bytes memory ret0) = address(store_d[0].field_0).Unresolved_1698ee82(var_h); // staticcall
                require(success);
                if (success) {
                    if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                        uint256 var_c = var_c + 0x20;
                        require(var_c + 0x20 - var_c >= 0x20);
                        require(var_k - address(var_k));
                    }
                } else {
                    if (arg0 <= 0) {
                        if (msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20]) + 0x20 + 0x17] >> 0x60 >= msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20]) + 0x20] >> 0x60 && 0x2b <= 0x42 && uint32(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20])]) >= 0x42) {
                            require(0x17 > uint32(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20])]));
                        }
                    } else {
                        if (msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20]) + 0x20] >> 0x60 >= msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20]) + 0x20 + 0x17] >> 0x60) {
                            if (0x2b <= 0x42) {
                                if (uint32(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20])]) < 0x42) {
                                    require(arg0 <= tstore_d, CustomError_739dbe52());
                                    require(arg0 <= 0xffffffffffffffffffffffffffffffffffffffff, CustomError_c4bd89a9());
                                    require(!address(0x22d473030f116ddee9f6b43ac78ba3).code.length);
                                } else {
                                    require(0x17 <= uint32(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20])]));
                                    require(arg0 < 0x8000000000000000000000000000000000000000000000000000000000000000);
                                    if (arg0 != 0x8000000000000000000000000000000000000000000000000000000000000000) {
                                        require(uint32(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20])]) - 0x17 >= 0x2b, CustomError_3b99b53d());
                                    }
                                }
                            }
                        } else {
                            if (address(this) - address(msg.data[0x04 + arg2 + 0x20 + 0x20])) {
                                require(arg0 <= 0xffffffffffffffffffffffffffffffffffffffff, CustomError_c4bd89a9());
                                require(address(0x22d473030f116ddee9f6b43ac78ba3).code.length);
                                address var_h = address(msg.data[0x04 + arg2 + 0x20 + 0x20]);
                                (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_36c78516(var_h); // call
                                require(success);
                            } else {
                                if (address(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20]) + 0x20] >> 0x60)) {
                                    (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20]) + 0x20] >> 0x60)).Unresolved_70a08231(address(this)); // staticcall
                                    require(success);
                                    if (!success) {
                                        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg2 + 0x20 + uint32(msg.data[0x04 + arg2 + 0x20]) + 0x20] >> 0x60)).Unresolved_a9059cbb(msg.sender); // call
                                        require((0xc4bd89a900000000000000000000000000000000000000000000000000000000 == 0x01 & ret0.length > 0x1f | !ret0.length) & success, "TRANSFER_FAILED");
                                    }
                                } else {
                                    payable(address(msg.sender)).transfer(arg0);
                                    require(success, "ETH_TRANSFER_FAILED");
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}