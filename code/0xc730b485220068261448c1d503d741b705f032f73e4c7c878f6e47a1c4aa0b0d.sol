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
    uint8 store_b; // storage slot: 0x00
    uint8 store_c; // storage slot: 0x00
    bytes32 store_d; // storage slot: 0x01
    
    mapping(address => uint8) storage_map_f; // storage slot: 0x03
    mapping(address => bytes32) storage_map_e; // storage slot: 0x05
    
    error ReceivedTooLow();
    
    /// @custom:selector    0x17700f01
    /// @custom:signature   disableTrading() public payable
    function disableTrading() public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - store_a), CustomError_5fc483c5());
        require(store_b, CustomError_b01ef5a3());
        store_c = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_c;
    }
    
    /// @custom:selector    0x05c8011e
    /// @custom:signature   Unresolved_05c8011e(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_05c8011e(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(store_b, CustomError_bcb8b8fb());
        require(address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).code.length);
        (bool success, bytes memory ret0) = address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).Unresolved_72e02bb8(arg0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0x13abb0ca
    /// @custom:signature   Unresolved_13abb0ca(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_13abb0ca(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(store_b, CustomError_bcb8b8fb());
        require(address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).code.length);
        (bool success, bytes memory ret0) = address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).Unresolved_72e02bb8(arg0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0x23a69e75
    /// @custom:signature   Unresolved_23a69e75(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_23a69e75(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(store_b, CustomError_bcb8b8fb());
        require(address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).code.length);
        (bool success, bytes memory ret0) = address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).Unresolved_72e02bb8(arg0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0x2c8958f6
    /// @custom:signature   Unresolved_2c8958f6(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_2c8958f6(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(store_b, CustomError_bcb8b8fb());
        require(address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).code.length);
        (bool success, bytes memory ret0) = address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).Unresolved_72e02bb8(arg0); // delegatecall
        require(success);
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
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_c + ((msg.data[0x04 + arg2] << 0x05) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + ((msg.data[0x04 + arg2] << 0x05) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + ((var_d << 0x05) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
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
    
    /// @custom:selector    0x654b6487
    /// @custom:signature   Unresolved_654b6487(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_654b6487(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(store_b, CustomError_bcb8b8fb());
        require(address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).code.length);
        (bool success, bytes memory ret0) = address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).Unresolved_72e02bb8(arg0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0x7454f502
    /// @custom:signature   Unresolved_7454f502(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_7454f502(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(store_b, CustomError_bcb8b8fb());
        require(address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).code.length);
        (bool success, bytes memory ret0) = address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).Unresolved_72e02bb8(arg0); // delegatecall
        require(success);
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
            uint256 var_b = var_g + 0x64 - var_g + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
            if (!(var_g + (var_g + 0x64 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (var_g + 0x64 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                uint256 var_g = var_g + (var_g + 0x64 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(store_a); // call
                if (!ret0.length) {
                    if (success) {
                        require(var_i, CustomError_9996b315());
                        require(var_i, CustomError_9996b315());
                        require(0x60 + var_i + 0x20 - 0x80 >= 0x20);
                        require(!(var_b - var_b));
                        require(var_b, CustomError_5274afe7());
                    } else {
                        require(var_i, CustomError_1425ea42());
                    }
                } else {
                    if (ret0.length <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                        if (success) {
                            require(arg0.code.length, CustomError_9996b315());
                            require(!var_k, CustomError_5274afe7());
                        } else {
                            require(var_k, CustomError_1425ea42());
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x91dd7346
    /// @custom:signature   Unresolved_91dd7346(uint256 arg0) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_91dd7346(uint256 arg0) public payable returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(store_c, CustomError_bcb8b8fb());
        uint256 var_d = msg.data[0x04 + arg0];
        (bool success, bytes memory ret0) = address(0x66ccc8bf068be4a11eb7bd3228ba31d3cf2ce7be).Unresolved_91dd7346(0x20); // delegatecall
        require(success);
        if (success) {
            if (!(var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
                uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_e + ret0.length - var_e >= 0x20);
                require(var_i <= 0xffffffffffffffff);
                require(var_e + var_i + 0x1f < var_e + ret0.length);
                if (var_j <= 0xffffffffffffffff && !(var_e + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
                    uint256 var_e = var_e + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_e + var_i + var_j + 0x20 <= var_e + ret0.length);
                    return abi.encodePacked(0x20, var_i);
                }
            }
        } else {
            return abi.encodePacked(0x20, 0x4e487b7100000000000000000000000000000000000000000000000000000000);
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
        require(!(msg.sender - store_c), CustomError_5fc483c5());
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
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + ((msg.data[0x04 + arg1] << 0x05) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + ((msg.data[0x04 + arg1] << 0x05) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + ((var_d << 0x05) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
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
                                (bool success, bytes memory ret0) = address(0xb77726291b125515d0a7affeea2b04f2ff243172).Unresolved_93b70d63(address(var_i)); // call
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
                                (bool success, bytes memory ret0) = address(address(var_h)).Unresolved_4557da42(address(var_n)); // staticcall
                                require(success);
                            } else {
                                if (address(var_h) == 0x974b2d86d6353c62f19110127af1a5df4c6370f0) {
                                    address var_j = address(var_i);
                                    (bool success, bytes memory ret0) = address(0xb6065915eb2a8ceee0801084cf097bf21b009376).Unresolved_ba89214b(var_j); // delegatecall
                                    require(success);
                                } else {
                                    if (address(var_h) == 0x176803d31c1522a0679e6b245b1f179a51c1bd1d) {
                                        address var_j = address(var_i);
                                        (bool success, bytes memory ret0) = address(0x3aa9bcd8f955589baa29dd832d345d4bfe380ae9).Unresolved_ba89214b(var_j); // delegatecall
                                        if (success && !(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                                            uint256 var_c = var_c + 0x20;
                                            require(var_c + 0x20 - var_c >= 0x20);
                                        }
                                    } else {
                                        if (address(var_h) == 0x9f846ef584fd44d075b5e8df00ddb4416da61a80) {
                                            if (0 == !address(var_i)) {
                                                (bool success, bytes memory ret0) = address(0xc76f120393d23708fbd22a887651220cd63c235f).Unresolved_1928d017(address(var_i)); // delegatecall
                                            }
                                        } else {
                                            if (uint8(var_r >> 0xd8) && (uint8(var_r >> 0xd8) > 0x09 && 0 < 0x0a)) {
                                                if (0 == 0x01) {
                                                    if (address(var_i)) {
                                                        if (0 < 0x0a) {
                                                            if (0x02 == 0) {
                                                                (bool success, bytes memory ret0) = address(0).Unresolved_f140a35a(arg0); // staticcall
                                                                require(success);
                                                            } else {
                                                                (bool success, bytes memory ret0) = address(0).Unresolved_0902f1ac(arg0); // staticcall
                                                                require(success);
                                                                if (success) {
                                                                    if (!(var_c + 0x60 > 0xffffffffffffffff | var_c + 0x60 < var_c)) {
                                                                        uint256 var_c = var_c + 0x60;
                                                                        require(var_c + 0x60 - var_c >= 0x60);
                                                                        require(!(var_e - uint112(var_e)));
                                                                        require(!(var_g - uint112(var_g)));
                                                                        require(uint32(var_s) - var_s);
                                                                    }
                                                                } else {
                                                                    require(uint24(var_t >> 0xf0) < 0x2710, CustomError_3d890173());
                                                                }
                                                            }
                                                        }
                                                    } else {
                                                        if (0 < 0x0a) {
                                                            (bool success, bytes memory ret0) = address(0).Unresolved_0902f1ac(arg0); // staticcall
                                                            require(success);
                                                        }
                                                    }
                                                } else {
                                                    if (0 < 0x0a) {
                                                        if (0 == 0x03) {
                                                            (bool success, bytes memory ret0) = address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).Unresolved_5a3b25f5(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2); // delegatecall
                                                            require(success);
                                                        } else {
                                                            if (0 == 0x04) {
                                                                if (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe7 + var_v <= 0xffffffffffffffff && (!(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe7 + var_v)) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe7 + var_v)) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c) && 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe7 + var_v <= 0xffffffffffffffff)) {
                                                                    (bool success, bytes memory ret0) = address(0x66ccc8bf068be4a11eb7bd3228ba31d3cf2ce7be).Unresolved_fe844b1c(address(var_i)); // delegatecall
                                                                    require(success);
                                                                }
                                                            } else {
                                                                require(0 != 0x05, CustomError_3d890173());
                                                                require(0 != 0x06, CustomError_3d890173());
                                                                require(0 != 0x09, CustomError_3d890173());
                                                                require(0x08 != 0, CustomError_3d890173());
                                                                if (address(var_i) && address(var_i)) {
                                                                    require(storage_map_f[address(var_h)].field_0 >= 0x0f, CustomError_3d890173());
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
    
    /// @custom:selector    0xfa461e33
    /// @custom:signature   Unresolved_fa461e33(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_fa461e33(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(store_c, CustomError_bcb8b8fb());
        require(address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).code.length);
        (bool success, bytes memory ret0) = address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).Unresolved_72e02bb8(arg0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0xfa483e72
    /// @custom:signature   Unresolved_fa483e72(uint256 arg0, uint256 arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_fa483e72(uint256 arg0, uint256 arg1, uint256 arg2) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(store_c, CustomError_bcb8b8fb());
        require(address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).code.length);
        (bool success, bytes memory ret0) = address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).Unresolved_72e02bb8(arg0); // delegatecall
        require(success);
        if (success) {
            if (!(var_e > 0xffffffffffffffff | var_e < var_e)) {
                return 0xfa483e7200000000000000000000000000000000000000000000000000000000;
            }
        } else {
            return 0xfa483e7200000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0xfa85398b
    /// @custom:signature   Unresolved_fa85398b(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_fa85398b(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(store_c, CustomError_bcb8b8fb());
        require(address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).code.length);
        (bool success, bytes memory ret0) = address(0x95acbf0a8e1feee327a020c0ffc147ee42ec8e6b).Unresolved_72e02bb8(arg0); // delegatecall
        require(success);
    }
}