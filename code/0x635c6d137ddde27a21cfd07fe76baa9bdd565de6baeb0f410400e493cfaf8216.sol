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
    address store_a; // storage slot: 0x00
    bytes32 store_c; // storage slot: 0x00
    uint8 store_b; // storage slot: 0x00
    bytes32 store_d; // storage slot: 0x01
    
    mapping(address => uint8) storage_map_f; // storage slot: 0x03
    mapping(address => bytes32) storage_map_e; // storage slot: 0x04
    
    error ReceivedTooLow();
    
    /// @custom:selector    0x17700f01
    /// @custom:signature   disableTrading() public payable
    function disableTrading() public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - store_a), CustomError_5fc483c5());
        require(store_b, CustomError_b01ef5a3());
        store_c = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_c;
    }
    
    /// @custom:selector    0x34f1549f
    /// @custom:signature   Unresolved_34f1549f(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_34f1549f(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_5fc483c5());
        require(arg0, CustomError_5f1306f2());
        store_d = store_d & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        return ;
    }
    
    /// @custom:selector    0x39ecce49
    /// @custom:signature   Unresolved_39ecce49(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_39ecce49(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x80);
        require(arg2 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg2] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg2] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (var_d << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0x04 + arg2 + 0x20 < 0x04 + arg2 + (msg.data[0x04 + arg2] << 0x05) + 0x20) {
                require(msg.data[0x04 + arg2 + 0x20] <= 0xffffffffffffffff);
                require(msg.data.length - (0x04 + arg2 + msg.data[0x04 + arg2 + 0x20]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 >= 0x0100);
                if (!(var_c + 0x0100 > 0xffffffffffffffff | var_c + 0x0100 < var_c)) {
                    require(msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x20] + 0x20] - address(msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x20] + 0x20]));
                }
            } else {
                require(arg3 <= 0xffffffffffffffff);
                require(msg.data.length - arg3 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x01a0);
            }
        }
    }
    
    /// @custom:selector    0x3ccfd60b
    /// @custom:signature   Unresolved_3ccfd60b() public payable
    function Unresolved_3ccfd60b() public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - store_a), CustomError_5fc483c5());
        if (address(this).balance) {
            payable(address(store_a)).transfer(address(this).balance);
            if (!ret0.length) {
                require(success, CustomError_a0c968e7());
            }
        }
    }
    
    /// @custom:selector    0x89476069
    /// @custom:signature   Unresolved_89476069(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_89476069(address arg0) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_5fc483c5());
        require(arg0, CustomError_5f1306f2());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (!success) {
            require(0, CustomError_e9d27914());
            if (!(var_g + (var_g + 0x64 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (var_g + 0x64 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                uint256 var_g = var_g + (var_g + 0x64 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(store_a); // call
                if (!ret0.length) {
                    if (success) {
                        require(var_i, CustomError_9996b315());
                        require(var_i, CustomError_9996b315());
                        if (var_i) {
                            require(0x60 + var_i + 0x20 - 0x80 >= 0x20);
                            require(!(var_j - var_j));
                            require(var_j, CustomError_5274afe7());
                        } else {
                            require(!var_i, CustomError_5274afe7());
                        }
                    } else {
                        require(var_i, CustomError_1425ea42());
                    }
                } else {
                    if (ret0.length <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                        if (success) {
                            require(arg0.code.length, CustomError_9996b315());
                        } else {
                            require(var_l, CustomError_1425ea42());
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x9f1786cf
    /// @custom:signature   Unresolved_9f1786cf(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9f1786cf(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - store_a), CustomError_5fc483c5());
        require(arg0, CustomError_8b8f1ec6());
        storage_map_e[arg0] = uint8(arg1) | storage_map_e[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        return ;
    }
    
    /// @custom:selector    0xd871e1bd
    /// @custom:signature   Unresolved_d871e1bd(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d871e1bd(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg1] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg1] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (var_d << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0x04 + arg1 + 0x20 < 0x04 + arg1 + (msg.data[0x04 + arg1] << 0x05) + 0x20) {
                require(msg.data[0x04 + arg1 + 0x20] <= 0xffffffffffffffff);
                require(msg.data.length - (0x04 + arg1 + msg.data[0x04 + arg1 + 0x20]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 >= 0x0100);
                if (!(var_c + 0x0100 > 0xffffffffffffffff | var_c + 0x0100 < var_c)) {
                    uint256 var_c = var_c + 0x0100;
                    require(msg.data[0x04 + arg1 + msg.data[0x04 + arg1 + 0x20] + 0x20] - address(msg.data[0x04 + arg1 + msg.data[0x04 + arg1 + 0x20] + 0x20]));
                }
            } else {
                if (0 >= var_e) {
                    return arg0;
                } else {
                    if (0 < var_e) {
                        if (address(var_h) == 0xb77726291b125515d0a7affeea2b04f2ff243172) {
                            if (0 == (address(var_i) == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2)) {
                                (bool success, bytes memory ret0) = address(0xb77726291b125515d0a7affeea2b04f2ff243172).Unresolved_93b70d63(var_o); // call
                                require(success);
                            } else {
                                (bool success, bytes memory ret0) = address(0xb77726291b125515d0a7affeea2b04f2ff243172).Unresolved_f359b59d(address(var_l)); // call
                                require(success);
                                if (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c)) {
                                    uint256 var_c = var_c + 0xa0;
                                    require(var_c + 0xa0 - var_c < 0xa0);
                                }
                            }
                        } else {
                            if (storage_map_e[address(var_h)].field_0) {
                                address var_j = var_p;
                                (bool success, bytes memory ret0) = address(address(var_h)).Unresolved_4557da42(var_j); // staticcall
                                require(success);
                            } else {
                                if (address(var_i) && (address(var_i) && storage_map_f[address(var_h)].field_0 < 0x0f)) {
                                    if (storage_map_f[address(var_h)].field_0 - 0x01) {
                                        if (storage_map_f[address(var_h)].field_0 - 0x06) {
                                            if (0 == (storage_map_f[address(var_h)].field_0 == 0x09)) {
                                                require(0 != (storage_map_f[address(var_h)].field_0 == 0x0d), CustomError_3d890173());
                                                if (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c)) {
                                                    uint256 var_c = var_c + 0xa0;
                                                    address var_o = address(var_i);
                                                    uint24 var_p = uint24(var_q);
                                                    if (!(var_c + 0x80 > 0xffffffffffffffff | var_c + 0x80 < var_c)) {
                                                        uint256 var_c = var_c + 0x80;
                                                        (bool success, bytes memory ret0) = address(0x4e487b7100000000000000000000000000000000000000000000000000000000).Unresolved_aa9d21cb(0x20); // call
                                                        require(success);
                                                    }
                                                }
                                            } else {
                                                if (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c)) {
                                                    uint256 var_c = var_c + 0xa0;
                                                    (bool success, bytes memory ret0) = address(0x4e487b7100000000000000000000000000000000000000000000000000000000).Unresolved_c6a5026a(address(var_e), address(var_g), var_am, uint24(var_ap), address(var_aw)); // call
                                                    require(success);
                                                }
                                            }
                                        } else {
                                            if (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c)) {
                                                uint256 var_c = var_c + 0xa0;
                                                address var_at = address(var_g);
                                                (bool success, bytes memory ret0) = address(0x4e487b7100000000000000000000000000000000000000000000000000000000).Unresolved_c6a5026a(address(var_e), var_at, var_am, uint24(var_ap), address(var_aw)); // call
                                                require(success);
                                            }
                                        }
                                    } else {
                                        if (!(var_c + 0x60 > 0xffffffffffffffff | var_c + 0x60 < var_c) && (var_e && 0x01 < var_e)) {
                                            (bool success, bytes memory ret0) = address(0x4e487b7100000000000000000000000000000000000000000000000000000000).Unresolved_d06ca61f(arg0, 0x40, var_e, var_at); // staticcall
                                            require(success);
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
    
    /// @custom:selector    0xe5d76953
    /// @custom:signature   Unresolved_e5d76953(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e5d76953(address arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_e[arg0].field_0;
        return var_c;
    }
}